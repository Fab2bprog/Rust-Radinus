//! Les « Graphiques » et la « Vue en 3D » entre deux dates — ceux d'« Analyse Évolution du solde ».
//!
//! Demandés par Fabrice le 25/12/2026 : la courbe dit **quand** le solde a
//! bougé, ces dessins disent **à cause de quoi**. Le dessinateur est celui des
//! statistiques (`statistics_charts::drawn`) ; ce module ne fait que compter
//! autrement — sur une période quelconque, et par jour, semaine, mois ou année
//! selon sa longueur.
//!
//! **Les mêmes opérations que la zone** (`balance_curve::zone`), au centime :
//! tous les statuts, et la date et le compte de la *mère*, parce que c'est elle
//! qui fait bouger le solde. Mais une opération ventilée se range par ses
//! filles, comme dans les statistiques, sinon ses catégories se perdraient. La
//! différence affichée est donc la variation de la zone.

use crate::domain::NaiveDate;
use crate::i18n::{self, Language};
use crate::statistics::{placeholders, Axis, AXES, UNCLASSIFIED};
use crate::statistics_charts::{apart, drawn, short_months, Apart, Line, Request, Side, Slots, Step, Table, View};
use crate::statistics_cube::{self, Cube, Shown};
use rusqlite::{Connection, Result};
use std::collections::HashMap;
use time_compute::Datelike;

/// Ce que la fenêtre demande.
#[derive(Debug, Clone, Copy)]
pub struct Asked {
    pub axis: Axis,
    pub from: NaiveDate,
    pub to: NaiveDate,
    pub unclassified: bool,
}

/// Un dessin — les graphiques ou le cube — et ce qu'une période y ajoute.
#[derive(Debug, Clone, PartialEq, serde::Serialize)]
pub struct Drawing<T> {
    #[serde(flatten)]
    pub view: T,
    /// « 10/03/2026 – 25/03/2026 ».
    pub dates: String,
    /// Le millésime du bandeau, celui de la courbe. (`year` est déjà le dessin
    /// du fil.)
    pub shown_year: i32,
    /// Les sept sujets de la petite liste, clef et nom.
    pub subjects: Vec<(&'static str, String)>,
}

/// Des colonnes : le premier jour de chacune, et leur durée.
#[derive(Debug, PartialEq)]
struct Columns {
    step: Step,
    starts: Vec<NaiveDate>,
    to: NaiveDate,
}

fn days_between(from: NaiveDate, to: NaiveDate) -> i64 {
    (to - from).num_days()
}

/// Le premier jour de la colonne suivante.
fn next(step: Step, day: NaiveDate) -> Option<NaiveDate> {
    match step {
        Step::Day => day.succ_opt(),
        // Une semaine commence le lundi, même quand la zone commence un jeudi.
        Step::Week => {
            let left = 7 - i64::from(day.weekday().num_days_from_monday());
            day.checked_add_signed(time_compute::Duration::days(left))
        }
        Step::Month if day.month() == 12 => NaiveDate::from_ymd_opt(day.year() + 1, 1, 1),
        Step::Month => NaiveDate::from_ymd_opt(day.year(), day.month() + 1, 1),
        Step::Year => NaiveDate::from_ymd_opt(day.year() + 1, 1, 1),
    }
}

/// Un mois se lit jour par jour, un semestre semaine par semaine, trois ans
/// mois par mois, et au-delà les années suffisent.
fn columns(from: NaiveDate, to: NaiveDate) -> Columns {
    let step = match days_between(from, to) + 1 {
        ..=31 => Step::Day,
        32..=184 => Step::Week,
        185..=1096 => Step::Month,
        _ => Step::Year,
    };
    let mut starts = vec![from];
    while let Some(day) = starts.last().and_then(|last| next(step, *last)).filter(|day| *day <= to) {
        starts.push(day);
    }
    Columns { step, starts, to }
}

fn span_text(from: NaiveDate, to: NaiveDate, language: Language) -> String {
    let day = |day| i18n::date_text(language, day);
    if from == to { day(from) } else { format!("{} – {}", day(from), day(to)) }
}

impl Columns {
    fn last_day(&self, slot: usize) -> NaiveDate {
        self.starts.get(slot + 1).and_then(|day| day.pred_opt()).unwrap_or(self.to)
    }

    fn slots(&self, names: &[String; 12], language: Language) -> Slots {
        let count = self.starts.len();
        let short = short_months(names, language);
        let label = |day: &NaiveDate| match self.step {
            Step::Day | Step::Week => i18n::day_and_month(language, *day),
            Step::Month if count <= 12 => short[day.month0() as usize].clone(),
            Step::Month => day.format("%m/%y").to_string(),
            Step::Year => day.year().to_string(),
        };
        let title = |slot: usize, day: &NaiveDate| match self.step {
            Step::Day => i18n::date_text(language, *day),
            Step::Week => span_text(*day, self.last_day(slot), language),
            Step::Month => i18n::month_and_year(language, *day),
            Step::Year => day.year().to_string(),
        };
        Slots {
            step: self.step,
            labels: self.starts.iter().map(label).collect(),
            titles: self.starts.iter().enumerate().map(|(slot, day)| title(slot, day)).collect(),
            caption: String::new(),
            whole_year: false,
        }
    }
}

/// Les feuilles de la zone, datées et logées par leur mère.
const LEAVES: &str = "FROM Operation o
     LEFT JOIN Operation m ON o.IDOperationParent <> 0 AND m.IDOperation = o.IDOperationParent
     WHERE COALESCE(m.IDCompte, o.IDCompte) IN ({accounts})
       AND COALESCE(m.Date, o.Date) >= ? AND COALESCE(m.Date, o.Date) <= ?
       AND (m.IDOperation IS NOT NULL
            OR o.IDOperationParent = 0 AND NOT EXISTS (SELECT 1 FROM Operation f WHERE f.IDOperationParent = o.IDOperation))";

fn leaves(accounts: &[i64]) -> String {
    LEAVES.replace("{accounts}", &placeholders(accounts.len()))
}

fn parameters(accounts: &[i64], from: NaiveDate, to: NaiveDate) -> Vec<rusqlite::types::Value> {
    let mut all: Vec<rusqlite::types::Value> = accounts.iter().map(|id| (*id).into()).collect();
    all.extend([from.to_string().into(), to.to_string().into()]);
    all
}

/// Les montants du net, des débits et des crédits.
struct Count {
    whole: Table,
    debits: Table,
    credits: Table,
}

fn count(
    conn: &Connection,
    accounts: &[i64],
    axis: Axis,
    columns: &Columns,
    language: Language,
) -> Result<Count> {
    let size = columns.starts.len();
    let line = |id: i64, label: String| Line { id, label, slots: vec![0; size], total: 0 };
    let mut rows: Vec<Line> = axis
        .elements(conn)?
        .into_iter()
        .map(|element| {
            let word = if axis.has_unclassified_row() { None } else { i18n::verification_label(language, element.id) };
            line(element.id, word.unwrap_or(element.label))
        })
        .collect();
    if axis.has_unclassified_row() {
        rows.push(line(UNCLASSIFIED, i18n::about(language, "statistics-unclassified", axis.key())));
    }
    let position: HashMap<i64, usize> = rows.iter().enumerate().map(|(at, row)| (row.id, at)).collect();
    // Un classement disparu depuis : son montant va sous « Sans … ».
    let elsewhere = if axis.has_unclassified_row() { rows.len() - 1 } else { 0 };
    // Les débits, puis les crédits.
    let mut sides = [rows.clone(), rows];
    let mut filled = vec![false; size];

    if !accounts.is_empty() {
        let mut statement = conn.prepare(&format!(
            "SELECT {key}, substr(COALESCE(m.Date, o.Date), 1, 10), o.Montant {leaves}",
            key = axis.key_expression(),
            leaves = leaves(accounts)
        ))?;
        let from = columns.starts[0];
        let mut found = statement.query(rusqlite::params_from_iter(parameters(accounts, from, columns.to)))?;
        while let Some(cell) = found.next()? {
            let (value, day, amount): (i64, String, i64) = (cell.get(0)?, cell.get(1)?, cell.get(2)?);
            let Ok(day) = day.parse::<NaiveDate>() else {
                continue;
            };
            let slot = columns.starts.partition_point(|start| *start <= day).saturating_sub(1);
            let at = position.get(&value).copied().unwrap_or(elsewhere);
            let Some(row) = sides[usize::from(amount > 0)].get_mut(at) else {
                continue;
            };
            row.slots[slot] += amount;
            row.total += amount;
            filled[slot] = true;
        }
    }

    let [debits, credits] = sides;
    let whole = debits
        .iter()
        .zip(&credits)
        .map(|(spent, earned)| Line {
            id: spent.id,
            label: spent.label.clone(),
            slots: spent.slots.iter().zip(&earned.slots).map(|(one, other)| one + other).collect(),
            total: spent.total + earned.total,
        })
        .collect();
    Ok(Count {
        whole: Table::new(whole, filled.clone()),
        debits: Table::new(debits, filled.clone()),
        credits: Table::new(credits, filled),
    })
}

/// « Toutes » va de 1950 à 2550 : au-delà de trois ans, on se resserre sur ce
/// qui a vécu.
fn tightened(conn: &Connection, accounts: &[i64], from: NaiveDate, to: NaiveDate) -> Result<(NaiveDate, NaiveDate)> {
    if accounts.is_empty() || days_between(from, to) <= 1096 {
        return Ok((from, to));
    }
    let query = format!(
        "SELECT substr(MIN(COALESCE(m.Date, o.Date)), 1, 10), substr(MAX(COALESCE(m.Date, o.Date)), 1, 10) {}",
        leaves(accounts)
    );
    let (first, last): (Option<String>, Option<String>) = conn.query_row(
        &query,
        rusqlite::params_from_iter(parameters(accounts, from, to)),
        |row| Ok((row.get(0)?, row.get(1)?)),
    )?;
    let read = |text: Option<String>| text.and_then(|day| day.parse::<NaiveDate>().ok());
    Ok((read(first).unwrap_or(from), read(last).unwrap_or(to)))
}

/// Compte la période, la fait dessiner, et dit ses dates et ses sujets.
fn draw<T>(
    conn: &Connection,
    accounts: &[i64],
    asked: &Asked,
    language: Language,
    by: impl FnOnce(&Table, Option<Apart<Table>>, &Slots, i32) -> T,
) -> Result<Drawing<T>> {
    let (from, to) = (asked.from, asked.to.max(asked.from));
    let (first, last) = tightened(conn, accounts, from, to)?;
    let columns = columns(first, last);
    let names: [String; 12] = std::array::from_fn(|month| {
        NaiveDate::from_ymd_opt(2026, month as u32 + 1, 1)
            .map(|day| i18n::month_name(language, day))
            .unwrap_or_default()
    });
    let counted = count(conn, accounts, asked.axis, &columns, language)?;
    let sides = apart(asked.axis).then_some(Apart { debits: &counted.debits, credits: &counted.credits });
    let year = crate::balance_curve::year_of(from, to);
    Ok(Drawing {
        view: by(&counted.whole, sides, &columns.slots(&names, language), year),
        dates: span_text(from, to, language),
        shown_year: year,
        subjects: AXES
            .iter()
            .map(|axis| {
                let word = match axis.nomenclature() {
                    Some(_) => i18n::about(language, "menu-nomenclature", axis.key()),
                    None => i18n::text(language, "operations-column-verification"),
                };
                (axis.key(), word)
            })
            .collect(),
    })
}

/// **Les graphiques d'une période**, pour ces comptes et ce sujet.
pub fn charts(
    conn: &Connection,
    accounts: &[i64],
    asked: &Asked,
    side: Side,
    focus: Option<i64>,
    language: Language,
) -> Result<Drawing<View>> {
    let Asked { axis, unclassified, .. } = *asked;
    draw(conn, accounts, asked, language, |table, sides, slots, year| {
        drawn(table, sides, &Request { axis, year, side, focus, unclassified }, slots, language)
    })
}

/// **La vue en 3D d'une période.**
pub fn cube(
    conn: &Connection,
    accounts: &[i64],
    asked: &Asked,
    shown: Shown,
    language: Language,
) -> Result<Drawing<Cube>> {
    let Asked { axis, unclassified, .. } = *asked;
    draw(conn, accounts, asked, language, |table, sides, slots, year| {
        statistics_cube::drawn(table, sides, &statistics_cube::Request { axis, year, shown, unclassified }, slots, language)
    })
}

#[cfg(test)]
mod tests {
    use super::*;
    use crate::balance_curve::zone;
    use crate::database::{schema, seed};
    use crate::loan_charts::hovered;
    use crate::money;

    const EURO: i64 = money::UNIT;

    fn day(text: &str) -> NaiveDate {
        text.parse().expect("une date")
    }

    fn database() -> Connection {
        let conn = Connection::open_in_memory().expect("base en mémoire");
        schema::migrate(&conn).expect("schéma");
        seed::seed_initial_data(&conn).expect("valeurs initiales");
        conn.execute_batch(
            "INSERT INTO Compte (IDCompte, Libelle, IDTypeCompte, IDBanques) VALUES (1, 'CCP', 1, 1), (2, 'Livret', 1, 1);
             INSERT INTO Categorie (IDCategorie, Libelle) VALUES (901, 'Courses'), (902, 'Loyer'), (903, 'Salaire');",
        )
        .expect("comptes");
        conn
    }

    fn add(conn: &Connection, id: i64, account: i64, date: &str, euros: i64, category: i64, parent: i64) {
        conn.execute(
            "INSERT INTO Operation (IDOperation, Libelle, Date, Montant, IDCompte, IDCategorie, IDStatutOperation, IDOperationParent)
             VALUES (?1, 'OP', ?2, ?3, ?4, ?5, ?6, ?7)",
            rusqlite::params![id, date, euros * EURO, account, category, 1 + id % 3, parent],
        )
        .expect("opération");
    }

    fn asked(axis: Axis, from: &str, to: &str) -> Asked {
        Asked { axis, from: day(from), to: day(to), unclassified: false }
    }

    fn euro(value: i64) -> String {
        money::format(value * EURO, Language::French)
    }

    /// **La différence est la variation de la zone**, sur les sept sujets.
    #[test]
    fn the_charts_explain_exactly_the_zone() {
        let conn = database();
        add(&conn, 1, 1, "2026-03-10", -100, 0, 0);
        // Ventilée ; une fille porte une autre date : c'est la mère qui compte.
        add(&conn, 2, 1, "2026-03-10", -70, 901, 1);
        add(&conn, 3, 1, "2026-04-30", -30, 902, 1);
        add(&conn, 4, 2, "2026-03-12", 500, 903, 0);
        add(&conn, 5, 1, "2026-03-12", -45, 777, 0); // Un classement disparu.
        add(&conn, 6, 1, "2026-03-20", -9, 901, 0); // Après la zone.
        let (from, to) = ("2026-03-10", "2026-03-15");
        let variation = zone(&conn, &[1, 2], day(from), day(to)).unwrap().variation();
        assert_eq!(variation, 355 * EURO);
        for axis in AXES {
            let shown = charts(&conn, &[1, 2], &asked(axis, from, to), Side::Spending, None, Language::French).unwrap();
            assert_eq!(shown.view.tiles[2].value, euro(355), "{axis:?}");
        }
        let shown = charts(&conn, &[1, 2], &asked(Axis::Category, from, to), Side::Spending, None, Language::French).unwrap();
        assert_eq!(shown.view.tiles[0].value, euro(145));
        assert_eq!(shown.view.tiles[3].label, "Dépense moyenne par jour");
        assert!(shown.view.ranking.contains("Courses") && shown.view.ranking.contains("Loyer"));
        assert_eq!(shown.view.months_title, "Jour par jour");
        let bubbles = hovered(&shown.view.months);
        assert_eq!(bubbles.len(), 6);
        assert_eq!(bubbles[0].0, "10/03/2026");
        assert_eq!(bubbles[0].1, [
            format!("Dépenses : {}", euro(100)),
            format!("Courses : {}", euro(70)),
            format!("Loyer : {}", euro(30)),
        ]);
        assert_eq!((shown.dates.as_str(), shown.shown_year), ("10/03/2026 – 15/03/2026", 2026));
        assert_eq!(shown.subjects.len(), 7);
        assert_eq!(shown.subjects[0], ("category", "Catégories".to_string()));
        // Un seul jour, et rien du tout.
        let one = charts(&conn, &[1], &asked(Axis::Payee, "2026-03-10", "2026-03-10"), Side::Spending, None, Language::French).unwrap();
        assert_eq!((one.dates.as_str(), hovered(&one.view.year).len()), ("10/03/2026", 1));
        let none = charts(&conn, &[], &asked(Axis::Category, from, to), Side::Spending, None, Language::French).unwrap();
        assert_eq!(none.view.empty.as_deref(), Some("Aucune dépense sur cette période."));
    }

    #[test]
    fn the_columns_follow_the_length_of_the_period() {
        let made = |from, to| {
            let columns = columns(day(from), day(to));
            (columns.step, columns.starts.len())
        };
        assert_eq!(made("2026-03-01", "2026-03-31"), (Step::Day, 31));
        // Du jeudi 5 mars au lundi 6 avril : une semaine entamée, quatre
        // pleines, et le lundi.
        assert_eq!(made("2026-03-05", "2026-04-06"), (Step::Week, 6));
        assert_eq!(made("2026-01-01", "2026-12-31"), (Step::Month, 12));
        assert_eq!(made("2026-01-15", "2027-02-10"), (Step::Month, 14));
        assert_eq!(made("2020-01-01", "2026-12-31"), (Step::Year, 7));
        let weeks = columns(day("2026-03-05"), day("2026-04-06"));
        let names: [String; 12] = std::array::from_fn(|_| "mois".to_string());
        let slots = weeks.slots(&names, Language::French);
        assert_eq!(slots.titles[0], "05/03/2026 – 08/03/2026");
        assert_eq!(slots.titles[5], "06/04/2026");
        let days = columns(day("2026-03-01"), day("2026-03-31")).slots(&names, Language::French);
        assert_eq!((days.labels[0].as_str(), days.labels[30].as_str()), ("01/03", "31/03"));
    }

    #[test]
    fn the_cube_shows_the_same_period() {
        let conn = database();
        add(&conn, 1, 1, "2026-03-10", -100, 901, 0);
        add(&conn, 2, 1, "2026-03-12", 500, 903, 0);
        let shown = cube(&conn, &[1], &asked(Axis::Category, "2026-03-10", "2026-03-15"), Shown::All, Language::French).unwrap();
        assert_eq!((shown.view.months.len(), shown.view.rows.len()), (6, 2));
        assert_eq!((shown.view.months[2].as_str(), shown.view.titles[2].as_str()), ("12/03", "12/03/2026"));
        assert_eq!(shown.view.rows[0].bars[2].text, format!("Salaire : {}", euro(500)));
        assert_eq!(shown.dates, "10/03/2026 – 15/03/2026");
        let none = cube(&conn, &[2], &asked(Axis::Category, "2026-03-10", "2026-03-15"), Shown::All, Language::French).unwrap();
        assert_eq!(none.view.empty.as_deref(), Some("Rien à montrer sur cette période."));
    }

    #[test]
    fn everything_tightens_on_what_has_lived() {
        let conn = database();
        add(&conn, 1, 1, "2026-02-10", -100, 901, 0);
        add(&conn, 2, 1, "2026-02-20", -50, 901, 0);
        let shown = charts(&conn, &[1], &asked(Axis::Category, "1950-01-01", "2550-12-31"), Side::Spending, None, Language::French).unwrap();
        assert_eq!(hovered(&shown.view.months).len(), 11);
        assert_eq!(shown.view.months_title, "Jour par jour");
        assert_eq!(shown.dates, "01/01/1950 – 31/12/2550");
    }
}
