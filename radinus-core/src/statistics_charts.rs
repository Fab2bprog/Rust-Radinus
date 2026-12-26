//! « Graphiques » — la matrice d'une statistique, dessinée.
//!
//! Demandé par Fabrice le 25/12/2026 : « visualiser le tableau statistiques
//! sous forme graphique, avec des courbes, des graphiques en barres… je veux
//! que ça soit beau et très professionnel ».
//!
//! **Un seul code pour les sept statistiques** (sa demande aussi). Ce module
//! reçoit une [`Matrix`] — des noms, douze mois, un total — et ne sait pas
//! s'il s'agit de catégories, de tiers ou de projets.
//!
//! **Les mêmes chiffres que le tableau.** Rien n'est recompté. Catégories,
//! postes budgétaires et tiers : une ligne dont le total de l'année est négatif
//! est une dépense, une ligne au total positif est un gain. Un remboursement diminue donc sa catégorie, comme dans la
//! colonne Total ; un virement entre deux comptes choisis s'annule et
//! n'apparaît pas. Dépenses et gains additionnés font la case Total de la
//! ligne Somme, au centime.
//!
//! **Quatre statistiques mêlent les deux sur une même ligne** : le moyen de
//! paiement « Virement » porte le salaire et le loyer, « Vérifiée » porte tout.
//! Leur total ne dit ni l'un ni l'autre. Là ([`apart`]), les dépenses sont le
//! tableau avec le seul interrupteur Débits, les gains celui avec le seul
//! interrupteur Crédits — ce que fait déjà le tableau de bord.
//!
//! **Huit couleurs, jamais une neuvième.** Les huit plus gros montants ont
//! chacun la leur, le reste se fond dans « Autres », en gris ; le classement,
//! lui, les nomme tous. Les huit et leur ordre ont été choisis au calcul :
//! deux voisines restent distinctes pour un œil daltonien, en clair comme en
//! sombre (`theme-dark.css` porte leurs doubles).

use crate::i18n::{self, Language};
use crate::loan_charts::{
    axes, bounds_of, escape, euros, hover_columns, named, ring_slice, svg_open, text, ticks, Frame, HoverPoint,
    HoverRow, GREEN, INK, MUTED, NAVY, ORANGE, RED,
};
use crate::money;
use crate::statistics::{Axis, Matrix, UNCLASSIFIED};

/// Les huit couleurs, dans l'ordre où elles se donnent.
pub const COLOURS: [&str; 8] =
    ["#1f6fb2", "#ef7d3b", "#12a88b", "#e5a91a", "#dd6d9f", "#2f8a3c", "#6f55d0", "#dc4c4c"];
/// Le gris de « Autres », et de tout ce qui n'a pas sa couleur.
pub const OTHER_COLOUR: &str = "#a3aeb8";
/// La clef de la part « Autres », à côté des clefs de la base.
pub const OTHERS: i64 = -1;

/// Ce qu'on regarde : les deux ne se mélangent pas dans un anneau.
#[derive(Debug, Clone, Copy, PartialEq, Eq, Default)]
pub enum Side {
    #[default]
    Spending,
    Earning,
}

impl Side {
    pub fn from_key(key: &str) -> Option<Side> {
        match key {
            "spending" => Some(Side::Spending),
            "earning" => Some(Side::Earning),
            _ => None,
        }
    }

    /// Le mot de Radinus, celui du tableau de bord.
    fn word(self) -> &'static str {
        match self {
            Side::Spending => "dashboard-spending",
            Side::Earning => "dashboard-earning",
        }
    }

    /// Une dépense se montre en positif : dans l'anneau des dépenses, c'est
    /// la taille qui compte.
    fn sign(self) -> i64 {
        match self {
            Side::Spending => -1,
            Side::Earning => 1,
        }
    }

    pub(crate) fn holds(self, row: &Line) -> bool {
        row.total * self.sign() > 0
    }
}

/// Si les dépenses et les gains de cet axe se lisent séparément, parce que ses
/// lignes portent les deux à la fois.
pub fn apart(axis: Axis) -> bool {
    match axis {
        Axis::Category | Axis::BudgetLine | Axis::Payee => false,
        Axis::Assignment | Axis::PaymentMode | Axis::Project | Axis::Verification => true,
    }
}

/// Une ligne à dessiner : un nom, ses colonnes, son total.
#[derive(Debug, Clone, PartialEq)]
pub struct Line {
    pub id: i64,
    pub label: String,
    pub slots: Vec<i64>,
    pub total: i64,
}

/// **Ce qui se dessine** : des lignes, sur autant de colonnes qu'il en faut —
/// les douze mois d'une matrice, ou les jours d'une zone (`statistics_period`).
#[derive(Debug, Clone, PartialEq)]
pub struct Table {
    pub rows: Vec<Line>,
    pub sum: Vec<i64>,
    /// Les colonnes où quelque chose a bougé.
    pub filled: Vec<bool>,
    pub cumulative: Vec<i64>,
    pub total: i64,
}

impl Table {
    pub fn new(rows: Vec<Line>, filled: Vec<bool>) -> Table {
        let sum: Vec<i64> = (0..filled.len()).map(|slot| rows.iter().map(|row| row.slots[slot]).sum()).collect();
        let mut running = 0;
        let cumulative = sum
            .iter()
            .map(|value| {
                running += value;
                running
            })
            .collect();
        Table { rows, total: sum.iter().sum(), sum, filled, cumulative }
    }

    pub fn has_data(&self) -> bool {
        self.filled.iter().any(|filled| *filled)
    }
}

impl From<&Matrix> for Table {
    fn from(matrix: &Matrix) -> Table {
        let rows = matrix
            .rows
            .iter()
            .map(|row| Line { id: row.id, label: row.label.clone(), slots: row.months.to_vec(), total: row.total })
            .collect();
        Table::new(rows, matrix.sum_filled.to_vec())
    }
}

/// La durée d'une colonne. Son nom choisit les mots : « Jour par jour ».
#[derive(Debug, Clone, Copy, PartialEq, Eq)]
pub enum Step {
    Day,
    Week,
    Month,
    Year,
}

impl Step {
    fn key(self) -> &'static str {
        match self {
            Step::Day => "day",
            Step::Week => "week",
            Step::Month => "month",
            Step::Year => "year",
        }
    }
}

/// Les colonnes : ce qu'on lit dessous, et ce que dit la bulle.
#[derive(Debug, Clone, PartialEq)]
pub struct Slots {
    pub step: Step,
    pub labels: Vec<String>,
    pub titles: Vec<String>,
    /// Le mot sous le total de l'anneau, après « Dépenses » ; ou rien.
    pub caption: String,
    /// Une année entière, ou une période quelconque.
    pub whole_year: bool,
}

/// Les débits seuls et les crédits seuls, pour un axe qui les mêle.
#[derive(Debug)]
pub struct Apart<'a, T = Matrix> {
    pub debits: &'a T,
    pub credits: &'a T,
}

// Deux références : elles se copient, quoi qu'elles montrent.
impl<T> Clone for Apart<'_, T> {
    fn clone(&self) -> Self {
        *self
    }
}
impl<T> Copy for Apart<'_, T> {}

/// Une demande de la fenêtre.
#[derive(Debug, Clone, Copy)]
pub struct Request {
    pub axis: Axis,
    pub year: i32,
    pub side: Side,
    /// L'élément mis en valeur, ou [`OTHERS`]. Inconnu de cette année ou de ce
    /// côté, il est oublié.
    pub focus: Option<i64>,
    /// Par projet, si « Sans projet » entre dans les dessins. Presque tout y
    /// est, et les vrais projets n'y seraient qu'un trait.
    pub unclassified: bool,
}

#[derive(Debug, Clone, PartialEq, Eq, serde::Serialize)]
pub struct Tile {
    pub label: String,
    pub value: String,
    /// `spending`, `earning`, ou rien.
    pub tone: &'static str,
}

/// **Tout ce que la fenêtre montre**, écrit et dessiné.
#[derive(Debug, Clone, PartialEq, Eq, serde::Serialize)]
pub struct View {
    pub tiles: Vec<Tile>,
    /// Rien de ce côté-là : la phrase qui le dit, à la place de l'anneau et du
    /// classement.
    pub empty: Option<String>,
    pub share: String,
    pub ranking: String,
    pub months_title: String,
    pub months: String,
    pub year: String,
    /// Le nom de l'élément mis en valeur, et sa clef.
    pub focus: Option<(i64, String)>,
    /// La ligne « Sans projet », quand on peut la montrer ou la cacher, et si
    /// elle est montrée.
    pub unclassified: Option<(String, bool)>,
}

/// Un élément d'un dessin : une couleur, un nom, ses colonnes.
#[derive(Debug, Clone)]
pub(crate) struct Series {
    pub id: i64,
    pub label: String,
    pub colour: &'static str,
    pub total: i64,
    pub slots: Vec<i64>,
}

/// Le nom d'un mois et l'année : « mars 2026 ».
pub(crate) fn month_of(language: Language, year: i32, month: usize) -> String {
    let number = u32::try_from(month + 1).unwrap_or(1);
    crate::domain::NaiveDate::from_ymd_opt(year, number, 1)
        .map(|day| i18n::month_and_year(language, day))
        .unwrap_or_default()
}

/// « 22,4 % ». Une part trop petite pour s'écrire se dit « < 0,1 % ».
fn share_text(part: i64, whole: i64, language: Language) -> String {
    if whole <= 0 {
        return String::new();
    }
    let share = part as f64 / whole as f64 * 100.0;
    let (_, decimal) = money::separators(language);
    let write = |value: f64| {
        let number = format!("{value:.1}").replace('.', &decimal.to_string());
        i18n::message_of(language, "loan-percent", &[("value", &number)], &[])
    };
    if part > 0 && share < 0.05 { format!("< {}", write(0.1)) } else { write(share) }
}

/// Un nom trop long pour sa place ; l'info-bulle le dit en entier.
pub(crate) fn shorten(label: &str, most: usize) -> String {
    if label.chars().count() <= most {
        return label.to_string();
    }
    let kept: String = label.chars().take(most - 1).collect();
    format!("{}…", kept.trim_end())
}

/// Une vérification garde les couleurs que Radinus lui donne partout.
pub(crate) fn colour_of(axis: Axis, row: &Line, rank: usize) -> &'static str {
    match (axis, row.id) {
        (Axis::Verification, 1) => INK,
        (Axis::Verification, 2) => GREEN,
        (Axis::Verification, 3) => ORANGE,
        (Axis::Verification, _) => RED,
        _ => COLOURS.get(rank).copied().unwrap_or(OTHER_COLOUR),
    }
}

/// Tous les éléments de ce côté, du plus gros au plus petit.
pub(crate) fn ranked(rows: &[Line], axis: Axis, side: Side) -> Vec<Series> {
    let mut rows: Vec<&Line> = rows.iter().filter(|row| side.holds(row)).collect();
    rows.sort_by(|one, other| {
        other.total.abs().cmp(&one.total.abs()).then_with(|| one.label.cmp(&other.label))
    });
    rows.iter()
        .enumerate()
        .map(|(rank, row)| Series {
            id: row.id,
            label: row.label.clone(),
            colour: colour_of(axis, row, rank),
            total: row.total * side.sign(),
            slots: row.slots.iter().map(|value| value * side.sign()).collect(),
        })
        .collect()
}

/// Les `kept` premiers, puis « Autres (12) ». Un seul reste garde son nom.
pub(crate) fn grouped(all: &[Series], kept: usize, language: Language) -> Vec<Series> {
    let mut shown: Vec<Series> = all.iter().take(kept).cloned().collect();
    let rest = all.get(kept..).unwrap_or_default();
    match rest {
        [] => {}
        [only] => shown.push(only.clone()),
        _ => shown.push(Series {
            id: OTHERS,
            label: i18n::message_of(language, "charts-others", &[], &[("count", rest.len() as i64)]),
            colour: OTHER_COLOUR,
            total: rest.iter().map(|one| one.total).sum(),
            slots: (0..rest[0].slots.len()).map(|slot| rest.iter().map(|one| one.slots[slot]).sum()).collect(),
        }),
    }
    shown
}

/// Ce que la fenêtre lit sur une marque : à quoi elle mène, et sa bulle.
fn mark(series: &Series, whole: i64, language: Language) -> String {
    let amount = money::format(series.total, language);
    let share = share_text(series.total, whole, language);
    let tip = serde_json::json!([series.label, [[series.colour, amount], ["", share]]]);
    format!(
        "data-focus=\"{}\" data-tip=\"{}\" tabindex=\"0\" role=\"button\" aria-label=\"{}\"",
        series.id,
        escape(&tip.to_string()),
        escape(&format!("{} — {amount} — {share}", series.label))
    )
}

/// Ce qui n'est pas mis en valeur pâlit.
fn faded(shown: bool) -> &'static str {
    if shown { "" } else { " opacity=\"0.3\"" }
}

/// **Où part l'argent ?** L'anneau et sa légende.
fn share_chart(series: &[Series], request: &Request, slots: &Slots, lit: Option<i64>, language: Language) -> String {
    let (cx, cy, outer, inner) = (150.0, 150.0, 132.0, 88.0);
    let mut out = svg_open(620.0, 300.0, "charts__svg");
    let whole: i64 = series.iter().map(|one| one.total).sum();
    let mut from = 0.0;
    for one in series {
        let sweep = one.total as f64 / whole.max(1) as f64 * 360.0;
        out.push_str(&format!(
            "<g class=\"charts__mark\" {}{}><path d=\"{}\" fill=\"{}\" stroke=\"#ffffff\" stroke-width=\"2\"/></g>",
            mark(one, whole, language),
            faded(lit.is_none_or(|id| id == one.id)),
            ring_slice(cx, cy, outer, inner, from, from + sweep),
            one.colour
        ));
        from += sweep;
    }
    // Au centre : le tout, ou la part mise en valeur.
    let word = i18n::text(language, request.side.word());
    let (figure, caption) = match series.iter().find(|one| lit == Some(one.id)) {
        Some(one) => (share_text(one.total, whole, language), euros(one.total, language)),
        None => (euros(whole, language), format!("{word} {}", slots.caption).trim_end().to_string()),
    };
    out.push_str(&text(cx, cy + 4.0, 24.0, INK, "middle", "bold", &figure));
    out.push_str(&text(cx, cy + 25.0, 12.5, MUTED, "middle", "normal", &caption));
    // La légende, à droite : elle se clique comme l'anneau.
    let step = 30.0;
    let top = 150.0 - series.len() as f64 * step / 2.0;
    for (rank, one) in series.iter().enumerate() {
        let y = top + rank as f64 * step;
        out.push_str(&format!(
            "<g class=\"charts__mark\" {}{}>\
             <rect class=\"charts__hit\" x=\"312\" y=\"{y:.1}\" width=\"304\" height=\"{step}\" rx=\"6\" fill=\"transparent\"/>\
             <rect x=\"322\" y=\"{:.1}\" width=\"12\" height=\"12\" rx=\"3\" fill=\"{}\"/>{}{}</g>",
            mark(one, whole, language),
            faded(lit.is_none_or(|id| id == one.id)),
            y + 9.0,
            one.colour,
            text(344.0, y + 19.5, 13.5, INK, "start", "normal", &shorten(&one.label, 28)),
            text(608.0, y + 19.5, 13.5, INK, "end", "bold", &share_text(one.total, whole, language)),
        ));
    }
    out.push_str("</svg>");
    out
}

/// **Le classement**, du plus gros au plus petit, sans rien regrouper.
fn ranking_chart(all: &[Series], lit: impl Fn(&Series) -> bool, language: Language) -> String {
    let (width, step, left, right) = (620.0, 30.0, 190.0, 476.0);
    let mut out = svg_open(width, all.len() as f64 * step + 4.0, "charts__svg");
    let whole: i64 = all.iter().map(|one| one.total).sum();
    let most = all.first().map_or(1, |one| one.total).max(1);
    for (rank, one) in all.iter().enumerate() {
        let y = rank as f64 * step + 2.0;
        let length = (one.total as f64 / most as f64 * (right - left)).max(2.0);
        let round = (length / 2.0).min(4.0);
        out.push_str(&format!(
            "<g class=\"charts__mark\" {}{}>\
             <rect class=\"charts__hit\" x=\"2\" y=\"{y:.1}\" width=\"{}\" height=\"{step}\" rx=\"6\" fill=\"transparent\"/>\
             {}<path d=\"M {left} {:.1} H {:.1} a {round:.1} {round:.1} 0 0 1 {round:.1} {round:.1} V {:.1} \
             a {round:.1} {round:.1} 0 0 1 -{round:.1} {round:.1} H {left} Z\" fill=\"{}\"/>{}{}</g>",
            mark(one, whole, language),
            faded(lit(one)),
            width - 4.0,
            text(10.0, y + 19.5, 13.5, INK, "start", "normal", &shorten(&one.label, 24)),
            y + 7.0,
            left + length - round,
            y + 23.0 - round,
            one.colour,
            text(left + length + 8.0, y + 19.5, 13.0, INK, "start", "bold", &euros(one.total, language)),
            text(width - 10.0, y + 19.5, 12.5, MUTED, "end", "normal", &share_text(one.total, whole, language)),
        ));
    }
    out.push_str("</svg>");
    out
}

/// Le cadre des deux graphiques de l'année.
fn year_frame(values: impl Iterator<Item = i64>, top: f64) -> (Frame, Vec<i64>) {
    let (low, high) = bounds_of(values);
    let air = (high - low) / 16;
    let graduations = ticks(if low < 0 { low - air } else { 0 }, high + air);
    let frame = Frame {
        left: 80.0,
        right: 670.0,
        top,
        bottom: 280.0,
        low: graduations.first().copied().unwrap_or(low),
        high: graduations.last().copied().unwrap_or(high),
    };
    (frame, graduations)
}

const YEAR_SIZE: (f64, f64) = (680.0, 312.0);

/// La largeur d'une colonne et de l'espace qui l'entoure, pour `count`
/// colonnes.
fn slot_width(frame: &Frame, count: usize) -> f64 {
    (frame.right - frame.left) / count.max(1) as f64
}

fn column_at(frame: &Frame, slot: usize, count: usize) -> f64 {
    frame.left + slot_width(frame, count) * (slot as f64 + 0.5)
}

/// La largeur d'une barre : la moitié de sa place, sans devenir un pavé quand
/// il y en a peu.
fn bar_width(frame: &Frame, count: usize) -> f64 {
    (slot_width(frame, count) * 0.53).min(if count < 12 { 40.0 } else { 26.0 })
}

/// Une barre entre deux valeurs, le bout arrondi du côté opposé à l'axe.
/// `gap` : le filet qui la sépare de celle qu'elle touche.
fn bar(frame: &Frame, (middle, wide): (f64, f64), from: i64, to: i64, ends: bool, gap: bool, colour: &str) -> String {
    let (base, tip) = (frame.y(from), frame.y(to));
    let up = tip < base;
    let height = (base - tip).abs();
    let gap = if gap && height > 4.0 { 2.0 } else { 0.0 };
    let base = if up { base - gap } else { base + gap };
    let height = (base - tip).abs();
    let (left, right) = (middle - wide / 2.0, middle + wide / 2.0);
    let round = if ends { height.min(4.0).min(wide / 2.0) } else { 0.0 };
    let turn = if up { round } else { -round };
    let sweep = i32::from(up);
    format!(
        "<path d=\"M {left:.1} {base:.1} V {:.1} a {round:.1} {round:.1} 0 0 {sweep} {round:.1} {:.1} H {:.1} \
         a {round:.1} {round:.1} 0 0 {sweep} {round:.1} {turn:.1} V {base:.1} Z\" fill=\"{colour}\"/>",
        tip + turn,
        -turn,
        right - round,
    )
}

/// Les mois, abrégés pour tenir sous leur colonne.
pub(crate) fn short_months(names: &[String; 12], language: Language) -> [String; 12] {
    // L'arabe et l'hébreu n'abrègent pas leurs mois.
    if matches!(language, Language::Arabic | Language::Hebrew) {
        return names.clone();
    }
    std::array::from_fn(|month| {
        let name = &names[month];
        // Trois lettres suffisent à reconnaître un mois — sauf juin et
        // juillet, en français, qui n'en diffèrent qu'à la quatrième.
        let short: String = name.chars().take(if name.chars().count() == 4 { 4 } else { 3 }).collect();
        if names.iter().filter(|other| other.starts_with(&short)).count() > 1 {
            name.chars().take(4).collect()
        } else {
            short
        }
    })
}

/// Les douze colonnes d'une année.
pub(crate) fn slots_of_year(year: i32, names: &[String; 12], language: Language) -> Slots {
    Slots {
        step: Step::Month,
        labels: short_months(names, language).to_vec(),
        titles: (0..12).map(|month| month_of(language, year, month)).collect(),
        caption: year.to_string(),
        whole_year: true,
    }
}

fn slot_labels(out: &mut String, frame: &Frame, slots: &Slots, language: Language) {
    let size = if matches!(language, Language::Arabic | Language::Hebrew) { 11.5 } else { 12.0 };
    let count = slots.labels.len();
    // Une douzaine de noms tiennent sous le dessin ; au-delà, il en saute.
    for (slot, name) in slots.labels.iter().enumerate().step_by(count.div_ceil(12).max(1)) {
        out.push_str(&text(column_at(frame, slot, count), frame.bottom + 22.0, size, MUTED, "middle", "normal", name));
    }
}

/// **Mois par mois** — ou jour par jour : des colonnes empilées, ou l'élément mis en valeur
/// tout seul, avec sa moyenne.
fn slots_chart(
    series: &[Series],
    alone: Option<&Series>,
    request: &Request,
    living: usize,
    slots: &Slots,
    language: Language,
) -> String {
    let count = slots.titles.len();
    let drawn: Vec<&Series> = match alone {
        Some(one) => vec![one],
        None => series.iter().collect(),
    };
    let part = |slot: usize, above: bool| -> i64 {
        drawn.iter().map(|one| one.slots[slot]).filter(|value| (*value > 0) == above).sum()
    };
    let (frame, graduations) = year_frame((0..count).flat_map(|slot| [part(slot, true), part(slot, false)]), 16.0);
    let mut out = svg_open(YEAR_SIZE.0, YEAR_SIZE.1, "charts__svg");
    axes(&mut out, &frame, &graduations, language);
    let mut points = Vec::with_capacity(count);
    for slot in 0..count {
        let middle = column_at(&frame, slot, count);
        for above in [true, false] {
            let stack: Vec<&&Series> = drawn
                .iter()
                .filter(|one| one.slots[slot] != 0 && (one.slots[slot] > 0) == above)
                .collect();
            let mut from = 0;
            for (rank, one) in stack.iter().enumerate() {
                let to = from + one.slots[slot];
                out.push_str(&format!("<g data-focus=\"{}\">", one.id));
                out.push_str(&bar(&frame, (middle, bar_width(&frame, count)), from, to, rank + 1 == stack.len(), rank > 0, one.colour));
                out.push_str("</g>");
                from = to;
            }
        }
        // La bulle : la colonne, son total, puis chaque élément, le plus gros
        // d'abord.
        let mut inside: Vec<&&Series> = drawn.iter().filter(|one| one.slots[slot] != 0).collect();
        inside.sort_by_key(|one| -one.slots[slot]);
        let total: i64 = drawn.iter().map(|one| one.slots[slot]).sum();
        let mut rows = Vec::new();
        if alone.is_none() || inside.is_empty() {
            rows.push(HoverRow::said("", named(language, request.side.word(), total)));
        }
        rows.extend(inside.iter().map(|one| {
            let colon = i18n::colon(language);
            HoverRow::said(
                one.colour,
                format!("{}{colon}{}", one.label, money::format(one.slots[slot], language)),
            )
        }));
        points.push(HoverPoint { x: middle, title: slots.titles[slot].clone(), rows });
    }
    if let Some(one) = alone {
        let average = one.total / i64::try_from(living.max(1)).unwrap_or(1);
        let y = frame.y(average);
        out.push_str(&format!(
            "<line x1=\"{}\" y1=\"{y:.1}\" x2=\"{}\" y2=\"{y:.1}\" stroke=\"{MUTED}\" stroke-width=\"1.5\" stroke-dasharray=\"6 4\"/>",
            frame.left, frame.right
        ));
        let words = i18n::message_of(language, "charts-average", &[("amount", &money::format(average, language))], &[]);
        out.push_str(&halo(frame.right, y - 7.0, "end", &words));
    }
    slot_labels(&mut out, &frame, slots, language);
    out.push_str(&hover_columns(&frame, &points, slot_width(&frame, count)));
    out.push_str("</svg>");
    out
}

/// Un mot posé sur le dessin, cerné de papier pour se lire par-dessus une
/// barre.
fn halo(x: f64, y: f64, anchor: &str, words: &str) -> String {
    let word = escape(words);
    format!(
        "<text x=\"{x:.1}\" y=\"{y:.1}\" font-size=\"12\" font-weight=\"bold\" text-anchor=\"{anchor}\" \
         fill=\"none\" stroke=\"#ffffff\" stroke-width=\"4\" stroke-linejoin=\"round\">{word}</text>\
         <text x=\"{x:.1}\" y=\"{y:.1}\" font-size=\"12\" font-weight=\"bold\" text-anchor=\"{anchor}\" \
         fill=\"{INK}\">{word}</text>"
    )
}

/// **Le fil de l'année** : les gains au-dessus de l'axe, les dépenses dessous,
/// et le cumul qui passe au travers.
fn year_chart(
    table: &Table,
    earned: &[i64],
    spent: &[i64],
    slots: &Slots,
    language: Language,
) -> String {
    let count = slots.titles.len();
    let wide = |frame: &Frame| bar_width(frame, count);
    let (frame, graduations) =
        year_frame(earned.iter().chain(spent).chain(&table.cumulative).copied(), 44.0);
    let mut out = svg_open(YEAR_SIZE.0, YEAR_SIZE.1, "charts__svg");
    axes(&mut out, &frame, &graduations, language);
    let mut left = frame.left;
    for (colour, key) in
        [(GREEN, "dashboard-earning"), (RED, "dashboard-spending"), (NAVY, "statistics-cumulative")]
    {
        let word = i18n::text(language, key);
        out.push_str(&format!(
            "<rect x=\"{left:.1}\" y=\"11\" width=\"12\" height=\"12\" rx=\"3\" fill=\"{colour}\"/>"
        ));
        out.push_str(&text(left + 19.0, 21.5, 13.0, INK, "start", "normal", &word));
        left += 52.0 + word.chars().count() as f64 * 7.6;
    }
    for slot in 0..count {
        for (value, colour) in [(earned[slot], GREEN), (spent[slot], RED)] {
            if value != 0 {
                out.push_str(&bar(&frame, (column_at(&frame, slot, count), wide(&frame)), 0, value, true, false, colour));
            }
        }
    }
    let dot = if count > 20 { 3 } else { 4 };
    // Le cumul : en plein jusqu'au dernier moment qui a vécu, en pointillés
    // au-delà, où le tableau ne fait que le reporter.
    let last = table.filled.iter().rposition(|filled| *filled).unwrap_or(count - 1);
    let at = |slot: usize| format!("{:.1} {:.1}", column_at(&frame, slot, count), frame.y(table.cumulative[slot]));
    let line = |out: &mut String, months: std::ops::RangeInclusive<usize>, dash: &str| {
        let path: Vec<String> = months.map(at).collect();
        if path.len() > 1 {
            out.push_str(&format!(
                "<path d=\"M {}\" fill=\"none\" stroke=\"{NAVY}\" stroke-width=\"2.4\" stroke-linejoin=\"round\" \
                 stroke-linecap=\"round\"{dash}/>",
                path.join(" L ")
            ));
        }
    };
    line(&mut out, 0..=last, "");
    line(&mut out, last..=count - 1, " stroke-dasharray=\"2 6\"");
    for (slot, value) in table.cumulative.iter().enumerate().take(last + 1) {
        out.push_str(&format!(
            "<circle cx=\"{:.1}\" cy=\"{:.1}\" r=\"{dot}\" fill=\"{NAVY}\" stroke=\"#ffffff\" stroke-width=\"2\"/>",
            column_at(&frame, slot, count),
            frame.y(*value)
        ));
    }
    slot_labels(&mut out, &frame, slots, language);
    let points: Vec<HoverPoint> = (0..count)
        .map(|slot| HoverPoint {
            x: column_at(&frame, slot, count),
            title: slots.titles[slot].clone(),
            rows: vec![
                HoverRow::said(GREEN, named(language, "dashboard-earning", earned[slot])),
                HoverRow::said(RED, named(language, "dashboard-spending", spent[slot])),
                HoverRow::said("", named(language, "charts-difference", table.sum[slot])),
                HoverRow::on(
                    frame.y(table.cumulative[slot]),
                    NAVY,
                    named(language, "statistics-cumulative", table.cumulative[slot]),
                ),
            ],
        })
        .collect();
    out.push_str(&hover_columns(&frame, &points, slot_width(&frame, count)));
    out.push_str("</svg>");
    out
}

/// « Sans projet », dedans ou dehors. Il ne se cache que s'il reste de quoi
/// dessiner. Rend son nom et s'il est montré, ou rien quand la question ne se
/// pose pas.
pub(crate) fn leave_out(rows: &mut Vec<Line>, axis: Axis, wanted: bool) -> Option<(String, bool)> {
    if axis != Axis::Project || rows.iter().all(|row| row.id == UNCLASSIFIED) {
        return None;
    }
    let label = rows.iter().find(|row| row.id == UNCLASSIFIED)?.label.clone();
    if !wanted {
        rows.retain(|row| row.id != UNCLASSIFIED);
    }
    Some((label, wanted))
}

/// **La fenêtre entière**, pour cette matrice et cette demande. `sides` pour un
/// axe qui mêle dépenses et gains ([`apart`]).
pub fn view(
    matrix: &Matrix,
    sides: Option<Apart>,
    request: &Request,
    names: &[String; 12],
    language: Language,
) -> View {
    let parts = sides.map(|sides| (Table::from(sides.debits), Table::from(sides.credits)));
    let sides = parts.as_ref().map(|(debits, credits)| Apart { debits, credits });
    drawn(&Table::from(matrix), sides, request, &slots_of_year(request.year, names, language), language)
}

/// La même, sur des colonnes quelconques : une zone tracée (`statistics_period`)
/// n'a pas douze mois.
pub fn drawn(
    table: &Table,
    sides: Option<Apart<Table>>,
    request: &Request,
    slots: &Slots,
    language: Language,
) -> View {
    let (losses, profits): (Vec<Line>, Vec<Line>) = match sides {
        Some(sides) => (sides.debits.rows.clone(), sides.credits.rows.clone()),
        None => table.rows.iter().cloned().partition(|row| row.total <= 0),
    };
    let by_slot = |rows: &[Line]| -> Vec<i64> {
        (0..table.sum.len()).map(|slot| rows.iter().map(|row| row.slots[slot]).sum()).collect()
    };
    let (spent_by_slot, earned_by_slot) = (by_slot(&losses), by_slot(&profits));

    let mut chosen = match request.side {
        Side::Spending => losses,
        Side::Earning => profits,
    };
    chosen.retain(|row| request.side.holds(row));
    let unclassified = leave_out(&mut chosen, request.axis, request.unclassified);

    let all = ranked(&chosen, request.axis, request.side);
    let series = grouped(&all, COLOURS.len(), language);
    let inside = |id: i64| series.iter().any(|one| one.id == id);
    // L'élément mis en valeur ; caché dans « Autres », c'est cette part que
    // l'anneau montre.
    let alone: Option<&Series> = request
        .focus
        .and_then(|id| all.iter().find(|one| one.id == id).or_else(|| series.iter().find(|one| one.id == id)));
    let lit = alone.map(|one| if inside(one.id) { one.id } else { OTHERS });
    let in_ranking = |one: &Series| match alone {
        None => true,
        Some(chosen) if chosen.id == OTHERS => !inside(one.id),
        Some(chosen) => chosen.id == one.id,
    };

    // Une moyenne par mois se prend sur les mois où quelque chose a bougé. Par
    // jour ou par semaine, un jour sans dépense compte : c'est la moyenne
    // depuis le début, jusqu'au dernier qui a vécu.
    let living = match slots.step {
        Step::Month | Step::Year => table.filled.iter().filter(|filled| **filled).count(),
        Step::Day | Step::Week => table.filled.iter().rposition(|filled| *filled).map_or(0, |last| last + 1),
    };
    let (earned, spent): (i64, i64) = (earned_by_slot.iter().sum(), -spent_by_slot.iter().sum::<i64>());
    let tile = |key: &str, value: i64, tone| Tile {
        label: i18n::text(language, key),
        value: money::format(value, language),
        tone,
    };
    let average = spent / i64::try_from(living.max(1)).unwrap_or(1);
    let step = slots.step.key();
    let tiles = vec![
        tile("dashboard-spending", spent, "spending"),
        tile("dashboard-earning", earned, "earning"),
        tile("charts-difference", table.total, if table.total < 0 { "spending" } else { "earning" }),
        Tile {
            label: i18n::about(language, "charts-average-spending", step),
            value: money::format(average, language),
            tone: "",
        },
    ];

    let nothing = all.is_empty();
    let word = match (request.side, slots.whole_year) {
        (Side::Spending, true) => "charts-no-spending",
        (Side::Earning, true) => "charts-no-earning",
        (Side::Spending, false) => "charts-period-no-spending",
        (Side::Earning, false) => "charts-period-no-earning",
    };
    View {
        tiles,
        empty: nothing.then(|| i18n::text(language, word)),
        share: if nothing { String::new() } else { share_chart(&series, request, slots, lit, language) },
        ranking: if nothing { String::new() } else { ranking_chart(&all, in_ranking, language) },
        months_title: match alone {
            Some(one) => i18n::message_of(language, "charts-steps-of", &[("label", &one.label), ("kind", step)], &[]),
            None => i18n::about(language, "charts-steps-title", step),
        },
        months: if nothing {
            String::new()
        } else {
            slots_chart(&series, alone, request, living, slots, language)
        },
        year: if table.has_data() {
            year_chart(table, &earned_by_slot, &spent_by_slot, slots, language)
        } else {
            String::new()
        },
        focus: alone.map(|one| (one.id, one.label.clone())),
        unclassified,
    }
}

#[cfg(test)]
mod tests {
    use super::*;
    use crate::statistics::MatrixRow;
    use crate::loan_charts::hovered;
    use crate::money::UNIT;

    fn names() -> [String; 12] {
        std::array::from_fn(|month| {
            ["janvier", "février", "mars", "avril", "mai", "juin", "juillet", "août", "septembre", "octobre", "novembre", "décembre"]
                [month]
                .to_string()
        })
    }

    /// Une matrice depuis des lignes « nom, douze mois en euros ».
    fn matrix(rows: &[(i64, &str, [i64; 12])]) -> Matrix {
        let rows: Vec<MatrixRow> = rows
            .iter()
            .map(|(id, label, months)| {
                let months = months.map(|value| value * UNIT);
                MatrixRow {
                    id: *id,
                    label: label.to_string(),
                    months,
                    filled: months.map(|value| value != 0),
                    total: months.iter().sum(),
                    total_filled: true,
                }
            })
            .collect();
        let sum: [i64; 12] = std::array::from_fn(|month| rows.iter().map(|row| row.months[month]).sum());
        let mut running = 0;
        Matrix {
            sum,
            sum_filled: std::array::from_fn(|month| rows.iter().any(|row| row.filled[month])),
            sum_total: sum.iter().sum(),
            cumulative: sum.map(|value| {
                running += value;
                running
            }),
            has_data: !rows.is_empty(),
            rows,
        }
    }

    fn each(value: i64) -> [i64; 12] {
        [value; 12]
    }

    fn asked(side: Side, focus: Option<i64>) -> Request {
        Request { axis: Axis::Category, year: 2026, side, focus, unclassified: true }
    }

    fn written(matrix: &Matrix, side: Side, focus: Option<i64>) -> View {
        view(matrix, None, &asked(side, focus), &names(), Language::French)
    }

    fn euro(value: i64) -> String {
        money::format(value * UNIT, Language::French)
    }

    #[test]
    fn the_tiles_add_up_to_the_table() {
        let mut courses = each(-100);
        courses[4] = 30; // Un mois de remboursement.
        let there_and_back = [-500, 500, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0];
        let found = matrix(&[(1, "Courses", courses), (2, "Salaire", each(2_000)), (3, "Virement", there_and_back)]);
        let shown = written(&found, Side::Spending, None);
        let values: Vec<&str> = shown.tiles.iter().map(|tile| tile.value.as_str()).collect();
        assert_eq!(values[..3], [euro(1_070), euro(24_000), euro(22_930)]);
        assert_eq!(found.sum_total, 22_930 * UNIT);
        // Le virement s'annule : ni dépense ni gain.
        assert!(!shown.share.contains("Virement") && !shown.ranking.contains("Virement"));
        // Mais son mois se voit dans le fil de l'année, comme dans le tableau.
        let year = hovered(&shown.year);
        assert_eq!(year.len(), 12);
        assert_eq!(year[0].0, "janvier 2026");
        assert_eq!(
            year[0].1,
            [
                format!("Gains : {}", euro(2_000)),
                format!("Dépenses : {}", euro(-600)),
                format!("Différence : {}", euro(1_400)),
                format!("Cumul : {}", euro(1_400))
            ]
        );
        assert_eq!(year[11].1[3], format!("Cumul : {}", euro(22_930)));
        // Le mois remboursé passe sous l'axe, et la bulle le dit.
        assert_eq!(hovered(&shown.months)[4].1[1], format!("Courses : {}", euro(-30)));
    }

    #[test]
    fn eight_colours_then_the_others() {
        let labels: Vec<String> = (1..=11).map(|rank| format!("Poste {rank}")).collect();
        let rows: Vec<(i64, &str, [i64; 12])> =
            labels.iter().enumerate().map(|(rank, label)| (rank as i64 + 1, label.as_str(), each(-120 + 10 * rank as i64))).collect();
        let shown = written(&matrix(&rows), Side::Spending, None);
        // L'anneau et sa légende : neuf parts. Le classement les nomme toutes.
        assert_eq!(shown.share.matches("class=\"charts__mark\"").count(), 18);
        assert!(shown.share.contains("Autres (3)") && !shown.share.contains("Poste 9"));
        assert_eq!(shown.ranking.matches("class=\"charts__mark\"").count(), 11);
        for colour in COLOURS {
            assert!(shown.ranking.contains(colour));
        }
        // Le mois : le total, huit postes et les autres, le tout exact.
        let month = &hovered(&shown.months)[0].1;
        assert_eq!(month.len(), 10);
        assert_eq!(month[0], format!("Dépenses : {}", euro(770)));
        assert!(month.contains(&format!("Autres (3) : {}", euro(90))));
        // Neuf lignes : la neuvième garde son nom.
        let nine = written(&matrix(&rows[..9]), Side::Spending, None);
        assert!(nine.share.contains("Poste 9") && !nine.share.contains("Autres"));
    }

    #[test]
    fn a_focus_dims_the_rest_and_draws_its_own_year() {
        let labels: Vec<String> = (1..=11).map(|rank| format!("Poste {rank}")).collect();
        let rows: Vec<(i64, &str, [i64; 12])> =
            labels.iter().enumerate().map(|(rank, label)| (rank as i64 + 1, label.as_str(), each(-120 + 10 * rank as i64))).collect();
        let found = matrix(&rows);
        let shown = written(&found, Side::Spending, Some(2));
        assert_eq!(shown.focus, Some((2, "Poste 2".to_string())));
        assert_eq!(shown.months_title, "Poste 2, mois par mois");
        assert_eq!(hovered(&shown.months)[0].1, [format!("Poste 2 : {}", euro(110))]);
        assert!(shown.months.contains(&escape(&format!("Moyenne : {}", euro(110)))));
        assert_eq!(shown.ranking.matches("opacity=\"0.3\"").count(), 10);
        // Un petit poste : l'anneau montre « Autres », le classement lui seul.
        let small = written(&found, Side::Spending, Some(10));
        assert_eq!(small.focus.unwrap().1, "Poste 10");
        assert_eq!(small.share.matches("opacity=\"0.3\"").count(), 16);
        assert_eq!(small.ranking.matches("opacity=\"0.3\"").count(), 10);
        // « Autres » : les trois, ensemble.
        let others = written(&found, Side::Spending, Some(OTHERS));
        assert_eq!(others.ranking.matches("opacity=\"0.3\"").count(), 8);
        assert_eq!(hovered(&others.months)[0].1, [format!("Autres (3) : {}", euro(90))]);
        // Inconnu de ce côté : oublié.
        assert_eq!(written(&found, Side::Spending, Some(77)).focus, None);
    }

    #[test]
    fn an_empty_side_says_so() {
        let found = matrix(&[(1, "Courses", each(-100))]);
        let shown = written(&found, Side::Earning, None);
        assert_eq!(shown.empty.as_deref(), Some("Aucun gain sur cette année."));
        assert!(shown.share.is_empty() && shown.months.is_empty() && !shown.year.is_empty());
        let bare = written(&matrix(&[]), Side::Spending, None);
        assert!(bare.empty.is_some() && bare.year.is_empty());
    }

    #[test]
    fn names_are_escaped_and_shortened_and_small_shares_are_written() {
        let found = matrix(&[
            (1, "Loyer <b>& charges</b> de la résidence principale", each(-100_000)),
            (2, "Timbre", [-1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0]),
        ]);
        let shown = written(&found, Side::Spending, None);
        assert!(!shown.share.contains("<b>"));
        assert!(shown.ranking.contains('…'));
        assert!(shown.share.contains("&lt; 0,1"));
    }

    #[test]
    fn a_verification_keeps_its_own_colours() {
        let found = matrix(&[(2, "Vérifiée", each(-10)), (4, "Contestée", each(-20))]);
        let request = Request { axis: Axis::Verification, ..asked(Side::Spending, None) };
        let shown = view(&found, None, &request, &names(), Language::French);
        assert!(shown.share.contains(GREEN) && shown.share.contains(RED) && !shown.share.contains(COLOURS[0]));
    }

    #[test]
    fn a_row_holding_both_shows_on_both_sides() {
        // « Virement » : le salaire et le loyer.
        let whole = matrix(&[(1, "Virement", each(1_200)), (2, "Carte", each(-300))]);
        let debits = matrix(&[(1, "Virement", each(-800)), (2, "Carte", each(-310))]);
        let credits = matrix(&[(1, "Virement", each(2_000)), (2, "Carte", each(10))]);
        let sides = Some(Apart { debits: &debits, credits: &credits });
        let ask = |side| Request { axis: Axis::PaymentMode, ..asked(side, None) };
        let spending = view(&whole, sides, &ask(Side::Spending), &names(), Language::French);
        let earning = view(&whole, sides, &ask(Side::Earning), &names(), Language::French);
        assert!(spending.ranking.contains("Virement") && earning.ranking.contains("Virement"));
        for shown in [&spending, &earning] {
            let values: Vec<&str> = shown.tiles.iter().map(|tile| tile.value.as_str()).collect();
            assert_eq!(values, [euro(13_320), euro(24_120), euro(10_800), euro(1_110)]);
            assert_eq!(
                hovered(&shown.year)[0].1[..3],
                [
                    format!("Gains : {}", euro(2_010)),
                    format!("Dépenses : {}", euro(-1_110)),
                    format!("Différence : {}", euro(900))
                ]
            );
        }
    }

    #[test]
    fn without_a_project_can_be_left_out() {
        let found = matrix(&[(1, "Vacances", each(-100)), (2, "Cuisine", each(-50)), (0, "Sans projet", each(-2_000))]);
        let ask = |unclassified, focus| Request { axis: Axis::Project, unclassified, ..asked(Side::Spending, focus) };
        let shown = |matrix, request| view(matrix, None, &request, &names(), Language::French);
        let left_out = shown(&found, ask(false, None));
        assert_eq!(left_out.unclassified, Some(("Sans projet".to_string(), false)));
        assert!(!left_out.share.contains("Sans projet") && left_out.share.contains("66,7"));
        assert_eq!(hovered(&left_out.months)[0].1[0], format!("Dépenses : {}", euro(150)));
        // Les chiffres du haut et le fil de l'année restent entiers.
        let whole = shown(&found, ask(true, None));
        assert!(whole.share.contains("Sans projet"));
        assert_eq!((&left_out.tiles, &left_out.year), (&whole.tiles, &whole.year));
        // Caché, il ne se suit pas.
        assert_eq!(shown(&found, ask(false, Some(0))).focus, None);
        // Seul, il se montre : une fenêtre vide n'apprendrait rien.
        let only = matrix(&[(0, "Sans projet", each(-10))]);
        let alone = shown(&only, ask(false, None));
        assert!(alone.unclassified.is_none() && alone.share.contains("Sans projet"));
        // Et ailleurs que dans les projets, la question ne se pose pas.
        let category = Request { axis: Axis::Category, ..ask(false, None) };
        assert!(shown(&found, category).share.contains("Sans projet"));
    }
}
