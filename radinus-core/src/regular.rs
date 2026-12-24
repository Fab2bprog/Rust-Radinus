//! Mes dépenses régulières — F50 (Fabrice, 22/12/2026, P-85).
//!
//! « Quand on veut surveiller ses abonnements, c'est pour deux raisons : se
//! rendre compte de combien on dépense, ou en supprimer pour faire des
//! économies. » L'outil trouve ce qui part tout seul des comptes, dit ce que
//! cela coûte, et ce qu'on gagnerait à en arrêter une partie. **Il n'écrit
//! rien** : ni dans les comptes, ni dans la base.
//!
//! # Reconnaître une dépense régulière
//!
//! **Le rythme, pas le montant ni le nom** : une seule fois par période, à peu
//! près au même jour. Un abonnement passe une fois par mois vers le 12 ; un
//! supermarché passe six fois, n'importe quand. Le montant ne départage que
//! des opérations de même nom — deux abonnements chez le même marchand.
//!
//! 1. Les débits des comptes choisis, sans les virements entre comptes suivis
//!    dans Radinus : l'argent n'a pas été dépensé.
//! 2. Rangés par nom : le libellé sans ses dates, ses numéros et ses mots de
//!    banque ; à défaut la référence ; puis, pour ce qui reste, le tiers.
//! 3. Dans chaque nom, on cherche la plus longue **chaîne** de paiements
//!    espacés d'une période. Elle compte si elle rassemble l'essentiel des
//!    opérations de ce nom : une chaîne mensuelle se trouve toujours parmi
//!    vingt courses par mois, et ne prouve rien.
//! 4. Sinon, on recommence montant par montant.
//! 5. Deux chaînes qui se suivent sont la même dépense, qui a changé de prix.
//!
//! **Mieux vaut en trouver un peu moins que noyer l'utilisateur** : il peut
//! ajouter lui-même ce qui manque.

use crate::domain::NaiveDate;
use crate::duplicates::without_dates;
use crate::loan::{pair_transfers, Line, TRANSFER_DAYS};
use crate::savings_goal::{day_of, iso};
use crate::text::french_sort_key;
use rusqlite::{Connection, Result};
use std::collections::{BTreeMap, HashMap, HashSet};
use time_compute::{Days, Months};

/// Les durées d'historique offertes, en mois. Vingt-cinq par défaut : une
/// échéance annuelle doit être passée deux fois, même décalée de quelques
/// jours.
pub const HISTORIES: [u32; 4] = [13, 25, 37, 61];
pub const DEFAULT_HISTORY: u32 = 25;

/// Le rythme d'une dépense.
#[derive(Debug, Clone, Copy, PartialEq, Eq, Hash, PartialOrd, Ord, serde::Serialize, serde::Deserialize)]
#[serde(rename_all = "kebab-case")]
pub enum Rhythm {
    Weekly,
    Monthly,
    TwoMonths,
    Quarterly,
    HalfYearly,
    Yearly,
}

impl Rhythm {
    pub const ALL: [Rhythm; 6] = [
        Rhythm::Weekly,
        Rhythm::Monthly,
        Rhythm::TwoMonths,
        Rhythm::Quarterly,
        Rhythm::HalfYearly,
        Rhythm::Yearly,
    ];

    pub fn key(self) -> &'static str {
        match self {
            Rhythm::Weekly => "weekly",
            Rhythm::Monthly => "monthly",
            Rhythm::TwoMonths => "two-months",
            Rhythm::Quarterly => "quarterly",
            Rhythm::HalfYearly => "half-yearly",
            Rhythm::Yearly => "yearly",
        }
    }

    /// Combien d'échéances dans une année.
    pub fn a_year(self) -> i64 {
        match self {
            Rhythm::Weekly => 52,
            Rhythm::Monthly => 12,
            Rhythm::TwoMonths => 6,
            Rhythm::Quarterly => 4,
            Rhythm::HalfYearly => 2,
            Rhythm::Yearly => 1,
        }
    }

    /// Le même jour, `count` périodes plus tard.
    fn after(self, day: NaiveDate, count: u32) -> NaiveDate {
        let months = match self {
            Rhythm::Weekly => {
                return day.checked_add_days(Days::new(u64::from(7 * count))).unwrap_or(day);
            }
            other => 12 / other.a_year() as u32,
        };
        day.checked_add_months(Months::new(months * count)).unwrap_or(day)
    }

    /// De combien de jours une échéance peut glisser : un week-end, un jour
    /// férié, une banque lente.
    fn slack(self) -> i64 {
        match self {
            Rhythm::Weekly => 2,
            Rhythm::Monthly => 6,
            Rhythm::TwoMonths => 8,
            Rhythm::Quarterly => 10,
            Rhythm::HalfYearly => 15,
            Rhythm::Yearly => 20,
        }
    }

    /// Combien de fois il faut l'avoir vue pour y croire.
    fn enough(self) -> usize {
        match self {
            Rhythm::Weekly => 6,
            Rhythm::Yearly => 2,
            _ => 3,
        }
    }

    /// `later` suit-elle `earlier` à ce rythme ? Rend l'écart au jour attendu
    /// et le nombre de périodes — deux quand une échéance a manqué.
    fn follows(self, earlier: NaiveDate, later: NaiveDate) -> Option<(i64, u32)> {
        [1, 2].into_iter().find_map(|count| {
            let gap = (later - self.after(earlier, count)).num_days().abs();
            (gap <= self.slack()).then_some((gap, count))
        })
    }
}

/// Une dépense de la base, telle que le moteur la lit. Le montant est positif.
#[derive(Debug, Clone, PartialEq, Eq)]
struct Spend {
    id: i64,
    account: i64,
    day: NaiveDate,
    amount: i64,
    label: String,
    reference: String,
    payee: i64,
    /// Produite par une opération périodique de Radinus.
    periodic: bool,
}

/// Un paiement d'une dépense régulière.
#[derive(Debug, Clone, PartialEq, Eq)]
pub struct Payment {
    pub day: NaiveDate,
    pub amount: i64,
    pub label: String,
}

/// **Une dépense régulière.**
#[derive(Debug, Clone, PartialEq, Eq)]
pub struct Regular {
    /// Le nom nettoyé, qui la retrouve d'une fois sur l'autre.
    pub key: String,
    /// Le nom montré : le tiers, ou le dernier libellé de la banque.
    pub name: String,
    pub account: i64,
    pub rhythm: Rhythm,
    /// Le montant change à chaque fois — électricité, téléphone — : `amount`
    /// est alors une moyenne.
    pub variable: bool,
    pub amount: i64,
    pub yearly: i64,
    pub next: NaiveDate,
    /// L'échéance est passée et rien n'est venu.
    pub stopped: bool,
    pub periodic: bool,
    /// Le plus ancien d'abord.
    pub payments: Vec<Payment>,
}

/// Ce que la recherche a trouvé.
#[derive(Debug, Clone, PartialEq, Eq, Default)]
pub struct Found {
    /// La plus coûteuse d'abord ; les arrêtées à la fin.
    pub items: Vec<Regular>,
    /// Moins de treize mois d'historique : les échéances annuelles ne peuvent
    /// pas se reconnaître.
    pub short: bool,
}

// --- Le nom d'une dépense -------------------------------------------------------

/// Les mots que les banques posent devant un nom, et qui n'en disent rien :
/// français, anglais, allemand, espagnol, italien, néerlandais. Une banque
/// d'une autre langue n'y perd pas grand-chose — ses mots, toujours les
/// mêmes, restent dans le nom.
const BANK_WORDS: [&str; 62] = [
    "PRLV", "PRELEVEMENT", "PRELEV", "PRLT", "SEPA", "CARTE", "CB", "CARD", "PAIEMENT", "PAYMENT", "ACHAT",
    "PURCHASE", "VIR", "VIREMENT", "TRANSFER", "INST", "INSTANTANE", "FACTURE", "FACT", "FACTURETTE", "REF",
    "REFERENCE", "ID", "MANDAT", "MANDATE", "ICS", "RUM", "NUM", "NO", "DU", "DE", "DES", "LE", "LA", "LES",
    "AU", "EN", "ET", "EUR", "EURO", "EUROS", "FR", "FRA", "FRANCE", "VERS", "POUR", "PAR", "DD", "DIRECT",
    "DEBIT", "LASTSCHRIFT", "KARTENZAHLUNG", "UEBERWEISUNG", "RECIBO", "TARJETA", "TRANSFERENCIA", "ADDEBITO",
    "PAGAMENTO", "BONIFICO", "INCASSO", "BETALING", "OVERBOEKING",
];

/// Les mois, en entier et en abrégé : « LOYER MARS » et « LOYER AVRIL » sont le
/// même loyer.
const MONTH_WORDS: [&str; 41] = [
    "JANVIER", "FEVRIER", "MARS", "AVRIL", "MAI", "JUIN", "JUILLET", "AOUT", "SEPTEMBRE", "OCTOBRE", "NOVEMBRE",
    "DECEMBRE", "JANV", "FEVR", "FEV", "AVR", "JUIL", "SEPT", "OCT", "NOV", "DEC", "JANUARY", "FEBRUARY", "MARCH",
    "APRIL", "MAY", "JUNE", "JULY", "AUGUST", "SEPTEMBER", "OCTOBER", "NOVEMBER", "DECEMBER", "JAN", "FEB", "APR",
    "JUN", "JUL", "AUG", "SEP", "MAR",
];

/// Les mots qui comptent dans un texte, trois au plus : la suite est une
/// ville, un numéro, un mandat. « Déduire de l'historique » s'en sert aussi.
pub(crate) fn words(raw: &str) -> Vec<String> {
    let (kept, _) = without_dates(raw);
    kept.split(|c: char| !c.is_alphanumeric())
        .map(|word| french_sort_key(word).to_uppercase())
        .filter(|word| word.chars().count() > 1 && !word.chars().any(|c| c.is_ascii_digit()))
        .filter(|word| !BANK_WORDS.contains(&word.as_str()) && !MONTH_WORDS.contains(&word.as_str()))
        .take(3)
        .collect()
}

/// Le nom d'une opération ; vide quand ni le libellé ni la référence n'en
/// portent un — « CARTE 4829 ».
fn name_of(spend: &Spend) -> String {
    let label = words(&spend.label);
    if label.is_empty() { words(&spend.reference).join(" ") } else { label.join(" ") }
}

// --- Les chaînes ----------------------------------------------------------------

/// Une suite de paiements d'une même dépense.
#[derive(Debug, Clone)]
struct Chain {
    key: String,
    rhythm: Rhythm,
    /// Par date.
    spends: Vec<Spend>,
}

/// Le plus grand des deux montants n'est pas plus de `percent` % au-dessus.
fn close(one: i64, other: i64, percent: i64) -> bool {
    let (low, high) = (i128::from(one.min(other)), i128::from(one.max(other)));
    high * 100 <= low * i128::from(100 + percent)
}

/// **La plus longue chaîne à ce rythme**, dans des dépenses rangées par date :
/// les rangs, du premier au dernier. À longueur égale, celle qui tombe le
/// plus près des jours attendus.
fn longest(spends: &[Spend], rhythm: Rhythm) -> Vec<usize> {
    // Pour chaque dépense : la longueur de la chaîne qu'elle termine, son
    // écart total, et la dépense d'avant.
    let mut best: Vec<(usize, i64, Option<usize>)> = Vec::with_capacity(spends.len());
    for (rank, spend) in spends.iter().enumerate() {
        let mut mine = (1, 0, None);
        for before in (0..rank).rev() {
            if rhythm.after(spends[before].day, 3) < spend.day {
                break;
            }
            if let Some((gap, _)) = rhythm.follows(spends[before].day, spend.day) {
                let (length, total, _) = best[before];
                let candidate = (length + 1, total + gap, Some(before));
                if candidate.0 > mine.0 || (candidate.0 == mine.0 && candidate.1 < mine.1) {
                    mine = candidate;
                }
            }
        }
        best.push(mine);
    }
    let end = (0..best.len()).max_by_key(|&rank| (best[rank].0, -best[rank].1, rank));
    let mut chain: Vec<usize> = std::iter::successors(end, |&rank| best[rank].2).collect();
    chain.reverse();
    chain
}

/// Cette chaîne fait-elle une dépense régulière ?
fn convincing(spends: &[Spend], chain: &[usize], rhythm: Rhythm) -> bool {
    if chain.len() < rhythm.enough() {
        return false;
    }
    let (first, last) = (chain[0], chain[chain.len() - 1]);
    // **Une seule fois par période** : trois opérations sur quatre au moins,
    // entre la première et la dernière, sont dans la chaîne.
    if chain.len() * 4 < (last - first + 1) * 3 {
        return false;
    }
    let pairs: Vec<(&Spend, &Spend)> =
        chain.windows(2).map(|pair| (&spends[pair[0]], &spends[pair[1]])).collect();
    // Une échéance peut manquer, pas une sur trois.
    let whole = pairs
        .iter()
        .filter(|(one, other)| rhythm.follows(one.day, other.day).is_some_and(|(_, count)| count == 1))
        .count();
    if whole * 10 < pairs.len() * 7 {
        return false;
    }
    let steady = |percent: i64| pairs.iter().filter(|(one, other)| close(one.amount, other.amount, percent)).count();
    match rhythm {
        // Des courses chaque samedi ont un rythme, pas un prix.
        Rhythm::Weekly => steady(5) * 10 >= pairs.len() * 8,
        // Deux achats à un an d'écart ne prouvent rien si le montant diffère.
        Rhythm::Yearly if chain.len() == 2 => steady(25) == pairs.len(),
        _ => true,
    }
}

/// La meilleure chaîne d'un paquet de dépenses, tous rythmes confondus : celle
/// qui en rassemble le plus. Elle en est retirée.
fn take_chain(key: &str, spends: &mut Vec<Spend>) -> Option<Chain> {
    let (rhythm, chain) = Rhythm::ALL
        .into_iter()
        .map(|rhythm| (rhythm, longest(spends, rhythm)))
        .filter(|(rhythm, chain)| convincing(spends, chain, *rhythm))
        .max_by_key(|(_, chain)| chain.len())?;
    let taken: HashSet<usize> = chain.into_iter().collect();
    let mut kept = Vec::new();
    let mut found = Vec::new();
    for (rank, spend) in std::mem::take(spends).into_iter().enumerate() {
        if taken.contains(&rank) { found.push(spend) } else { kept.push(spend) }
    }
    *spends = kept;
    Some(Chain { key: key.to_string(), rhythm, spends: found })
}

/// Allonge une chaîne par ses deux bouts avec ce qui reste sous le même nom :
/// un prix qui vient de changer n'a encore qu'une ou deux échéances.
fn extend(chain: &mut Chain, rest: &mut Vec<Spend>) {
    loop {
        let (first, last) = (&chain.spends[0], &chain.spends[chain.spends.len() - 1]);
        let after = |spend: &Spend| {
            chain.rhythm.follows(last.day, spend.day).is_some_and(|(_, count)| count == 1)
                && close(last.amount, spend.amount, 25)
        };
        let before = |spend: &Spend| {
            chain.rhythm.follows(spend.day, first.day).is_some_and(|(_, count)| count == 1)
                && close(first.amount, spend.amount, 25)
        };
        if let Some(rank) = rest.iter().position(after) {
            let spend = rest.remove(rank);
            chain.spends.push(spend);
        } else if let Some(rank) = rest.iter().rposition(before) {
            let spend = rest.remove(rank);
            chain.spends.insert(0, spend);
        } else {
            return;
        }
    }
}

/// Les chaînes d'un paquet de dépenses de même nom, et ce qui reste.
/// `named` : faux quand le paquet n'a pas de nom — « CARTE 4829 » —, et que
/// seul un montant identique peut y rapprocher deux opérations.
fn chains_of(key: &str, mut spends: Vec<Spend>, named: bool) -> (Vec<Chain>, Vec<Spend>) {
    spends.sort_by_key(|spend| (spend.day, spend.id));
    let mut chains = Vec::new();
    if named && let Some(chain) = take_chain(key, &mut spends) {
        chains.push(chain);
    }
    // Ce qui reste, montant par montant.
    let mut by_amount: BTreeMap<i64, Vec<Spend>> = BTreeMap::new();
    for spend in std::mem::take(&mut spends) {
        by_amount.entry(spend.amount).or_default().push(spend);
    }
    let mut priced = Vec::new();
    for (_, mut same) in by_amount {
        if let Some(chain) = take_chain(key, &mut same) {
            priced.push(chain);
        }
        spends.extend(same);
    }
    spends.sort_by_key(|spend| (spend.day, spend.id));
    if named {
        for chain in &mut priced {
            extend(chain, &mut spends);
        }
    }
    chains.extend(priced);
    (chains, spends)
}

/// **Deux chaînes qui se suivent sont la même dépense** : même compte, même
/// rythme, l'une commence une période après la fin de l'autre, à un prix
/// comparable, sous le même nom ou chez le même tiers — la banque a pu changer
/// son libellé, et le marchand son prix.
fn join(mut chains: Vec<Chain>) -> Vec<Chain> {
    chains.sort_by_key(|chain| (chain.spends[0].day, chain.spends[0].id));
    let mut joined: Vec<Chain> = Vec::new();
    for chain in chains {
        let first = &chain.spends[0];
        let same = |other: &&mut Chain| {
            let last = &other.spends[other.spends.len() - 1];
            let start = |key: &str| key.split(' ').take(2).map(str::to_string).collect::<Vec<_>>();
            other.rhythm == chain.rhythm
                && last.account == first.account
                && ((last.payee != 0 && last.payee == first.payee)
                    || (!chain.key.is_empty() && start(&other.key) == start(&chain.key)))
                && close(last.amount, first.amount, 50)
                && chain.rhythm.follows(last.day, first.day).is_some_and(|(_, count)| count == 1)
        };
        match joined.iter_mut().find(same) {
            Some(before) => {
                before.key = chain.key;
                before.spends.extend(chain.spends);
            }
            None => joined.push(chain),
        }
    }
    joined
}

/// **Le moteur**, sans base : c'est ce que les tests éprouvent.
fn chains(spends: Vec<Spend>) -> Vec<Chain> {
    type Naming = fn(&Spend) -> Option<String>;
    // Trois façons de rapprocher, de la plus sûre à la plus large ; chacune ne
    // reçoit que ce que la précédente a laissé.
    let namings: [Naming; 3] = [
        |spend| Some(name_of(spend)),
        |spend| (spend.payee != 0).then(|| format!("#{}", spend.payee)),
        |spend| {
            let name = name_of(spend);
            let mut start = name.split(' ');
            Some(format!("{} {}", start.next()?, start.next()?))
        },
    ];
    let mut found = Vec::new();
    let mut rest = spends;
    for naming in namings {
        let mut packets: BTreeMap<(i64, String), Vec<Spend>> = BTreeMap::new();
        let mut unnamed = Vec::new();
        for spend in rest {
            match naming(&spend) {
                Some(name) => packets.entry((spend.account, name)).or_default().push(spend),
                None => unnamed.push(spend),
            }
        }
        rest = unnamed;
        for ((_, name), packet) in packets {
            let (chains, left) = chains_of(&name, packet, !name.is_empty());
            found.extend(chains.into_iter().map(|mut chain| {
                // Rapprochée par son tiers, elle garde le nom de la banque.
                if chain.key.starts_with('#') {
                    chain.key = name_of(&chain.spends[chain.spends.len() - 1]);
                }
                chain
            }));
            rest.extend(left);
        }
    }
    join(found)
}

/// Le montant change-t-il à chaque fois ? Un abonnement dont le prix monte une
/// fois l'an reste à prix fixe.
fn varies(spends: &[Spend]) -> bool {
    let recent = &spends[spends.len().saturating_sub(12)..];
    let pairs: Vec<_> = recent.windows(2).map(|pair| (pair[0].amount, pair[1].amount)).collect();
    let same = pairs.iter().filter(|(one, other)| close(*one, *other, 1)).count();
    let near = pairs.iter().all(|(one, other)| close(*one, *other, 10));
    !near && same * 10 < pairs.len() * 6
}

/// Écrit une chaîne en dépense régulière. `known` : jusqu'où vont les
/// opérations du compte — un relevé importé il y a trois semaines ne fait pas
/// de tous les abonnements des abonnements arrêtés.
fn describe(chain: Chain, payees: &HashMap<i64, String>, known: NaiveDate) -> Regular {
    let Chain { key, rhythm, spends } = chain;
    let last = &spends[spends.len() - 1];
    let variable = varies(&spends);
    let count = rhythm.a_year();
    let (amount, yearly) = if variable {
        // Les échéances de la dernière année, ou leur moyenne s'il en manque.
        let recent = &spends[spends.len().saturating_sub(count as usize)..];
        let sum: i64 = recent.iter().map(|spend| spend.amount).sum();
        let seen = recent.len() as i64;
        (to_the_cent(sum, seen), to_the_cent(sum * count, seen))
    } else {
        (last.amount, last.amount * count)
    };
    let next = rhythm.after(last.day, 1);
    Regular {
        name: payees.get(&last.payee).cloned().unwrap_or_else(|| last.label.trim().to_string()),
        account: last.account,
        rhythm,
        variable,
        amount,
        yearly,
        next,
        stopped: (known - next).num_days() > rhythm.slack() * 2,
        periodic: last.periodic,
        payments: spends
            .iter()
            .map(|spend| Payment { day: spend.day, amount: spend.amount, label: spend.label.trim().to_string() })
            .collect(),
        key,
    }
}

/// `sum / by`, arrondi au centime.
fn to_the_cent(sum: i64, by: i64) -> i64 {
    let cent = crate::money::UNIT / 100;
    let by = by.max(1) * cent;
    (sum + by / 2) / by * cent
}

// --- La base --------------------------------------------------------------------

/// **Cherche les dépenses régulières** des comptes choisis, sur les `months`
/// derniers mois.
pub fn search(conn: &Connection, accounts: &[i64], months: u32, today: NaiveDate) -> Result<Found> {
    let followed: HashSet<i64> = accounts.iter().copied().collect();
    if followed.is_empty() {
        return Ok(Found::default());
    }
    let from = today.checked_sub_months(Months::new(months)).unwrap_or(today);
    // Un virement peut avoir sa moitié quelques jours avant la période.
    let wide = from.checked_sub_days(Days::new(TRANSFER_DAYS as u64)).unwrap_or(from);
    let mut lines = Vec::new();
    let mut spends = Vec::new();
    let mut statement = conn.prepare(
        "SELECT IDOperation, IDCompte, Montant, COALESCE(Date, DatePointage), Libelle,
                ReferencePaiement, IDTiers, GUIDCalOpPeriode
         FROM Operation
         WHERE IDOperationParent = 0 AND IDStatutOperation IN (1, 2)
           AND COALESCE(Date, DatePointage) BETWEEN ?1 AND ?2",
    )?;
    let mut rows = statement.query(rusqlite::params_from_iter([iso(wide), iso(today)]))?;
    while let Some(row) = rows.next()? {
        let Some(day) = day_of(row.get(3)?) else {
            continue;
        };
        let (id, account, amount): (i64, i64, i64) = (row.get(0)?, row.get(1)?, row.get(2)?);
        lines.push(Line { id, account, amount, day });
        if amount < 0 && day >= from && followed.contains(&account) {
            spends.push(Spend {
                id,
                account,
                day,
                amount: -amount,
                label: row.get(4)?,
                reference: row.get(5)?,
                payee: row.get(6)?,
                periodic: !row.get::<_, String>(7)?.is_empty(),
            });
        }
    }
    // **Tous les comptes de la base**, pas seulement ceux qu'on étudie : une
    // épargne mensuelle vers un livret non coché n'est pas une dépense.
    let transfers: HashSet<i64> = pair_transfers(&lines).into_iter().map(|(debit, _)| debit).collect();
    spends.retain(|spend| !transfers.contains(&spend.id));

    let mut known: HashMap<i64, NaiveDate> = HashMap::new();
    for line in &lines {
        let last = known.entry(line.account).or_insert(line.day);
        *last = (*last).max(line.day);
    }
    let oldest = lines.iter().filter(|line| followed.contains(&line.account)).map(|line| line.day).min();
    let short = oldest.is_none_or(|day| Rhythm::Yearly.after(day, 1) > today);

    let mut payees = HashMap::new();
    let mut statement = conn.prepare("SELECT IDTiers, Libelle FROM Tiers")?;
    let mut rows = statement.query([])?;
    while let Some(row) = rows.next()? {
        payees.insert(row.get::<_, i64>(0)?, row.get::<_, String>(1)?);
    }

    let mut items: Vec<Regular> = chains(spends)
        .into_iter()
        .map(|chain| {
            let account = chain.spends[0].account;
            describe(chain, &payees, known.get(&account).copied().unwrap_or(today))
        })
        // Arrêtée depuis plus d'un an, elle n'apprend plus rien.
        .filter(|item| !item.stopped || Rhythm::Yearly.after(item.next, 1) >= today)
        .collect();
    items.sort_by(|a, b| {
        (a.stopped, std::cmp::Reverse(a.yearly), &a.key).cmp(&(b.stopped, std::cmp::Reverse(b.yearly), &b.key))
    });
    Ok(Found { items, short })
}

#[cfg(test)]
mod tests {
    use super::*;
    use crate::database::{schema, seed};
    use crate::money::UNIT;

    fn day(year: i32, month: u32, day: u32) -> NaiveDate {
        NaiveDate::from_ymd_opt(year, month, day).unwrap()
    }
    fn today() -> NaiveDate {
        day(2026, 12, 22)
    }
    fn cents(value: i64) -> i64 {
        value * UNIT / 100
    }

    /// Une base avec deux comptes, un compte courant (1) et un livret (2).
    struct Bank {
        conn: Connection,
        next: i64,
    }
    impl Bank {
        fn new() -> Self {
            let conn = Connection::open_in_memory().unwrap();
            schema::migrate(&conn).unwrap();
            seed::seed_initial_data(&conn).unwrap();
            for id in [1, 2] {
                conn.execute("INSERT INTO Compte (IDCompte, Libelle) VALUES (?1, ?2)", (id, format!("Compte {id}")))
                    .unwrap();
            }
            Self { conn, next: 1 }
        }
        fn put(&mut self, account: i64, day: NaiveDate, amount: i64, label: &str, payee: i64) {
            let id = self.next;
            self.next += 1;
            self.conn
                .execute(
                    "INSERT INTO Operation (IDOperation, Libelle, Date, Montant, IDCompte, IDStatutOperation, IDTiers)
                     VALUES (?1, ?2, ?3, ?4, ?5, 1, ?6)",
                    (id, label, day.format("%Y-%m-%d").to_string(), cents(amount), account, payee),
                )
                .unwrap();
        }
        fn spend(&mut self, day: NaiveDate, amount: i64, label: &str) {
            self.put(1, day, -amount, label, 0);
        }
        /// `count` échéances jusqu'à `last`, une tous les `months` mois, avec un
        /// glissement de quelques jours comme en font les banques.
        fn every(&mut self, months: u32, last: NaiveDate, count: u32, amount: i64, label: &str) {
            for rank in 0..count {
                let on = last.checked_sub_months(Months::new(months * rank)).unwrap();
                let on = on + time_compute::Duration::days(i64::from(rank * 7 % 4));
                self.spend(on, amount, &label.replace("{}", &format!("{}", 48_210 + rank * 37)));
            }
        }
        fn found(&self) -> Found {
            search(&self.conn, &[1], DEFAULT_HISTORY, today()).unwrap()
        }
        fn keys(&self) -> Vec<String> {
            self.found().items.into_iter().map(|item| item.key).collect()
        }
    }

    #[test]
    fn a_subscription_is_recognised_by_its_rhythm() {
        let mut bank = Bank::new();
        bank.every(1, day(2026, 12, 12), 14, 1349, "PRLV SEPA NETFLIX.COM {} DU 12/12/26");
        bank.every(12, day(2026, 3, 5), 2, 48_000, "PRLV ASSURANCE AUTO REF {}");
        bank.every(3, day(2026, 11, 2), 6, 9_000, "PRLV SYNDIC DES TILLEULS");
        let items = bank.found().items;
        let told: Vec<_> = items.iter().map(|i| (i.key.as_str(), i.rhythm, i.yearly)).collect();
        assert_eq!(
            told,
            [
                ("ASSURANCE AUTO", Rhythm::Yearly, cents(48_000)),
                ("SYNDIC TILLEULS", Rhythm::Quarterly, cents(36_000)),
                ("NETFLIX COM", Rhythm::Monthly, cents(16_188)),
            ]
        );
        assert!(items.iter().all(|item| !item.stopped && !item.variable));
        assert_eq!(items[2].payments.len(), 14);
    }

    /// Le bruit d'un vrai compte : des courses, une boulangerie, de l'essence.
    #[test]
    fn everyday_shopping_is_not_a_subscription() {
        let mut bank = Bank::new();
        for rank in 0..700_i64 {
            let on = today() - time_compute::Duration::days(rank);
            // Un générateur tout simple, toujours le même.
            let dice = (rank * 7_919 + 104_729) % 1_009;
            if dice % 4 == 0 {
                bank.spend(on, 2_000 + dice * 13 % 9_000, "CARTE 21/11 LECLERC DRIVE");
            }
            if dice % 3 == 0 {
                bank.spend(on, 110 + dice % 5 * 30, "CARTE X2723 BOULANGERIE DUPONT");
            }
            if dice % 13 == 0 {
                bank.spend(on, 5_500 + dice * 7 % 2_500, "CARTE TOTAL ENERGIES STATION");
            }
        }
        // Le samedi, au marché : un rythme, pas un prix.
        for week in 0..60 {
            let on = day(2026, 12, 19) - time_compute::Duration::days(7 * week);
            bank.spend(on, 2_000 + week * 377 % 3_000, "CARTE MARCHE COUVERT");
        }
        assert_eq!(bank.keys(), Vec::<String>::new());
        // Et l'abonnement caché dans ce bruit se trouve quand même.
        bank.every(1, day(2026, 12, 3), 12, 399, "CARTE LECLERC DRIVE");
        let items = bank.found().items;
        assert_eq!(items.len(), 1, "{items:?}");
        assert_eq!((items[0].amount, items[0].payments.len()), (cents(399), 12));
    }

    #[test]
    fn a_change_of_price_is_the_same_subscription() {
        let mut bank = Bank::new();
        bank.every(1, day(2025, 12, 15), 10, 899, "CARTE PAYPAL SPOTIFY {}");
        bank.every(1, day(2026, 12, 15), 12, 1_199, "CARTE PAYPAL SPOTIFY {}");
        let items = bank.found().items;
        assert_eq!(items.len(), 1);
        assert_eq!((items[0].payments.len(), items[0].amount), (22, cents(1_199)));
        assert!(!items[0].variable);
        assert_eq!(items[0].yearly, cents(1_199 * 12));
    }

    #[test]
    fn two_subscriptions_at_the_same_shop() {
        let mut bank = Bank::new();
        bank.every(1, day(2026, 12, 4), 14, 1_999, "PRLV SEPA ORANGE SA {}");
        bank.every(1, day(2026, 12, 18), 14, 3_999, "PRLV SEPA ORANGE SA {}");
        let mut amounts: Vec<_> = bank.found().items.iter().map(|item| item.amount).collect();
        amounts.sort_unstable();
        assert_eq!(amounts, [cents(1_999), cents(3_999)]);
        // Le prix du premier vient de monter : une seule échéance suffit.
        let mut bank = Bank::new();
        bank.every(1, day(2026, 11, 4), 13, 1_999, "PRLV SEPA ORANGE SA {}");
        bank.spend(day(2026, 12, 4), 2_199, "PRLV SEPA ORANGE SA 1");
        bank.every(1, day(2026, 12, 18), 14, 3_999, "PRLV SEPA ORANGE SA {}");
        let items = bank.found().items;
        assert_eq!(items.len(), 2);
        assert_eq!((items[1].amount, items[1].payments.len()), (cents(2_199), 14));
    }

    #[test]
    fn a_bill_that_varies_is_averaged() {
        let mut bank = Bank::new();
        for rank in 0..14_u32 {
            let on = day(2026, 12, 8).checked_sub_months(Months::new(rank)).unwrap();
            bank.spend(on, 6_000 + i64::from(rank * 1_733 % 7_000), "PRLV EDF CLIENTS PARTICULIERS");
        }
        let item = bank.found().items.remove(0);
        assert!(item.variable);
        let year: i64 = item.payments[2..].iter().map(|payment| payment.amount).sum();
        assert_eq!(item.yearly, year);
        assert_eq!(item.amount, to_the_cent(year, 12));
    }

    #[test]
    fn a_transfer_to_ones_own_savings_is_not_spent() {
        let mut bank = Bank::new();
        for rank in 0..14 {
            let on = day(2026, 12, 1).checked_sub_months(Months::new(rank)).unwrap();
            bank.put(1, on, -20_000, "VIR EPARGNE MENSUELLE", 0);
            bank.put(2, on + time_compute::Duration::days(1), 20_000, "VIR RECU", 0);
            bank.put(1, on, -75_000, "VIR LOYER M MARTIN MARS", 0);
        }
        // Le livret n'est pas coché, et le virement est écarté quand même.
        assert_eq!(bank.keys(), ["LOYER MARTIN"]);
    }

    #[test]
    fn what_no_longer_comes_has_stopped() {
        let mut bank = Bank::new();
        bank.every(1, day(2026, 8, 10), 12, 2_999, "PRLV CANAL PLUS");
        bank.every(1, day(2026, 12, 10), 12, 3_500, "PRLV BASIC FIT");
        // Arrêtée depuis plus d'un an : elle n'est plus montrée.
        bank.every(1, day(2025, 9, 10), 9, 500, "PRLV VIEUX JOURNAL");
        let items = bank.found().items;
        let told: Vec<_> = items.iter().map(|i| (i.key.as_str(), i.stopped)).collect();
        assert_eq!(told, [("BASIC FIT", false), ("CANAL PLUS", true)]);
        // Un compte dont les relevés s'arrêtent en août n'a rien d'arrêté.
        let mut late = Bank::new();
        late.every(1, day(2026, 8, 10), 12, 2_999, "PRLV CANAL PLUS");
        assert!(!late.found().items[0].stopped);
    }

    #[test]
    fn the_payee_gathers_what_the_bank_names_differently() {
        let mut bank = Bank::new();
        bank.conn.execute("INSERT INTO Tiers (IDTiers, Libelle) VALUES (77, 'Mutuelle')", []).unwrap();
        let names = ["ALPHA", "BRAVO", "CHARLIE", "DELTA", "ECHO", "FOXTROT"];
        for (rank, name) in names.iter().enumerate() {
            let on = day(2026, 12, 5).checked_sub_months(Months::new(rank as u32)).unwrap();
            bank.put(1, on, -4_200, &format!("PRLV {name}"), 77);
        }
        let items = bank.found().items;
        assert_eq!((items.len(), items[0].name.as_str()), (1, "Mutuelle"));
        assert_eq!(items[0].key, "ALPHA");
    }

    #[test]
    fn a_missed_payment_does_not_break_it_and_history_may_be_short() {
        let mut bank = Bank::new();
        for month in [1, 2, 3, 4, 6, 7, 8, 9, 10, 11, 12] {
            bank.spend(day(2026, month, 6), 1_500, "PRLV SALLE SPORT");
        }
        let found = bank.found();
        assert_eq!(found.items.len(), 1);
        // Onze mois : une assurance annuelle ne peut pas s'y voir deux fois.
        assert!(found.short);
        assert_eq!(search(&bank.conn, &[], 25, today()).unwrap(), Found::default());
    }

    #[test]
    fn a_name_keeps_only_what_names() {
        let name = |text: &str| words(text).join(" ");
        assert_eq!(name("PRLV SEPA Netflix.com 12/03/26 ID 48213"), "NETFLIX COM");
        assert_eq!(name("CARTE 04/11 PAYPAL *SPOTIFY P1A2B3 LUXEMBOURG"), "PAYPAL SPOTIFY LUXEMBOURG");
        assert_eq!(name("VIR LOYER MARS 2026"), "LOYER");
        assert_eq!(name("Électricité de France"), "ELECTRICITE");
        assert_eq!(name("CARTE 4829"), "");
    }
}
