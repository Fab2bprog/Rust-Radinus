//! L'étude « Mes dépenses régulières » — F50 (Fabrice, 22/12/2026, P-85).
//!
//! [`crate::regular`] trouve ce qui part tout seul ; ce module tient ce que la
//! personne en dit. **Radinus ne sait pas ce qu'est un abonnement** : sur un
//! relevé, une chaîne de télévision et une assurance auto se ressemblent, et
//! la différence — « est-ce que je peux m'en passer ? » — n'est pas dans les
//! chiffres. Chaque dépense se range donc à la main dans une famille, puis
//! s'arrête ou se paie moins cher.
//!
//! **Rien n'entre dans la base.** Les choix vivent dans la fenêtre, et dans un
//! fichier quand on enregistre l'étude. Ils retrouvent leur dépense par son
//! nom, son rythme et son montant : les opérations, elles, sont relues à
//! chaque fois.

use crate::domain::NaiveDate;
use crate::i18n::{self, Language};
use crate::loan_charts::{self, axes, bounds_of, named, svg_open, text, ticks, Frame, HoverPoint, HoverRow};
use crate::money::{self, UNIT};
use crate::printing::{self, Failure};
use crate::regular::{self, Regular, Rhythm, DEFAULT_HISTORY, HISTORIES};
use crate::sheets::{Sheet, SheetCell};
use rusqlite::{Connection, Result};
use std::collections::HashMap;
use time_compute::Months;

/// Le montant le plus fort qu'un champ accepte.
const AMOUNT_LIMIT: i64 = 1_000_000 * UNIT;
/// Combien de paiements la fenêtre montre pour la dépense choisie.
const PAYMENTS_SHOWN: usize = 12;

/// Où la personne range une dépense.
#[derive(Debug, Clone, Copy, PartialEq, Eq, Default, serde::Serialize, serde::Deserialize)]
#[serde(rename_all = "kebab-case")]
pub enum Family {
    /// Pas encore rangée.
    #[default]
    None,
    /// « Je peux m'en passer ».
    Stop,
    /// « Je peux payer moins cher ».
    Cheaper,
    /// « Je n'y peux rien à court terme ».
    Fixed,
}

impl Family {
    pub const ALL: [Family; 4] = [Family::Stop, Family::Cheaper, Family::Fixed, Family::None];

    fn label(self) -> &'static str {
        match self {
            Family::None => "regular-family-none",
            Family::Stop => "regular-family-stop",
            Family::Cheaper => "regular-family-cheaper",
            Family::Fixed => "regular-family-fixed",
        }
    }
}

/// Ce que la personne dit d'une dépense. `stop` ne vaut que dans la famille
/// « je peux m'en passer », `hoped` dans « je peux payer moins cher » : changer
/// d'avis n'efface pas ce qui était tapé.
#[derive(Debug, Clone, Default, PartialEq, Eq, serde::Serialize, serde::Deserialize)]
#[serde(default)]
pub struct Opinion {
    pub family: Family,
    pub stop: bool,
    /// Le prix espéré, tel qu'il est tapé.
    pub hoped: String,
    /// Celle dont on regarde les paiements et la courbe.
    #[serde(skip_serializing_if = "std::ops::Not::not")]
    pub selected: bool,
}

/// L'avis sur une dépense trouvée, et de quoi la retrouver.
#[derive(Debug, Clone, PartialEq, Eq, serde::Serialize, serde::Deserialize)]
pub struct Choice {
    pub key: String,
    /// Le libellé du compte, jamais son numéro.
    pub account: String,
    pub rhythm: Rhythm,
    pub amount: i64,
    #[serde(default)]
    pub hidden: bool,
    #[serde(default)]
    pub opinion: Opinion,
}

/// Une dépense ajoutée à la main.
#[derive(Debug, Clone, PartialEq, Eq, serde::Serialize, serde::Deserialize)]
pub struct Manual {
    pub name: String,
    pub amount: String,
    pub rhythm: Rhythm,
    /// Dans la corbeille, comme une dépense trouvée.
    #[serde(default)]
    pub hidden: bool,
    #[serde(default)]
    pub opinion: Opinion,
}

/// **Toute l'étude**, telle que la fenêtre l'envoie.
#[derive(Debug, Clone, Default, PartialEq, Eq, serde::Serialize, serde::Deserialize)]
#[serde(default)]
pub struct Study {
    pub accounts: Vec<i64>,
    pub months: u32,
    pub choices: Vec<Choice>,
    pub manuals: Vec<Manual>,
}

/// Le champ illisible : la ligne qui le porte.
#[derive(Debug, Clone, Copy, PartialEq, Eq, serde::Serialize)]
pub struct Unreadable {
    pub origin: Origin,
    pub rank: usize,
    /// `amount` ou `hoped`.
    pub field: &'static str,
}

impl Unreadable {
    pub const KEY: &'static str = "regular-invalid-amount";
}

/// D'où vient une ligne : trouvée dans les comptes, ou ajoutée.
#[derive(Debug, Clone, Copy, PartialEq, Eq, serde::Serialize)]
#[serde(rename_all = "kebab-case")]
pub enum Origin {
    Found,
    Manual,
}

/// Une dépense de l'étude, avec ce qu'elle coûte et ce qu'elle ferait gagner.
#[derive(Debug, Clone)]
struct Entry {
    origin: Origin,
    /// Son rang parmi les choix, ou parmi les ajouts.
    rank: usize,
    name: String,
    account: String,
    rhythm: Rhythm,
    amount: i64,
    yearly: i64,
    /// Par an. Négatif quand le « prix espéré » est plus haut.
    saving: i64,
    opinion: Opinion,
    found: Option<Regular>,
}

impl Entry {
    fn stopped(&self) -> bool {
        self.found.as_ref().is_some_and(|found| found.stopped)
    }
}

/// L'étude lue et chiffrée.
struct Reading {
    entries: Vec<Entry>,
    /// Les choix, dans l'ordre des dépenses trouvées, puis ceux qui n'ont pas
    /// retrouvé la leur : un compte décoché ne fait pas perdre ce qu'on en a
    /// dit.
    choices: Vec<Choice>,
    /// La corbeille : ce que la personne a retiré, prêt à revenir.
    removed: Vec<Entry>,
    short: bool,
    accounts: Vec<String>,
}

/// Un montant tapé. `Ok(None)` : vide. Zéro et moins sont refusés.
fn amount(text: &str) -> std::result::Result<Option<i64>, ()> {
    if text.trim().is_empty() {
        return Ok(None);
    }
    match money::parse(text) {
        Ok(value) if (1..=AMOUNT_LIMIT).contains(&value) => Ok(Some(value)),
        _ => Err(()),
    }
}

/// Ce que l'avis fait gagner par an sur une dépense.
fn saving(opinion: &Opinion, yearly: i64, rhythm: Rhythm) -> std::result::Result<i64, ()> {
    let hoped = amount(&opinion.hoped);
    Ok(match opinion.family {
        Family::Stop if opinion.stop => yearly,
        Family::Cheaper => hoped?.map_or(0, |price| yearly - price * rhythm.a_year()),
        _ => 0,
    })
}

/// **Rend à chaque dépense trouvée l'avis qu'on en avait donné** : le même nom
/// d'abord, puis de préférence le même compte, le même rythme, et le montant
/// le plus proche — deux abonnements chez le même marchand n'ont que lui pour
/// se distinguer, et un prix a pu changer depuis l'étude.
fn match_choices(items: &[Regular], labels: &HashMap<i64, String>, mut given: Vec<Choice>) -> Vec<Choice> {
    let mut matched: Vec<Choice> = items
        .iter()
        .map(|item| {
            let account = labels.get(&item.account).cloned().unwrap_or_default();
            let best = given
                .iter()
                .enumerate()
                .filter(|(_, choice)| choice.key == item.key)
                .min_by_key(|(_, choice)| {
                    (choice.account != account, choice.rhythm != item.rhythm, (choice.amount - item.amount).abs())
                })
                .map(|(rank, _)| rank);
            let before = best.map(|rank| given.remove(rank));
            Choice {
                key: item.key.clone(),
                account,
                rhythm: item.rhythm,
                amount: item.amount,
                hidden: before.as_ref().is_some_and(|choice| choice.hidden),
                opinion: before.map(|choice| choice.opinion).unwrap_or_default(),
            }
        })
        .collect();
    matched.extend(given);
    matched
}

type Read = std::result::Result<Reading, Unreadable>;

fn read(conn: &Connection, study: &Study, today: NaiveDate) -> Result<Read> {
    let months = if HISTORIES.contains(&study.months) { study.months } else { DEFAULT_HISTORY };
    let found = regular::search(conn, &study.accounts, months, today)?;
    let mut labels = HashMap::new();
    let mut accounts = Vec::new();
    for row in crate::accounts::list(conn)? {
        if study.accounts.contains(&row.id) {
            accounts.push(row.label.clone());
        }
        labels.insert(row.id, row.label);
    }
    let choices = match_choices(&found.items, &labels, study.choices.clone());
    let mut entries = Vec::new();
    let mut removed = Vec::new();
    for (rank, (item, choice)) in found.items.into_iter().zip(&choices).enumerate() {
        // Une ligne retirée ne compte pas, et ne se vérifie pas non plus.
        let gain = if item.stopped || choice.hidden { Ok(0) } else { saving(&choice.opinion, item.yearly, item.rhythm) };
        let Ok(saving) = gain else {
            return Ok(Err(Unreadable { origin: Origin::Found, rank, field: "hoped" }));
        };
        let list = if choice.hidden { &mut removed } else { &mut entries };
        list.push(Entry {
            origin: Origin::Found,
            rank,
            name: item.name.clone(),
            account: choice.account.clone(),
            rhythm: item.rhythm,
            amount: item.amount,
            yearly: item.yearly,
            saving,
            opinion: choice.opinion.clone(),
            found: Some(item),
        });
    }
    for (rank, manual) in study.manuals.iter().enumerate() {
        let refused = |field| Unreadable { origin: Origin::Manual, rank, field };
        // Pas encore chiffrée, elle attend et ne compte pas.
        let price = match amount(&manual.amount) {
            Ok(price) => price.unwrap_or(0),
            Err(()) if manual.hidden => 0,
            Err(()) => return Ok(Err(refused("amount"))),
        };
        let yearly = price * manual.rhythm.a_year();
        let gain = if price == 0 || manual.hidden { Ok(0) } else { saving(&manual.opinion, yearly, manual.rhythm) };
        let Ok(saving) = gain else {
            return Ok(Err(refused("hoped")));
        };
        let list = if manual.hidden { &mut removed } else { &mut entries };
        list.push(Entry {
            origin: Origin::Manual,
            rank,
            name: manual.name.trim().to_string(),
            account: String::new(),
            rhythm: manual.rhythm,
            amount: price,
            yearly,
            saving,
            opinion: manual.opinion.clone(),
            found: None,
        });
    }
    Ok(Ok(Reading { entries, choices, removed, short: found.short, accounts }))
}

impl Reading {
    /// Ce qui compte dans les totaux : tout, sauf ce qui s'est arrêté.
    fn running(&self) -> impl Iterator<Item = &Entry> {
        self.entries.iter().filter(|entry| !entry.stopped())
    }
    fn yearly(&self) -> i64 {
        self.running().map(|entry| entry.yearly).sum()
    }
    fn saving(&self) -> i64 {
        self.running().map(|entry| entry.saving).sum()
    }
    fn selected(&self) -> Option<&Entry> {
        self.entries.iter().find(|entry| entry.opinion.selected)
    }
}

/// Un mois, le douzième d'une année, au centime.
fn month_of(yearly: i64) -> i64 {
    let cents = yearly / (UNIT / 100);
    let half = if cents >= 0 { 6 } else { -6 };
    (cents + half) / 12 * (UNIT / 100)
}

// --- Ce que la fenêtre montre ---------------------------------------------------

/// Une ligne du tableau.
#[derive(Debug, Clone, PartialEq, Eq, serde::Serialize)]
pub struct Row {
    pub origin: Origin,
    pub rank: usize,
    pub name: String,
    /// Le compte, le rythme, la prochaine échéance.
    pub detail: String,
    pub amount: String,
    pub yearly: String,
    /// Vide tant qu'il n'y a rien à gagner.
    pub saving: String,
    pub stopped: bool,
    pub opinion: Opinion,
}

/// Une ligne de la corbeille.
#[derive(Debug, Clone, PartialEq, Eq, serde::Serialize)]
pub struct Removed {
    pub origin: Origin,
    pub rank: usize,
    pub name: String,
    pub amount: String,
    pub detail: String,
}

/// Une tuile : une famille et ce qu'elle coûte.
#[derive(Debug, Clone, PartialEq, Eq, serde::Serialize)]
pub struct Tile {
    pub label: String,
    pub yearly: String,
    pub monthly: String,
}

#[derive(Debug, Clone, PartialEq, Eq, serde::Serialize)]
pub struct Paid {
    pub day: String,
    pub amount: String,
    pub label: String,
}

/// **Tout ce que la fenêtre affiche, déjà écrit** dans la langue.
#[derive(Debug, Clone, PartialEq, Eq, serde::Serialize)]
pub struct Written {
    /// Les choix, remis dans l'ordre des lignes : la fenêtre les garde et les
    /// renvoie.
    pub choices: Vec<Choice>,
    pub rows: Vec<Row>,
    pub tiles: Vec<Tile>,
    pub total: String,
    pub total_saving: String,
    pub headline: String,
    /// La corbeille : « Lignes retirées : 3 », et ces lignes.
    pub removed_label: String,
    pub removed: Vec<Removed>,
    /// L'historique trop court, ou rien à montrer.
    pub warning: Option<String>,
    pub chart: String,
    /// La dépense choisie : son titre et ses derniers paiements.
    pub payments_title: Option<String>,
    pub payments: Vec<Paid>,
}

fn written_day(day: NaiveDate, language: Language) -> String {
    i18n::date_text(language, day)
}

fn rhythm_key(rhythm: Rhythm) -> String {
    format!("regular-rhythm-{}", rhythm.key())
}

/// « Compte courant · chaque mois · prochaine vers le 12/01/2027 ».
fn detail(entry: &Entry, language: Language) -> String {
    let label = |key: &str| i18n::text(language, key);
    let dated = |key: &str, day: NaiveDate| {
        i18n::message_of(language, key, &[("date", &written_day(day, language))], &[])
    };
    let Some(found) = &entry.found else {
        return label("regular-manual");
    };
    let mut parts = vec![entry.account.clone(), label(&rhythm_key(entry.rhythm))];
    let last = found.payments.last().map(|payment| payment.day);
    parts.push(match last {
        Some(last) if found.stopped => dated("regular-stopped", last),
        _ => dated("regular-next", found.next),
    });
    if found.periodic {
        parts.push(label("regular-periodic"));
    }
    parts.retain(|part| !part.is_empty());
    parts.join(" · ")
}

/// « 84,20 € en moyenne ».
fn write_amount(entry: &Entry, language: Language) -> String {
    let amount = money::format(entry.amount, language);
    if entry.found.as_ref().is_some_and(|found| found.variable) {
        format!("{amount} {}", i18n::text(language, "regular-variable"))
    } else {
        amount
    }
}

/// **Lit, calcule, écrit.**
pub fn compute(
    conn: &Connection,
    study: &Study,
    today: NaiveDate,
    language: Language,
) -> Result<std::result::Result<Written, Unreadable>> {
    Ok(read(conn, study, today)?.map(|reading| write(reading, study, today, language)))
}

fn write(reading: Reading, study: &Study, today: NaiveDate, language: Language) -> Written {
    let label = |key: &str| i18n::text(language, key);
    let write = |amount: i64| money::format(amount, language);
    let gain = |amount: i64| if amount == 0 { String::new() } else { write(amount) };
    let rows = reading
        .entries
        .iter()
        .map(|entry| Row {
            origin: entry.origin,
            rank: entry.rank,
            name: entry.name.clone(),
            detail: detail(entry, language),
            amount: write_amount(entry, language),
            yearly: if entry.stopped() { String::new() } else { write(entry.yearly) },
            saving: gain(entry.saving),
            stopped: entry.stopped(),
            opinion: entry.opinion.clone(),
        })
        .collect();
    let warning = if study.accounts.is_empty() {
        Some("regular-no-account")
    } else if reading.entries.is_empty() && reading.removed.is_empty() {
        Some("regular-none")
    } else {
        reading.short.then_some("regular-short")
    };
    let selected = reading.selected();
    let payments = selected.and_then(|entry| entry.found.as_ref()).map_or_else(Vec::new, |found| {
        found
            .payments
            .iter()
            .rev()
            .take(PAYMENTS_SHOWN)
            .map(|payment| Paid {
                day: written_day(payment.day, language),
                amount: write(payment.amount),
                label: payment.label.clone(),
            })
            .collect()
    });
    let payments_title = selected
        .map(|entry| i18n::message_of(language, "regular-payments-title", &[("name", &entry.name)], &[]));
    Written {
        rows,
        tiles: tiles(&reading, language),
        total: write(reading.yearly()),
        total_saving: gain(reading.saving()),
        headline: headline(&reading, language),
        removed_label: i18n::message_of(
            language,
            "regular-hidden",
            &[("count", &reading.removed.len().to_string())],
            &[],
        ),
        removed: reading
            .removed
            .iter()
            .map(|entry| Removed {
                origin: entry.origin,
                rank: entry.rank,
                name: if entry.name.is_empty() { label("regular-manual") } else { entry.name.clone() },
                amount: write_amount(entry, language),
                detail: detail(entry, language),
            })
            .collect(),
        warning: warning.map(label),
        chart: chart(&reading, today, language),
        payments_title,
        payments,
        choices: reading.choices,
    }
}

/// Le total, puis chaque famille. « À classer » s'en va quand tout est rangé.
fn tiles(reading: &Reading, language: Language) -> Vec<Tile> {
    let tile = |key: &str, yearly: i64| Tile {
        label: i18n::text(language, key),
        yearly: money::format(yearly, language),
        monthly: per_month(yearly, language),
    };
    let of = |family: Family| -> i64 {
        reading.running().filter(|entry| entry.opinion.family == family).map(|entry| entry.yearly).sum()
    };
    std::iter::once(tile("regular-total", reading.yearly()))
        .chain(
            Family::ALL
                .into_iter()
                .filter(|family| *family != Family::None || of(Family::None) > 0)
                .map(|family| tile(family.label(), of(family))),
        )
        .collect()
}

fn per_month(yearly: i64, language: Language) -> String {
    let amount = money::format(month_of(yearly), language);
    i18n::message_of(language, "regular-monthly", &[("amount", &amount)], &[])
}

fn headline(reading: &Reading, language: Language) -> String {
    let saving = reading.saving();
    let key = match saving {
        0 => return i18n::text(language, "regular-headline-none"),
        less if less < 0 => "regular-headline-more",
        _ => "regular-headline",
    };
    let write = |amount: i64| money::format(amount.abs(), language);
    let texts = [("month", &*write(month_of(saving))), ("year", &*write(saving))];
    i18n::message_of(language, key, &texts, &[])
}

/// La part d'une année à ce jour, au centime ; l'année entière au dernier.
fn to_the_cent(whole: i64, days: i64, length: i64) -> i64 {
    if days >= length {
        return whole;
    }
    let cent = i128::from(money::UNIT / 100);
    let share = i128::from(whole) * i128::from(days) / i128::from(length);
    i64::try_from(share / cent * cent).unwrap_or(whole)
}

/// **Le graphique** : à gauche ce qui a été payé depuis un an, paiement après
/// paiement ; à droite l'année qui vient, sans et avec les choix. Les deux
/// droites partent d'aujourd'hui, et la zone entre elles est l'économie.
///
/// À droite, le coût d'une année est étalé jour par jour : une assurance de
/// 480 € ne ferait qu'une marche, à une date que Radinus ne connaît pas.
fn chart(reading: &Reading, today: NaiveDate, language: Language) -> String {
    let entries: Vec<&Entry> = match reading.selected() {
        Some(entry) => vec![entry],
        None => reading.running().collect(),
    };
    if entries.is_empty() {
        return String::new();
    }
    let month = |count: i32| {
        let shift = Months::new(count.unsigned_abs());
        let day = if count < 0 { today.checked_sub_months(shift) } else { today.checked_add_months(shift) };
        day.unwrap_or(today)
    };
    let (start, end) = (month(-12), month(12));
    let mut payments: Vec<(NaiveDate, i64)> = entries
        .iter()
        .filter_map(|entry| entry.found.as_ref())
        .flat_map(|found| found.payments.iter().map(|payment| (payment.day, payment.amount)))
        .filter(|(day, _)| *day > start && *day <= today)
        .collect();
    payments.sort_unstable();
    let running = || entries.iter().filter(|entry| !entry.stopped());
    let yearly: i64 = running().map(|entry| entry.yearly).sum();
    let saving: i64 = running().map(|entry| entry.saving).sum();
    let paid: i64 = payments.iter().map(|(_, amount)| amount).sum();
    let (plain, chosen) = (paid + yearly, paid + yearly - saving);

    let (width, height) = (760.0, 290.0);
    let mut out = svg_open(width, height, "loan-chart--line");
    let (low, high) = bounds_of([plain, chosen].into_iter());
    let graduations = ticks(low, high + (high - low) / 12);
    let frame = Frame {
        left: 96.0,
        right: width - 24.0,
        top: 40.0,
        bottom: height - 34.0,
        low: graduations.first().copied().unwrap_or(low),
        high: graduations.last().copied().unwrap_or(high),
    };
    axes(&mut out, &frame, &graduations, language);
    let length = (end - start).num_days().max(1) as f64;
    let x = |day: NaiveDate| frame.left + (day - start).num_days() as f64 / length * (frame.right - frame.left);
    let (now, right, base) = (x(today), frame.right, frame.y(paid));

    if saving != 0 {
        out.push_str(&format!(
            "<path d=\"M {now:.1} {base:.1} L {right} {:.1} L {right} {:.1} Z\" fill=\"{}\" fill-opacity=\"0.2\"/>",
            frame.y(plain),
            frame.y(chosen),
            if saving > 0 { loan_charts::GREEN } else { loan_charts::ORANGE }
        ));
    }
    out.push_str(&format!(
        "<line x1=\"{now:.1}\" y1=\"{}\" x2=\"{now:.1}\" y2=\"{}\" stroke=\"{}\" stroke-width=\"1\" stroke-dasharray=\"3 3\"/>",
        frame.top,
        frame.bottom,
        loan_charts::MUTED
    ));
    let word = i18n::text(language, "goal-chart-today");
    out.push_str(&text(now - 4.0, frame.top + 10.0, 11.0, loan_charts::MUTED, "end", "normal", &word));

    // Le passé, en marches.
    let mut path = format!("M {:.1} {:.1}", frame.left, frame.y(0));
    let mut sum = 0;
    for (day, amount) in &payments {
        sum += amount;
        path.push_str(&format!(" H {:.1} V {:.1}", x(*day), frame.y(sum)));
    }
    path.push_str(&format!(" H {now:.1}"));
    let mut line = |path: &str, colour: &str, dash: &str| {
        out.push_str(&format!(
            "<path d=\"{path}\" fill=\"none\" stroke=\"{colour}\" stroke-width=\"2.4\" stroke-linejoin=\"round\"{dash}/>"
        ));
    };
    let ahead = |value: i64| format!("M {now:.1} {base:.1} L {right} {:.1}", frame.y(value));
    let dashed = " stroke-dasharray=\"7 5\"";
    line(&path, loan_charts::NAVY, "");
    line(&ahead(plain), loan_charts::NAVY, dashed);
    if saving != 0 {
        line(&ahead(chosen), loan_charts::GOLD, dashed);
    }

    let mut legend = vec![
        (loan_charts::NAVY, "", "regular-legend-past"),
        (loan_charts::NAVY, " stroke-dasharray=\"5 3\"", "tobacco-legend-today"),
    ];
    if saving != 0 {
        legend.push((loan_charts::GOLD, " stroke-dasharray=\"5 3\"", "regular-legend-goal"));
    }
    for (rank, (colour, dash, key)) in legend.into_iter().enumerate() {
        let left = frame.left + rank as f64 * 210.0;
        out.push_str(&format!(
            "<line x1=\"{left:.1}\" y1=\"14\" x2=\"{:.1}\" y2=\"14\" stroke=\"{colour}\" stroke-width=\"3\"{dash}/>",
            left + 20.0
        ));
        let word = i18n::text(language, key);
        out.push_str(&text(left + 26.0, 18.0, 12.0, loan_charts::INK, "start", "bold", &word));
    }
    for count in (-12..=12).step_by(4) {
        let anchor = match count {
            -12 => "start",
            12 => "end",
            _ => "middle",
        };
        let word = crate::savings_goal::short_month(month(count));
        out.push_str(&text(x(month(count)), height - 12.0, 12.0, loan_charts::MUTED, anchor, "normal", &word));
    }

    // L'info-bulle : un jour sur deux, plus chaque jour de paiement — et la
    // veille, pour que la marche se lise des deux côtés.
    let mut days: Vec<NaiveDate> = start
        .iter_days()
        .step_by(2)
        .take_while(|day| *day < end)
        .chain(payments.iter().flat_map(|(day, _)| [day.pred_opt().unwrap_or(*day), *day]))
        .chain([today, end])
        .filter(|day| *day >= start)
        .collect();
    days.sort_unstable();
    days.dedup();
    let coming = (end - today).num_days().max(1);
    let hovered: Vec<HoverPoint> = days
        .into_iter()
        .map(|day| {
            let on = |value: i64, colour, key: &str| {
                HoverRow::on(frame.y(value), colour, named(language, key, value))
            };
            let rows = if day <= today {
                let sum = payments.iter().take_while(|(paid_on, _)| *paid_on <= day).map(|(_, amount)| amount).sum();
                vec![on(sum, loan_charts::NAVY, "regular-legend-past")]
            } else {
                // Au centime, l'écart compris : ce qui s'affiche s'additionne.
                let part = |whole: i64| paid + to_the_cent(whole, (day - today).num_days(), coming);
                let (kept, cut) = (part(yearly), part(yearly - saving));
                let mut rows = vec![on(kept, loan_charts::NAVY, "tobacco-legend-today")];
                if saving != 0 {
                    rows.push(on(cut, loan_charts::GOLD, "regular-legend-goal"));
                    let (key, colour) = if saving > 0 {
                        ("tobacco-saving", loan_charts::GREEN)
                    } else {
                        ("tobacco-extra-cost", loan_charts::ORANGE)
                    };
                    rows.push(HoverRow::said(colour, named(language, key, (kept - cut).abs())));
                }
                rows
            };
            HoverPoint { x: x(day), title: written_day(day, language), rows }
        })
        .collect();
    out.push_str(&loan_charts::hover(&frame, &hovered));
    out.push_str("</svg>");
    out
}

// --- L'étude en fichier ---------------------------------------------------------
//
// « Un fichier que l'utilisateur enregistre lui-même, comme ça il enregistre
// une étude » (Fabrice, 22/12/2026). Il garde ce que la personne a décidé,
// pas les opérations ni les totaux : rouvert, tout se relit dans les comptes.

/// Ce qui dit, en tête du fichier, qu'il s'agit d'une étude de cet outil.
pub const FILE_MARK: &str = "radinus-etude-depenses";
/// La version du format : un fichier plus récent est refusé plutôt que lu à
/// moitié.
pub const FILE_VERSION: u32 = 1;

#[derive(Debug, serde::Serialize, serde::Deserialize)]
struct File {
    format: String,
    version: u32,
    date: String,
    /// Les comptes par leur libellé seul — jamais leur numéro.
    accounts: Vec<String>,
    months: u32,
    choices: Vec<Choice>,
    manuals: Vec<Manual>,
}

/// Pourquoi un fichier ne s'ouvre pas.
#[derive(Debug, Clone, Copy, PartialEq, Eq)]
pub enum FileRefusal {
    NotAStudy,
    TooRecent,
}

impl FileRefusal {
    pub fn key(self) -> &'static str {
        match self {
            FileRefusal::NotAStudy => "regular-file-not-study",
            FileRefusal::TooRecent => "tobacco-file-too-recent",
        }
    }
}

/// Réécrit chaque montant tapé, et oublie la ligne qu'on regardait.
fn rewrite(choices: &mut [Choice], manuals: &mut [Manual], with: impl Fn(&str) -> String) {
    for manual in manuals.iter_mut() {
        manual.amount = with(&manual.amount);
    }
    let opinions = choices
        .iter_mut()
        .map(|choice| &mut choice.opinion)
        .chain(manuals.iter_mut().map(|manual| &mut manual.opinion));
    for opinion in opinions {
        opinion.hoped = with(&opinion.hoped);
        opinion.selected = false;
    }
}

/// **L'étude en JSON.** Une dépense dont on n'a rien dit n'y est pas : elle se
/// retrouvera d'elle-même.
pub fn to_file(study: &Study, accounts: &[String], today: NaiveDate) -> String {
    let (mut choices, mut manuals) = (study.choices.clone(), study.manuals.clone());
    // Les nombres à la façon neutre, pour se rouvrir dans une autre langue.
    rewrite(&mut choices, &mut manuals, |text| {
        text.chars().filter(|c| !c.is_whitespace()).map(|c| if c == ',' { '.' } else { c }).collect()
    });
    choices.retain(|choice| choice.hidden || choice.opinion != Opinion::default());
    let file = File {
        format: FILE_MARK.to_string(),
        version: FILE_VERSION,
        date: today.format("%Y-%m-%d").to_string(),
        accounts: accounts.to_vec(),
        months: study.months,
        choices,
        manuals,
    };
    serde_json::to_string_pretty(&file).unwrap_or_default()
}

/// **Rouvre une étude**, et les libellés des comptes à recocher.
pub fn from_file(text: &str, language: Language) -> std::result::Result<(Study, Vec<String>), FileRefusal> {
    #[derive(serde::Deserialize)]
    struct Head {
        format: String,
        version: u32,
    }
    let head: Head = serde_json::from_str(text).map_err(|_| FileRefusal::NotAStudy)?;
    if head.format != FILE_MARK {
        return Err(FileRefusal::NotAStudy);
    }
    if head.version > FILE_VERSION {
        return Err(FileRefusal::TooRecent);
    }
    let mut file: File = serde_json::from_str(text).map_err(|_| FileRefusal::NotAStudy)?;
    let decimal = money::separators(language).1.to_string();
    rewrite(&mut file.choices, &mut file.manuals, |text| text.replace('.', &decimal));
    let months = if HISTORIES.contains(&file.months) { file.months } else { DEFAULT_HISTORY };
    let study = Study { accounts: Vec::new(), months, choices: file.choices, manuals: file.manuals };
    Ok((study, file.accounts))
}

// --- Le rapport et le classeur ----------------------------------------------------

/// Ce que la personne a décidé : « J'arrête », ou « Prix espéré : 400,00 € ».
fn decision(entry: &Entry, language: Language) -> String {
    let label = |key: &str| i18n::text(language, key);
    let opinion = &entry.opinion;
    match (opinion.family, amount(&opinion.hoped)) {
        (Family::Stop, _) if opinion.stop => label("regular-stop"),
        (Family::Cheaper, Ok(Some(price))) => {
            format!("{} : {}", label("regular-hoped"), money::format(price, language))
        }
        _ => String::new(),
    }
}

fn settings(reading: &Reading, study: &Study, language: Language) -> Vec<Vec<String>> {
    let months = i18n::message_of(language, "regular-months", &[("months", &study.months.to_string())], &[]);
    vec![
        vec![i18n::text(language, "cut-report-accounts"), reading.accounts.join(", ")],
        vec![i18n::text(language, "regular-history"), months],
    ]
}

const COLUMNS: [&str; 6] = [
    "regular-column-name",
    "regular-column-amount",
    "appliance-period-year",
    "regular-column-family",
    "regular-column-choice",
    "tobacco-saving",
];

/// Les octets du PDF, ou ce qui l'a empêché.
type Composed = std::result::Result<Vec<u8>, Failure>;

/// **Le rapport PDF.** `None` : rien à y mettre.
pub fn pdf(
    conn: &Connection,
    study: &Study,
    today: NaiveDate,
    language: Language,
) -> Result<std::result::Result<Option<Composed>, Unreadable>> {
    let mut reading = match read(conn, study, today)? {
        Ok(reading) => reading,
        Err(refused) => return Ok(Err(refused)),
    };
    if reading.entries.is_empty() {
        return Ok(Ok(None));
    }
    // Le rapport porte sur toute l'étude, même si l'on regardait une ligne.
    for entry in &mut reading.entries {
        entry.opinion.selected = false;
    }
    let label = |key: &str| i18n::text(language, key);
    let write = |amount: i64| money::format(amount, language);
    let mut out = String::new();
    let made_on = [("date", &*written_day(today, language))];
    for (name, value) in [
        ("titre", label("window-regular-title")),
        ("sous-titre", i18n::message_of(language, "loan-report-made-on", &made_on, &[])),
        ("avertissement", label("tobacco-report-note")),
        ("titre-reglages", label("cut-report-settings")),
        ("titre-resultat", label("cut-report-result")),
        ("titre-courbe", label("regular-chart-title")),
        ("titre-lignes", label("regular-table-title")),
        ("phrase", headline(&reading, language)),
        ("courbe-svg", chart(&reading, today, language)),
        ("note", label("regular-note")),
    ] {
        printing::let_text(&mut out, name, &value);
    }
    let mut table = |name: &str, rows: Vec<Vec<String>>| printing::let_table(&mut out, name, &rows);
    table("reglages", settings(&reading, study, language));
    table(
        "tuiles",
        tiles(&reading, language).into_iter().map(|tile| vec![tile.label, tile.yearly, tile.monthly]).collect(),
    );
    table("colonnes", COLUMNS.map(|key| vec![label(key)]).to_vec());
    let gain = |amount: i64| if amount == 0 { String::new() } else { write(amount) };
    let mut lines: Vec<Vec<String>> = reading
        .entries
        .iter()
        .map(|entry| {
            let stopped = entry.stopped();
            vec![
                entry.name.clone(),
                detail(entry, language),
                write_amount(entry, language),
                if stopped { String::new() } else { write(entry.yearly) },
                if stopped { String::new() } else { label(entry.opinion.family.label()) },
                if stopped { String::new() } else { decision(entry, language) },
                gain(entry.saving),
            ]
        })
        .collect();
    let blank = String::new;
    lines.push(vec![
        label("regular-total"),
        blank(),
        blank(),
        write(reading.yearly()),
        blank(),
        blank(),
        gain(reading.saving()),
    ]);
    table("lignes", lines);
    Ok(Ok(Some(printing::compose_tool(&out, TEMPLATE, language, "radinus-depenses"))))
}

/// **Le classeur** : les dépenses, leur total, et les réglages. Des valeurs,
/// pas des formules. `None` : rien à y mettre.
pub fn book(
    conn: &Connection,
    study: &Study,
    today: NaiveDate,
    language: Language,
) -> Result<std::result::Result<Option<Vec<Sheet>>, Unreadable>> {
    let reading = match read(conn, study, today)? {
        Ok(reading) => reading,
        Err(refused) => return Ok(Err(refused)),
    };
    if reading.entries.is_empty() {
        return Ok(Ok(None));
    }
    let label = |key: &str| i18n::text(language, key);
    let mut expenses = Sheet::new(label("regular-file-filter"));
    expenses.header_rows = 1;
    expenses.widths = vec![34.0, 52.0, 14.0, 14.0, 30.0, 26.0, 14.0];
    let mut heads: Vec<SheetCell> =
        COLUMNS.iter().map(|key| SheetCell::text(label(key)).with_bold(true)).collect();
    // Le détail tient sous le nom à l'écran ; ici, il a sa colonne.
    heads.insert(1, SheetCell::text(label("goal-column-account")).with_bold(true));
    expenses.rows.push(heads);
    let gain = |amount: i64| if amount == 0 { SheetCell::empty() } else { SheetCell::money(amount) };
    for entry in &reading.entries {
        let running = !entry.stopped();
        let said = |text: String| if running { SheetCell::text(text) } else { SheetCell::empty() };
        expenses.rows.push(vec![
            SheetCell::text(entry.name.clone()),
            SheetCell::text(detail(entry, language)),
            SheetCell::money(entry.amount),
            if running { SheetCell::money(entry.yearly) } else { SheetCell::empty() },
            said(label(entry.opinion.family.label())),
            said(decision(entry, language)),
            gain(entry.saving),
        ]);
    }
    expenses.rows.push(vec![
        SheetCell::text(label("regular-total")).with_bold(true),
        SheetCell::empty(),
        SheetCell::empty(),
        SheetCell::money(reading.yearly()).with_bold(true),
        SheetCell::empty(),
        SheetCell::empty(),
        gain(reading.saving()).with_bold(true),
    ]);

    let mut result = Sheet::new(label("holiday-sheet-result"));
    result.widths = vec![34.0, 24.0, 28.0];
    let mut rows = settings(&reading, study, language);
    rows.push(vec![label("tobacco-field-start"), written_day(today, language)]);
    rows.extend(tiles(&reading, language).into_iter().map(|tile| vec![tile.label, tile.yearly, tile.monthly]));
    for row in rows {
        result.rows.push(
            row.into_iter().enumerate().map(|(rank, cell)| SheetCell::text(cell).with_bold(rank == 0)).collect(),
        );
    }
    result.rows.push(vec![SheetCell::text(headline(&reading, language))]);
    Ok(Ok(Some(vec![expenses, result])))
}

const TEMPLATE: &str = r##"
#titre-section(titre-reglages)
#table(columns: (auto, 1fr), stroke: none, inset: (x: 0pt, y: 3.5pt), column-gutter: 14pt,
  ..reglages.map(c => (text(fill: gris, c.at(0)), text(weight: "bold", c.at(1)))).flatten())

#titre-section(titre-resultat)
#block(width: 100%, fill: fond, radius: (right: 6pt), stroke: (left: 5pt + dore), inset: (x: 14pt, y: 10pt),
  text(size: 12pt, weight: "bold", fill: nuit, phrase))
#v(6pt)
#grid(columns: (1fr,) * 3, column-gutter: 8pt, row-gutter: 8pt, ..tuiles.map(t => block(
  width: 100%, fill: fond, radius: 6pt, inset: (x: 10pt, y: 10pt),
  {
    text(size: 7.5pt, fill: gris, upper(t.at(0)))
    linebreak()
    text(size: 15pt, weight: "bold", fill: nuit, t.at(1))
    linebreak()
    text(fill: gris, t.at(2))
  },
)))
#if courbe-svg != "" {
  v(10pt)
  block(width: 100%, stroke: 0.6pt + filet, radius: 6pt, inset: 12pt, breakable: false, {
    text(size: 10pt, weight: "bold", fill: nuit, titre-courbe)
    v(6pt)
    align(center, image(bytes(courbe-svg), format: "svg", width: 86%))
  })
}

#titre-section(titre-lignes)
#{
  set text(size: 8.5pt)
  table(
    columns: (1.6fr, auto, auto, 1fr, 1fr, auto),
    stroke: none,
    inset: (x: 6pt, y: 5pt),
    align: (x, y) => if x in (1, 2, 5) { right } else { left },
    fill: (x, y) => if y == 0 { nuit } else if y == lignes.len() { fond } else if calc.even(y) { rgb("#fafbfc") } else { white },
    table.header(repeat: true, ..colonnes.map(c => text(fill: white, weight: "bold", c.at(0)))),
    ..lignes.enumerate().map(((rang, l)) => {
      let gras(corps) = text(weight: if rang == lignes.len() - 1 { "bold" } else { "regular" }, corps)
      (
        { text(weight: "bold", l.at(0)); if l.at(1) != "" { linebreak(); text(size: 7.5pt, fill: gris, l.at(1)) } },
        gras(l.at(2)), gras(l.at(3)), l.at(4), l.at(5), gras(l.at(6)),
      )
    }).flatten(),
  )
}
#v(8pt)
#text(size: 8pt, fill: gris, note)
"##;

#[cfg(test)]
mod tests {
    use super::*;
    use crate::database::{schema, seed};

    fn day(year: i32, month: u32, day: u32) -> NaiveDate {
        NaiveDate::from_ymd_opt(year, month, day).unwrap()
    }
    fn today() -> NaiveDate {
        day(2026, 12, 22)
    }
    fn cents(value: i64) -> i64 {
        value * UNIT / 100
    }
    fn euros(value: i64) -> String {
        money::format(cents(value), Language::French)
    }

    /// Canal+ à 29,99 € et une salle de sport à 35 € par mois, une assurance de
    /// 480 € par an, sur un compte qui a deux ans et demi.
    fn bank() -> Connection {
        let conn = Connection::open_in_memory().unwrap();
        schema::migrate(&conn).unwrap();
        seed::seed_initial_data(&conn).unwrap();
        conn.execute("INSERT INTO Compte (IDCompte, Libelle) VALUES (1, 'Compte courant')", []).unwrap();
        let mut id = 0;
        let mut put = |on: NaiveDate, amount: i64, label: &str| {
            id += 1;
            conn.execute(
                "INSERT INTO Operation (IDOperation, Libelle, Date, Montant, IDCompte, IDStatutOperation)
                 VALUES (?1, ?2, ?3, ?4, 1, 1)",
                (id, label, on.format("%Y-%m-%d").to_string(), -cents(amount)),
            )
            .unwrap();
        };
        for back in 0..20 {
            put(day(2026, 12, 12).checked_sub_months(Months::new(back)).unwrap(), 2_999, "PRLV CANAL PLUS");
            put(day(2026, 12, 3).checked_sub_months(Months::new(back)).unwrap(), 3_500, "PRLV SALLE SPORT");
        }
        for back in 0..2 {
            put(day(2026, 3, 5).checked_sub_months(Months::new(12 * back)).unwrap(), 48_000, "PRLV ASSURANCE AUTO");
        }
        conn
    }
    fn study() -> Study {
        Study { accounts: vec![1], months: 25, ..Study::default() }
    }
    fn written(conn: &Connection, study: &Study) -> Written {
        compute(conn, study, today(), Language::French).unwrap().unwrap()
    }
    /// L'étude, une fois que la fenêtre a reçu les dépenses trouvées.
    fn opened(conn: &Connection) -> Study {
        Study { choices: written(conn, &study()).choices, ..study() }
    }

    #[test]
    fn everything_starts_unsorted() {
        let result = written(&bank(), &study());
        let names: Vec<_> = result.rows.iter().map(|row| row.name.as_str()).collect();
        assert_eq!(names, ["PRLV ASSURANCE AUTO", "PRLV SALLE SPORT", "PRLV CANAL PLUS"]);
        assert_eq!(result.rows[2].detail, "Compte courant · chaque mois · prochaine vers le 12/01/2027");
        assert_eq!(result.total, euros(48_000 + 42_000 + 35_988));
        // Le total, les trois familles, et ce qui reste à classer.
        assert_eq!(result.tiles.len(), 5);
        assert_eq!(result.tiles[4].yearly, result.total);
        assert_eq!(result.tiles[0].monthly, format!("{} par mois", euros(10_499)));
        assert!(result.headline.starts_with("Rangez vos dépenses"));
        assert_eq!((result.total_saving.as_str(), &result.warning), ("", &None));
    }

    #[test]
    fn choices_make_savings() {
        let conn = bank();
        let mut study = opened(&conn);
        study.choices[0].opinion = Opinion { family: Family::Cheaper, hoped: "400".into(), ..Opinion::default() };
        study.choices[1].opinion = Opinion { family: Family::Fixed, stop: true, ..Opinion::default() };
        study.choices[2].opinion = Opinion { family: Family::Stop, stop: true, ..Opinion::default() };
        let result = written(&conn, &study);
        // 80 € d'assurance et tout Canal+ ; la case d'une autre famille ne
        // compte pas.
        let savings: Vec<_> = result.rows.iter().map(|row| row.saving.clone()).collect();
        assert_eq!(savings, [euros(8_000), String::new(), euros(35_988)]);
        assert_eq!(result.total_saving, euros(43_988));
        assert!(result.headline.contains(&euros(3_666)) && result.headline.contains(&euros(43_988)));
        assert_eq!(result.tiles.len(), 4);
        assert!(result.chart.contains(loan_charts::GREEN) && result.chart.contains("avec mes choix"));
        // L'info-bulle : hier, ce qui est payé ; dans un an, l'économie de la
        // phrase, au centime.
        let points = loan_charts::hovered(&result.chart);
        assert_eq!(points[0].1, [format!("déjà payé : {}", euros(0))]);
        let now = points.iter().find(|(title, _)| *title == written_day(today(), Language::French)).unwrap();
        assert!(now.1.len() == 1 && now.1[0].starts_with("déjà payé : "));
        let last = points.last().unwrap();
        assert_eq!(last.1.len(), 3);
        assert_eq!(last.1[2], format!("Économie : {}", euros(43_988)));
        // Un prix espéré plus haut n'est pas une économie.
        study.choices[2].opinion = Opinion::default();
        study.choices[0].opinion.hoped = "500".into();
        let result = written(&conn, &study);
        assert!(result.headline.contains("dépensés en plus") && result.chart.contains(loan_charts::ORANGE));
        study.choices[0].opinion.hoped = "0".into();
        let refused = compute(&conn, &study, today(), Language::French).unwrap().unwrap_err();
        assert_eq!(refused, Unreadable { origin: Origin::Found, rank: 0, field: "hoped" });
    }

    #[test]
    fn an_expense_is_added_or_removed_by_hand() {
        let conn = bank();
        let mut study = opened(&conn);
        study.choices[1].hidden = true;
        study.manuals.push(Manual {
            name: " Femme de ménage ".into(),
            amount: "50".into(),
            rhythm: Rhythm::Weekly,
            hidden: false,
            opinion: Opinion::default(),
        });
        study.manuals.push(Manual {
            name: String::new(),
            amount: String::new(),
            rhythm: Rhythm::Monthly,
            hidden: false,
            opinion: Opinion::default(),
        });
        let result = written(&conn, &study);
        assert_eq!(result.removed_label, "Lignes retirées : 1");
        assert_eq!((result.removed[0].rank, result.removed[0].name.as_str()), (1, "PRLV SALLE SPORT"));
        assert_eq!(result.rows.len(), 4);
        // Les rangs restent ceux des choix, ligne retirée comprise.
        assert_eq!((result.rows[1].origin, result.rows[1].rank), (Origin::Found, 2));
        assert_eq!((result.rows[2].name.as_str(), result.rows[2].yearly.clone()), ("Femme de ménage", euros(260_000)));
        assert_eq!(result.total, euros(48_000 + 35_988 + 260_000));
        study.manuals[0].amount = "0".into();
        let refused = compute(&conn, &study, today(), Language::French).unwrap().unwrap_err();
        assert_eq!((refused.origin, refused.field), (Origin::Manual, "amount"));
        // Dans la corbeille, un ajout ne compte plus, ne bloque plus le
        // calcul, et s'enregistre avec l'étude.
        study.manuals[0].hidden = true;
        let result = written(&conn, &study);
        assert_eq!((result.total, result.removed.len()), (euros(48_000 + 35_988), 2));
        assert_eq!((result.removed[1].origin, result.removed[1].rank), (Origin::Manual, 0));
        let text = to_file(&study, &["Compte courant".into()], today());
        assert!(from_file(&text, Language::French).unwrap().0.manuals[0].hidden);
    }

    #[test]
    fn an_opinion_follows_its_expense() {
        let conn = bank();
        let mut study = opened(&conn);
        study.choices[2].opinion.family = Family::Stop;
        // Le compte décoché, l'avis attend ; recoché, il revient.
        study.accounts.clear();
        let away = written(&conn, &study);
        assert_eq!((away.rows.len(), away.choices.len()), (0, 3));
        assert!(away.warning.unwrap().starts_with("Cochez"));
        study = Study { accounts: vec![1], choices: away.choices, ..study };
        study.choices.reverse();
        assert_eq!(written(&conn, &study).rows[2].opinion.family, Family::Stop);
        // Le prix a changé depuis l'étude : c'est la même dépense.
        conn.execute(
            "INSERT INTO Operation (IDOperation, Libelle, Date, Montant, IDCompte, IDStatutOperation)
             VALUES (999, 'PRLV CANAL PLUS', '2027-01-12', ?1, 1, 1)",
            [-cents(3_299)],
        )
        .unwrap();
        let later = compute(&conn, &study, day(2027, 1, 20), Language::French).unwrap().unwrap();
        let canal = later.rows.iter().find(|row| row.name == "PRLV CANAL PLUS").unwrap();
        assert_eq!((canal.amount.clone(), canal.opinion.family), (euros(3_299), Family::Stop));
    }

    #[test]
    fn the_chosen_expense_shows_its_payments_and_its_curve() {
        let conn = bank();
        let mut study = opened(&conn);
        let whole = written(&conn, &study);
        assert!(whole.payments.is_empty() && whole.payments_title.is_none());
        study.choices[2].opinion.selected = true;
        let result = written(&conn, &study);
        assert_eq!(result.payments_title.as_deref(), Some("Les paiements de « PRLV CANAL PLUS »"));
        assert_eq!((result.payments.len(), result.payments[0].day.as_str()), (12, "12/12/2026"));
        assert_ne!(result.chart, whole.chart);
        // Les totaux, eux, restent ceux de toute l'étude.
        assert_eq!(result.total, whole.total);
    }

    #[test]
    fn a_month_is_a_twelfth_of_a_year() {
        assert_eq!(month_of(cents(43_988)), cents(3_666));
        assert_eq!(month_of(-cents(43_988)), -cents(3_666));
        assert_eq!(month_of(0), 0);
    }

    /// Une étude où chaque famille a servi.
    fn decided(conn: &Connection) -> Study {
        let mut study = opened(conn);
        study.choices[0].opinion =
            Opinion { family: Family::Cheaper, hoped: "400,50".into(), selected: true, ..Opinion::default() };
        study.choices[2].opinion = Opinion { family: Family::Stop, stop: true, ..Opinion::default() };
        study.manuals.push(Manual {
            name: "Ménage \"du\" #lundi".into(),
            amount: "1 250,00".into(),
            rhythm: Rhythm::Monthly,
            hidden: false,
            opinion: Opinion::default(),
        });
        study
    }

    #[test]
    fn a_study_comes_back_from_its_file() {
        let conn = bank();
        let study = decided(&conn);
        let text = to_file(&study, &["Compte courant".into()], today());
        assert!(text.contains("\"400.50\"") && text.contains("\"1250.00\"") && !text.contains("selected"));
        // La salle de sport, dont on n'a rien dit, n'y est pas.
        assert!(!text.contains("SALLE"));
        let (mut read, accounts) = from_file(&text, Language::French).unwrap();
        assert_eq!((accounts.as_slice(), read.months), (&["Compte courant".to_string()][..], 25));
        read.accounts = vec![1];
        let (before, after) = (written(&conn, &study), written(&conn, &read));
        assert_eq!((before.total, before.total_saving), (after.total, after.total_saving));
        assert_eq!(from_file(&text, Language::English).unwrap().0.choices[0].opinion.hoped, "400.50");
        let french = Language::French;
        assert_eq!(from_file("{}", french).unwrap_err(), FileRefusal::NotAStudy);
        let tobacco = r#"{"format":"radinus-etude-tabac","version":1}"#;
        assert_eq!(from_file(tobacco, french).unwrap_err(), FileRefusal::NotAStudy);
        let newer = r#"{"format":"radinus-etude-depenses","version":2}"#;
        assert_eq!(from_file(newer, french).unwrap_err(), FileRefusal::TooRecent);
    }

    #[test]
    fn the_report_and_the_workbook_are_made() {
        let conn = bank();
        let study = decided(&conn);
        for language in [Language::French, Language::Polish] {
            let bytes = pdf(&conn, &study, today(), language).unwrap().unwrap().unwrap().expect("Typst");
            assert!(bytes.starts_with(b"%PDF"));
        }
        let book = super::book(&conn, &study, today(), Language::French).unwrap().unwrap().unwrap();
        // L'en-tête, trois trouvées, une ajoutée, le total.
        assert_eq!(book[0].rows.len(), 6);
        assert!(book[0].rows.iter().all(|row| row.len() == 7));
        assert_eq!(book[0].rows[1][5], SheetCell::text(format!("Prix espéré : {}", euros(40_050))));
        assert_eq!(book[0].rows[3][6], SheetCell::money(cents(35_988)));
        let empty = Study::default();
        assert!(super::book(&conn, &empty, today(), Language::French).unwrap().unwrap().is_none());
        assert!(pdf(&conn, &empty, today(), Language::French).unwrap().unwrap().is_none());
    }
}
