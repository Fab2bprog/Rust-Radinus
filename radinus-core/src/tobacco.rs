//! Tabac et vapotage — F49 (Fabrice, 22/12/2026, P-84).
//!
//! Ce que coûtent le tabac et le vapotage d'un foyer, ce qu'ils coûteraient
//! avec un objectif, et ce que change une augmentation de prix. **Un
//! calculateur** : il ne lit pas les comptes et n'écrit rien dans la base.
//!
//! Radinus ne propose aucun prix : ils dépendent de la marque, du pays et de
//! l'année, et la personne connaît le sien.
//!
//! # Le calcul
//!
//! - **Une ligne** est un produit, son prix, la personne qui le consomme, son
//!   rythme d'aujourd'hui et son objectif. Tout rythme se ramène à une seule
//!   notion : **combien d'achats par jour**. Dix cigarettes par jour d'un
//!   paquet de vingt font un demi-achat ; un paquet de tabac qui dure quatre
//!   jours, un quart.
//! - **Une année fait 365 jours, toujours** : le 29 février ne compte pas.
//!   Sans cela, la courbe d'une année bissextile finirait un jour plus haut
//!   que le montant annuel affiché à côté d'elle. Un mois est le douzième
//!   d'une année.
//! - **Aucune virgule flottante** : les quantités sont en millièmes, les prix
//!   en micro-unités, et l'arrondi ne se fait qu'une fois, à la fin de chaque
//!   ligne, au centime.

use crate::domain::NaiveDate;
use crate::i18n::{self, Language};
use crate::loan_charts::{self, axes, bounds_of, svg_open, text, ticks, Frame, HoverPoint, HoverRow};
use crate::money::{self, UNIT};
use crate::printing::{self, Failure};
use crate::sheets::{Sheet, SheetCell};
use std::collections::BTreeMap;
use time_compute::{Datelike, Days, Months};

/// L'horizon le plus long, en années.
pub const YEARS_LIMIT: u32 = 10;
/// Le prix le plus fort qu'un champ accepte.
pub const PRICE_LIMIT: i64 = 10_000 * UNIT;
/// Une unité des quantités : elles sont tenues en millièmes (2,5 → 2 500).
pub const MILLI: i64 = 1_000;
/// La plus grande quantité, et la plus longue durée en jours.
pub const QUANTITY_LIMIT: i64 = 1_000 * MILLI;
/// La plus forte hausse annuelle : 100 %, en millièmes de pour cent.
pub const YEARLY_RISE_LIMIT: i64 = 100 * MILLI;

const DAYS_A_YEAR: i64 = 365;

/// Une personne du foyer. Le nom est libre : un prénom, une initiale.
#[derive(Debug, Clone, PartialEq, Eq)]
pub struct Person {
    pub id: u32,
    pub name: String,
}

/// Ce qu'on achète. Le prix d'une ligne est celui d'**un achat**.
#[derive(Debug, Clone, Copy, PartialEq, Eq)]
pub enum Product {
    /// Des cigarettes toutes faites. `packs` : combien de paquets pour le
    /// prix saisi — 1, ou 10 pour une cartouche.
    Cigarettes { per_pack: u32, packs: u32 },
    /// Du tabac à rouler ou à tuber, un cigare, une pipe. `extras` : feuilles,
    /// filtres et tubes, par mois.
    Rolling { extras: i64 },
    /// Le liquide d'une cigarette électronique.
    Liquid,
    /// Ses résistances.
    Coils,
}

impl Product {
    /// Tabac ou vapotage : l'onglet, et la hausse annuelle qui s'applique.
    pub fn is_vaping(self) -> bool {
        matches!(self, Product::Liquid | Product::Coils)
    }
}

/// Par jour ou par semaine.
#[derive(Debug, Clone, Copy, PartialEq, Eq)]
pub enum Every {
    Day,
    Week,
}

impl Every {
    fn days(self) -> i128 {
        match self {
            Every::Day => 1,
            Every::Week => 7,
        }
    }
}

/// Un rythme, dans les mots de la personne. Quantités en millièmes.
#[derive(Debug, Clone, Copy, PartialEq, Eq)]
pub enum Pace {
    Cigarettes { count: i64, every: Every },
    Packs { count: i64, every: Every },
    /// Un achat dure tant de jours.
    Lasts { days: i64 },
}

/// L'objectif d'une ligne.
#[derive(Debug, Clone, Copy, PartialEq, Eq)]
pub enum Goal {
    Unchanged,
    Stop,
    At(Pace),
}

/// Une augmentation : le nouveau prix d'un achat, à partir d'un jour.
#[derive(Debug, Clone, Copy, PartialEq, Eq)]
pub struct Rise {
    pub from: NaiveDate,
    pub price: i64,
}

#[derive(Debug, Clone, PartialEq, Eq)]
pub struct Line {
    pub person: u32,
    pub product: Product,
    pub price: i64,
    /// `None` : pas consommé aujourd'hui — le vapotage de celui qui veut
    /// quitter la cigarette.
    pub today: Option<Pace>,
    pub goal: Goal,
    pub rises: Vec<Rise>,
}

/// L'achat de départ — la cigarette électronique elle-même. Il ne pèse que
/// sur l'objectif, le premier jour.
#[derive(Debug, Clone, Copy, PartialEq, Eq)]
pub struct Purchase {
    pub person: u32,
    pub amount: i64,
}

/// **L'étude** : tout ce que la personne a saisi.
#[derive(Debug, Clone, PartialEq, Eq)]
pub struct Study {
    /// Le jour de l'étude : les courbes en partent.
    pub start: NaiveDate,
    /// Aujourd'hui : les montants par an sont au prix de ce jour-là.
    pub now: NaiveDate,
    pub people: Vec<Person>,
    pub lines: Vec<Line>,
    pub purchases: Vec<Purchase>,
    /// La hausse supposée par an, en millièmes de pour cent, **après** la
    /// dernière augmentation saisie. Zéro : les prix ne bougent plus.
    pub tobacco_yearly_rise: i64,
    pub vaping_yearly_rise: i64,
}

/// Tout le foyer, ou une seule personne.
#[derive(Debug, Clone, Copy, PartialEq, Eq)]
pub enum Scope {
    Household,
    Person(u32),
}

impl Scope {
    fn holds(self, person: u32) -> bool {
        match self {
            Scope::Household => true,
            Scope::Person(id) => id == person,
        }
    }
}

/// Laquelle des deux courbes.
#[derive(Debug, Clone, Copy, PartialEq, Eq)]
pub enum Side {
    /// « Si je continue ».
    Today,
    /// « Avec mon objectif ».
    Goal,
}

/// Ce qui ne va pas dans une saisie.
#[derive(Debug, Clone, Copy, PartialEq, Eq)]
pub enum Fault {
    Price,
    /// Le nombre de cigarettes par paquet, ou de paquets par achat.
    Pack,
    Extras,
    TodayPace,
    GoalPace,
    /// Un prix impossible, ou deux augmentations le même jour.
    Rise,
    YearlyRise,
    Purchase,
    /// Une ligne ou un achat rattaché à une personne qui n'existe pas.
    Person,
}

/// La faute, et la ligne (ou l'achat) qui la porte quand il y en a une.
#[derive(Debug, Clone, Copy, PartialEq, Eq)]
pub struct Refusal {
    pub fault: Fault,
    pub index: Option<usize>,
}

/// Ce que coûte une consommation, au prix d'aujourd'hui.
#[derive(Debug, Clone, Copy, PartialEq, Eq, Default)]
pub struct Cost {
    pub day: i64,
    pub month: i64,
    pub year: i64,
}

impl Cost {
    fn of_year(year: i64) -> Self {
        Self {
            day: to_the_cent(round_div(i128::from(year), i128::from(DAYS_A_YEAR))),
            month: to_the_cent(round_div(i128::from(year), 12)),
            year,
        }
    }

    fn minus(self, other: Self) -> Self {
        Self { day: self.day - other.day, month: self.month - other.month, year: self.year - other.year }
    }
}

/// Aujourd'hui, l'objectif, et l'écart — **hors achat de départ**, qui ne se
/// répète pas d'une année à l'autre.
#[derive(Debug, Clone, Copy, PartialEq, Eq)]
pub struct Summary {
    pub today: Cost,
    pub goal: Cost,
    pub saving: Cost,
}

/// Un point du graphique : ce qui a été dépensé depuis le jour de l'étude.
#[derive(Debug, Clone, Copy, PartialEq, Eq)]
pub struct Point {
    pub date: NaiveDate,
    pub today: i64,
    pub goal: i64,
}

/// Ce que change une augmentation, à consommation égale.
#[derive(Debug, Clone, Copy, PartialEq, Eq)]
pub struct Impact {
    pub from: NaiveDate,
    pub old_price: i64,
    pub new_price: i64,
    /// Du jour de l'augmentation au 31 décembre, les deux compris.
    pub rest_of_year: i64,
    /// Sur 365 jours.
    pub full_year: i64,
    /// Le rythme qui garderait la même dépense qu'avant.
    pub same_budget: Pace,
}

/// La division arrondie au plus proche. `den` est toujours positif.
fn round_div(num: i128, den: i128) -> i64 {
    let half = den / 2;
    let rounded = if num >= 0 { (num + half) / den } else { (num - half) / den };
    i64::try_from(rounded).unwrap_or(if rounded > 0 { i64::MAX } else { i64::MIN })
}

/// Au centime. **Ce qui s'affiche doit s'additionner** : un écart calculé sur
/// des fractions de centime ne serait pas la différence des deux montants
/// qu'on lit à côté.
fn to_the_cent(amount: i64) -> i64 {
    round_div(i128::from(amount), i128::from(UNIT / 100)) * (UNIT / 100)
}

/// Les jours de `from` à `to`, sans les 29 février : toute année en fait 365.
fn days_between(from: NaiveDate, to: NaiveDate) -> i64 {
    let leaps = (from.year()..=to.year())
        .filter_map(|year| NaiveDate::from_ymd_opt(year, 2, 29))
        .filter(|day| *day >= from && *day < to)
        .count() as i64;
    (to - from).num_days() - leaps
}

fn years_after(day: NaiveDate, years: u32) -> NaiveDate {
    day.checked_add_months(Months::new(12 * years)).unwrap_or(day)
}

impl Pace {
    /// **Combien d'achats par jour**, en fraction. `None` : ce rythme ne
    /// convient pas à ce produit, ou sa quantité est hors bornes.
    fn purchases_a_day(self, product: Product) -> Option<(i128, i128)> {
        let milli = i128::from(MILLI);
        let within = |value: i64| (0..=QUANTITY_LIMIT).contains(&value);
        match (self, product) {
            (Pace::Cigarettes { count, every }, Product::Cigarettes { per_pack, packs }) if within(count) => {
                Some((i128::from(count), milli * i128::from(per_pack) * i128::from(packs) * every.days()))
            }
            (Pace::Packs { count, every }, Product::Cigarettes { packs, .. }) if within(count) => {
                Some((i128::from(count), milli * i128::from(packs) * every.days()))
            }
            (Pace::Lasts { .. }, Product::Cigarettes { .. }) => None,
            (Pace::Lasts { days }, _) if days > 0 && within(days) => Some((milli, i128::from(days))),
            _ => None,
        }
    }

    /// Le même budget, à un autre prix.
    fn at_same_budget(self, old: i64, new: i64) -> Self {
        let (old, new) = (i128::from(old), i128::from(new));
        match self {
            Pace::Cigarettes { count, every } => {
                Pace::Cigarettes { count: round_div(i128::from(count) * old, new), every }
            }
            Pace::Packs { count, every } => {
                Pace::Packs { count: round_div(i128::from(count) * old, new), every }
            }
            Pace::Lasts { days } => Pace::Lasts { days: round_div(i128::from(days) * new, old) },
        }
    }
}

impl Line {
    fn check(&self) -> Result<(), Fault> {
        let price = |value: i64| (1..=PRICE_LIMIT).contains(&value);
        if !price(self.price) {
            return Err(Fault::Price);
        }
        match self.product {
            Product::Cigarettes { per_pack, packs }
                if !(1..=1_000).contains(&per_pack) || !(1..=100).contains(&packs) =>
            {
                return Err(Fault::Pack);
            }
            Product::Rolling { extras } if !(0..=PRICE_LIMIT).contains(&extras) => {
                return Err(Fault::Extras);
            }
            _ => {}
        }
        if self.today.is_some_and(|pace| pace.purchases_a_day(self.product).is_none()) {
            return Err(Fault::TodayPace);
        }
        if let Goal::At(pace) = self.goal
            && pace.purchases_a_day(self.product).is_none()
        {
            return Err(Fault::GoalPace);
        }
        let mut days: Vec<NaiveDate> = self.rises.iter().map(|rise| rise.from).collect();
        days.sort_unstable();
        days.dedup();
        if days.len() != self.rises.len() || self.rises.iter().any(|rise| !price(rise.price)) {
            return Err(Fault::Rise);
        }
        Ok(())
    }

    fn pace(&self, side: Side) -> Option<Pace> {
        match (side, self.goal) {
            (Side::Today, _) | (Side::Goal, Goal::Unchanged) => self.today,
            (Side::Goal, Goal::Stop) => None,
            (Side::Goal, Goal::At(pace)) => Some(pace),
        }
    }

    /// Les augmentations, la plus ancienne d'abord.
    fn sorted_rises(&self) -> Vec<Rise> {
        let mut rises = self.rises.clone();
        rises.sort_unstable_by_key(|rise| rise.from);
        rises
    }

    /// **Les prix successifs** de `from` à `to` : chaque palier et sa durée en
    /// jours. Les augmentations saisies d'abord ; puis, une fois passée la
    /// dernière, la hausse annuelle à chaque anniversaire.
    fn price_steps(&self, start: NaiveDate, yearly: i64, from: NaiveDate, to: NaiveDate) -> Vec<(i64, i64)> {
        let mut changes: Vec<(NaiveDate, i64)> =
            self.sorted_rises().iter().map(|rise| (rise.from, rise.price)).collect();
        if yearly > 0 {
            let (reference, mut price) = match changes.last() {
                Some(&(day, price)) => (day.max(start), price),
                None => (start, self.price),
            };
            for year in 1.. {
                let day = years_after(reference, year);
                if day >= to || day <= reference {
                    break;
                }
                let whole = i128::from(100 * MILLI);
                price = round_div(i128::from(price) * (whole + i128::from(yearly)), whole);
                changes.push((day, price));
            }
        }
        let mut steps = Vec::new();
        let (mut cursor, mut price) = (from, self.price);
        for (day, next) in changes {
            if day >= to {
                break;
            }
            if day > cursor {
                steps.push((price, days_between(cursor, day)));
                cursor = day;
            }
            price = next;
        }
        if to > cursor {
            steps.push((price, days_between(cursor, to)));
        }
        steps
    }

    /// Ce que coûtent ces paliers, au rythme demandé.
    fn cost(&self, side: Side, steps: &[(i64, i64)]) -> i64 {
        let Some((num, den)) = self.pace(side).and_then(|pace| pace.purchases_a_day(self.product)) else {
            return 0;
        };
        let product: i128 = steps.iter().map(|&(price, days)| i128::from(price) * i128::from(days)).sum();
        to_the_cent(round_div(product * num, den) + self.extras(side, steps, (num, den)))
    }

    /// Feuilles et filtres. **Ils suivent la consommation** : qui fume moitié
    /// moins en emploie moitié moins. Leur prix ne suit pas celui du tabac.
    fn extras(&self, side: Side, steps: &[(i64, i64)], (num, den): (i128, i128)) -> i64 {
        let Product::Rolling { extras } = self.product else {
            return 0;
        };
        let days: i64 = steps.iter().map(|&(_, days)| days).sum();
        let (mut above, mut below) = (i128::from(extras) * 12 * i128::from(days), i128::from(DAYS_A_YEAR));
        if side == Side::Goal
            && let Some((now, by)) = self.today.and_then(|pace| pace.purchases_a_day(self.product))
            && now > 0
        {
            above *= num * by;
            below *= den * now;
        }
        round_div(above, below)
    }
}

impl Study {
    /// Vérifie la saisie. Les autres calculs la supposent faite.
    pub fn check(&self) -> Result<(), Refusal> {
        let known = |id: u32| self.people.iter().any(|person| person.id == id);
        for (index, line) in self.lines.iter().enumerate() {
            let at = |fault| Refusal { fault, index: Some(index) };
            if !known(line.person) {
                return Err(at(Fault::Person));
            }
            line.check().map_err(at)?;
        }
        for (index, purchase) in self.purchases.iter().enumerate() {
            let at = |fault| Refusal { fault, index: Some(index) };
            if !known(purchase.person) {
                return Err(at(Fault::Person));
            }
            if !(0..=PRICE_LIMIT).contains(&purchase.amount) {
                return Err(at(Fault::Purchase));
            }
        }
        let rate = 0..=YEARLY_RISE_LIMIT;
        if !rate.contains(&self.tobacco_yearly_rise) || !rate.contains(&self.vaping_yearly_rise) {
            return Err(Refusal { fault: Fault::YearlyRise, index: None });
        }
        Ok(())
    }

    fn lines_of(&self, scope: Scope) -> impl Iterator<Item = &Line> {
        self.lines.iter().filter(move |line| scope.holds(line.person))
    }

    /// La hausse annuelle supposée qui vaut pour cette ligne.
    fn yearly_rise(&self, line: &Line) -> i64 {
        if line.product.is_vaping() { self.vaping_yearly_rise } else { self.tobacco_yearly_rise }
    }

    /// Ce que coûte une ligne sur une année, **au prix d'aujourd'hui** — celui
    /// du jour de l'étude tant que l'étude n'a pas commencé.
    pub fn line_year(&self, line: &Line, side: Side) -> i64 {
        let day = self.now.max(self.start);
        let next = day.succ_opt().unwrap_or(day);
        let steps = line.price_steps(self.start, self.yearly_rise(line), day, next);
        let price = steps.last().map_or(line.price, |&(price, _)| price);
        line.cost(side, &[(price, DAYS_A_YEAR)])
    }

    /// Par jour, par mois, par an : aujourd'hui, l'objectif et l'écart.
    pub fn summary(&self, scope: Scope) -> Summary {
        let year = |side| self.lines_of(scope).map(|line| self.line_year(line, side)).sum::<i64>();
        let (today, goal) = (Cost::of_year(year(Side::Today)), Cost::of_year(year(Side::Goal)));
        Summary { today, goal, saving: today.minus(goal) }
    }

    /// **Ce qui a été dépensé** du jour de l'étude à `date`, augmentations
    /// comprises. L'achat de départ compte dès le premier jour.
    pub fn spent(&self, scope: Scope, side: Side, date: NaiveDate) -> i64 {
        let consumed: i64 = self
            .lines_of(scope)
            .map(|line| {
                let steps = line.price_steps(self.start, self.yearly_rise(line), self.start, date);
                line.cost(side, &steps)
            })
            .sum();
        let bought: i64 = match side {
            Side::Today => 0,
            Side::Goal => self.purchased(scope),
        };
        consumed + bought
    }

    fn purchased(&self, scope: Scope) -> i64 {
        self.purchases
            .iter()
            .filter(|purchase| scope.holds(purchase.person))
            .map(|purchase| purchase.amount)
            .sum()
    }

    /// Ce que l'objectif a fait économiser à cette date, achat de départ
    /// déduit. Négatif tant qu'il n'est pas remboursé.
    pub fn saved(&self, scope: Scope, date: NaiveDate) -> i64 {
        self.spent(scope, Side::Today, date) - self.spent(scope, Side::Goal, date)
    }

    /// **Les deux courbes** : un point par mois, et un à chaque augmentation,
    /// pour que la pente change au bon jour.
    pub fn curve(&self, scope: Scope, years: u32) -> Vec<Point> {
        let years = years.clamp(1, YEARS_LIMIT);
        let end = years_after(self.start, years);
        let mut dates: Vec<NaiveDate> = (0..=12 * years)
            .filter_map(|month| self.start.checked_add_months(Months::new(month)))
            .chain(self.lines_of(scope).flat_map(|line| line.rises.iter().map(|rise| rise.from)))
            .filter(|day| (self.start..=end).contains(day))
            .collect();
        dates.sort_unstable();
        dates.dedup();
        dates
            .into_iter()
            .map(|date| Point {
                date,
                today: self.spent(scope, Side::Today, date),
                goal: self.spent(scope, Side::Goal, date),
            })
            .collect()
    }

    /// Au bout de combien de jours l'achat de départ est remboursé. `None` :
    /// il n'y en a pas, ou pas en dix ans.
    pub fn payback_days(&self, scope: Scope) -> Option<u32> {
        if self.purchased(scope) == 0 {
            return None;
        }
        (1..=YEARS_LIMIT * DAYS_A_YEAR as u32).find(|&days| {
            self.start
                .checked_add_days(Days::new(u64::from(days)))
                .is_some_and(|date| self.saved(scope, date) >= 0)
        })
    }
}

/// **Ce que change chaque augmentation d'une ligne**, à la consommation
/// d'aujourd'hui, chacune comparée au prix qui la précède. Rien si la ligne
/// n'est pas consommée aujourd'hui.
pub fn impacts(line: &Line) -> Vec<Impact> {
    let Some(pace) = line.today else {
        return Vec::new();
    };
    let Some((num, den)) = pace.purchases_a_day(line.product) else {
        return Vec::new();
    };
    let mut old_price = line.price;
    line.sorted_rises()
        .into_iter()
        .map(|rise| {
            let gap = i128::from(rise.price - old_price);
            let over = |days: i64| round_div(gap * i128::from(days) * num, den);
            let new_year = NaiveDate::from_ymd_opt(rise.from.year() + 1, 1, 1).unwrap_or(rise.from);
            let impact = Impact {
                from: rise.from,
                old_price,
                new_price: rise.price,
                rest_of_year: over(days_between(rise.from, new_year)),
                full_year: over(DAYS_A_YEAR),
                same_budget: pace.at_same_budget(old_price, rise.price),
            };
            old_price = rise.price;
            impact
        })
        .collect()
}

// --- Les champs ---------------------------------------------------------------
//
// La fenêtre envoie ses champs **tels qu'ils sont tapés** ; c'est ici qu'ils
// se lisent, et ici que le résultat s'écrit. Elle ne calcule rien.

/// Une ligne, telle qu'elle est tapée. Son produit dit son onglet.
#[derive(Debug, Clone, Default, PartialEq, Eq, serde::Serialize, serde::Deserialize)]
#[serde(default)]
pub struct LineFields {
    /// Le rang de la personne à qui elle appartient.
    pub person: usize,
    /// `cigarettes`, `rolling`, `liquid` ou `coils`.
    pub kind: String,
    pub price: String,
    /// `pack` ou `carton`.
    pub packaging: String,
    pub per_pack: String,
    /// Feuilles, filtres et tubes, par mois.
    pub extras: String,
    /// `cigarettes-day`, `packs-day`, `cigarettes-week` ou `packs-week`.
    pub unit: String,
    pub count: String,
    /// Un achat dure… (tout sauf les cigarettes).
    pub lasts: String,
    /// `same`, `stop` ou `pace`.
    pub goal: String,
    pub goal_count: String,
    pub goal_lasts: String,
    pub rises: Vec<RiseFields>,
}

/// Une augmentation de prix, telle qu'elle est tapée.
#[derive(Debug, Clone, Default, PartialEq, Eq, serde::Serialize, serde::Deserialize)]
#[serde(default)]
pub struct RiseFields {
    /// `AAAA-MM-JJ`, comme tous les champs de date.
    pub from: String,
    pub price: String,
}

/// Une personne, telle qu'elle est tapée.
#[derive(Debug, Clone, Default, PartialEq, Eq, serde::Serialize, serde::Deserialize)]
#[serde(default)]
pub struct PersonFields {
    /// Libre : un prénom, une initiale. Vide, elle s'appelle « Personne 2 ».
    pub name: String,
    /// L'achat de départ : la cigarette électronique elle-même.
    pub device: String,
}

/// **Toute la saisie.**
#[derive(Debug, Clone, Default, PartialEq, Eq, serde::Serialize, serde::Deserialize)]
#[serde(default)]
pub struct StudyFields {
    pub people: Vec<PersonFields>,
    pub lines: Vec<LineFields>,
    /// La hausse supposée par an, en pour cent, une par onglet.
    pub tobacco_rise: String,
    pub vaping_rise: String,
    /// Le jour de l'étude, `AAAA-MM-JJ`. Vide, c'est aujourd'hui.
    pub start: String,
    /// L'horizon du graphique, de 1 à 10 ans.
    pub years: u32,
}

/// Le nom de chaque personne, tel qu'il se montre.
pub fn names(fields: &StudyFields, language: Language) -> Vec<String> {
    let name = |(rank, person): (usize, &PersonFields)| match person.name.trim() {
        "" => i18n::message_of(language, "tobacco-person", &[("rank", &(rank + 1).to_string())], &[]),
        name => name.to_string(),
    };
    fields.people.iter().enumerate().map(name).collect()
}

/// Où se trouve un champ illisible.
#[derive(Debug, Clone, Copy, PartialEq, Eq, serde::Serialize)]
#[serde(rename_all = "kebab-case", tag = "kind", content = "rank")]
pub enum Place {
    Line(usize),
    Person(usize),
    /// Une ligne, et le rang de son augmentation.
    Rise(usize, usize),
    /// Un champ de la fenêtre, hors des lignes.
    Window,
}

/// Le champ illisible : sa place, son nom, et la clef de la phrase qui le dit.
#[derive(Debug, Clone, Copy, PartialEq, Eq)]
pub struct Unreadable {
    pub place: Place,
    pub field: &'static str,
    pub key: &'static str,
}

type Named = (&'static str, &'static str);

/// Combien de paquets dans une cartouche.
const CARTON: u32 = 10;
/// Combien de cigarettes dans un paquet, quand le champ est vide.
const USUAL_PACK: u32 = 20;

/// Une quantité tapée, en millièmes. `Ok(None)` : le champ est vide.
fn quantity(text: &str) -> Result<Option<i64>, ()> {
    if text.trim().is_empty() {
        return Ok(None);
    }
    let value = crate::appliance::parse_number(text).ok_or(())?;
    let milli = (value * MILLI as f64).round();
    if milli <= QUANTITY_LIMIT as f64 { Ok(Some(milli as i64)) } else { Err(()) }
}

/// Un montant tapé, positif ou nul. `Ok(None)` : le champ est vide.
fn amount(text: &str) -> Result<Option<i64>, ()> {
    if text.trim().is_empty() {
        return Ok(None);
    }
    match money::parse(text) {
        Ok(value) if (0..=PRICE_LIMIT).contains(&value) => Ok(Some(value)),
        _ => Err(()),
    }
}

/// **Lit une ligne.** `Ok(None)` : elle n'est pas finie — il manque le prix,
/// ou toute consommation —, ce qui n'est pas une faute. Un objectif choisi
/// mais pas encore chiffré ne change rien. **« Aujourd'hui » peut rester vide**
/// si l'objectif est chiffré : c'est le vapotage de celui qui n'a pas commencé.
pub fn read_line(fields: &LineFields) -> Result<Option<Line>, Named> {
    let price = match amount(&fields.price) {
        Ok(Some(0)) | Err(()) => return Err(("price", "tobacco-invalid-price")),
        Ok(price) => price,
    };
    let product = match fields.kind.as_str() {
        "rolling" => {
            let extras = amount(&fields.extras).map_err(|()| ("extras", "tobacco-invalid-extras"))?;
            Product::Rolling { extras: extras.unwrap_or(0) }
        }
        "liquid" => Product::Liquid,
        "coils" => Product::Coils,
        _ => {
            let per_pack = match quantity(&fields.per_pack) {
                Ok(None) => USUAL_PACK,
                Ok(Some(value)) if value >= MILLI && value % MILLI == 0 => (value / MILLI) as u32,
                _ => return Err(("per_pack", "tobacco-invalid-per-pack")),
            };
            Product::Cigarettes { per_pack, packs: if fields.packaging == "carton" { CARTON } else { 1 } }
        }
    };
    let counted = matches!(product, Product::Cigarettes { .. });
    let every = if fields.unit.ends_with("-week") { Every::Week } else { Every::Day };
    let pace = |text: &str, field: &'static str| -> Result<Option<Pace>, Named> {
        if !counted {
            return match quantity(text) {
                Ok(Some(0)) | Err(()) => Err((field, "tobacco-invalid-lasts")),
                Ok(days) => Ok(days.map(|days| Pace::Lasts { days })),
            };
        }
        let count = quantity(text).map_err(|()| (field, "tobacco-invalid-count"))?;
        Ok(count.map(|count| {
            if fields.unit.starts_with("packs") {
                Pace::Packs { count, every }
            } else {
                Pace::Cigarettes { count, every }
            }
        }))
    };
    let (today, goal) = if counted {
        ((fields.count.as_str(), "count"), (fields.goal_count.as_str(), "goal_count"))
    } else {
        ((fields.lasts.as_str(), "lasts"), (fields.goal_lasts.as_str(), "goal_lasts"))
    };
    let today = pace(today.0, today.1)?;
    let goal = match fields.goal.as_str() {
        "stop" => Goal::Stop,
        "pace" => pace(goal.0, goal.1)?.map_or(Goal::Unchanged, Goal::At),
        _ => Goal::Unchanged,
    };
    let used = today.is_some() || matches!(goal, Goal::At(_));
    let Some(price) = price.filter(|_| used) else {
        return Ok(None);
    };
    Ok(Some(Line { person: fields.person as u32, product, price, today, goal, rises: Vec::new() }))
}

/// Une date tapée, `AAAA-MM-JJ`.
fn typed_day(text: &str) -> Option<NaiveDate> {
    NaiveDate::parse_from_str(text.trim(), "%Y-%m-%d").ok()
}

/// Lit les augmentations d'une ligne. Une augmentation à moitié tapée — sa
/// date sans son prix, ou l'inverse — attend ; `None` garde son rang.
fn read_rises(typed: &[RiseFields]) -> Result<Vec<Option<Rise>>, (usize, Named)> {
    let mut read: Vec<Option<Rise>> = Vec::with_capacity(typed.len());
    for (rank, rise) in typed.iter().enumerate() {
        let price = match amount(&rise.price) {
            Ok(Some(0)) | Err(()) => return Err((rank, ("price", "tobacco-invalid-price"))),
            Ok(price) => price,
        };
        let from = match rise.from.trim() {
            "" => None,
            text => Some(typed_day(text).ok_or((rank, ("from", "tobacco-invalid-rise")))?),
        };
        if read.iter().flatten().any(|other| Some(other.from) == from) {
            return Err((rank, ("from", "tobacco-invalid-rise")));
        }
        read.push(from.zip(price).map(|(from, price)| Rise { from, price }));
    }
    Ok(read)
}

/// Une hausse annuelle tapée, en millièmes de pour cent. Vide, zéro.
fn yearly(text: &str, field: &'static str) -> Result<i64, Unreadable> {
    match quantity(text) {
        Ok(None) => Ok(0),
        Ok(Some(value)) if value <= YEARLY_RISE_LIMIT => Ok(value),
        _ => Err(Unreadable { place: Place::Window, field, key: "tobacco-invalid-yearly-rise" }),
    }
}

/// **Lit toute la saisie** : l'étude, et pour chaque ligne tapée son rang dans
/// l'étude, `None` tant qu'elle n'est pas finie.
fn read_study(
    fields: &StudyFields,
    today: NaiveDate,
    language: Language,
) -> Result<(Study, Vec<Option<usize>>), Unreadable> {
    let start = match fields.start.trim() {
        "" => Some(today),
        text => typed_day(text).filter(|day| (2000..=2100).contains(&day.year())),
    };
    let start = start.ok_or(Unreadable {
        place: Place::Window,
        field: "start",
        key: "tobacco-invalid-start",
    })?;
    let mut study = Study {
        start,
        now: today,
        people: Vec::new(),
        lines: Vec::new(),
        purchases: Vec::new(),
        tobacco_yearly_rise: yearly(&fields.tobacco_rise, "tobacco_rise")?,
        vaping_yearly_rise: yearly(&fields.vaping_rise, "vaping_rise")?,
    };
    for ((rank, person), name) in fields.people.iter().enumerate().zip(names(fields, language)) {
        study.people.push(Person { id: rank as u32, name });
        let device = amount(&person.device).map_err(|()| Unreadable {
            place: Place::Person(rank),
            field: "device",
            key: "tobacco-invalid-device",
        })?;
        if let Some(amount) = device.filter(|amount| *amount > 0) {
            study.purchases.push(Purchase { person: rank as u32, amount });
        }
    }
    let mut ranks = Vec::with_capacity(fields.lines.len());
    for (rank, typed) in fields.lines.iter().enumerate() {
        let line = read_line(typed).map_err(|(field, key)| Unreadable { place: Place::Line(rank), field, key })?;
        let rises = read_rises(&typed.rises)
            .map_err(|(rise, (field, key))| Unreadable { place: Place::Rise(rank, rise), field, key })?;
        ranks.push(line.map(|mut line| {
            line.rises = rises.into_iter().flatten().collect();
            study.lines.push(line);
            study.lines.len() - 1
        }));
    }
    Ok((study, ranks))
}

// --- Ce que la fenêtre montre -------------------------------------------------

/// Une tuile : par jour, par mois, par an. L'objectif et l'écart ne sont là
/// que si une ligne en a un.
#[derive(Debug, Clone, PartialEq, Eq, serde::Serialize)]
pub struct Period {
    pub label: String,
    pub today: String,
    pub goal: Option<String>,
    pub gap: Option<String>,
}

/// Ce que coûte une ligne, écrit à côté d'elle.
#[derive(Debug, Clone, PartialEq, Eq, serde::Serialize)]
pub struct LineResult {
    pub today: Option<String>,
    pub goal: Option<String>,
    /// Ce que change chaque augmentation, dans l'ordre des dates.
    pub rises: Vec<RiseResult>,
}

/// L'effet d'une augmentation, et le jour qui la désigne.
#[derive(Debug, Clone, PartialEq, Eq, serde::Serialize)]
pub struct RiseResult {
    pub from: String,
    pub effect: String,
}

/// Une personne et ce qu'elle dépense sur une année. L'écart porte son signe :
/// dans un foyer, l'un peut économiser et l'autre dépenser davantage.
#[derive(Debug, Clone, PartialEq, Eq, serde::Serialize)]
pub struct PersonResult {
    pub name: String,
    pub today: String,
    pub goal: String,
    pub gap: String,
    pub total: bool,
}

/// **Tout ce que la fenêtre affiche, déjà écrit** dans la langue.
#[derive(Debug, Clone, PartialEq, Eq, serde::Serialize)]
pub struct Written {
    /// Une réponse par ligne reçue ; `None` pour une ligne pas finie.
    pub lines: Vec<Option<LineResult>>,
    /// Vide tant qu'aucune ligne n'est finie.
    pub periods: Vec<Period>,
    /// « Économie », ou « Dépense en plus » quand l'objectif coûte davantage.
    pub gap_label: String,
    /// Ce que coûte chacun sur une année, puis le foyer. Vide pour une seule
    /// personne.
    pub people: Vec<PersonResult>,
    /// Les augmentations additionnées, année par année, dès qu'il y en a deux.
    pub rises: Vec<String>,
    /// Quand l'achat de départ est remboursé.
    pub payback: Option<String>,
    /// « Depuis le 22/12/2026 : 870 € économisés… », pour une étude rouverte.
    pub since: Option<String>,
    /// Le graphique, sa phrase et son horizon écrit.
    pub headline: String,
    pub chart: String,
    pub years: String,
    /// Le jour de l'étude retenu, `AAAA-MM-JJ`.
    pub start: String,
}

/// Une date, écrite comme dans tous les outils.
fn written_day(day: NaiveDate, language: Language) -> String {
    i18n::date_text(language, day)
}

/// Le résultat d'une seule personne ; `None`, ou une personne retirée
/// entre-temps, tout le foyer.
fn scope_of(study: &Study, person: Option<usize>) -> Scope {
    match person {
        Some(rank) if rank < study.people.len() => Scope::Person(rank as u32),
        _ => Scope::Household,
    }
}

/// **Lit, calcule, écrit** — ou dit quel champ l'empêche. `person` : voir
/// [`scope_of`].
pub fn compute(
    fields: &StudyFields,
    person: Option<usize>,
    today: NaiveDate,
    language: Language,
) -> Result<Written, Unreadable> {
    let (study, ranks) = read_study(fields, today, language)?;
    let scope = scope_of(&study, person);
    Ok(write(&study, &ranks, scope, fields.years, language))
}

/// Une quantité au dixième, sans décimale inutile : « 9,6 », « 10 ».
fn tenths(milli: i64, language: Language) -> String {
    let value = milli as f64 / MILLI as f64;
    let decimals = if (value * 10.0).round() % 10.0 == 0.0 { 0 } else { 1 };
    crate::appliance::decimal(value, decimals, language)
}

/// Un rythme en toutes lettres : « 10 cigarettes par jour ». Deux décimales
/// quand il le faut : c'est ce que la personne a tapé.
fn write_pace(pace: Pace, language: Language) -> String {
    let typed = |milli: i64| {
        let value = milli as f64 / MILLI as f64;
        let decimals = [0, 1, 2].into_iter().find(|places| milli % [1_000, 100, 10][*places] == 0);
        crate::appliance::decimal(value, decimals.unwrap_or(2), language)
    };
    let (count, unit) = match pace {
        Pace::Cigarettes { count, every: Every::Day } => (count, "tobacco-unit-cigarettes-day"),
        Pace::Cigarettes { count, every: Every::Week } => (count, "tobacco-unit-cigarettes-week"),
        Pace::Packs { count, every: Every::Day } => (count, "tobacco-unit-packs-day"),
        Pace::Packs { count, every: Every::Week } => (count, "tobacco-unit-packs-week"),
        Pace::Lasts { days } => {
            return i18n::message_of(language, "tobacco-pace-lasts", &[("value", &typed(days))], &[]);
        }
    };
    format!("{} {}", typed(count), i18n::text(language, unit))
}

/// Un surcoût porte toujours son signe : « +76,50 € », ou « -76,50 € » si le
/// prix baisse.
fn signed(amount: i64, language: Language) -> String {
    let sign = if amount > 0 { "+" } else { "" };
    format!("{sign}{}", money::format(amount, language))
}

fn write_extra(key: &str, year: i32, rest: i64, full: i64, language: Language) -> String {
    let texts = [
        ("rest", &*signed(rest, language)),
        ("full", &*signed(full, language)),
        ("year", &*year.to_string()),
    ];
    i18n::message_of(language, key, &texts, &[])
}

/// « +76,50 € jusqu'au 31 décembre 2027, +91,25 € sur une année entière. Pour
/// garder le même budget : 9,6 cigarettes par jour. »
fn write_impact(impact: &Impact, language: Language) -> RiseResult {
    let extra =
        write_extra("tobacco-rise-effect", impact.from.year(), impact.rest_of_year, impact.full_year, language);
    let shown = |milli: i64| tenths(milli, language);
    let counted = |count: i64, unit: &str| {
        let unit = i18n::text(language, unit);
        i18n::message_of(language, "tobacco-same-budget", &[("value", &shown(count)), ("unit", &unit)], &[])
    };
    let budget = match impact.same_budget {
        Pace::Cigarettes { count, every: Every::Day } => counted(count, "tobacco-unit-cigarettes-day"),
        Pace::Cigarettes { count, every: Every::Week } => counted(count, "tobacco-unit-cigarettes-week"),
        Pace::Packs { count, every: Every::Day } => counted(count, "tobacco-unit-packs-day"),
        Pace::Packs { count, every: Every::Week } => counted(count, "tobacco-unit-packs-week"),
        Pace::Lasts { days } => {
            i18n::message_of(language, "tobacco-same-budget-lasts", &[("value", &shown(days))], &[])
        }
    };
    RiseResult { from: impact.from.format("%Y-%m-%d").to_string(), effect: format!("{extra} {budget}") }
}

/// **Le graphique** : ce qui a été dépensé depuis le jour de l'étude, si rien
/// ne change et avec l'objectif. Les deux courbes partent du même jour, et
/// **la zone entre elles est l'argent économisé** — orange quand l'objectif
/// coûte davantage. Un point marque chaque augmentation, un trait aujourd'hui.
fn chart(study: &Study, scope: Scope, years: u32, aimed: bool, language: Language) -> String {
    let points = study.curve(scope, years);
    let (width, height) = (760.0, 290.0);
    let mut out = svg_open(width, height, "loan-chart--line");
    let shown = |point: &Point| if aimed { point.today.max(point.goal) } else { point.today };
    let (low, high) = bounds_of(points.iter().map(shown));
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
    let length = (i64::from(years) * DAYS_A_YEAR) as f64;
    let x = |day: NaiveDate| {
        frame.left + days_between(study.start, day) as f64 / length * (frame.right - frame.left)
    };
    let path = |value: fn(&Point) -> i64| -> Vec<String> {
        points.iter().map(|point| format!("{:.1} {:.1}", x(point.date), frame.y(value(point)))).collect()
    };
    let (today, goal) = (path(|point| point.today), path(|point| point.goal));
    let last = points.last().copied();
    if aimed {
        let mut back = goal.clone();
        back.reverse();
        let costlier = last.is_some_and(|point| point.goal > point.today);
        out.push_str(&format!(
            "<path d=\"M {} L {} Z\" fill=\"{}\" fill-opacity=\"0.2\"/>",
            today.join(" L "),
            back.join(" L "),
            if costlier { loan_charts::ORANGE } else { loan_charts::GREEN }
        ));
    }
    let mut curve = |path: &[String], colour: &str| {
        out.push_str(&format!(
            "<path d=\"M {}\" fill=\"none\" stroke=\"{colour}\" stroke-width=\"2.4\" stroke-linejoin=\"round\"/>",
            path.join(" L ")
        ));
    };
    curve(&today, loan_charts::NAVY);
    if aimed {
        curve(&goal, loan_charts::GOLD);
    }

    // Les augmentations, un point par jour sur la courbe d'aujourd'hui. Leur
    // prix ne s'écrit que s'il y a la place : au-delà, la bulle le dit.
    let mut raised: BTreeMap<NaiveDate, Vec<String>> = BTreeMap::new();
    for impact in study.lines_of(scope).flat_map(impacts) {
        let write = |amount: i64| money::format(amount, language);
        raised
            .entry(impact.from)
            .or_default()
            .push(format!("{} → {}", write(impact.old_price), write(impact.new_price)));
    }
    let raised: Vec<_> = raised
        .into_iter()
        .filter_map(|(day, prices)| {
            points.iter().find(|point| point.date == day).map(|point| (point, prices))
        })
        .collect();
    for (point, prices) in &raised {
        let (at, y) = (x(point.date), frame.y(point.today));
        out.push_str(&format!(
            "<circle cx=\"{at:.1}\" cy=\"{y:.1}\" r=\"4\" fill=\"#ffffff\" stroke=\"{}\" stroke-width=\"2\">\
             <title>{} : {}</title></circle>",
            loan_charts::RED,
            written_day(point.date, language),
            loan_charts::escape(&prices.join(", "))
        ));
        if raised.len() == 1 && prices.len() == 1 {
            // Au-dessus de la courbe, à gauche du point ; près de l'axe, elle
            // monte assez pour ne pas être barrée.
            let (left, anchor, lift) = if at > frame.left + 130.0 {
                (at - 8.0, "end", y - 8.0)
            } else {
                (frame.left + 6.0, "start", (y - 8.0).min(frame.bottom - 52.0))
            };
            out.push_str(&text(left, lift, 11.0, loan_charts::RED, anchor, "bold", &prices[0]));
        }
    }
    if study.now > study.start && days_between(study.start, study.now) as f64 <= length {
        let now = x(study.now);
        out.push_str(&format!(
            "<line x1=\"{now:.1}\" y1=\"{}\" x2=\"{now:.1}\" y2=\"{}\" stroke=\"{}\" stroke-width=\"1\" stroke-dasharray=\"3 3\"/>",
            frame.top,
            frame.bottom,
            loan_charts::MUTED
        ));
        let anchor = if now > frame.right - 90.0 { "end" } else { "start" };
        let shift = if anchor == "end" { -4.0 } else { 4.0 };
        let word = i18n::text(language, "goal-chart-today");
        out.push_str(&text(now + shift, frame.top + 10.0, 11.0, loan_charts::MUTED, anchor, "normal", &word));
    }

    // La légende, au-dessus du dessin.
    let mut legend = vec![(loan_charts::NAVY, "tobacco-legend-today")];
    if aimed {
        legend.push((loan_charts::GOLD, "tobacco-legend-goal"));
    }
    for (rank, (colour, key)) in legend.into_iter().enumerate() {
        let left = frame.left + rank as f64 * 260.0;
        out.push_str(&format!(
            "<rect x=\"{left:.1}\" y=\"12\" width=\"16\" height=\"4\" rx=\"2\" fill=\"{colour}\"/>"
        ));
        let word = i18n::text(language, key);
        out.push_str(&text(left + 22.0, 18.0, 12.0, loan_charts::INK, "start", "bold", &word));
    }
    for rank in 0..=6 {
        let Some(day) = study.start.checked_add_months(Months::new(rank * 2 * years)) else {
            continue;
        };
        let anchor = match rank {
            0 => "start",
            6 => "end",
            _ => "middle",
        };
        let word = crate::savings_goal::short_month(day);
        out.push_str(&text(x(day), height - 12.0, 12.0, loan_charts::MUTED, anchor, "normal", &word));
    }

    // L'info-bulle : un point par jour sur un an, tous les dix jours sur dix
    // ans — un pixel et demi à l'écran —, et toujours le jour d'une hausse.
    let end = years_after(study.start, years);
    let mut days: Vec<NaiveDate> = (0..=DAYS_A_YEAR as u64 + 1)
        .filter_map(|step| study.start.checked_add_days(Days::new(step * u64::from(years))))
        .filter(|day| *day < end)
        .chain(raised.iter().map(|(point, _)| point.date))
        .chain([end])
        .collect();
    days.sort_unstable();
    days.dedup();
    let named = |key: &str, amount: i64| loan_charts::named(language, key, amount);
    let hovered: Vec<HoverPoint> = days
        .into_iter()
        .map(|day| {
            let today = study.spent(scope, Side::Today, day);
            let mut rows =
                vec![HoverRow::on(frame.y(today), loan_charts::NAVY, named("tobacco-legend-today", today))];
            if aimed {
                let goal = study.spent(scope, Side::Goal, day);
                rows.push(HoverRow::on(frame.y(goal), loan_charts::GOLD, named("tobacco-legend-goal", goal)));
                let (key, colour) = if goal > today {
                    ("tobacco-extra-cost", loan_charts::ORANGE)
                } else {
                    ("tobacco-saving", loan_charts::GREEN)
                };
                rows.push(HoverRow::said(colour, named(key, (today - goal).abs())));
            }
            for (_, prices) in raised.iter().filter(|(point, _)| point.date == day) {
                rows.push(HoverRow::said(loan_charts::RED, prices.join(", ")));
            }
            HoverPoint { x: x(day), title: written_day(day, language), rows }
        })
        .collect();
    out.push_str(&loan_charts::hover(&frame, &hovered));
    out.push_str("</svg>");
    out
}

/// Une augmentation à poser sur une autre ligne.
#[derive(Debug, Clone, PartialEq, Eq, serde::Serialize)]
pub struct Spread {
    pub line: usize,
    pub rise: RiseFields,
}

/// **Applique une augmentation aux autres lignes du même onglet** : le même
/// pourcentage, à la même date, au centime près. Un pourcentage et non une
/// somme, parce qu'un paquet et une cartouche n'augmentent pas du même
/// montant.
pub fn spread(fields: &StudyFields, line: usize, rise: usize, language: Language) -> Vec<Spread> {
    // Le prix d'une ligne la veille de ce jour-là.
    let price_before = |typed: &LineFields, day: NaiveDate| -> Option<i64> {
        let base = amount(&typed.price).ok().flatten().filter(|price| *price > 0)?;
        let rises = read_rises(&typed.rises).ok()?;
        let last = rises.into_iter().flatten().filter(|rise| rise.from < day).max_by_key(|rise| rise.from);
        Some(last.map_or(base, |rise| rise.price))
    };
    let vaping = |typed: &LineFields| matches!(typed.kind.as_str(), "liquid" | "coils");
    let found = || {
        let source = fields.lines.get(line)?;
        let given = read_rises(&source.rises).ok()?.get(rise).copied().flatten()?;
        Some((source, given, price_before(source, given.from)?))
    };
    let Some((source, given, old)) = found() else {
        return Vec::new();
    };
    let cent = i128::from(UNIT / 100);
    fields
        .lines
        .iter()
        .enumerate()
        .filter(|(rank, typed)| *rank != line && vaping(typed) == vaping(source))
        .filter_map(|(rank, typed)| {
            let before = i128::from(price_before(typed, given.from)?);
            let price = round_div(before * i128::from(given.price), i128::from(old) * cent) * (UNIT / 100);
            Some(Spread {
                line: rank,
                rise: RiseFields {
                    from: given.from.format("%Y-%m-%d").to_string(),
                    price: money::format_plain(price, language),
                },
            })
        })
        .collect()
}

fn write(
    study: &Study,
    ranks: &[Option<usize>],
    scope: Scope,
    years: u32,
    language: Language,
) -> Written {
    let write = |amount: i64| money::format(amount, language);
    let by_year =
        |amount: i64| i18n::message_of(language, "tobacco-line-year", &[("amount", &write(amount))], &[]);
    let lines = ranks
        .iter()
        .map(|rank| {
            rank.map(|rank| {
                let line = &study.lines[rank];
                LineResult {
                    today: line.today.map(|_| by_year(study.line_year(line, Side::Today))),
                    goal: (line.goal != Goal::Unchanged)
                        .then(|| by_year(study.line_year(line, Side::Goal))),
                    rises: impacts(line).iter().map(|impact| write_impact(impact, language)).collect(),
                }
            })
        })
        .collect();
    let summary = study.summary(scope);
    let aimed = study.lines_of(scope).any(|line| line.goal != Goal::Unchanged);
    let periods = if study.lines_of(scope).next().is_none() {
        Vec::new()
    } else {
        [
            ("appliance-period-day", summary.today.day, summary.goal.day, summary.saving.day),
            ("appliance-period-month", summary.today.month, summary.goal.month, summary.saving.month),
            ("appliance-period-year", summary.today.year, summary.goal.year, summary.saving.year),
        ]
        .into_iter()
        .map(|(key, now, goal, gap)| Period {
            label: i18n::text(language, key),
            today: write(now),
            goal: aimed.then(|| write(goal)),
            gap: aimed.then(|| write(gap.abs())),
        })
        .collect()
    };
    let bought = study.purchased(scope);
    let payback = (bought > 0 && aimed).then(|| {
        let day = study
            .payback_days(scope)
            .and_then(|days| study.start.checked_add_days(Days::new(u64::from(days))));
        let (key, day) = match day {
            Some(day) => ("tobacco-payback", written_day(day, language)),
            None => ("tobacco-payback-never", String::new()),
        };
        i18n::message_of(language, key, &[("amount", &write(bought)), ("date", &day)], &[])
    });
    let mut by_calendar: BTreeMap<i32, (i64, i64)> = BTreeMap::new();
    let mut count = 0;
    for impact in study.lines_of(scope).flat_map(impacts) {
        let (rest, full) = by_calendar.entry(impact.from.year()).or_default();
        *rest += impact.rest_of_year;
        *full += impact.full_year;
        count += 1;
    }
    let rises = by_calendar
        .into_iter()
        .filter(|_| count > 1)
        .map(|(year, (rest, full))| write_extra("tobacco-rise-total", year, rest, full, language))
        .collect();
    let row = |name: String, scope: Scope| {
        let summary = study.summary(scope);
        PersonResult {
            name,
            today: write(summary.today.year),
            goal: write(summary.goal.year),
            gap: write(summary.saving.year),
            total: scope == Scope::Household,
        }
    };
    let people = if study.people.len() > 1 && !study.lines.is_empty() {
        study
            .people
            .iter()
            .map(|person| row(person.name.clone(), Scope::Person(person.id)))
            .chain([row(i18n::text(language, "tobacco-scope-household"), Scope::Household)])
            .collect()
    } else {
        Vec::new()
    };
    let gap_label = if summary.saving.year < 0 { "tobacco-extra-cost" } else { "tobacco-saving" };
    let years = years.clamp(1, YEARS_LIMIT);
    let years_text = i18n::message_of(language, "cut-years", &[], &[("years", i64::from(years))]);
    let end = years_after(study.start, years);
    let (headline, reached) = match study.saved(scope, end) {
        _ if !aimed => ("tobacco-headline-spent", study.spent(scope, Side::Today, end)),
        saved if saved < 0 => ("tobacco-headline-more", -saved),
        saved => ("tobacco-headline-saved", saved),
    };
    let headline =
        i18n::message_of(language, headline, &[("years", &years_text), ("amount", &write(reached))], &[]);
    let already = if study.now > study.start { study.saved(scope, study.now) } else { 0 };
    let since = (aimed && already > 0).then(|| {
        let texts = [("date", &*written_day(study.start, language)), ("amount", &*write(already))];
        i18n::message_of(language, "tobacco-since", &texts, &[])
    });
    Written {
        lines,
        chart: if periods.is_empty() { String::new() } else { chart(study, scope, years, aimed, language) },
        periods,
        gap_label: i18n::text(language, gap_label),
        people,
        rises,
        payback,
        since,
        headline,
        years: years_text,
        start: study.start.format("%Y-%m-%d").to_string(),
    }
}

// --- Le rapport et le classeur --------------------------------------------------

/// Ce que le rapport et le classeur disent tous les deux, déjà écrit.
struct Report {
    study: Study,
    scope: Scope,
    written: Written,
    /// L'en-tête des lignes : la personne n'y est que s'il y en a plusieurs.
    several: bool,
    settings: Vec<(String, String)>,
    /// Chaque augmentation : sa ligne, ses prix, son effet.
    rises: Vec<(String, String)>,
}

/// `Ok(None)` : aucune ligne n'est finie, il n'y a rien à imprimer.
fn report(
    fields: &StudyFields,
    person: Option<usize>,
    today: NaiveDate,
    language: Language,
) -> Result<Option<Report>, Unreadable> {
    let (study, ranks) = read_study(fields, today, language)?;
    let scope = scope_of(&study, person);
    let written = write(&study, &ranks, scope, fields.years, language);
    if written.periods.is_empty() {
        return Ok(None);
    }
    let label = |key: &str| i18n::text(language, key);
    let several = study.people.len() > 1;
    let mut settings = Vec::new();
    if several {
        let name = match scope {
            Scope::Household => label("tobacco-scope-household"),
            Scope::Person(id) => study.people[id as usize].name.clone(),
        };
        settings.push((label("tobacco-field-scope"), name));
    }
    settings.push((label("tobacco-field-start"), written_day(study.start, language)));
    settings.push((label("cut-horizon-label"), written.years.clone()));
    for (tab, rise) in [
        ("tobacco-tab-tobacco", study.tobacco_yearly_rise),
        ("tobacco-tab-vaping", study.vaping_yearly_rise),
    ] {
        if rise > 0 {
            let name = format!("{} — {}", label(tab), label("tobacco-yearly-rise"));
            settings.push((name, format!("{} %", tenths(rise, language))));
        }
    }
    let bought = study.purchased(scope);
    if bought > 0 {
        settings.push((label("tobacco-device-title"), money::format(bought, language)));
    }
    let mut rises = Vec::new();
    for line in study.lines_of(scope) {
        for (impact, effect) in impacts(line).iter().map(|impact| (impact, write_impact(impact, language).effect)) {
            let owner = if several {
                format!("{} · ", study.people[line.person as usize].name)
            } else {
                String::new()
            };
            let what = format!(
                "{owner}{} · {} : {} → {}",
                label(product_key(line.product)),
                written_day(impact.from, language),
                money::format(impact.old_price, language),
                money::format(impact.new_price, language)
            );
            rises.push((what, effect));
        }
    }
    Ok(Some(Report { study, scope, written, several, settings, rises }))
}

fn product_key(product: Product) -> &'static str {
    match product {
        Product::Cigarettes { .. } => "tobacco-kind-cigarettes",
        Product::Rolling { .. } => "tobacco-kind-rolling",
        Product::Liquid => "tobacco-kind-liquid",
        Product::Coils => "tobacco-kind-coils",
    }
}

fn write_goal(goal: Goal, language: Language) -> String {
    match goal {
        Goal::Unchanged => i18n::text(language, "tobacco-goal-same"),
        Goal::Stop => i18n::text(language, "tobacco-goal-stop"),
        Goal::At(pace) => write_pace(pace, language),
    }
}

/// « 12,00 € · une cartouche de 10 paquets ».
fn write_price(line: &Line, language: Language) -> String {
    let price = money::format(line.price, language);
    match line.product {
        Product::Cigarettes { packs, .. } => {
            let key = if packs == CARTON { "tobacco-packaging-carton" } else { "tobacco-packaging-pack" };
            format!("{price} · {}", i18n::text(language, key))
        }
        Product::Rolling { extras } if extras > 0 => {
            format!("{price} + {}", money::format(extras, language))
        }
        _ => price,
    }
}

impl Report {
    /// Les intitulés des lignes, puis « par an » aujourd'hui et avec l'objectif.
    fn columns(&self, language: Language) -> Vec<String> {
        let year = i18n::text(language, "appliance-period-year");
        let text = |key: &str| i18n::text(language, key);
        let mut columns = if self.several { vec![text("tobacco-field-person")] } else { Vec::new() };
        columns.extend([
            text("tobacco-field-kind"),
            text("tobacco-field-price"),
            text("tobacco-today-title"),
            year.clone(),
            text("tobacco-goal-title"),
            year,
        ]);
        columns
    }

    /// Chaque ligne : ses mots, puis ses deux montants sur une année.
    fn lines(&self, language: Language) -> Vec<(Vec<String>, i64, i64)> {
        self.study
            .lines_of(self.scope)
            .map(|line| {
                let mut words = Vec::new();
                if self.several {
                    words.push(self.study.people[line.person as usize].name.clone());
                }
                words.push(i18n::text(language, product_key(line.product)));
                words.push(write_price(line, language));
                words.push(line.today.map_or_else(|| "—".to_string(), |pace| write_pace(pace, language)));
                words.push(write_goal(line.goal, language));
                (words, self.study.line_year(line, Side::Today), self.study.line_year(line, Side::Goal))
            })
            .collect()
    }

    /// Les phrases sous le résultat, celles que la fenêtre montre.
    fn sentences(&self) -> Vec<String> {
        let written = &self.written;
        [&written.since, &written.payback]
            .into_iter()
            .flatten()
            .chain(&written.rises)
            .cloned()
            .collect()
    }
}

/// **Le rapport PDF.** `Ok(None)` : rien n'est assez rempli pour l'écrire.
pub fn pdf(
    fields: &StudyFields,
    person: Option<usize>,
    today: NaiveDate,
    language: Language,
) -> Result<Option<Result<Vec<u8>, Failure>>, Unreadable> {
    let Some(report) = report(fields, person, today, language)? else {
        return Ok(None);
    };
    let label = |key: &str| i18n::text(language, key);
    let written = &report.written;
    let mut out = String::new();
    let made_on = [("date", &*written_day(today, language))];
    for (name, value) in [
        ("titre", label("window-tobacco-title")),
        ("sous-titre", i18n::message_of(language, "loan-report-made-on", &made_on, &[])),
        ("avertissement", label("tobacco-report-note")),
        ("titre-reglages", label("cut-report-settings")),
        ("titre-lignes", label("tobacco-report-lines")),
        ("titre-resultat", label("cut-report-result")),
        ("titre-courbe", label("tobacco-chart-title")),
        ("titre-foyer", label("tobacco-people-title")),
        ("titre-hausses", label("tobacco-report-rises")),
        ("mot-objectif", label("tobacco-goal-title")),
        ("mot-ecart", written.gap_label.clone()),
        ("phrase", written.headline.clone()),
        ("courbe-svg", written.chart.clone()),
        ("note", label("tobacco-note")),
    ] {
        printing::let_text(&mut out, name, &value);
    }
    let mut table = |name: &str, rows: Vec<Vec<String>>| printing::let_table(&mut out, name, &rows);
    let amount = |value: i64| money::format(value, language);
    let pairs = |pairs: &[(String, String)]| -> Vec<Vec<String>> {
        pairs.iter().map(|(name, value)| vec![name.clone(), value.clone()]).collect()
    };
    table("reglages", pairs(&report.settings));
    table("hausses", pairs(&report.rises));
    table("phrases", report.sentences().into_iter().map(|sentence| vec![sentence]).collect());
    table("colonnes", report.columns(language).into_iter().map(|column| vec![column]).collect());
    table(
        "lignes",
        report
            .lines(language)
            .into_iter()
            .map(|(mut words, today, goal)| {
                words.insert(words.len() - 1, amount(today));
                words.push(amount(goal));
                words
            })
            .collect(),
    );
    let blank = |text: &Option<String>| text.clone().unwrap_or_default();
    table(
        "tuiles",
        written
            .periods
            .iter()
            .map(|tile| vec![tile.label.clone(), tile.today.clone(), blank(&tile.goal), blank(&tile.gap)])
            .collect(),
    );
    // Le tableau par personne n'a de sens que pour tout le foyer.
    let people = if report.scope == Scope::Household { &written.people[..] } else { &[] };
    table(
        "foyer",
        people
            .iter()
            .map(|one| vec![one.name.clone(), one.today.clone(), one.goal.clone(), one.gap.clone()])
            .collect(),
    );
    table(
        "colonnes-foyer",
        ["tobacco-field-person", "tobacco-today-title", "tobacco-goal-title", "tobacco-saving"]
            .map(|key| vec![label(key)])
            .to_vec(),
    );
    Ok(Some(printing::compose_tool(&out, TEMPLATE, language, "radinus-tabac")))
}

/// **Le classeur** : les lignes, le résultat, et la courbe mois par mois. Des
/// valeurs, pas des formules. `Ok(None)` : rien à écrire.
pub fn book(
    fields: &StudyFields,
    person: Option<usize>,
    today: NaiveDate,
    language: Language,
) -> Result<Option<Vec<Sheet>>, Unreadable> {
    let Some(report) = report(fields, person, today, language)? else {
        return Ok(None);
    };
    let label = |key: &str| i18n::text(language, key);
    let titles = |titles: Vec<String>| -> Vec<SheetCell> {
        titles.into_iter().map(|title| SheetCell::text(title).with_bold(true)).collect()
    };
    let mut lines = Sheet::new(label("tobacco-report-lines"));
    lines.header_rows = 1;
    lines.widths = if report.several { vec![18.0] } else { Vec::new() };
    lines.widths.extend([26.0, 34.0, 28.0, 14.0, 28.0, 14.0]);
    lines.rows.push(titles(report.columns(language)));
    for (words, today, goal) in report.lines(language) {
        let mut row: Vec<SheetCell> = words.into_iter().map(SheetCell::text).collect();
        row.insert(row.len() - 1, SheetCell::money(today));
        row.push(SheetCell::money(goal));
        lines.rows.push(row);
    }

    let mut result = Sheet::new(label("holiday-sheet-result"));
    result.widths = vec![46.0, 18.0, 18.0, 18.0];
    for (name, value) in &report.settings {
        result.rows.push(vec![SheetCell::text(name.clone()).with_bold(true), SheetCell::text(value.clone())]);
    }
    result.rows.push(Vec::new());
    let heads = |first: String| {
        titles(vec![first, label("tobacco-today-title"), label("tobacco-goal-title"), label("tobacco-saving")])
    };
    let amounts = |name: String, summary: [i64; 3], bold: bool| -> Vec<SheetCell> {
        let mut row = vec![SheetCell::text(name).with_bold(bold)];
        row.extend(summary.map(|value| SheetCell::money(value).with_bold(bold)));
        row
    };
    let summary = report.study.summary(report.scope);
    result.rows.push(heads(String::new()));
    for (key, of) in [
        ("appliance-period-day", (|cost| cost.day) as fn(Cost) -> i64),
        ("appliance-period-month", |cost| cost.month),
        ("appliance-period-year", |cost| cost.year),
    ] {
        result.rows.push(amounts(label(key), [summary.today, summary.goal, summary.saving].map(of), false));
    }
    if report.several && report.scope == Scope::Household {
        result.rows.push(Vec::new());
        result.rows.push(heads(label("tobacco-people-title")));
        let household = (label("tobacco-scope-household"), Scope::Household);
        let people = report.study.people.iter().map(|one| (one.name.clone(), Scope::Person(one.id)));
        for (name, scope) in people.chain([household]) {
            let summary = report.study.summary(scope);
            let year = [summary.today, summary.goal, summary.saving].map(|cost| cost.year);
            result.rows.push(amounts(name, year, scope == Scope::Household));
        }
    }
    result.rows.push(Vec::new());
    for sentence in [report.written.headline.clone()].into_iter().chain(report.sentences()) {
        result.rows.push(vec![SheetCell::text(sentence)]);
    }
    for (what, effect) in &report.rises {
        result.rows.push(vec![SheetCell::text(format!("{what}. {effect}"))]);
    }

    let mut curve = Sheet::new(label("cut-horizon-label"));
    curve.header_rows = 1;
    curve.widths = vec![14.0, 18.0, 22.0, 18.0];
    curve.rows.push(titles(vec![
        label("tobacco-field-from"),
        label("tobacco-legend-today"),
        label("tobacco-legend-goal"),
        label("tobacco-saving"),
    ]));
    for point in report.study.curve(report.scope, fields.years) {
        curve.rows.push(vec![
            SheetCell::date(point.date),
            SheetCell::money(point.today),
            SheetCell::money(point.goal),
            SheetCell::money(point.today - point.goal),
        ]);
    }
    Ok(Some(vec![lines, result, curve]))
}

const TEMPLATE: &str = r##"
#titre-section(titre-reglages)
#table(columns: (auto, 1fr), stroke: none, inset: (x: 0pt, y: 3.5pt), column-gutter: 14pt,
  ..reglages.map(c => (text(fill: gris, c.at(0)), text(weight: "bold", c.at(1)))).flatten())

#titre-section(titre-lignes)
#tableau((auto,) * (colonnes.len() - 6) + (1.1fr, 1.2fr, 1.2fr, auto, 1.2fr, auto), colonnes, lignes)

#titre-section(titre-resultat)
#block(width: 100%, fill: fond, radius: (right: 6pt), stroke: (left: 5pt + dore), inset: (x: 14pt, y: 10pt), {
  text(size: 12pt, weight: "bold", fill: nuit, phrase)
  for ligne in phrases { linebreak(); text(size: 9pt, ligne.at(0)) }
})
#v(6pt)
#grid(columns: (1fr,) * 3, column-gutter: 8pt, ..tuiles.map(t => block(
  width: 100%, fill: fond, radius: 6pt, inset: (x: 10pt, y: 10pt),
  {
    text(size: 7.5pt, fill: gris, upper(t.at(0)))
    linebreak()
    text(size: 15pt, weight: "bold", fill: nuit, t.at(1))
    if t.at(2) != "" {
      v(2pt)
      grid(columns: (1fr, auto), row-gutter: 5pt,
        text(fill: gris, mot-objectif), t.at(2),
        text(weight: "bold", mot-ecart), text(weight: "bold", t.at(3)))
    }
  },
)))
#v(10pt)
#block(width: 100%, stroke: 0.6pt + filet, radius: 6pt, inset: 12pt, breakable: false, {
  text(size: 10pt, weight: "bold", fill: nuit, titre-courbe)
  v(6pt)
  align(center, image(bytes(courbe-svg), format: "svg", width: 86%))
})

#if foyer.len() > 0 {
  titre-section(titre-foyer)
  tableau((1fr, auto, auto, auto), colonnes-foyer, foyer, total: true)
}

#if hausses.len() > 0 {
  titre-section(titre-hausses)
  for hausse in hausses {
    block(breakable: false, { text(weight: "bold", hausse.at(0)); linebreak(); text(fill: gris, hausse.at(1)) })
  }
}

#v(10pt)
#text(size: 8pt, fill: gris, note)
"##;

// --- L'étude en fichier ---------------------------------------------------------
//
// « Pareil, on doit pouvoir sauvegarder / charger un fichier JSON à ce
// niveau » (Fabrice, 22/12/2026). Le fichier garde **la saisie**, jamais les
// résultats : rouvert, tout se recalcule.

/// Ce qui dit, en tête du fichier, qu'il s'agit d'une étude de cet outil.
pub const FILE_MARK: &str = "radinus-etude-tabac";
/// La version du format : un fichier plus récent est refusé plutôt que lu à
/// moitié.
pub const FILE_VERSION: u32 = 1;

#[derive(Debug, serde::Serialize, serde::Deserialize)]
struct File {
    format: String,
    version: u32,
    study: StudyFields,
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
            FileRefusal::NotAStudy => "tobacco-file-not-study",
            FileRefusal::TooRecent => "tobacco-file-too-recent",
        }
    }
}

/// Réécrit chaque champ chiffré.
fn rewrite(fields: &mut StudyFields, with: impl Fn(&str) -> String) {
    let mut numbers: Vec<&mut String> = vec![&mut fields.tobacco_rise, &mut fields.vaping_rise];
    numbers.extend(fields.people.iter_mut().map(|person| &mut person.device));
    for line in &mut fields.lines {
        numbers.extend([
            &mut line.price,
            &mut line.per_pack,
            &mut line.extras,
            &mut line.count,
            &mut line.lasts,
            &mut line.goal_count,
            &mut line.goal_lasts,
        ]);
        numbers.extend(line.rises.iter_mut().map(|rise| &mut rise.price));
    }
    for number in numbers {
        *number = with(number);
    }
}

/// **L'étude en JSON.** Les nombres y sont écrits à la façon neutre — un
/// point, pas d'espace — pour se rouvrir dans une autre langue.
pub fn to_file(fields: &StudyFields, today: NaiveDate) -> String {
    let mut study = fields.clone();
    rewrite(&mut study, |text| {
        text.chars().filter(|c| !c.is_whitespace()).map(|c| if c == ',' { '.' } else { c }).collect()
    });
    if study.start.trim().is_empty() {
        study.start = today.format("%Y-%m-%d").to_string();
    }
    study.years = study.years.clamp(1, YEARS_LIMIT);
    let file = File { format: FILE_MARK.to_string(), version: FILE_VERSION, study };
    serde_json::to_string_pretty(&file).unwrap_or_default()
}

/// **Rouvre une étude**, les nombres écrits dans la langue en cours.
pub fn from_file(text: &str, language: Language) -> Result<StudyFields, FileRefusal> {
    // La marque et la version d'abord : une étude à venir peut avoir changé
    // de forme, et doit s'entendre dire qu'elle est trop récente.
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
    let mut study = serde_json::from_str::<File>(text).map_err(|_| FileRefusal::NotAStudy)?.study;
    let (_, decimal) = money::separators(language);
    rewrite(&mut study, |text| text.replace('.', &decimal.to_string()));
    if study.people.is_empty() {
        study.people.push(PersonFields::default());
    }
    // Une ligne retouchée à la main ne peut pas désigner quelqu'un d'absent.
    let last = study.people.len() - 1;
    for line in &mut study.lines {
        line.person = line.person.min(last);
    }
    study.years = study.years.clamp(1, YEARS_LIMIT);
    Ok(study)
}

#[cfg(test)]
mod tests {
    //! Les chiffres sont ceux que Fabrice a lus et validés dans la
    //! discussion du 22/12/2026, recalculés à la main.
    use super::*;

    fn day(year: i32, month: u32, day: u32) -> NaiveDate {
        NaiveDate::from_ymd_opt(year, month, day).unwrap()
    }
    /// Des centimes aux micro-unités.
    fn cents(value: i64) -> i64 {
        value * UNIT / 100
    }
    const PACK: Product = Product::Cigarettes { per_pack: 20, packs: 1 };
    fn cigarettes(count: i64) -> Pace {
        Pace::Cigarettes { count: count * MILLI, every: Every::Day }
    }
    fn lasts(days: i64) -> Pace {
        Pace::Lasts { days: days * MILLI }
    }
    fn line(product: Product, price: i64, today: Option<Pace>, goal: Goal) -> Line {
        Line { person: 1, product, price: cents(price), today, goal, rises: Vec::new() }
    }
    fn study(lines: Vec<Line>) -> Study {
        Study {
            start: day(2026, 12, 22),
            now: day(2026, 12, 22),
            people: (1..=3).map(|id| Person { id, name: String::new() }).collect(),
            lines,
            purchases: Vec::new(),
            tobacco_yearly_rise: 0,
            vaping_yearly_rise: 0,
        }
    }
    fn rise(from: NaiveDate, price: i64) -> Rise {
        Rise { from, price: cents(price) }
    }
    fn year_of(line: Line) -> i64 {
        study(vec![line]).summary(Scope::Household).today.year
    }

    #[test]
    fn cigarettes_by_the_day() {
        let ten = study(vec![line(PACK, 1200, Some(cigarettes(10)), Goal::Stop)]);
        assert_eq!(ten.check(), Ok(()));
        let summary = ten.summary(Scope::Household);
        assert_eq!(summary.today, Cost { day: cents(600), month: cents(18_250), year: cents(219_000) });
        assert_eq!(summary.goal, Cost::default());
        assert_eq!(summary.saving, summary.today);
        let packs = |count, every| line(PACK, 1200, Some(Pace::Packs { count, every }), Goal::Stop);
        assert_eq!(year_of(packs(1_000, Every::Day)), cents(438_000));
        assert_eq!(year_of(packs(2_500, Every::Day)), cents(1_095_000));
        // Sept paquets par semaine, c'est un par jour.
        assert_eq!(year_of(packs(7_000, Every::Week)), cents(438_000));
    }

    #[test]
    fn a_carton_and_another_pack_size() {
        // Dix paquets à 120 € reviennent à 12 € le paquet.
        let carton = Product::Cigarettes { per_pack: 20, packs: 10 };
        assert_eq!(year_of(line(carton, 12_000, Some(cigarettes(10)), Goal::Stop)), cents(219_000));
        let packs = Pace::Packs { count: 500, every: Every::Day };
        assert_eq!(year_of(line(carton, 12_000, Some(packs), Goal::Stop)), cents(219_000));
        let of_25 = Product::Cigarettes { per_pack: 25, packs: 1 };
        assert_eq!(year_of(line(of_25, 1500, Some(cigarettes(25)), Goal::Stop)), cents(547_500));
    }

    #[test]
    fn rolling_tobacco() {
        let rolling = Product::Rolling { extras: cents(800) };
        let halved = study(vec![line(rolling, 1500, Some(lasts(4)), Goal::At(lasts(8)))]);
        let summary = halved.summary(Scope::Household);
        // 1 368,75 € de tabac et 96 € de feuilles et filtres.
        assert_eq!(summary.today.year, cents(146_475));
        // La moitié de l'un et de l'autre.
        assert_eq!(summary.goal.year, cents(73_238));
        // Ce qui s'affiche s'additionne : 1 464,75 − 732,38.
        assert_eq!(summary.saving.year, cents(73_237));
        // Sans feuilles ni filtres : 1 368,75 − 684,38.
        let bare = line(Product::Rolling { extras: 0 }, 1500, Some(lasts(4)), Goal::At(lasts(8)));
        assert_eq!(study(vec![bare]).summary(Scope::Household).saving.year, cents(68_437));
    }

    fn switching() -> Study {
        let mut study = study(vec![
            line(PACK, 1200, Some(cigarettes(10)), Goal::Stop),
            line(Product::Liquid, 600, None, Goal::At(lasts(6))),
            line(Product::Coils, 300, None, Goal::At(lasts(15))),
        ]);
        study.purchases.push(Purchase { person: 1, amount: cents(5000) });
        study
    }

    #[test]
    fn from_cigarettes_to_vaping() {
        let study = switching();
        assert_eq!(study.check(), Ok(()));
        let summary = study.summary(Scope::Household);
        assert_eq!(summary.goal.year, cents(43_800));
        assert_eq!(summary.saving.year, cents(175_200));
        // 50 € d'achat, 4,80 € économisés par jour.
        assert_eq!(study.payback_days(Scope::Household), Some(11));
        assert_eq!(study.saved(Scope::Household, study.start), -cents(5000));
        assert_eq!(study.saved(Scope::Household, day(2027, 12, 22)), cents(170_200));
    }

    #[test]
    fn a_household_adds_up() {
        let mut lines = vec![
            line(PACK, 1200, Some(cigarettes(10)), Goal::Stop),
            line(PACK, 1150, Some(cigarettes(20)), Goal::At(cigarettes(10))),
            line(Product::Liquid, 600, Some(lasts(6)), Goal::Unchanged),
            line(Product::Coils, 300, Some(lasts(15)), Goal::Unchanged),
        ];
        for (line, person) in lines.iter_mut().zip([1, 2, 3, 3]) {
            line.person = person;
        }
        let study = study(lines);
        let of = |scope| {
            let summary = study.summary(scope);
            (summary.today.year, summary.saving.year)
        };
        assert_eq!(of(Scope::Person(1)), (cents(219_000), cents(219_000)));
        assert_eq!(of(Scope::Person(2)), (cents(419_750), cents(209_875)));
        assert_eq!(of(Scope::Person(3)), (cents(43_800), 0));
        assert_eq!(of(Scope::Household), (cents(682_550), cents(428_875)));
    }

    #[test]
    fn a_price_rise() {
        let mut ten = line(PACK, 1200, Some(cigarettes(10)), Goal::Stop);
        ten.rises.push(rise(day(2027, 3, 1), 1250));
        let impact = impacts(&ten)[0];
        // 306 jours du 1er mars au 31 décembre.
        assert_eq!((impact.rest_of_year, impact.full_year), (cents(7_650), cents(9_125)));
        assert_eq!(impact.same_budget, Pace::Cigarettes { count: 9_600, every: Every::Day });
        ten.today = Some(Pace::Packs { count: 2_500, every: Every::Day });
        let impact = impacts(&ten)[0];
        assert_eq!((impact.rest_of_year, impact.full_year), (cents(38_250), cents(45_625)));
        // Un paquet à rouler qui augmente de 10 % doit durer 10 % de plus.
        let mut rolling = line(Product::Rolling { extras: 0 }, 1500, Some(lasts(4)), Goal::Stop);
        rolling.rises.push(rise(day(2027, 1, 1), 1650));
        let impact = impacts(&rolling)[0];
        assert_eq!(impact.same_budget, Pace::Lasts { days: 4_400 });
        // Le 1er janvier, le reste de l'année est l'année entière.
        assert_eq!(impact.rest_of_year, impact.full_year);
    }

    #[test]
    fn several_rises_follow_each_other() {
        let mut one = line(PACK, 1200, Some(cigarettes(20)), Goal::Stop);
        // Saisies dans le désordre.
        one.rises = vec![rise(day(2027, 9, 1), 1300), rise(day(2027, 3, 1), 1250)];
        let found = impacts(&one);
        assert_eq!(found[0].new_price, cents(1250));
        assert_eq!((found[1].old_price, found[1].new_price), (cents(1250), cents(1300)));
        let study = study(vec![one]);
        // 69 jours à 12 €, 184 à 12,50 €, 112 à 13 €.
        let year = cents(69 * 1200 + 184 * 1250 + 112 * 1300);
        assert_eq!(study.spent(Scope::Household, Side::Today, day(2027, 12, 22)), year);
        // Un point par mois, et un à chacune des deux dates.
        let curve = study.curve(Scope::Household, 1);
        assert_eq!(curve.len(), 15);
        assert_eq!((curve[0].today, curve[14].today), (0, year));
        assert!(curve.iter().all(|point| point.goal == 0));
    }

    #[test]
    fn a_rise_already_past_is_the_price_of_today() {
        let mut one = line(PACK, 1200, Some(cigarettes(20)), Goal::Stop);
        one.rises.push(rise(day(2026, 3, 1), 1250));
        let study = study(vec![one]);
        assert_eq!(study.summary(Scope::Household).today.year, cents(456_250));
        assert_eq!(study.spent(Scope::Household, Side::Today, day(2027, 12, 22)), cents(456_250));
    }

    #[test]
    fn a_leap_year_costs_the_same() {
        let study = study(vec![line(PACK, 1200, Some(cigarettes(10)), Goal::Stop)]);
        for years in 1..=YEARS_LIMIT {
            let end = study.curve(Scope::Household, years).pop().unwrap();
            assert_eq!(end.today, cents(219_000) * i64::from(years));
        }
    }

    #[test]
    fn the_yearly_rise_comes_after_the_last_rise() {
        let mut one = line(PACK, 1000, Some(cigarettes(20)), Goal::Stop);
        let mut plain = study(vec![one.clone()]);
        plain.tobacco_yearly_rise = 10 * MILLI;
        // 10 €, puis 11 €, puis 12,10 €.
        let three = plain.spent(Scope::Household, Side::Today, day(2029, 12, 22));
        assert_eq!(three, cents(365 * (1000 + 1100 + 1210)));
        // Une augmentation saisie un an après : la hausse annuelle attend
        // encore un an.
        one.rises.push(rise(day(2027, 12, 22), 1200));
        let mut typed = study(vec![one]);
        typed.tobacco_yearly_rise = 10 * MILLI;
        let three = typed.spent(Scope::Household, Side::Today, day(2029, 12, 22));
        assert_eq!(three, cents(365 * (1000 + 1200 + 1320)));
        // Celle du vapotage ne touche pas le tabac.
        typed.tobacco_yearly_rise = 0;
        typed.vaping_yearly_rise = 10 * MILLI;
        let three = typed.spent(Scope::Household, Side::Today, day(2029, 12, 22));
        assert_eq!(three, cents(365 * (1000 + 1200 + 1200)));
    }

    #[test]
    fn what_cannot_be_is_refused() {
        let good = || line(PACK, 1200, Some(cigarettes(10)), Goal::Stop);
        let fault = |line: Line| study(vec![good(), line]).check().unwrap_err();
        let expect = |fault| Refusal { fault, index: Some(1) };
        assert_eq!(fault(Line { price: 0, ..good() }), expect(Fault::Price));
        let empty = Product::Cigarettes { per_pack: 0, packs: 1 };
        assert_eq!(fault(Line { product: empty, ..good() }), expect(Fault::Pack));
        assert_eq!(fault(Line { today: Some(lasts(4)), ..good() }), expect(Fault::TodayPace));
        assert_eq!(fault(Line { goal: Goal::At(cigarettes(-1)), ..good() }), expect(Fault::GoalPace));
        assert_eq!(fault(line(Product::Liquid, 600, Some(lasts(0)), Goal::Stop)), expect(Fault::TodayPace));
        assert_eq!(fault(line(Product::Rolling { extras: -1 }, 1500, None, Goal::Stop)), expect(Fault::Extras));
        let twice = vec![rise(day(2027, 3, 1), 1250), rise(day(2027, 3, 1), 1300)];
        assert_eq!(fault(Line { rises: twice, ..good() }), expect(Fault::Rise));
        assert_eq!(fault(Line { person: 9, ..good() }), expect(Fault::Person));
        let mut rate = study(vec![good()]);
        rate.tobacco_yearly_rise = -1;
        assert_eq!(rate.check(), Err(Refusal { fault: Fault::YearlyRise, index: None }));
    }

    #[test]
    fn a_zero_typed_does_not_break_anything() {
        let none = study(vec![line(PACK, 1200, Some(cigarettes(0)), Goal::At(cigarettes(10)))]);
        assert_eq!(none.check(), Ok(()));
        let summary = none.summary(Scope::Household);
        assert_eq!((summary.today.year, summary.goal.year), (0, cents(219_000)));
        // Qui commence le tabac à rouler paie ses feuilles en entier.
        let rolling = Product::Rolling { extras: cents(800) };
        let new = study(vec![line(rolling, 1500, None, Goal::At(lasts(4)))]);
        assert_eq!(new.summary(Scope::Household).goal.year, cents(146_475));
    }

    #[test]
    fn nothing_typed_costs_nothing() {
        let empty = study(Vec::new());
        assert_eq!(empty.check(), Ok(()));
        assert_eq!(empty.summary(Scope::Household).today, Cost::default());
        assert_eq!(empty.payback_days(Scope::Household), None);
    }

    // --- Les champs, tels que la fenêtre les envoie ---

    fn typed(price: &str, count: &str) -> LineFields {
        LineFields {
            kind: "cigarettes".into(),
            price: price.into(),
            packaging: "pack".into(),
            per_pack: "20".into(),
            unit: "cigarettes-day".into(),
            count: count.into(),
            goal: "same".into(),
            ..LineFields::default()
        }
    }
    fn asked(lines: &[LineFields]) -> StudyFields {
        StudyFields {
            people: vec![PersonFields::default()],
            lines: lines.to_vec(),
            ..StudyFields::default()
        }
    }
    fn written(lines: &[LineFields]) -> Written {
        compute(&asked(lines), None, day(2026, 12, 22), Language::French).unwrap()
    }
    fn euros(cents_: i64) -> String {
        money::format(cents(cents_), Language::French)
    }

    #[test]
    fn the_fields_are_read_as_typed() {
        let mut two_and_a_half = typed("12,00", "2,5");
        two_and_a_half.unit = "packs-day".into();
        assert_eq!(written(&[two_and_a_half]).periods[2].today, euros(1_095_000));
        let mut carton = typed("120", "70");
        carton.packaging = "carton".into();
        carton.unit = "cigarettes-week".into();
        // Laissé vide, le paquet en contient vingt.
        carton.per_pack = String::new();
        assert_eq!(written(&[carton]).periods[2].today, euros(219_000));
        let rolling = LineFields {
            kind: "rolling".into(),
            price: "15".into(),
            lasts: "4".into(),
            extras: "8".into(),
            goal: "pace".into(),
            goal_lasts: "8".into(),
            ..LineFields::default()
        };
        let year = written(&[rolling]).periods.remove(2);
        assert_eq!(year.today, euros(146_475));
        assert_eq!(year.goal, Some(euros(73_238)));
    }

    #[test]
    fn a_line_not_finished_is_not_a_fault() {
        let blank = written(&[typed("", ""), typed("", "10"), typed("12", "")]);
        assert_eq!(blank.lines, [None, None, None]);
        assert!(blank.periods.is_empty());
        // La ligne finie compte, l'autre attend.
        let half = written(&[typed("12", "10"), typed("", "")]);
        assert_eq!(half.lines[0].as_ref().unwrap().today, Some(format!("{} par an", euros(219_000))));
        assert_eq!(half.lines[1], None);
        assert_eq!(half.periods[0].today, euros(600));
        assert_eq!((&half.periods[0].goal, &half.periods[0].gap), (&None, &None));
        // Un objectif choisi, pas encore chiffré : rien ne change.
        let waiting = LineFields { goal: "pace".into(), ..typed("12", "10") };
        assert_eq!(written(&[waiting]).periods[2].goal, None);
    }

    #[test]
    fn the_goal_and_the_gap_are_written() {
        let stop = LineFields { goal: "stop".into(), ..typed("12", "10") };
        let result = written(&[stop, typed("12", "20")]);
        assert_eq!(result.gap_label, "Économie");
        let year = &result.periods[2];
        assert_eq!((&year.goal, &year.gap), (&Some(euros(438_000)), &Some(euros(219_000))));
        // Un objectif plus cher ne s'appelle pas une économie.
        let more = LineFields { goal: "pace".into(), goal_count: "20".into(), ..typed("12", "10") };
        let result = written(&[more]);
        assert_eq!(result.gap_label, "Dépense en plus");
        assert_eq!(result.periods[2].gap, Some(euros(219_000)));
    }

    #[test]
    fn an_unreadable_field_is_named() {
        let named = |fields: LineFields| {
            let refused = compute(&asked(&[typed("12", "10"), fields]), None, day(2026, 12, 22), Language::French).unwrap_err();
            assert_eq!(refused.place, Place::Line(1));
            assert_ne!(i18n::text(Language::French, refused.key), refused.key);
            refused.field
        };
        assert_eq!(named(typed("0", "10")), "price");
        assert_eq!(named(typed("douze", "10")), "price");
        assert_eq!(named(typed("-3", "10")), "price");
        assert_eq!(named(typed("12", "1001")), "count");
        assert_eq!(named(LineFields { per_pack: "0".into(), ..typed("12", "10") }), "per_pack");
        assert_eq!(named(LineFields { per_pack: "2,5".into(), ..typed("12", "10") }), "per_pack");
        let rolling = LineFields { kind: "rolling".into(), price: "15".into(), lasts: "4".into(), ..LineFields::default() };
        assert_eq!(named(LineFields { lasts: "0".into(), ..rolling.clone() }), "lasts");
        assert_eq!(named(LineFields { extras: "x".into(), ..rolling.clone() }), "extras");
        assert_eq!(named(LineFields { goal: "pace".into(), goal_lasts: "0".into(), ..rolling }), "goal_lasts");
    }

    fn bought(kind: &str, price: &str, lasts: &str, goal_lasts: &str) -> LineFields {
        LineFields {
            kind: kind.into(),
            price: price.into(),
            lasts: lasts.into(),
            goal: if goal_lasts.is_empty() { "same" } else { "pace" }.into(),
            goal_lasts: goal_lasts.into(),
            ..LineFields::default()
        }
    }

    #[test]
    fn who_does_not_vape_yet_only_types_a_goal() {
        let stop = LineFields { goal: "stop".into(), ..typed("12", "10") };
        let mut fields = asked(&[stop, bought("liquid", "6", "", "6"), bought("coils", "3", "", "15")]);
        fields.people[0].device = "50".into();
        let result = compute(&fields, None, day(2026, 12, 22), Language::French).unwrap();
        assert_eq!(result.lines[1].as_ref().unwrap().today, None);
        let year = &result.periods[2];
        assert_eq!((&year.today, &year.goal), (&euros(219_000), &Some(euros(43_800))));
        assert_eq!(year.gap, Some(euros(175_200)));
        // Onze jours après le 22 décembre.
        assert!(result.payback.unwrap().contains("02/01/2027"));
        // Qui vapote déjà n'a pas d'objectif à donner.
        let already = written(&[bought("liquid", "6", "6", ""), bought("coils", "3", "15", "")]);
        assert_eq!((&already.periods[2].today, &already.periods[2].goal), (&euros(43_800), &None));
        fields.people[0].device = "cher".into();
        let refused = compute(&fields, None, day(2026, 12, 22), Language::French).unwrap_err();
        assert_eq!((refused.place, refused.field), (Place::Person(0), "device"));
    }

    #[test]
    fn the_amounts_are_at_the_price_of_today() {
        let mut one = line(PACK, 1200, Some(cigarettes(20)), Goal::Stop);
        one.rises.push(rise(day(2027, 3, 1), 1250));
        let mut study = study(vec![one]);
        assert_eq!(study.summary(Scope::Household).today.year, cents(438_000));
        study.now = day(2027, 3, 1);
        assert_eq!(study.summary(Scope::Household).today.year, cents(456_250));
        // La hausse annuelle attend son anniversaire.
        study.tobacco_yearly_rise = 10 * MILLI;
        assert_eq!(study.summary(Scope::Household).today.year, cents(456_250));
        study.now = day(2028, 3, 1);
        assert_eq!(study.summary(Scope::Household).today.year, cents(501_875));
    }

    #[test]
    fn each_person_has_a_name_and_an_amount() {
        let of = |person, line: LineFields| LineFields { person, ..line };
        let fields = StudyFields {
            people: ["Paul", " ", "Julie"]
                .map(|name| PersonFields { name: name.into(), ..PersonFields::default() })
                .to_vec(),
            lines: vec![
                of(0, LineFields { goal: "stop".into(), ..typed("12", "10") }),
                of(1, LineFields { goal: "pace".into(), goal_count: "10".into(), ..typed("11,50", "20") }),
                of(2, bought("liquid", "6", "6", "")),
                of(2, bought("coils", "3", "15", "")),
            ],
            ..StudyFields::default()
        };
        let result = |person| compute(&fields, person, day(2026, 12, 22), Language::French).unwrap();
        let home = result(None);
        let row = |rank: usize| (home.people[rank].name.as_str(), home.people[rank].gap.clone());
        assert_eq!(row(0), ("Paul", euros(219_000)));
        assert_eq!(row(1), ("Personne 2", euros(209_875)));
        assert_eq!(row(2), ("Julie", euros(0)));
        assert_eq!(row(3), ("Tout le foyer", euros(428_875)));
        assert_eq!(home.periods[2].today, euros(682_550));
        assert_eq!(result(Some(1)).periods[2].today, euros(419_750));
        // Une personne retirée entre-temps : le foyer.
        assert_eq!(result(Some(9)).periods[2].today, euros(682_550));
        // Une seule personne n'a pas de tableau.
        assert!(written(&[typed("12", "10")]).people.is_empty());
    }

    fn raised(from: &str, price: &str) -> RiseFields {
        RiseFields { from: from.into(), price: price.into() }
    }

    #[test]
    fn a_rise_is_written_in_full() {
        let one = LineFields { rises: vec![raised("2027-03-01", "12,50")], ..typed("12", "10") };
        let result = written(std::slice::from_ref(&one));
        let rise = &result.lines[0].as_ref().unwrap().rises[0];
        assert_eq!(rise.from, "2027-03-01");
        assert_eq!(
            rise.effect,
            format!(
                "+{} jusqu'au 31 décembre 2027, +{} sur une année entière. \
                 Pour garder le même budget : 9,6 cigarettes par jour.",
                euros(7_650),
                euros(9_125)
            )
        );
        // Une seule augmentation n'a pas besoin de total.
        assert!(result.rises.is_empty());
        let two = LineFields { rises: vec![raised("2027-03-01", "12,50")], ..typed("12", "20") };
        let total = written(&[one, two]).rises;
        assert_eq!(total.len(), 1);
        assert!(total[0].contains(&euros(22_950)) && total[0].contains(&euros(27_375)), "{total:?}");
        // À moitié tapée, elle attend.
        let half = LineFields { rises: vec![raised("", "12,50"), raised("2027-03-01", "")], ..typed("12", "10") };
        assert!(written(&[half]).lines[0].as_ref().unwrap().rises.is_empty());
    }

    #[test]
    fn a_rise_that_cannot_be_is_named() {
        let named = |rises: Vec<RiseFields>| {
            let fields = asked(&[typed("12", "10"), LineFields { rises, ..typed("12", "10") }]);
            let refused = compute(&fields, None, day(2026, 12, 22), Language::French).unwrap_err();
            (refused.place, refused.field)
        };
        assert_eq!(named(vec![raised("2027-02-30", "13")]), (Place::Rise(1, 0), "from"));
        let twice = vec![raised("2027-03-01", "13"), raised("2027-03-01", "14")];
        assert_eq!(named(twice), (Place::Rise(1, 1), "from"));
        assert_eq!(named(vec![raised("2027-03-01", "0")]), (Place::Rise(1, 0), "price"));
        let mut fields = asked(&[typed("12", "10")]);
        fields.vaping_rise = "101".into();
        let refused = compute(&fields, None, day(2026, 12, 22), Language::French).unwrap_err();
        assert_eq!((refused.place, refused.field), (Place::Window, "vaping_rise"));
    }

    #[test]
    fn a_rise_spreads_by_the_same_percentage() {
        let source = LineFields {
            rises: vec![raised("2027-01-01", "12"), raised("2027-03-01", "12,60")],
            ..typed("10", "10")
        };
        let carton = LineFields { packaging: "carton".into(), ..typed("110", "10") };
        let fields = asked(&[source, carton, typed("", "10"), bought("liquid", "6", "6", "")]);
        // 12 → 12,60 : 5 %. Ni la ligne sans prix, ni le vapotage.
        let found = spread(&fields, 0, 1, Language::French);
        assert_eq!(found, [Spread { line: 1, rise: raised("2027-03-01", "115,50") }]);
        assert!(spread(&fields, 0, 7, Language::French).is_empty());
    }

    /// L'info-bulle : au dernier jour, elle dit les montants de la phrase ; le
    /// jour d'une hausse, elle dit aussi les prix.
    #[test]
    fn the_hover_reads_the_curves_day_by_day() {
        let stop = LineFields {
            goal: "stop".into(),
            rises: vec![raised("2027-03-01", "12,50")],
            ..typed("12", "20")
        };
        let read = |years: u32| {
            let mut fields = asked(std::slice::from_ref(&stop));
            fields.years = years;
            let result = compute(&fields, None, day(2026, 12, 22), Language::French).unwrap();
            loan_charts::hovered(&result.chart)
        };
        let points = read(1);
        assert_eq!((points.len(), points[0].0.as_str()), (366, "22/12/2026"));
        assert_eq!(points[1].1[0], format!("si je continue : {}", euros(1200)));
        let year = euros(69 * 1200 + 296 * 1250);
        let last = points.last().unwrap();
        assert_eq!(last.0, "22/12/2027");
        assert_eq!(
            last.1,
            [
                format!("si je continue : {year}"),
                format!("avec mon objectif : {}", euros(0)),
                format!("Économie : {year}")
            ]
        );
        let rise = points.iter().find(|(title, _)| title == "01/03/2027").unwrap();
        assert_eq!(rise.1[3], format!("{} → {}", euros(1200), euros(1250)));
        // Dix ans : autant de points à peine, et le jour de la hausse y est.
        let ten = read(10);
        assert!(ten.len() < 380 && ten.iter().any(|(title, _)| title == "01/03/2027"));
    }

    #[test]
    fn the_chart_tells_the_same_as_its_sentence() {
        let stop = LineFields {
            goal: "stop".into(),
            rises: vec![raised("2027-03-01", "12,50")],
            ..typed("12", "20")
        };
        let mut fields = asked(&[stop]);
        fields.years = 1;
        let at = |fields: &StudyFields, today| compute(fields, None, today, Language::French).unwrap();
        let result = at(&fields, day(2026, 12, 22));
        assert_eq!(result.start, "2026-12-22");
        // 69 jours à 12 €, 296 à 12,50 €.
        let year = euros(69 * 1200 + 296 * 1250);
        assert_eq!(result.headline, format!("Au bout de 1 an, avec votre objectif : {year} économisés."));
        assert!(result.chart.contains("avec mon objectif") && result.chart.contains(loan_charts::GREEN));
        assert!(result.chart.contains(&format!("{} → {}", euros(1200), euros(1250))));
        assert!(!result.chart.contains("Aujourd'hui") && result.since.is_none());
        // Rouverte dix jours plus tard : le repère, et ce qui est déjà gagné.
        fields.start = "2026-12-22".into();
        let later = at(&fields, day(2027, 1, 1));
        assert!(later.chart.contains("Aujourd&#39;hui"));
        assert!(later.since.unwrap().contains(&euros(12_000)));
        // Sans objectif, une seule courbe et ce qu'elle coûte.
        fields.lines[0].goal = "same".into();
        fields.years = 99;
        let alone = at(&fields, day(2026, 12, 22));
        assert!(alone.headline.starts_with("Au bout de 10 ans, si rien ne change"));
        assert!(!alone.chart.contains("avec mon objectif") && !alone.chart.contains(loan_charts::GREEN));
        // Un objectif plus cher se voit en orange.
        let more = LineFields { goal: "pace".into(), goal_count: "20".into(), ..typed("12", "10") };
        let more = written(&[more]);
        assert!(more.headline.contains("dépensés en plus") && more.chart.contains(loan_charts::ORANGE));
        fields.start = "1789-07-14".into();
        let refused = compute(&fields, None, day(2026, 12, 22), Language::French).unwrap_err();
        assert_eq!(refused.field, "start");
    }

    #[test]
    fn a_study_comes_back_from_its_file() {
        let mut fields = StudyFields {
            people: vec![
                PersonFields { name: "Paul".into(), device: "1 050,50".into() },
                PersonFields::default(),
            ],
            lines: vec![
                LineFields { rises: vec![raised("2027-03-01", "12,50")], ..typed("12,00", "2,5") },
                LineFields { person: 1, ..bought("liquid", "6", "", "6") },
            ],
            tobacco_rise: "2,5".into(),
            years: 5,
            ..StudyFields::default()
        };
        let text = to_file(&fields, day(2026, 12, 22));
        assert!(text.contains("\"1050.50\"") && text.contains("\"2.5\""));
        // Rien de calculé dans le fichier.
        assert!(!text.contains("par an"));
        let english = from_file(&text, Language::English).unwrap();
        assert_eq!((&*english.lines[0].price, &*english.people[0].device), ("12.00", "1050.50"));
        let french = from_file(&text, Language::French).unwrap();
        fields.start = "2026-12-22".into();
        fields.people[0].device = "1050,50".into();
        assert_eq!(french, fields);
        let result = |fields: &StudyFields| compute(fields, None, day(2027, 6, 1), Language::French);
        assert_eq!(result(&french), result(&fields));
    }

    #[test]
    fn a_foreign_file_is_refused() {
        let french = Language::French;
        assert_eq!(from_file("bonjour", french), Err(FileRefusal::NotAStudy));
        let other = r#"{"format":"radinus-projet-reduction","version":1}"#;
        assert_eq!(from_file(other, french), Err(FileRefusal::NotAStudy));
        let newer = r#"{"format":"radinus-etude-tabac","version":2,"tout":"autre"}"#;
        assert_eq!(from_file(newer, french), Err(FileRefusal::TooRecent));
        let odd = r#"{"format":"radinus-etude-tabac","version":1,"study":{"lines":[{"person":7}]}}"#;
        let read = from_file(odd, french).unwrap();
        assert_eq!((read.people.len(), read.lines[0].person, read.years), (1, 0, 1));
    }

    /// Un foyer complet : tout ce que l'outil sait faire à la fois.
    fn household() -> StudyFields {
        let of = |person, line: LineFields| LineFields { person, ..line };
        StudyFields {
            people: vec![
                PersonFields { name: "Paul".into(), device: "50".into() },
                PersonFields { name: "Marie \"M\" #1".into(), device: String::new() },
            ],
            lines: vec![
                of(0, LineFields {
                    goal: "stop".into(),
                    rises: vec![raised("2027-03-01", "12,50")],
                    ..typed("12", "10")
                }),
                of(0, bought("liquid", "6", "", "6")),
                of(1, LineFields { extras: "8".into(), ..bought("rolling", "15", "4", "8") }),
                of(1, typed("", "")),
            ],
            years: 3,
            start: "2026-12-22".into(),
            vaping_rise: "2".into(),
            ..StudyFields::default()
        }
    }

    #[test]
    fn the_report_is_composed() {
        let today = day(2027, 6, 1);
        for (person, language) in [(None, Language::French), (Some(1), Language::Polish), (Some(0), Language::English)] {
            let bytes = pdf(&household(), person, today, language).unwrap().expect("un rapport").expect("Typst");
            assert!(bytes.starts_with(b"%PDF"));
        }
        assert!(pdf(&asked(&[typed("", "")]), None, today, Language::French).unwrap().is_none());
        // Une seule ligne, sans objectif ni augmentation.
        let plain = pdf(&asked(&[typed("12", "10")]), None, today, Language::French);
        assert!(plain.unwrap().unwrap().is_ok());
    }

    #[test]
    fn the_workbook_has_its_three_sheets() {
        let french = Language::French;
        let today = day(2026, 12, 22);
        let book = super::book(&household(), None, today, french).unwrap().unwrap();
        assert_eq!(book.len(), 3);
        // La ligne pas finie n'y est pas ; la personne a sa colonne.
        assert_eq!(book[0].rows.len(), 4);
        assert_eq!(book[0].rows[1][0], SheetCell::text("Paul"));
        assert_eq!(book[0].rows[1][3], SheetCell::text("10 cigarettes par jour"));
        assert_eq!(book[0].rows[1][4], SheetCell::money(cents(219_000)));
        assert_eq!(book[0].rows[2][5], SheetCell::text("un achat tous les 6 jours"));
        assert!(book[0].rows.iter().all(|row| row.len() == 7));
        // Trois ans de mois, le départ, et l'augmentation du 1er mars.
        assert_eq!(book[2].rows.len(), 1 + 37 + 1);
        assert_eq!(book[2].rows[1][2], SheetCell::money(cents(5_000)));
        // Seule, une personne n'a pas de colonne à son nom.
        let alone = super::book(&asked(&[typed("12", "2,5")]), None, today, french).unwrap().unwrap();
        assert_eq!(alone[0].rows[1][2], SheetCell::text("2,5 cigarettes par jour"));
        assert!(super::book(&asked(&[]), None, today, french).unwrap().is_none());
    }
}
