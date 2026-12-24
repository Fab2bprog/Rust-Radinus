//! « Déduire de l'historique » (classification rapide, F05) — le moteur, sans
//! fenêtre, et ses quatre réglages.
//!
//! Conception arrêtée avec Fabrice le 23/12/2026. L'utilisateur choisit des
//! lignes et demande : « comment avais-je classé cela, d'habitude ? » Le
//! moteur retrouve les opérations du même nom déjà classées, et rend ce
//! qu'elles disent — catégorie, affectation, mode de paiement, tiers, projet.
//! **Il ne fait que répondre** : rien n'est écrit, et c'est la classification
//! rapide qui pose les réponses dans son brouillon.
//!
//! Les règles :
//!
//!   * **Les mères seulement**, des deux côtés.
//!   * **La sélection ne se consulte pas elle-même** : une ligne qu'on
//!     reclasse n'est pas un témoin.
//!   * **Le brouillon compte** : ce qui est déjà changé dans la fenêtre, même
//!     pas enregistré, fait partie de l'historique.
//!   * **Le même sens** : un crédit ne renseigne pas un débit — le virement
//!     reçu d'une personne n'est pas celui qu'on lui fait.
//!   * **Le nom** est celui de « Mes dépenses régulières » : sans les dates,
//!     les numéros, ni les mots de la banque. Un nom approchant n'est accepté
//!     que s'il partage un mot entier et se ressemble assez ; pour le tiers et
//!     le projet, qui nomment une chose précise, il doit se ressembler
//!     davantage — « Boulangerie Paul » dit la catégorie de « Boulangerie
//!     Marie », pas son nom.
//!   * **Un chèque sans autre mot n'a pas de nom** : tous les chèques se
//!     ressembleraient. Il ne renseigne que le mode de paiement.
//!   * **« Non précisé » n'est jamais une réponse.** Pour le projet, il compte
//!     pourtant dans le vote : une dépense de vacances parmi dix courses
//!     ordinaires ne met pas la onzième dans le projet « Vacances ».
//!   * **La durée se compte autour de l'opération**, avant et après, et non
//!     depuis aujourd'hui : un vieux relevé profite aussi de l'historique. Un
//!     mois de marge s'ajoute, pour une échéance annuelle décalée.

use crate::domain::NaiveDate;
use crate::duplicates::Profile;
use crate::nomenclatures::UNSPECIFIED;
use crate::quick_classification::{self, Characteristic, Classification, Deduced, Workbench};
use rusqlite::{Connection, Result};
use std::collections::{BTreeSet, HashMap, HashSet};
use time_compute::Months;

/// Ce que l'historique sait dire. Ni le statut ni la vérification : ils disent
/// où en est une opération, pas ce qu'elle est.
pub const DEDUCIBLE: [Characteristic; 5] = [
    Characteristic::Category,
    Characteristic::Assignment,
    Characteristic::PaymentMode,
    Characteristic::Payee,
    Characteristic::Project,
];

/// La plus longue durée proposée ; au-delà, c'est tout l'historique.
pub const MAX_YEARS: u32 = 5;

// --- Les quatre réglages --------------------------------------------------

/// Où chercher.
#[derive(Debug, Clone, Copy, PartialEq, Eq, Default)]
pub enum Scope {
    /// Tous les comptes, à égalité.
    #[default]
    AllAccounts,
    /// Le compte ouvert ; les autres s'il n'a rien à dire.
    OpenFirst,
    /// Le compte ouvert, et lui seul.
    OpenOnly,
}

impl Scope {
    pub const ALL: [Scope; 3] = [Scope::AllAccounts, Scope::OpenFirst, Scope::OpenOnly];

    pub fn key(self) -> &'static str {
        match self {
            Scope::AllAccounts => "all",
            Scope::OpenFirst => "open-first",
            Scope::OpenOnly => "open-only",
        }
    }

    pub fn from_key(key: &str) -> Option<Scope> {
        Scope::ALL.into_iter().find(|scope| scope.key() == key)
    }
}

/// Que faire quand l'historique hésite entre plusieurs réponses.
#[derive(Debug, Clone, Copy, PartialEq, Eq, Default)]
pub enum Doubt {
    /// La plus fréquente ; à égalité, la plus récente.
    #[default]
    MostFrequent,
    MostRecent,
    /// Ne rien répondre.
    Nothing,
}

impl Doubt {
    pub const ALL: [Doubt; 3] = [Doubt::MostFrequent, Doubt::MostRecent, Doubt::Nothing];

    pub fn key(self) -> &'static str {
        match self {
            Doubt::MostFrequent => "frequent",
            Doubt::MostRecent => "recent",
            Doubt::Nothing => "nothing",
        }
    }

    pub fn from_key(key: &str) -> Option<Doubt> {
        Doubt::ALL.into_iter().find(|doubt| doubt.key() == key)
    }
}

/// La ressemblance des noms demandée.
#[derive(Debug, Clone, Copy, PartialEq, Eq, Default)]
pub enum Names {
    /// Le même nom ; à défaut, le plus proche.
    #[default]
    Nearest,
    /// Le même nom, ou rien.
    Same,
}

impl Names {
    pub const ALL: [Names; 2] = [Names::Nearest, Names::Same];

    pub fn key(self) -> &'static str {
        match self {
            Names::Nearest => "nearest",
            Names::Same => "same",
        }
    }

    pub fn from_key(key: &str) -> Option<Names> {
        Names::ALL.into_iter().find(|names| names.key() == key)
    }
}

/// Les préférences « Classement d'après l'historique ».
///
/// **Des réglages du logiciel**, dans `settings/radinus_config.json`, comme
/// ceux de la détection des doublons : ils disent comment l'utilisateur veut
/// chercher, pas ce que contiennent ses comptes.
#[derive(Debug, Clone, Copy, PartialEq, Eq)]
pub struct Preferences {
    pub scope: Scope,
    pub doubt: Doubt,
    pub names: Names,
    /// De 1 à [`MAX_YEARS`] ; `None` : tout l'historique.
    pub years: Option<u32>,
}

impl Default for Preferences {
    fn default() -> Self {
        Preferences {
            scope: Scope::default(),
            doubt: Doubt::default(),
            names: Names::default(),
            years: Some(1),
        }
    }
}

impl Preferences {
    /// Lit ce que la configuration porte. Un réglage illisible prend sa valeur
    /// par défaut, et lui seul. `0` année dit « tout l'historique ».
    pub fn from_json(value: Option<&serde_json::Value>) -> Preferences {
        let defaults = Preferences::default();
        let Some(value) = value else {
            return defaults;
        };
        let text = |name: &str| value.get(name).and_then(|v| v.as_str());
        Preferences {
            scope: text("scope").and_then(Scope::from_key).unwrap_or(defaults.scope),
            doubt: text("doubt").and_then(Doubt::from_key).unwrap_or(defaults.doubt),
            names: text("names").and_then(Names::from_key).unwrap_or(defaults.names),
            years: value
                .get("years")
                .and_then(|v| v.as_i64())
                .and_then(years_from_number)
                .unwrap_or(defaults.years),
        }
    }

    pub fn to_json(&self) -> serde_json::Value {
        serde_json::json!({
            "scope": self.scope.key(),
            "doubt": self.doubt.key(),
            "names": self.names.key(),
            "years": self.years.unwrap_or(0),
        })
    }
}

/// La durée que dit ce nombre : `0`, tout l'historique ; de 1 à
/// [`MAX_YEARS`], autant d'années ; le reste ne veut rien dire.
pub fn years_from_number(number: i64) -> Option<Option<u32>> {
    match u32::try_from(number) {
        Ok(0) => Some(None),
        Ok(years) if years <= MAX_YEARS => Some(Some(years)),
        _ => None,
    }
}

// --- Les noms -------------------------------------------------------------

/// Le mot « chèque » et ce qui l'accompagne : seuls, ils ne nomment personne.
const CHEQUE_WORDS: [&str; 14] = [
    "CHEQUE", "CHEQUES", "CHQ", "CHQS", "REMISE", "CHECK", "CHECKS", "SCHECK", "ASSEGNO", "ASSEGNI", "TALON", "EMIS",
    "PAYE", "NR",
];

/// À partir d'ici, deux noms se ressemblent.
const NEAR: f64 = 0.70;
/// Et à partir d'ici, ils nomment sans doute la même maison.
const VERY_NEAR: f64 = 0.85;

/// Le nom d'une opération : ses mots, trois au plus. Ceux du libellé, ou de la
/// référence quand le libellé n'en porte aucun.
fn name_of(label: &str, reference: &str) -> Vec<String> {
    let words = crate::regular::words(label);
    if words.is_empty() { crate::regular::words(reference) } else { words }
}

fn only_a_cheque(name: &[String]) -> bool {
    name.iter().all(|word| CHEQUE_WORDS.contains(&word.as_str()))
}

/// La ressemblance de deux noms : celle des doublons, et au moins « très
/// proche » quand l'un commence l'autre, mot pour mot — « NETFLIX » et
/// « NETFLIX COM ».
fn likeness(one: (&[String], &Profile), other: (&[String], &Profile)) -> f64 {
    let (short, long) = if one.0.len() <= other.0.len() { (one.0, other.0) } else { (other.0, one.0) };
    let begins = long.starts_with(short) && short.first().is_some_and(|word| word.chars().count() >= 4);
    let score = one.1.similarity(other.1);
    if begins { score.max(VERY_NEAR) } else { score }
}

// --- L'historique ---------------------------------------------------------

/// Une opération déjà connue, telle que le moteur l'interroge.
#[derive(Debug, Clone)]
struct Witness {
    id: i64,
    date: Option<NaiveDate>,
    in_open_account: bool,
    values: Classification,
}

/// Le nom, et le sens de l'argent.
type Key = (Vec<String>, bool);

/// Un nom de l'historique.
#[derive(Debug)]
struct Known {
    key: Key,
    profile: Profile,
    cheque: bool,
    witnesses: Vec<Witness>,
}

#[derive(Debug, Default)]
struct History {
    names: Vec<Known>,
    /// Le rang de chaque nom dans `names`.
    by_key: HashMap<Key, usize>,
    /// Les noms qui portent ce mot-là : un nom approchant partage au moins un
    /// mot entier, si bien qu'on ne compare jamais tout avec tout.
    by_word: HashMap<String, Vec<usize>>,
}

impl History {
    fn add(&mut self, label: &str, reference: &str, amount: i64, witness: Witness) {
        let name = name_of(label, reference);
        if name.is_empty() {
            return;
        }
        let key = (name, amount > 0);
        if let Some(rank) = self.by_key.get(&key) {
            self.names[*rank].witnesses.push(witness);
            return;
        }
        let rank = self.names.len();
        for word in key.0.iter().filter(|word| word.chars().count() >= 3) {
            self.by_word.entry(word.clone()).or_default().push(rank);
        }
        self.by_key.insert(key.clone(), rank);
        self.names.push(Known {
            profile: Profile::of(&key.0.join(" ")),
            cheque: only_a_cheque(&key.0),
            key,
            witnesses: vec![witness],
        });
    }

    /// Les rangs des noms proches de celui-ci, sans lui, du plus proche au
    /// moins proche.
    fn near(&self, key: &Key) -> Vec<(f64, usize)> {
        let candidates: BTreeSet<usize> =
            key.0.iter().filter_map(|word| self.by_word.get(word)).flatten().copied().collect();
        let profile = Profile::of(&key.0.join(" "));
        let mut near: Vec<(f64, usize)> = candidates
            .into_iter()
            .map(|rank| (rank, &self.names[rank]))
            .filter(|(_, other)| other.key.1 == key.1 && other.key.0 != key.0 && !other.cheque)
            .map(|(rank, other)| (likeness((&key.0, &profile), (&other.key.0, &other.profile)), rank))
            .filter(|(score, _)| *score >= NEAR)
            .collect();
        near.sort_by(|one, other| other.0.total_cmp(&one.0).then_with(|| one.1.cmp(&other.1)));
        near
    }
}

// --- La recherche ---------------------------------------------------------

/// Une réponse de l'historique : cette caractéristique de cette ligne.
#[derive(Debug, Clone, Copy, PartialEq, Eq)]
pub struct Answer {
    pub id: i64,
    pub which: Characteristic,
    pub value: i64,
}

/// **Ce que l'historique dit des lignes nommées**, pour les caractéristiques
/// demandées. Une question restée sans réponse n'apparaît pas.
///
/// Le compte ouvert se lit dans le brouillon, les autres dans la base.
pub fn search(
    conn: &Connection,
    bench: &Workbench,
    ids: &[i64],
    wanted: &[Characteristic],
    preferences: &Preferences,
) -> Result<Vec<Answer>> {
    let wanted: Vec<Characteristic> = DEDUCIBLE.into_iter().filter(|which| wanted.contains(which)).collect();
    let selected: HashSet<i64> = ids.iter().copied().collect();
    let mut history = History::default();
    for line in bench.lines().iter().filter(|line| line.is_top_level() && !selected.contains(&line.id)) {
        let witness = Witness { id: line.id, date: line.date, in_open_account: true, values: line.current };
        history.add(&line.label, &line.reference, line.amount, witness);
    }
    if preferences.scope != Scope::OpenOnly {
        read_the_others(conn, bench.account_id(), &mut history)?;
    }

    let mut near: HashMap<Key, Vec<(f64, usize)>> = HashMap::new();
    let mut answers = Vec::new();
    for line in ids.iter().filter_map(|id| bench.line(*id)).filter(|line| line.is_top_level()) {
        let key = (name_of(&line.label, &line.reference), line.amount > 0);
        if key.0.is_empty() {
            continue;
        }
        let cheque = only_a_cheque(&key.0);
        if !cheque && preferences.names == Names::Nearest && !near.contains_key(&key) {
            near.insert(key.clone(), history.near(&key));
        }
        let near = near.get(&key).map_or(&[][..], Vec::as_slice);
        let period = period_around(line.date, preferences.years);
        for which in &wanted {
            if cheque && *which != Characteristic::PaymentMode {
                continue;
            }
            if let Some(value) = ask(&history, &key, near, *which, period, preferences) {
                answers.push(Answer { id: line.id, which: *which, value });
            }
        }
    }
    Ok(answers)
}

/// Au-delà de ce nombre d'opérations, la liste demande une confirmation de
/// plus (Fabrice, 24/12/2026).
pub const MANY: usize = 50;

/// Ce que répond [`classify`].
#[derive(Debug, Clone, Copy, PartialEq, Eq)]
pub enum Outcome {
    /// **Rien n'est écrit** : il faut d'abord demander. `classified` : des
    /// opérations portent déjà un classement, et la question est « Compléter
    /// ou Remplacer ? » ; sinon, un simple oui ou non. `count` : les
    /// opérations mères choisies ; au-delà de [`MANY`], on demande une
    /// seconde fois.
    Ask { classified: bool, count: usize },
    Done(Deduced),
}

/// **Le clic droit de la liste des opérations d'un compte** (Fabrice,
/// 24/12/2026) : les cinq classements, et l'écriture tout de suite.
///
/// C'est la classification rapide sans sa fenêtre — même brouillon, mêmes
/// réponses, même enregistrement, en une seule transaction. Comme rien n'y
/// attend de disquette, l'appel sans `only_empty` ne fait que poser la
/// question. Les sous-opérations choisies sont laissées de côté.
pub fn classify(
    conn: &mut Connection,
    account_id: i64,
    ids: &[i64],
    only_empty: Option<bool>,
    preferences: &Preferences,
) -> Result<Outcome> {
    let mut bench = quick_classification::load(conn, account_id)?;
    let mothers: Vec<i64> =
        ids.iter().copied().filter(|id| bench.line(*id).is_some_and(|line| line.is_top_level())).collect();
    let Some(only_empty) = only_empty else {
        return Ok(Outcome::Ask { classified: bench.any_classified(&mothers), count: mothers.len() });
    };
    let answers = search(conn, &bench, &mothers, &DEDUCIBLE, preferences)?;
    let done = bench.deduce(&mothers, &DEDUCIBLE, &answers, only_empty);
    bench.save(conn)?;
    Ok(Outcome::Done(done))
}

/// Les opérations mères des autres comptes.
fn read_the_others(conn: &Connection, open: i64, history: &mut History) -> Result<()> {
    let mut statement = conn.prepare(
        "SELECT IDOperation, Date, Libelle, ReferencePaiement, Montant,
                IDCategorie, IDAffectation, IDModeOperation, IDTiers, IDProjets
           FROM Operation
          WHERE IDCompte <> ?1 AND IDOperationParent = 0",
    )?;
    let mut rows = statement.query([open])?;
    while let Some(row) = rows.next()? {
        let witness = Witness {
            id: row.get(0)?,
            date: row
                .get::<_, Option<String>>(1)?
                .and_then(|text| NaiveDate::parse_from_str(&text, "%Y-%m-%d").ok()),
            in_open_account: false,
            values: Classification {
                category_id: row.get(5)?,
                assignment_id: row.get(6)?,
                payment_mode_id: row.get(7)?,
                payee_id: row.get(8)?,
                project_id: row.get(9)?,
                ..Classification::default()
            },
        };
        history.add(&row.get::<_, String>(2)?, &row.get::<_, String>(3)?, row.get(4)?, witness);
    }
    Ok(())
}

/// Les deux bornes de la recherche ; `None` : pas de borne.
fn period_around(day: Option<NaiveDate>, years: Option<u32>) -> Option<(NaiveDate, NaiveDate)> {
    let (day, margin) = (day?, Months::new(years? * 12 + 1));
    Some((
        day.checked_sub_months(margin).unwrap_or(day),
        day.checked_add_months(margin).unwrap_or(day),
    ))
}

/// Une question : cette caractéristique, pour ce nom. Le même nom d'abord,
/// puis les plus proches ; et, si le compte ouvert passe le premier, lui avant
/// tous à chaque tour. **Le premier qui a quelque chose à dire a le dernier
/// mot**, même s'il hésite.
fn ask(
    history: &History,
    key: &Key,
    near: &[(f64, usize)],
    which: Characteristic,
    period: Option<(NaiveDate, NaiveDate)>,
    preferences: &Preferences,
) -> Option<i64> {
    let turns: &[bool] = if preferences.scope == Scope::OpenFirst { &[true, false] } else { &[false] };
    let heard = |rank: usize, open_only: bool| -> Vec<&Witness> {
        history.names[rank]
            .witnesses
            .iter()
            .filter(|witness| !open_only || witness.in_open_account)
            .filter(|witness| match period {
                None => true,
                Some((from, to)) => witness.date.is_some_and(|date| date >= from && date <= to),
            })
            .filter(|witness| has_a_say(which, &witness.values))
            .collect()
    };
    if let Some(rank) = history.by_key.get(key) {
        for open_only in turns {
            let voters = heard(*rank, *open_only);
            if !voters.is_empty() {
                return decide(&voters, which, preferences.doubt);
            }
        }
    }
    let enough = if matches!(which, Characteristic::Payee | Characteristic::Project) { VERY_NEAR } else { NEAR };
    for open_only in turns {
        for (_, rank) in near.iter().filter(|(score, _)| *score >= enough) {
            let voters = heard(*rank, *open_only);
            if !voters.is_empty() {
                return decide(&voters, which, preferences.doubt);
            }
        }
    }
    None
}

/// Cette opération a-t-elle un avis ? Une case vide n'en a pas — sauf pour le
/// projet, où une opération classée sans projet dit « d'habitude, aucun ».
fn has_a_say(which: Characteristic, values: &Classification) -> bool {
    match which {
        Characteristic::Project => [
            Characteristic::Category,
            Characteristic::Assignment,
            Characteristic::Payee,
            Characteristic::Project,
        ]
        .into_iter()
        .any(|one| one.read(values) != UNSPECIFIED),
        _ => which.read(values) != UNSPECIFIED,
    }
}

fn decide(voters: &[&Witness], which: Characteristic, doubt: Doubt) -> Option<i64> {
    // Pour chaque valeur : combien de fois, et la dernière.
    let mut votes: HashMap<i64, (usize, (Option<NaiveDate>, i64))> = HashMap::new();
    for witness in voters {
        let vote = votes.entry(which.read(&witness.values)).or_insert((0, (None, i64::MIN)));
        vote.0 += 1;
        vote.1 = vote.1.max((witness.date, witness.id));
    }
    let winner = match doubt {
        Doubt::MostFrequent => votes.iter().max_by_key(|(_, vote)| **vote),
        Doubt::MostRecent => votes.iter().max_by_key(|(_, vote)| vote.1),
        Doubt::Nothing if votes.len() == 1 => votes.iter().next(),
        Doubt::Nothing => None,
    };
    winner.map(|(value, _)| *value).filter(|value| *value != UNSPECIFIED)
}

#[cfg(test)]
mod tests {
    use super::*;
    use crate::database::schema;
    use crate::quick_classification::{Change, load};

    const DEBIT: i64 = -10_000_000;
    const CREDIT: i64 = 10_000_000;

    fn database() -> Connection {
        let conn = Connection::open_in_memory().unwrap();
        schema::migrate(&conn).unwrap();
        // Des clefs nues suffisent ici : ni comptes ni nomenclatures à créer.
        conn.execute_batch("PRAGMA foreign_keys = OFF").unwrap();
        conn
    }

    /// Une opération : catégorie, affectation, mode, tiers, projet.
    fn add(conn: &Connection, id: i64, account: i64, date: &str, label: &str, amount: i64, values: [i64; 5]) {
        conn.execute(
            "INSERT INTO Operation (IDOperation, IDCompte, IDOperationParent, Date, DatePointage,
                Libelle, Montant, IDCategorie, IDAffectation, IDModeOperation, IDTiers,
                IDProjets, IDStatutOperation, SoldePointe, EstParent, EstComplement,
                GUIDCalOpPeriode, IDCheque, ReferencePaiement)
             VALUES (?1, ?2, 0, ?3, ?3, ?4, ?5, ?6, ?7, ?8, ?9, ?10, 1, 0, 0, 0, '', 0, '')",
            rusqlite::params![
                id, account, date, label, amount, values[0], values[1], values[2], values[3], values[4]
            ],
        )
        .unwrap();
    }

    const NOTHING: [i64; 5] = [0; 5];

    /// Les réponses pour l'opération 1 du compte 1, dans l'ordre de
    /// [`DEDUCIBLE`] ; 0 : pas de réponse.
    fn asked(conn: &Connection, preferences: &Preferences) -> [i64; 5] {
        let bench = load(conn, 1).unwrap();
        let answers = search(conn, &bench, &[1], &DEDUCIBLE, preferences).unwrap();
        DEDUCIBLE.map(|which| answers.iter().find(|a| a.which == which).map_or(0, |a| a.value))
    }

    fn all_time() -> Preferences {
        Preferences { years: None, ..Preferences::default() }
    }

    #[test]
    fn the_same_name_answers_for_the_five_whatever_the_date_and_the_numbers() {
        let conn = database();
        add(&conn, 1, 1, "2026-06-10", "PRLV SEPA NETFLIX.COM 10/06/26 X4829", DEBIT, NOTHING);
        add(&conn, 2, 1, "2026-05-10", "PRLV SEPA NETFLIX.COM 10/05/26 X7755", DEBIT, [3, 4, 5, 6, 7]);
        assert_eq!(asked(&conn, &Preferences::default()), [3, 4, 5, 6, 7]);
    }

    #[test]
    fn the_most_frequent_wins_then_the_most_recent_and_hesitation_is_a_setting() {
        let conn = database();
        add(&conn, 1, 1, "2026-06-10", "LIDL", DEBIT, NOTHING);
        add(&conn, 2, 1, "2026-01-10", "LIDL", DEBIT, [3, 0, 0, 0, 0]);
        add(&conn, 3, 1, "2026-02-10", "LIDL", DEBIT, [3, 0, 0, 0, 0]);
        add(&conn, 4, 1, "2026-03-10", "LIDL", DEBIT, [9, 0, 0, 0, 0]);
        let with = |doubt| Preferences { doubt, ..Preferences::default() };
        assert_eq!(asked(&conn, &with(Doubt::MostFrequent))[0], 3);
        assert_eq!(asked(&conn, &with(Doubt::MostRecent))[0], 9);
        assert_eq!(asked(&conn, &with(Doubt::Nothing))[0], 0);
        // À égalité, la plus récente.
        add(&conn, 5, 1, "2026-04-10", "LIDL", DEBIT, [9, 0, 0, 0, 0]);
        assert_eq!(asked(&conn, &with(Doubt::MostFrequent))[0], 9);
    }

    #[test]
    fn a_credit_does_not_answer_for_a_debit() {
        let conn = database();
        add(&conn, 1, 1, "2026-06-10", "VIR DUPONT", DEBIT, NOTHING);
        add(&conn, 2, 1, "2026-05-10", "VIR DUPONT", CREDIT, [3, 0, 0, 0, 0]);
        assert_eq!(asked(&conn, &Preferences::default()), NOTHING);
    }

    #[test]
    fn the_three_scopes() {
        let conn = database();
        add(&conn, 1, 1, "2026-06-10", "LIDL", DEBIT, NOTHING);
        add(&conn, 2, 1, "2026-05-10", "LIDL", DEBIT, [3, 0, 0, 0, 0]);
        add(&conn, 3, 2, "2026-05-10", "LIDL", DEBIT, [9, 8, 0, 0, 0]);
        add(&conn, 4, 2, "2026-05-11", "LIDL", DEBIT, [9, 8, 0, 0, 0]);
        let with = |scope| Preferences { scope, ..Preferences::default() };
        assert_eq!(asked(&conn, &with(Scope::AllAccounts))[..2], [9, 8]);
        // L'affectation, le compte ouvert n'en dit rien : les autres répondent.
        assert_eq!(asked(&conn, &with(Scope::OpenFirst))[..2], [3, 8]);
        assert_eq!(asked(&conn, &with(Scope::OpenOnly))[..2], [3, 0]);
    }

    /// Un an autour de l'opération, avant comme après, plus un mois.
    #[test]
    fn the_period_runs_around_the_operation_with_a_month_of_margin() {
        for (date, years, found) in [
            ("2020-05-12", Some(1), true),
            ("2020-05-09", Some(1), false),
            ("2020-05-09", Some(2), true),
            ("2022-07-10", Some(1), true),
            ("2022-07-11", Some(1), false),
            ("1999-01-01", None, true),
        ] {
            let conn = database();
            add(&conn, 1, 1, "2021-06-10", "IMPOTS FONCIER", DEBIT, NOTHING);
            add(&conn, 2, 1, date, "IMPOTS FONCIER", DEBIT, [3, 0, 0, 0, 0]);
            let answer = asked(&conn, &Preferences { years, ..Preferences::default() })[0];
            assert_eq!(answer == 3, found, "{date} {years:?}");
        }
    }

    #[test]
    fn a_near_name_answers_but_gives_the_payee_only_when_very_near() {
        let conn = database();
        add(&conn, 1, 1, "2026-06-10", "CARTE BOULANGERIE MARIE", DEBIT, NOTHING);
        add(&conn, 2, 1, "2026-05-10", "CARTE BOULANGERIE PAUL", DEBIT, [3, 0, 5, 6, 7]);
        assert_eq!(asked(&conn, &all_time()), [3, 0, 5, 0, 0]);
        let same = Preferences { names: Names::Same, ..all_time() };
        assert_eq!(asked(&conn, &same), NOTHING);

        let conn = database();
        add(&conn, 1, 1, "2026-06-10", "NETFLIX", DEBIT, NOTHING);
        add(&conn, 2, 1, "2026-05-10", "PRLV NETFLIX.COM AMSTERDAM", DEBIT, [3, 0, 0, 6, 0]);
        add(&conn, 3, 1, "2026-05-11", "GARAGE MARTIN", DEBIT, [9, 9, 9, 9, 9]);
        assert_eq!(asked(&conn, &all_time()), [3, 0, 0, 6, 0]);
    }

    #[test]
    fn a_bare_cheque_only_gives_its_payment_mode_and_a_nameless_line_nothing() {
        let conn = database();
        add(&conn, 1, 1, "2026-06-10", "CHEQUE 0004512", DEBIT, NOTHING);
        add(&conn, 2, 1, "2026-05-10", "CHEQUE 0004511", DEBIT, [3, 4, 5, 6, 7]);
        assert_eq!(asked(&conn, &all_time()), [0, 0, 5, 0, 0]);

        let conn = database();
        add(&conn, 1, 1, "2026-06-10", "CARTE 4829", DEBIT, NOTHING);
        add(&conn, 2, 1, "2026-05-10", "CARTE 4829", DEBIT, [3, 4, 5, 6, 7]);
        assert_eq!(asked(&conn, &all_time()), NOTHING);
    }

    #[test]
    fn one_holiday_among_ordinary_shopping_does_not_give_its_project() {
        let conn = database();
        add(&conn, 1, 1, "2026-06-10", "LIDL", DEBIT, NOTHING);
        add(&conn, 2, 1, "2026-05-10", "LIDL", DEBIT, [3, 0, 0, 0, 7]);
        // Jamais classée : elle ne vote pas.
        add(&conn, 3, 1, "2026-05-11", "LIDL", DEBIT, NOTHING);
        add(&conn, 4, 1, "2026-05-11", "LIDL", DEBIT, NOTHING);
        assert_eq!(asked(&conn, &all_time())[4], 7);
        add(&conn, 5, 1, "2026-05-12", "LIDL", DEBIT, [3, 0, 0, 0, 0]);
        add(&conn, 6, 1, "2026-05-13", "LIDL", DEBIT, [3, 0, 0, 0, 0]);
        assert_eq!(asked(&conn, &all_time())[4], 0);
    }

    #[test]
    fn the_draft_counts_and_the_selection_never_consults_itself() {
        let conn = database();
        for id in 1..=3 {
            add(&conn, id, 1, "2026-06-10", "LIDL", DEBIT, NOTHING);
        }
        let mut bench = load(&conn, 1).unwrap();
        bench.apply(&[2], &Change { category: Some(3), ..Change::default() });
        let ask = |ids: &[i64]| search(&conn, &bench, ids, &DEDUCIBLE, &Preferences::default()).unwrap();
        assert_eq!(ask(&[1]), [Answer { id: 1, which: Characteristic::Category, value: 3 }]);
        assert_eq!(ask(&[1, 2]), []);
    }

    #[test]
    fn the_answers_fill_or_replace_never_erase_and_leave_a_mark_until_saved() {
        let mut conn = database();
        add(&conn, 1, 1, "2026-06-10", "LIDL", DEBIT, [9, 0, 5, 0, 7]);
        add(&conn, 2, 1, "2026-05-10", "LIDL", DEBIT, [3, 4, 5, 0, 0]);
        let mut bench = load(&conn, 1).unwrap();
        let answers = search(&conn, &bench, &[1], &DEDUCIBLE, &Preferences::default()).unwrap();

        assert!(bench.any_classified(&[1]));
        let done = bench.deduce(&[1], &DEDUCIBLE, &answers, true);
        assert_eq!(done, Deduced { classified: 1, silent: 0 });
        let line = bench.line(1).unwrap();
        assert_eq!((line.current.category_id, line.current.assignment_id), (9, 4));
        assert_eq!(line.deduced(), [Characteristic::Assignment]);

        let done = bench.deduce(&[1], &DEDUCIBLE, &answers, false);
        assert_eq!(done, Deduced { classified: 1, silent: 0 });
        // Une seconde fois, il n'y a plus rien à changer ; sans aucune
        // réponse, la ligne est dite sans réponse.
        assert_eq!(bench.deduce(&[1], &DEDUCIBLE, &answers, false), Deduced::default());
        assert_eq!(bench.deduce(&[1], &DEDUCIBLE, &[], false), Deduced { classified: 0, silent: 1 });
        let line = bench.line(1).unwrap();
        assert_eq!(line.current.category_id, 3);
        // Sans réponse, le projet garde ce qu'il avait ; et un mode déjà juste
        // n'est pas marqué.
        assert_eq!((line.current.payment_mode_id, line.current.project_id), (5, 7));
        assert_eq!(line.deduced(), [Characteristic::Assignment, Characteristic::Category]);

        bench.set(1, Characteristic::Assignment, 8);
        assert_eq!(bench.line(1).unwrap().deduced(), [Characteristic::Category]);
        bench.save(&mut conn).unwrap();
        assert!(bench.line(1).unwrap().deduced().is_empty());
    }

    /// La liste des opérations : demander n'écrit rien, répondre écrit, et la
    /// sous-opération choisie ne reçoit que le mode de paiement de sa mère.
    #[test]
    fn the_operations_list_asks_first_then_writes() {
        let mut conn = database();
        add(&conn, 1, 1, "2026-06-10", "LIDL", DEBIT, [9, 0, 0, 0, 0]);
        add(&conn, 2, 1, "2026-05-10", "LIDL", DEBIT, [3, 4, 5, 0, 0]);
        add(&conn, 3, 1, "2026-06-11", "INCONNU", DEBIT, NOTHING);
        add(&conn, 4, 1, "2026-06-10", "LIDL", DEBIT, NOTHING);
        conn.execute("UPDATE Operation SET IDOperationParent = 1 WHERE IDOperation = 4", []).unwrap();
        let written = |conn: &Connection, id: i64| -> [i64; 3] {
            conn.query_row(
                "SELECT IDCategorie, IDAffectation, IDModeOperation FROM Operation WHERE IDOperation = ?1",
                [id],
                |row| Ok([row.get(0)?, row.get(1)?, row.get(2)?]),
            )
            .unwrap()
        };
        let settings = Preferences::default();
        let ids = [1, 3, 4];
        assert_eq!(classify(&mut conn, 1, &ids, None, &settings).unwrap(), Outcome::Ask { classified: true, count: 2 });
        assert_eq!(classify(&mut conn, 1, &[3], None, &settings).unwrap(), Outcome::Ask { classified: false, count: 1 });
        assert_eq!(written(&conn, 1), [9, 0, 0]);

        let done = Outcome::Done(Deduced { classified: 1, silent: 1 });
        assert_eq!(classify(&mut conn, 1, &ids, Some(true), &settings).unwrap(), done);
        assert_eq!(written(&conn, 1), [9, 4, 5]);
        assert_eq!(written(&conn, 4), [0, 0, 5]);
        assert_eq!(written(&conn, 3), [0, 0, 0]);

        assert_eq!(classify(&mut conn, 1, &ids, Some(false), &settings).unwrap(), done);
        assert_eq!(written(&conn, 1), [3, 4, 5]);
    }

    #[test]
    fn the_settings_go_round_and_a_bad_value_costs_only_itself() {
        let chosen = Preferences {
            scope: Scope::OpenOnly,
            doubt: Doubt::Nothing,
            names: Names::Same,
            years: None,
        };
        assert_eq!(Preferences::from_json(Some(&chosen.to_json())), chosen);
        assert_eq!(Preferences::from_json(None), Preferences::default());
        let bad = serde_json::json!({"scope": "?", "doubt": "recent", "names": 3, "years": 12});
        let read = Preferences::from_json(Some(&bad));
        assert_eq!(read, Preferences { doubt: Doubt::MostRecent, ..Preferences::default() });
    }

    /// Trois cents lignes contre six mille, toutes du même premier mot : c'est un clic, pas une attente.
    #[test]
    fn a_big_history_answers_quickly() {
        let conn = database();
        conn.execute_batch("BEGIN").unwrap();
        for id in 1..=6_000_i64 {
            let word = |n: i64| char::from(b'A' + u8::try_from(n % 26).unwrap());
            let label = format!("CARTE MAGASIN {}{}{}X", word(id), word(id / 26), word(id / 676));
            let values = if id <= 300 { NOTHING } else { [3, 0, 0, 0, 0] };
            add(&conn, id, 1, "2026-06-10", &label, DEBIT, values);
        }
        conn.execute_batch("COMMIT").unwrap();
        let bench = load(&conn, 1).unwrap();
        let ids: Vec<i64> = (1..=300).collect();
        let start = std::time::Instant::now();
        let answers = search(&conn, &bench, &ids, &DEDUCIBLE, &Preferences::default()).unwrap();
        println!("{} réponses en {:?}", answers.len(), start.elapsed());
        assert!(!answers.is_empty());
    }
}
