# The windows of Radinus

Radinus 1.9.3 numbers its windows F01 to F38, and Radinus 2.0.0 keeps those
numbers. A window that 1.9.3 never had takes the next free number after F38 —
F39 is the first, the crossed balance of 2.1.0. The comment at the top of
every page names its own — `// F02 — « Liste opérations du compte »` — and
this file is the map from that number to the files that make it.

Read `Architecture.md` §6 first if you have not: it explains the window
lifecycle these pages live under, and it is not the usual one.

---

## 1. How a window is made

Four things, in four places:

| Where | What it holds |
|---|---|
| `src-tauri/src/windows.rs` | The `WindowSpec`: its **label** (Tauri's identity for it), its page, its title key, its size, whether it is closable and resizable, and its parent. |
| `src-tauri/capabilities/default.json` | The label again. **A window missing here cannot talk to Rust at all** — not even to close itself. |
| `vite.config.ts` | The page again. A page missing here is not built, and the window opens on a 404. |
| `ui/windows/<name>.html` + `.ts` | The window itself. |

Those four are checked against each other by the crossings
(`src-tauri/src/crossings.rs`). Forget one and `cargo test -p radinus --lib`
names it.

**One page can serve several windows.** The seven nomenclatures share one list
page and one form page; the six statistics share one page; the two budget
doors share one. Which one it is travels in the address (`?kind=category`,
`?axis=payee`, `?mode=control`) **and** in the label, and both matter: an axis
carried by the label but not by the address opened six distinct windows all
showing the categories.

---

## 2. The catalogue

### The middle of the application

| F | Name | Label | Page |
|---|---|---|---|
| F01 | Fenêtre principale | `main` | `index.html` |
| F02 | Liste opérations du compte | `operations` | `operations-list.html` |
| F03 | Fiche opération | `operation-form` | `operation-form.html` |
| F04 | Fiche sous-opération | `sub-operation-form` | `sub-operation-form.html` |
| F05 | Classification rapide | `quick-classification` | `quick-classification.html` |

F05 classifies in bulk, on a draft held in memory: seven characteristics —
five nomenclatures, the status and, since 3.0.0, the verification — each as a
tick box and a list in the banner, and as a column with its drop-down list in
the table. A « Référence paiement » column follows the label (26/10/2026) — to
see and filter, whole on hover, never edited here. Nothing reaches the database until the diskette is clicked.

« Déduire de l'historique » (23/12/2026, P-86) fills them from operations of
the same name classified before: by the right-click for the five
classifications at once (`quick_classification_deduce`, which answers `ask`
when « Compléter ou Remplacer ? » must be put first), or in one drop-down list
of the band (`deduce` of `quick_classification_apply`). The deduced boxes are
tinted until saved. The engine is `radinus_core::from_history`; its four
settings are the « Classement d'après l'historique » sheet of the preferences.

F02's right-click offers the same (« Déduire le classement de l'historique »,
24/12/2026, `operations_deduce`): called without `only_empty` it writes
nothing and says which question to ask, then it writes at once.

F02 is the window everything else orbits: nineteen columns (« Référence
paiement » joined on 19/10/2026, after the label, to see and filter only —
it is changed in F03), the tree of mothers
and daughters, the running balance, the three totals, the Période and Filtre
menus, the export by right-click and the printing menu. Its columns are the
user's own (P-49): a header is dragged to move its column, a right-click on
the header row ticks columns in and out, and the layout — order, hidden
columns, widths — is kept in `Preferences`, one for all accounts. The
mechanism is the shared table's (`layoutName`, and an `id` per column). The
detail at the bottom of the seven statistics and of the crossed balance asks
for it too (P-50) — one layout per statistic, the table being named after its
axis — and never the matrix above.

A layout saved before a column was born keeps the user's order, widths and
colours: the new column takes its place after its original left neighbour
(`readLayout`), wherever the user has moved that one.

F02's Divers menu also holds the **vision par groupe selon le tri** (P-76):
heads with the group's word and the Pointé / Engagé / Prévu / Total sums, drawn
between the rows when the sort is on a groupable column. Switching it on folds
every mother; switching it off unfolds again the ones that were. The window declares what groups (`Grouping` in `table.ts`:
`groupable`, `of`, `line`); the table, which alone knows the order, places the
heads. They live only in `render()` — never in `visible()` — so selection,
copy and export do not see them. Amounts come from the core (`format_amounts`).
The table knows F02's tree through `parentOf` (P-77): only the mothers are
sorted, and every sub-operation stays under its own whatever the column.
Each head folds and unfolds its group (« + / − », *Tout replier / Tout déplier*);
the view is remembered in the base (`operations.vision-par-groupe`: on/off,
folded, sorted column and direction) and restored on opening;
a folded group's rows leave `visible()` — and so the selection, the copy and
the export — while `ordered()` still feeds the heads and their sums.

### Accounts

| F | Name | Label | Page |
|---|---|---|---|
| F04 / F06 | Gestion des comptes | `accounts-list`, `accounts-select`, `accounts-stats` | `accounts-list.html?mode=…` |
| F07 | Soldes de vos comptes | `balances` | `balances.html` |
| F08 | Fiche compte | `account-form` | `account-form.html` |
| F09 | Transférer un montant | `transfer` | `transfer.html` |
| F32 | Relevé d'identité bancaire | `rib` | `rib.html` |
| — | Assistant de recherche des doublons | `duplicates` | `duplicates.html?account=…` |

**The accounts list has three uses and three labels.** Managing accounts,
choosing *one* account (for the operations list, the quick classification, the
duplicate search, the statement import, the Money import, the bank details), and choosing
*several* (for the six statistics, the dashboard, the balance curve). What one
came to do travels
with the question — without it, choosing an account would always open the same
thing, whichever menu entry was clicked.

F08 carries the **Outils** menu: setting the opening pointed balance from the
bank's current balance, the account statistics, and deleting every operation
of the account.

**Assistant de recherche des doublons** (29/10/2026, P-79) opens on one account chosen in
the accounts list (target `duplicates`). At the top, F02's Période menu
(« pour rendre la recherche plus rapide »), the period (the current month by
default) and the four levels, ticked as the preferences say. In the
middle, the suspected groups under their head — level, nature (doublon,
triplon, X4…), total, amount after processing — the surest first; a sort
orders the inside of each group only (the table's `groupOf`). The first column
is « Garder celle-ci », on one line or more of a group: kept lines turn green,
the others of a treated group red with their label and reference struck
through. The foot counts the treated groups and what will be deleted, and
shows the three balances before and after, with the gap. **A two-step
assistant**: Valider turns the same window to step 2, the summary — the Période
menu, the dates, the levels and the boxes disappear; a second table lists the
treated groups with what each kept line takes over, the warnings sit under it,
the foot stays. The title says the step, « (Étape 1/2) » or « (Étape 2/2) ».
The panel is an assistant's: step 1 has the « Étape suivante » arrow
(`step_next.svg`); step 2 has the « Étape précédente » arrow
(`step_previous.svg`), back to the table with the marking intact, and the
floppy disk, « Enregistrer » (one short question, then taking over and
deleting in one transaction, and the journal). At both steps the door closes
the assistant, asking first when a marking is under way.

### Nomenclatures

| F | Name | Label | Page |
|---|---|---|---|
| F10 | Fiche d'une nomenclature | `<kind>-form` | `nomenclature-form.html?kind=…` |
| F11 | Liste d'une nomenclature | `<kind>-list` | `nomenclature-list.html?kind=…` |
| F36 | Fiche modèle d'opération | `operation-template-form` | `operation-template-form.html` |
| F37 | Liste des modèles d'opérations | `operation-templates`, `operation-templates-select` | `operation-templates-list.html` |

`<kind>` is one of `category`, `assignment`, `payment-mode`, `payee`,
`project`, `budget-line`, `bank` — so fourteen windows out of two pages. The
dossier says it outright: *"gabarit identique pour les fiches Affectation,
Mode, Tiers, Projet, Poste budgétaire, Banque — sans le champ Poste
budgétaire"*.

### Cheques

| F | Name | Label | Page |
|---|---|---|---|
| F12 | Fiche chèque | `cheque-form` | `cheque-form.html` |
| F13 | Liste des chéquiers | `chequebooks`, `chequebooks-select` | `chequebooks-list.html` |
| F14 | Composition du chéquier | `cheques`, `cheques-select` | `cheques-list.html` |
| — | Association chèque ↔ opération | `cheque-operations` | `cheque-operations.html` |
| F31 | Paramètres chéquier | `chequebook-form` | `chequebook-form.html` |

F13 and F14 each have a **selecting** mode with its own label, for when
another window is asking for a chequebook or a cheque rather than managing
them.

### Recurring operations

| F | Name | Label | Page |
|---|---|---|---|
| F15 | Fiche opération périodique | `recurring-form` | `recurring-form.html` |
| F16 | Proposition de calendrier | `recurring-calendar` | `recurring-calendar.html` |
| F38 | Liste des opérations périodiques | `recurring` | `recurring-list.html` |

### Importing

| F | Name | Label | Page |
|---|---|---|---|
| F17 | Importation de relevés bancaires | `statement-import` | `statement-import.html` |
| F18 | Rapprocher une transaction | `statement-form` | `statement-form.html` |
| — | Découpage d'un relevé CSV | `csv-statement` | `csv-statement.html` |
| F34 | Importation Excel — la zone | `excel-import` | `excel-import.html` |
| F35 | Importation Excel — les champs | `excel-fields` | `excel-fields.html` |
| — | Importation Excel — la destination | `excel-association` | `excel-association.html` |
| — | Assistant d'importation Money | `mny-import` | `mny-import.html?account=…` |

« Importation de fichier JSON / XML » (P-78) opens **F34 itself** with
`kind=structured`: the capture groups are hidden and replaced by the list, the
date-format and the amount-format menus, so steps 2 and 3 stay its children,
exactly as for Excel. Only their window titles change while a JSON / XML import
is under way.

**Assistant d'importation Money** (05/11/2026) opens on one account chosen in
the accounts list (target `mny-import`), and does all its work in one window,
its title saying the step, « (Étape 1/4) » to « (Étape 4/4) ». Step 1: the
`.mny` file, chosen and read by Rust (its password asked only if it has one),
the Money account in a drop-down menu with its opening balance, and the
preview. Step 2: one sentence, then a table — « Dans votre fichier Money »,
« Exemple tiré du fichier », an arrow, « Dans Radinus » — with one row per
piece of Money data (category, subcategory, payee, payment method,
classifications 1 and 2, reference, memo), its example values with their line
counts and its drop-down menu set on the proposal; a piece absent from the
file is greyed, two pieces sent to the same field turn red and are refused
there and then. The payee's row asks whether it also gives payees (« Non,
aucun tiers » proposed; it always gives the label). Beside the table, the
framed « Comment importer les opérations »: four questions — the label, the
status of a cleared and of an uncleared transaction, the scheduled bills —
each with the number of operations it touches. The preview (date, label,
amount, budget line, category, payee, « Autres »; an empty column hidden)
follows each change. Step 3: every Money value with its drop-down menu — « À créer », « Non
précisé », then the elements of its nomenclature —, set on the element of the
same name when there is one. Step 4: the summary, and a warning when the
account already has operations over the period. The arrows go forward and
back without losing anything; the door closes the assistant at every step,
asking first once a file is read. Step 4 has the floppy disk, « Enregistrer l'importation »: one short question,
then the import in one transaction (P-81), the journal, a message with one
« OK » button saying what was imported and created, and the assistant
closes: another account, another opening. When the account has no
opening cleared balance and Money has one, step 4 offers to take it, ticked.

The same yellow folder opens an `.ofx` **or** a `.csv`. When it is a CSV, the
cutting window steps in first; once validated, its lines fall into the
integration window **as if they had been OFX**.

Since 19/10/2026 (P-75) F17 shows a « Référence paiement » column after the
label — the bank's `MEMO`, whole on hover — and F18 has a « Référence
paiement » field under the label (255 characters, the label 300), changed
like the other fields before the line goes in. What the `MEMO` becomes is set
in Préférences › Importation › Relevés OFX: two drop-down menus since
20/10/2026 — « Libellé de l'opération » (the name by default, the memo, or
the name followed by the memo) and « Référence paiement » (the memo by
default, the name, the name followed by the memo, or nothing) —, software
settings that live without an open base and apply to the next statement
opened.

### Statistics and analysis

| F | Name | Label | Page |
|---|---|---|---|
| F20–F24 | Statistiques, seven axes | `statistics-<axis>` | `statistics.html?axis=…` |
| — | Graphiques, seven axes | `charts-<axis>` | `charts.html?axis=…` |
| — | Graphiques of F40 | `charts-period` | `charts.html?axis=period` |
| — | Vue en 3D of F40 | `cube-period` | `statistics-cube.html?axis=period` |
| — | Vue en 3D, seven axes | `cube-<axis>` | `statistics-cube.html?axis=…` |
| F19 | Tableau de bord | `dashboard` | `dashboard.html` |
| F25 | Évolution du solde | `balance-curves` | `balance-curves.html` |
| F39 | Bilan croisé | `crossed-balance` | `crossed-balance.html` |
| F40 | Analyse Évolution du solde | `balance-analysis` | `balance-analysis.html` |

`<axis>` is `category`, `assignment`, `budget-line`, `payment-mode`, `payee`,
`project` or `verification`.

**The seventh axis is not a nomenclature** (3.0.0, 03/10/2026). The first six
cross a list the user manages with time; `verification` crosses the closed
list of four — to verify, verified, doubtful, disputed. It is the same page
and the same template, with two differences held in `statistics::Axis`: its
rows come from the `Verification` table, named in the language of the
interface, and it has no « Sans … » row — a value outside the list is counted
under « À vérifier ». It did not take a number of its own: like the six, it is
`statistics.html` with another axis. The detail under the matrix carries a
« Vérification » column in all seven.

**« Graphiques » draws the matrix** (25/12/2026, P-87), opened by the pie under
the two clocks of the seven statistics. The core writes and draws everything (`radinus_core::statistics_charts`):
four figures, the ring, the ranking, the months, the year. The window chooses
the side and the item to follow, and `chart-hover.ts` reads the bubbles. The
table sends its parameters each time it recomputes
(`follow_statistics_charts`); the clocks of the charts turn the table's
(`statistics-year:<axis>`).

**The same pages, drawings and cube, serve « Analyse Évolution du solde »** (25/12/2026, P-89), on
the traced zone or the whole period, with a list of subjects and the two dates
above the figures. `radinus_core::statistics_period` counts, by day, week, month
or year; F40 sends its dates (`follow_period_charts`), and the clocks shift it
(`analysis-shift`).

**« Vue en 3D » is the matrix in relief** (25/12/2026, P-88), opened by the
cube under the pie in the seven statistics. `radinus_core::statistics_cube` gives rows, heights and phrases; `cube.ts`
draws them on a canvas and knows nothing of money. It follows the table the way
the charts do.

**The detail tables show the payment reference** (20/10/2026, P-75): in the
seven statistics, F39 and F40, a « Référence paiement » column follows the
label — to see, sort and filter, whole on hover, edited in the form. The
seven statistics and F39 show ventilations in place of their mothers; a
ventilation has no reference of its own, so it **shows its mother's**
(`operations::with_mothers_reference`) — on screen only, nothing is written.
A layout saved before keeps its order, widths and hidden columns; the new
column slips in after the label.

**F40 is F25's chart with the reason under it** (3.0.0, 05/10/2026, P-54):
one drags a zone on the chart, and the operations of that zone appear in a
table below, with a line that sums the zone up — balance before, balance
after, change, debits, credits. The chart's drawing code is a *copy* of
F25's, at the author's request: F25 is not touched and the two windows live
apart. The zone is computed in the core beside the curve
(`balance_curve::zone`), so the change announced is the sum of the rows shown.

**F39 is the first window Radinus 2 adds of its own** (2.1.0, 25/08/2026):
1.9.3 stopped at F38, so a new window takes the next free number rather than
squeezing into a used one. The six statistics cross one nomenclature with
time; F39 crosses two nomenclatures with each other — categories down the
side, assignments across the top — and fixes the time to a single month, which
one steps through with the two clocks. It shares the template of the six, and
its rules of its own are at the top of `crossed-balance.ts`.

### Budget

| F | Name | Label | Page |
|---|---|---|---|
| F26 | Saisie du budget | `budget-entry` | `budget.html?mode=entry` |
| F27 | Contrôle du budget | `budget-control` | `budget.html?mode=control` |

**Two doors, two questions**: one enters a budget, the other checks whether it
was kept. Two menu entries and two labels rather than two tabs of one window.

### Tools

| F | Name | Label | Page |
|---|---|---|---|
| F41 | Simulation de crédit | `loan-simulation` | `loan-simulation.html` |
| F42 | Consommation d'un appareil électrique | `appliance-cost` | `appliance-cost.html` |
| F43 | Mon matelas de sécurité | `safety-cushion` | `safety-cushion.html` |
| F44 | Objectif Épargne | `savings-goal` | `savings-goal.html` |
| F45 | Et si je réduisais… ? | `spending-cut` | `spending-cut.html` |
| F46 | Préparer mes vacances | `holiday` | `holiday.html` |
| F47 | Carnet de ma voiture | `car-logbook` | `car-logbook.html` |
| F48 | Partager une dépense | `sharing` | `sharing.html` |
| F49 | Tabac et vapotage | `tobacco` | `tobacco.html` |
| F50 | Mes dépenses régulières | `regular` | `regular.html` |

**F41 simulates a fixed-rate loan and weighs it against the database's
history** (3.0.0, 08/10/2026, P-58). Menu Outils, a main menu of its own between
Nomenclatures and Paramètres (P-61). At the
top, always visible: the type of loan, three linked sliders — amount,
monthly payment, term in months — each with its text field, then the rate, the
fees and the insurance, and the PDF report button. Below, three tabs: « Le
crédit » (eight figures, the cost ring, the outstanding principal, the
repayment schedule) and « Puis-je le rembourser ? » (the accounts to study, the
period, the verdict with its gauge, the income ring, the month-by-month bars,
the projected balance), and « Réglages du jugement » (the three judging
methods side by side, P-60). The window computes nothing and writes nothing: the
core settles the sliders, writes every figure and draws every chart as SVG
(`loan`, `loan_report`, `loan_charts`) — the same SVG the PDF report embeds.
Nothing is stored; the window is hidden, not destroyed, so a simulation is
still there when it is reopened while Radinus runs.

**F42 says what an electrical appliance costs** (3.0.0, 09/10/2026, P-62).
Menu Outils, under F41. One page, no tab: two cards at the top — the
appliance (running: power, hours per day, days per week, share in off-peak
hours; standby: power, hours per day of use) and the contract (option,
prices, off-peak hours, « Reprendre le tarif enregistré ») — then three tiles
(per day, per month, per year: cost and kWh), the standby sentence, the ring
of where the money goes and the one-year detail. The appliance fields start
empty; the contract starts from the `tarif.electricite` preference and
changes made here apply to this calculation only. The core reads the fields,
computes and writes (`appliance`); the ring is `loan_charts::donut`. No PDF.
The window reloads the saved tariff when the preferences save it
(`electricity-tariff-changed`) or when the database moves under it.

**F49 says what tobacco and vaping cost, and what a goal would change**
(3.4.0, 22/12/2026, P-84). Menu Outils, under F42, always lit: it reads
nothing in the database. At the top, the household — hidden for a single
person, who only sees « Ajouter une personne » — and the files. Two tabs,
« Tabac » and « Vapotage »: one card per product (packs of cigarettes, rolling
tobacco; liquid, coils) in three columns — the product and its price, today,
the goal — with its dated price rises below; « Appliquer aux autres lignes »
gives the other cards of the tab the same percentage on the same day. The
vaping tab also takes the device to buy. **The result is shared by the tabs**:
three tiles (per day, month, year), the rises added up, the payback date, one
row per person, then the chart — both curves from the day of the study, the
saving between them, 1 to 10 years. A line not finished yet simply waits; an
unreadable field is marked. No price is suggested. The core reads the fields,
computes, writes and draws (`tobacco`). Moving the mouse over the chart shows
the date and the amounts (25/12/2026): the core writes them in the drawing
(`loan_charts::hover`), `chart-hover.ts` finds the nearest point — one day
apart over a year. Every curve of the Outils menu does the same: F41, F43,
F44, F45, F50. The study is kept in a JSON file; PDF
and Excel cover what is being looked at, the household or one person. The door
asks before forgetting, as in P-69.

**F50 finds what leaves the accounts on its own, and what stopping part of it
would save** (3.4.0, 22/12/2026, P-85). Menu Outils, just before F45: one looks
at what goes out by itself, then imagines wider cuts. Left: the accounts to
study (spending accounts ticked to start with), the history — 13, 25, 37 or 61
months —, and the files. Right: the total and each family (per year and per
month), the sentence that sums up the choices, the table, the chart. The person
sorts each expense — can do without, can pay less, nothing to do for now — and
then stops it or types a hoped-for price; lines can be added by hand, or
removed to a bin under the table, from which each can be restored. A click on a name shows its last payments and its own curve.
The core finds (`regular`), weighs, writes and draws (`regular_study`); it
reads the database and never writes to it. The window keeps the choices and
sends them back; the core matches each one with its expense at every reading.
The study is kept in a JSON file, with PDF and Excel; the door asks before
forgetting (P-69).

**F43 tells how many months savings would last if income stopped** (3.0.0,
09/10/2026, P-63). Menu Outils, under F42. Left: the accounts with two tick
boxes each (« Épargne », « Dépenses »), the period, the fallback income, and
the spending categories, each with its monthly average and a tick box. Right:
the gauge of months covered (0–12, red/orange/green at 3 and 6) with the
verdict and five figures, the two thresholds and when they would be reached,
the projected savings until they run out. The core does everything
(`cushion`); the window keeps only what is ticked. Nothing is stored; the
window rereads the accounts on focus and when operations or accounts change.

**F44 projects the balance of the followed accounts** (3.0.0, 10/10/2026,
P-64). Menu Outils, under F43. Left: the followed accounts (savings accounts
ticked to start with, all of them if there are none), the reference period
(last 12 months, a year, or a range of years with two lists), the question
among three, and its fields — target amount, target date (month list and
year), annual rate, extra effort per month (hidden for the third question,
whose answer it is). Right: the answer in one sentence with its range, the
figures, the chart (real balance of the last twelve months, projection,
range, goal), the notes and the period. The core reads, projects and writes
(`savings_goal`); the chart reuses the frame of `loan_charts`.

**F45 shows what cutting some spending would change** (3.0.0, 10/10/2026,
P-66). Menu Outils, under F44. Left: the followed accounts (all ticked to
start with) and the period, then the settings — group by (categories, payees,
budget lines), horizon slider 1–10 years, rate, target — and the files
(open a project, save it, PDF report, Excel export; P-68).
Right: the answer and its tiles, the table where cuts are typed (a field and
a % / money unit per line; the table is updated in place while its items do
not change, so the field being typed keeps its place), the chart without and
with the cuts, the ring after the cuts, the notes. The door clears every cut,
the rate, the target and the horizon before hiding the window. The core reads,
projects, writes and composes the PDF, the workbook and the JSON project
(`cutback`); the period helper is shared (`period-range.ts`). As in F46, the
project is opened by the Rust-side picker. The door of F45 and F46 asks first
when typed figures would be lost (save and leave, discard and leave, stay;
P-69).

**F46 says what the next trip will cost** (3.0.0, 10/10/2026, P-67). Menu
Outils, under F45. Left: the trip (stay or cruise, adults and children
sliders, nights with the days written beside them, months before departure,
ports of call for a cruise), the accounts whose balance counts as already
saved, and the files (open a project, save it, PDF report, Excel export).
Right: the result and its tiles, the budget — built from the catalogue the
core sends, so the window knows no item by name — with its optional lines
apart, and the ring. The core reads, computes, writes the PDF, the workbook
and the JSON project (`holiday`). Opening a project uses the file picker on
the Rust side: the window is granted no right to read a file.

**F47 keeps the history of a car** (3.0.0, 10/10/2026, P-70). Menu Outils,
under F46. Left: the car's sheet, the home charging tariff (for a car that
plugs in), the entry being added or edited — its fields follow the category
and the energy — with « Prendre une opération… » to fill it from a bank
transaction, and the files (open, save, PDF, Excel). Right: what the car
costs and its tiles, the upcoming dates, the history (filter by category;
click an entry to edit it), the ring by category, energy, wear parts, tyres,
battery health, and the bars by year. The logbook lives in the application
state; every gesture goes to the controller, which answers with the whole
logbook already written (`car`). Opening a logbook uses the Rust-side
picker. The door asks before forgetting unsaved changes (P-69), then
forgets the logbook.

**F48 splits a sum between people, with constraints** (3.0.0, 11/10/2026,
P-71). Menu Outils, under F47 — **the only tool enabled without an open
database**: it reads and writes nothing there. Left: the split (label,
total, one rule for everything or one per item, rounding, « Masquer les
revenus »), the items that do not concern everyone — the rest of the total is
the « Commun » item, each with its rule under its name in per-item mode —,
and the files (open, save, the general distribution PDF, the payment status
PDF, the individual statements written into a chosen folder, Excel). Right:
the result; one grid for the people — a row each, with what they owe kept in
view beside their name while the grid scrolls, their optional constraints,
and a column per item where one ticks who takes part (with a percentage or
parts field when that item's rule asks for one); the dated payments; and
where they stand, per household. The window computes nothing and composes
no sentence — even an added person's default name comes from the core
(`sharing`). Opening a project and choosing the statements' folder use the
Rust-side pickers. The door asks before forgetting (P-69). Each calculation
also returns the core's **advice** (P-72), even when refused: a sentence under
the rule (`#rule-advice`, or `#advice-<item>` per item), grey placeholders in
the empty boxes, and the buttons « Reprendre les valeurs conseillées »,
« Pourcentages d'après les revenus » and « Tout répartir à nouveau ».

### Everything else

| Name | Label | Page |
|---|---|---|
| Pièces jointes | `attachments` | `attachments.html` |
| Journal (⌘H) | `journal` | `journal.html` |
| Choix de la langue | `language-choice` | `language-choice.html` |
| Rechercher des mises à jour (menu Divers) | `updates` | `updates.html` |
| Gestion de base de données | `database-selector` | `database-selector.html` |
| Nouvelle base de données | `database-form` | `database-form.html` |
| Protection par mot de passe | `password-form` | `password-form.html` |
| Assistant d'exportation de la base | `database-export` | `database-export.html` |

The last five have no F number: the original had nothing like them. The three
windows belong to the database window and open above it — one creates a
database, one sets, changes or removes its password (`Decisions.md`, P-34),
one exports the selected base in four steps (P-74). The
language window is the only page in the application that **uses no sentence at
all** — each line is the name of a language written in that language, which is
understood before anyone knows what the user speaks.

---

## 3. The shape they all share

Every window is the same frame, described in the graphic charter and built by
`ui/windows/window.css`:

```
┌──────────────────────────────────────────────┬────────┐
│                                              │        │
│   .window__content                           │ .panel │
│   a table (.list) or a form (.form)          │ slate  │
│                                              │ icons  │
│                                              │        │
│                                              │  ···   │
│                                              │ door   │
├──────────────────────────────────────────────┴────────┤
│ .info-bar — what just happened, or what is expected   │
└───────────────────────────────────────────────────────┘
```

- **the slate panel** on the right carries the icon buttons, and the **door**
  alone at its foot. Some forms carry a second, decorative panel on the left
  with a theme image;
- **the info bar** at the bottom says what happened. It never carries a
  sentence of its own: everything in it comes from the dictionary, or from the
  core already written;
- **the door is the only way out.** The system's close button is disabled on
  every window, which leaves one exit to guard instead of two.

Two shared pieces do most of the work and are worth reading before any window:

- **`ui/windows/table.ts`** — the table every list is built on: columns,
  sorting, a funnel filter per column, multiple selection, virtualised rows,
  and the right-click export.
- **`ui/windows/texts.ts`** — the window's words: fetched once before anything
  is drawn, and put back by `dress()` whenever the language changes.

---

## 4. Adding a window

Six steps, and the crossings will tell you which one you forgot:

1. the rule in `radinus-core`, if it needs one;
2. the commands in `commands.rs`, registered in `lib.rs`;
3. a `WindowSpec` in `windows.rs`, and its label in
   `capabilities/default.json`;
4. the page in `ui/windows/`, and its entry in `vite.config.ts`;
5. its keys in the three `.ftl` files, and in `texts.rs`;
6. `listen("window-parameters:<label>")` in its script — unless it truly never
   receives any, and then name it in the crossing test that checks for it.

```bash
cargo test -p radinus --lib
```
