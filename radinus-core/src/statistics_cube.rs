//! La « Vue en 3D » — la matrice d'une statistique, en relief.
//!
//! Demandée par Fabrice le 25/12/2026 : « un graphique en 3D que l'on pourrait
//! bouger avec la souris, une sorte de cube transparent : d'un côté les mois,
//! de l'autre les lignes, et pour chaque valeur des barres rectangulaires qui
//! montent ou descendent ».
//!
//! **Le noyau écrit, la fenêtre tourne.** Ce module choisit les lignes, leurs
//! couleurs, les graduations, et rend chaque montant écrit avec sa hauteur
//! entre 0 et 1. La fenêtre (`cube.ts`) ne fait que de la perspective.
//!
//! **Un seul code pour les sept statistiques**, comme `statistics_charts`, dont
//! il reprend les règles : mêmes chiffres que le tableau, mêmes couleurs.

use crate::i18n::{self, Language};
use crate::loan_charts::{bounds_of, euros, ticks, GREEN};
use crate::money;
use crate::statistics::{Axis, Matrix};
use crate::statistics_charts::{
    colour_of, grouped, leave_out, ranked, shorten, slots_of_year, Apart, Line, Series, Side, Slots, Table, OTHER_COLOUR,
};

/// Au-delà de douze lignes, une forêt ; le reste se fond dans « Autres ».
pub const ROWS: usize = 12;

/// Ce qu'on regarde.
#[derive(Debug, Clone, Copy, PartialEq, Eq)]
pub enum Shown {
    /// Le tableau tel quel : les gains montent, les dépenses descendent.
    All,
    /// Un seul côté : la taille compte, tout monte, comme dans « Graphiques ».
    Only(Side),
}

impl Shown {
    pub fn from_key(key: &str) -> Option<Shown> {
        if key == "all" { Some(Shown::All) } else { Side::from_key(key).map(Shown::Only) }
    }
}

#[derive(Debug, Clone, Copy)]
pub struct Request {
    pub axis: Axis,
    pub year: i32,
    pub shown: Shown,
    /// « Sans projet », dedans ou dehors.
    pub unclassified: bool,
}

/// Une barre. `level` va de 0, le bas du cube, à 1, le haut.
#[derive(Debug, Clone, PartialEq, serde::Serialize)]
pub struct Bar {
    pub level: f64,
    /// « Loisirs : -991,00 € ».
    pub text: String,
    /// Un mois sans montant n'a pas de barre.
    pub filled: bool,
}

#[derive(Debug, Clone, PartialEq, serde::Serialize)]
pub struct Row {
    pub id: i64,
    /// Le nom au bord du cube, raccourci s'il le faut.
    pub name: String,
    /// Le nom entier et le total de l'année, pour l'élément suivi.
    pub total: String,
    pub colour: &'static str,
    pub bars: Vec<Bar>,
}

#[derive(Debug, Clone, PartialEq, serde::Serialize)]
pub struct Cube {
    /// « jan », au bord du cube — ou « 12/03 », pour une période.
    pub months: Vec<String>,
    /// « janvier 2026 », dans la bulle.
    pub titles: Vec<String>,
    /// De la plus lointaine à la plus proche.
    pub rows: Vec<Row>,
    /// La hauteur du sol, là où les montants valent zéro.
    pub ground: f64,
    pub ticks: Vec<(f64, String)>,
    /// La phrase qui dit qu'il n'y a rien à montrer.
    pub empty: Option<String>,
    pub unclassified: Option<(String, bool)>,
}

/// Les lignes de « Tout », les plus gros mouvements d'abord. Une dépense garde
/// sa couleur de l'anneau ; un gain est vert.
fn everything(rows: &[Line], losses: &[Line], axis: Axis) -> Vec<Series> {
    let spending = ranked(losses, axis, Side::Spending);
    let weight = |row: &Line| -> i64 { row.slots.iter().map(|month| month.abs()).sum() };
    let mut kept: Vec<&Line> = rows.iter().filter(|row| weight(row) > 0).collect();
    kept.sort_by(|one, other| weight(other).cmp(&weight(one)).then_with(|| one.label.cmp(&other.label)));
    kept.iter()
        .map(|row| Series {
            id: row.id,
            label: row.label.clone(),
            colour: if axis == Axis::Verification {
                colour_of(axis, row, 0)
            } else if row.total > 0 {
                GREEN
            } else {
                spending.iter().find(|one| one.id == row.id).map_or(OTHER_COLOUR, |one| one.colour)
            },
            total: row.total,
            slots: row.slots.clone(),
        })
        .collect()
}

/// **Le cube**, pour cette matrice et cette demande.
pub fn cube(
    matrix: &Matrix,
    sides: Option<Apart>,
    request: &Request,
    names: &[String; 12],
    language: Language,
) -> Cube {
    let parts = sides.map(|sides| (Table::from(sides.debits), Table::from(sides.credits)));
    let sides = parts.as_ref().map(|(debits, credits)| Apart { debits, credits });
    drawn(&Table::from(matrix), sides, request, &slots_of_year(request.year, names, language), language)
}

/// Le même, sur des colonnes quelconques (`statistics_period`).
pub fn drawn(
    table: &Table,
    sides: Option<Apart<Table>>,
    request: &Request,
    slots: &Slots,
    language: Language,
) -> Cube {
    let losses = sides.map_or(&table.rows, |sides| &sides.debits.rows);
    let profits = sides.map_or(&table.rows, |sides| &sides.credits.rows);
    let mut rows = match request.shown {
        Shown::All => table.rows.clone(),
        Shown::Only(Side::Spending) => losses.clone(),
        Shown::Only(Side::Earning) => profits.clone(),
    };
    match request.shown {
        Shown::All => rows.retain(|row| row.slots.iter().any(|month| *month != 0)),
        Shown::Only(side) => rows.retain(|row| side.holds(row)),
    }
    let unclassified = leave_out(&mut rows, request.axis, request.unclassified);
    let all = match request.shown {
        // Les couleurs se donnent sur ce qui se voit : « Sans projet » caché
        // n'en prend pas, comme dans l'anneau.
        Shown::All => {
            let shown: Vec<Line> =
                losses.iter().filter(|row| rows.iter().any(|one| one.id == row.id)).cloned().collect();
            everything(&rows, &shown, request.axis)
        }
        Shown::Only(side) => ranked(&rows, request.axis, side),
    };
    let mut series = grouped(&all, ROWS, language);
    if request.shown == Shown::All {
        // Les gains au fond, puis les dépenses, « Autres » devant : le tri est
        // stable, chacun garde son rang.
        let last = crate::statistics_charts::OTHERS;
        series.sort_by_key(|one| if one.id == last { 2 } else { i32::from(one.total <= 0) });
    }

    let (low, high) = bounds_of(series.iter().flat_map(|one| one.slots.iter().copied()));
    let graduations = ticks(low, high);
    let low = graduations.first().copied().unwrap_or(low).min(low);
    let high = graduations.last().copied().unwrap_or(high).max(high);
    let level = |value: i64| (value - low) as f64 / (high - low).max(1) as f64;
    let colon = i18n::colon(language);
    let written = |label: &str, amount: i64| format!("{label}{colon}{}", money::format(amount, language));

    Cube {
        months: slots.labels.clone(),
        titles: slots.titles.clone(),
        rows: series
            .iter()
            .map(|one| Row {
                id: one.id,
                name: shorten(&one.label, 24),
                total: written(&one.label, one.total),
                colour: one.colour,
                bars: one
                    .slots
                    .iter()
                    .map(|month| Bar { level: level(*month), text: written(&one.label, *month), filled: *month != 0 })
                    .collect(),
            })
            .collect(),
        ground: level(0),
        ticks: graduations.iter().map(|value| (level(*value), euros(*value, language))).collect(),
        empty: series.is_empty().then(|| {
            let key = match (request.shown, slots.whole_year) {
                (Shown::All, true) => "cube-nothing",
                (Shown::Only(Side::Spending), true) => "charts-no-spending",
                (Shown::Only(Side::Earning), true) => "charts-no-earning",
                (Shown::All, false) => "cube-period-nothing",
                (Shown::Only(Side::Spending), false) => "charts-period-no-spending",
                (Shown::Only(Side::Earning), false) => "charts-period-no-earning",
            };
            i18n::text(language, key)
        }),
        unclassified,
    }
}

#[cfg(test)]
mod tests {
    use super::*;
    use crate::statistics::MatrixRow;
    use crate::money::UNIT;
    use crate::statistics_charts::{COLOURS, OTHERS};

    fn row(id: i64, label: &str, months: [i64; 12]) -> MatrixRow {
        let months = months.map(|value| value * UNIT);
        MatrixRow {
            id,
            label: label.to_string(),
            months,
            filled: months.map(|value| value != 0),
            total: months.iter().sum(),
            total_filled: true,
        }
    }

    fn matrix(rows: Vec<MatrixRow>) -> Matrix {
        let sum: [i64; 12] = std::array::from_fn(|month| rows.iter().map(|row| row.months[month]).sum());
        Matrix {
            sum,
            sum_filled: [true; 12],
            sum_total: sum.iter().sum(),
            cumulative: sum,
            has_data: !rows.is_empty(),
            rows,
        }
    }

    fn drawn(matrix: &Matrix, sides: Option<Apart>, axis: Axis, shown: Shown) -> Cube {
        let names: [String; 12] = [
            "janvier", "février", "mars", "avril", "mai", "juin", "juillet", "août", "septembre", "octobre",
            "novembre", "décembre",
        ]
        .map(String::from);
        let request = Request { axis, year: 2026, shown, unclassified: false };
        cube(matrix, sides, &request, &names, Language::French)
    }

    fn euro(value: i64) -> String {
        money::format(value * UNIT, Language::French)
    }

    #[test]
    fn earnings_rise_and_spending_sinks() {
        let mut leisure = [-100; 12];
        leisure[6] = -991;
        leisure[1] = 0;
        let found = matrix(vec![row(1, "Loisirs", leisure), row(2, "Salaire", [2_000; 12]), row(3, "Loyer", [-800; 12])]);
        let shown = drawn(&found, None, Axis::Category, Shown::All);
        // Les gains au fond, puis les dépenses, la plus grosse d'abord.
        let ids: Vec<i64> = shown.rows.iter().map(|row| row.id).collect();
        assert_eq!(ids, [2, 3, 1]);
        assert_eq!([shown.rows[0].colour, shown.rows[1].colour, shown.rows[2].colour], [GREEN, COLOURS[0], COLOURS[1]]);
        assert!(shown.rows[0].bars[0].level > shown.ground && shown.rows[1].bars[0].level < shown.ground);
        assert_eq!(shown.rows[2].bars[6].text, format!("Loisirs : {}", euro(-991)));
        assert_eq!((shown.titles[6].as_str(), shown.months[6].as_str()), ("juillet 2026", "juil"));
        assert!(!shown.rows[2].bars[1].filled);
        assert_eq!(shown.rows[1].total, format!("Loyer : {}", euro(-9_600)));
        // Le sol est une graduation, et tout tient dans le cube.
        assert!(shown.ticks.iter().any(|(level, _)| *level == shown.ground));
        assert!(shown.rows.iter().flat_map(|row| &row.bars).all(|bar| (0.0..=1.0).contains(&bar.level)));
    }

    #[test]
    fn one_side_alone_rises_from_the_floor() {
        let mut courses = [-100; 12];
        courses[4] = 30;
        let found = matrix(vec![row(1, "Courses", courses), row(2, "Salaire", [2_000; 12])]);
        let shown = drawn(&found, None, Axis::Category, Shown::Only(Side::Spending));
        assert_eq!(shown.rows.len(), 1);
        assert_eq!(shown.rows[0].bars[0].text, format!("Courses : {}", euro(100)));
        assert!(shown.rows[0].bars[0].level > shown.ground && shown.rows[0].bars[4].level < shown.ground);
        assert_eq!(shown.rows[0].colour, COLOURS[0]);
        let none = drawn(&matrix(vec![]), None, Axis::Category, Shown::Only(Side::Earning));
        assert_eq!(none.empty.as_deref(), Some("Aucun gain sur cette année."));
    }

    #[test]
    fn twelve_rows_then_the_others() {
        let many = (1..=20).map(|rank| row(rank, &format!("Poste {rank}"), [-10 * (21 - rank); 12])).collect();
        let shown = drawn(&matrix(many), None, Axis::Category, Shown::All);
        assert_eq!(shown.rows.len(), 13);
        let last = shown.rows.last().unwrap();
        assert_eq!((last.id, last.name.as_str()), (OTHERS, "Autres (8)"));
        assert_eq!(last.bars[0].text, format!("Autres (8) : {}", euro(-360)));
    }

    #[test]
    fn the_other_statistics_are_ready() {
        // « Virement » porte le salaire et le loyer : net dans « Tout », comme
        // le tableau, et chacun de son côté.
        let whole = matrix(vec![row(1, "Virement", [1_200; 12])]);
        let debits = matrix(vec![row(1, "Virement", [-800; 12])]);
        let credits = matrix(vec![row(1, "Virement", [2_000; 12])]);
        let sides = Some(Apart { debits: &debits, credits: &credits });
        let first = |shown| drawn(&whole, sides, Axis::PaymentMode, shown).rows[0].bars[0].text.clone();
        assert_eq!(first(Shown::All), format!("Virement : {}", euro(1_200)));
        assert_eq!(first(Shown::Only(Side::Spending)), format!("Virement : {}", euro(800)));
        assert_eq!(first(Shown::Only(Side::Earning)), format!("Virement : {}", euro(2_000)));
        // « Sans projet » reste dehors tant qu'on ne le demande pas.
        let projects = matrix(vec![row(1, "Cuisine", [-50; 12]), row(0, "Sans projet", [-900; 12])]);
        let shown = drawn(&projects, None, Axis::Project, Shown::All);
        assert_eq!(shown.unclassified, Some(("Sans projet".to_string(), false)));
        assert_eq!(shown.rows.len(), 1);
        assert_eq!(shown.rows[0].colour, COLOURS[0]);
    }
}
