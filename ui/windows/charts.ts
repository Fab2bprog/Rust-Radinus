// « Graphiques » — la matrice d'une statistique, dessinée (Fabrice, 25/12/2026).
//
// **Une seule page pour les sept statistiques** : l'axe arrive dans l'adresse,
// comme pour le tableau. **La fenêtre ne calcule rien** : le noyau rend les
// chiffres écrits et les quatre dessins (`statistics_charts`). Ici on choisit
// un côté — dépenses ou gains —, on met un élément en valeur, et l'on suit la
// souris.
//
// **Et pour « Analyse Évolution du solde »** (`axis=period`) : la même page, sur
// la zone tracée au lieu d'une année. Une petite liste y choisit le sujet, et
// c'est l'analyse qui commande.
//
// **Le tableau commande.** Il envoie les comptes, l'année et les interrupteurs
// à l'ouverture, puis à chaque fois qu'il se recalcule. Les deux horloges
// d'ici lui demandent de changer d'année ; il répond en envoyant la nouvelle.

import "./shortcuts";
import { invoke } from "@tauri-apps/api/core";
import { listen } from "@tauri-apps/api/event";
import { followTheCurve, followTheMarks } from "./chart-hover";
import { loadTexts, onLanguageChanged, t, tError } from "./texts";
import { closeCurrentWindow } from "./window-frame";

type Side = "spending" | "earning";

interface View {
  tiles: { label: string; value: string; tone: string }[];
  empty: string | null;
  share: string;
  ranking: string;
  months_title: string;
  months: string;
  year: string;
  focus: [number, string] | null;
  unclassified: [string, boolean] | null;
  accounts: string;
}

const element = <T extends HTMLElement>(id: string): T => document.getElementById(id) as T;

const AXIS = new URLSearchParams(window.location.search).get("axis") ?? "category";
/// Les graphiques de l'analyse du solde : deux dates, et une liste de sujets.
const OF_A_PERIOD = AXIS === "period";

/// Ce que ceux-là reçoivent en plus.
interface PeriodView extends View {
  dates: string;
  shown_year: number;
  subjects: [string, string][];
}

let subject = OF_A_PERIOD ? "category" : AXIS;
let [from, to] = ["", ""];

let accountIds: number[] = [];
let year = new Date().getFullYear();
let switches = { pointed: true, committed: true, planned: true, debits: true, credits: true };
let side: Side = "spending";
/// L'élément mis en valeur. Gardé d'une année à l'autre : Courses reste
/// Courses. Le noyau l'oublie s'il n'existe pas de ce côté-là.
let focus: number | null = null;
/// « Sans projet » : caché tant qu'on ne le demande pas, il écraserait tout.
let unclassified = false;

/// Un moyen de paiement ou une vérification ne disent pas où part l'argent :
/// là, le titre est simplement « Dépenses » ou « Gains ».
const PLAIN_TITLE = ["payment-mode", "verification"];

function say(message: string, alert = false): void {
  element<HTMLElement>("info-message").textContent = message;
  element<HTMLElement>("info-bar").classList.toggle("info-bar--alert", alert);
}

function readParameters(query: string): void {
  const asked = new URLSearchParams(query);
  accountIds = (asked.get("accounts") ?? "")
    .split(",")
    .map(Number)
    .filter((id) => Number.isFinite(id) && id > 0);
  if (OF_A_PERIOD) {
    from = asked.get("from") ?? from;
    to = asked.get("to") ?? to;
    history.replaceState(
      null,
      "",
      `?axis=${AXIS}&accounts=${accountIds.join(",")}&from=${from}&to=${to}`,
    );
    return;
  }
  year = Number(asked.get("year")) || year;
  const lit = asked.get("switches") ?? "11111";
  const on = (rank: number): boolean => lit[rank] !== "0";
  switches = { pointed: on(0), committed: on(1), planned: on(2), debits: on(3), credits: on(4) };
  // L'axe reste dans l'adresse : une page rechargée doit retrouver le sien.
  history.replaceState(
    null,
    "",
    `?axis=${AXIS}&accounts=${accountIds.join(",")}&year=${year}&switches=${lit}`,
  );
}

function show(view: View): void {
  element<HTMLElement>("tiles").replaceChildren(
    ...view.tiles.map((tile) => {
      const box = document.createElement("div");
      box.className = "charts__tile";
      if (tile.tone !== "") {
        box.dataset.tone = tile.tone;
      }
      const label = document.createElement("span");
      label.className = "loan__tile-label";
      label.textContent = tile.label;
      const value = document.createElement("strong");
      value.className = "charts__tile-value";
      value.textContent = tile.value;
      box.append(label, value);
      return box;
    }),
  );

  const empty = element<HTMLElement>("empty");
  empty.textContent = view.empty ?? "";
  empty.hidden = view.empty === null;
  for (const [id, svg] of [
    ["share", view.share],
    ["ranking", view.ranking],
    ["months", view.months],
    ["year-chart", view.year],
  ] as const) {
    const holder = element<HTMLElement>(id);
    const top = holder.scrollTop;
    holder.innerHTML = svg;
    holder.scrollTop = top;
    (holder.closest(".charts__card") as HTMLElement).hidden = svg === "";
  }

  element<HTMLElement>("share-title").textContent = t(
    PLAIN_TITLE.includes(subject) ? `dashboard-${side}` : `charts-share-${side}`,
  );
  const without = element<HTMLElement>("unclassified");
  without.hidden = view.unclassified === null;
  if (view.unclassified !== null) {
    element<HTMLElement>("unclassified-name").textContent = view.unclassified[0];
    without.setAttribute("aria-pressed", String(view.unclassified[1]));
  }
  element<HTMLElement>("months-title").textContent = view.months_title;
  const chip = element<HTMLElement>("focus");
  chip.hidden = view.focus === null;
  element<HTMLElement>("focus-name").textContent = view.focus?.[1] ?? "";
  for (const one of ["spending", "earning"] as const) {
    element<HTMLElement>(`side-${one}`).setAttribute("aria-pressed", String(one === side));
  }
  element<HTMLElement>("accounts-line").textContent = view.accounts;
  hintAtTheRest();
}

/// Le bas du classement s'estompe tant qu'il en reste dessous.
function hintAtTheRest(): void {
  const list = element<HTMLElement>("ranking");
  const below = list.scrollHeight - list.clientHeight - list.scrollTop;
  list.classList.toggle("charts__drawing--more", below > 4);
}
element<HTMLElement>("ranking").addEventListener("scroll", hintAtTheRest);
window.addEventListener("resize", hintAtTheRest);

/// Le sujet, les deux dates, et le millésime de l'analyse.
function showPeriod(view: PeriodView): void {
  element<HTMLElement>("period").hidden = false;
  element<HTMLElement>("dates").textContent = view.dates;
  element<HTMLElement>("year").textContent = String(view.shown_year);
  element<HTMLSelectElement>("subject").replaceChildren(
    ...view.subjects.map(([key, word]) => new Option(word, key, false, key === subject)),
  );
}
element<HTMLSelectElement>("subject").addEventListener("change", (event) => {
  subject = (event.target as HTMLSelectElement).value;
  focus = null;
  void reload();
});

/// Deux demandes peuvent se croiser quand on clique vite : seule la dernière
/// se montre.
let asked = 0;

async function reload(): Promise<void> {
  if (!OF_A_PERIOD) {
    element<HTMLElement>("year").textContent = String(year);
  }
  if (accountIds.length === 0) {
    say(t("statistics-no-account"), true);
    return;
  }
  const mine = (asked += 1);
  try {
    const look = { side, focus, unclassified };
    const view = OF_A_PERIOD
      ? await invoke<PeriodView>("period_charts", { axis: subject, accountIds, from, to, look })
      : await invoke<View>("statistics_charts", { axis: AXIS, accountIds, year, switches, look });
    if (mine !== asked) {
      return;
    }
    if (OF_A_PERIOD) {
      showPeriod(view as PeriodView);
    }
    show(view);
    say(t("charts-hint"));
  } catch (error) {
    say(tError("ui-read-failed", error), true);
  }
}

/// Cliquer met en valeur ; cliquer le même relâche.
function pick(id: number): void {
  focus = focus === id ? null : id;
  void reload();
}

for (const id of ["share", "ranking"]) {
  followTheMarks(element<HTMLElement>(id), pick);
}
for (const id of ["months", "year-chart"]) {
  followTheCurve(element<HTMLElement>(id));
}
element<HTMLElement>("months").addEventListener("click", (event) => {
  const part = (event.target as Element).closest<SVGElement>("[data-focus]");
  if (part !== null) {
    pick(Number(part.dataset.focus));
  }
});

for (const one of ["spending", "earning"] as const) {
  element<HTMLElement>(`side-${one}`).addEventListener("click", () => {
    if (side !== one) {
      side = one;
      focus = null;
      void reload();
    }
  });
}
element<HTMLElement>("focus").addEventListener("click", () => {
  focus = null;
  void reload();
});
element<HTMLElement>("unclassified").addEventListener("click", () => {
  unclassified = !unclassified;
  void reload();
});
for (const [id, step] of [
  ["next-year", 1],
  ["previous-year", -1],
] as const) {
  element<HTMLElement>(id).addEventListener("click", () => {
    const turned = OF_A_PERIOD
      ? invoke("shift_balance_analysis", { by: step })
      : invoke("statistics_charts_year", { axis: AXIS, year: year + step });
    turned.catch((error) => say(tError("ui-read-failed", error), true));
  });
}
element<HTMLElement>("close").addEventListener("click", () => closeCurrentWindow());

async function dress(alsoTheNumbers = true): Promise<void> {
  for (const [id, key] of [
    ["side-spending", "dashboard-spending"],
    ["side-earning", "dashboard-earning"],
    ["ranking-title", "charts-ranking-title"],
    ["year-title", OF_A_PERIOD ? "charts-period-title" : "charts-year-title"],
    ["subject-label", "charts-subject"],
  ] as const) {
    element<HTMLElement>(id).textContent = t(key);
  }
  for (const [id, key] of [
    ["focus", "charts-show-all"],
    ["unclassified", "charts-unclassified"],
    ["next-year", "statistics-year-next"],
    ["previous-year", "statistics-year-previous"],
    ["close", "ui-title-close"],
  ] as const) {
    element<HTMLElement>(id).title = t(key);
  }
  if (alsoTheNumbers) {
    await reload();
  }
}

/// Le tableau s'est recalculé, ou la fenêtre est redemandée.
void listen<string>(`window-parameters:charts-${AXIS}`, (event) => {
  readParameters(event.payload);
  void reload();
});
// Les chiffres ont bougé ailleurs : une opération, un nom de catégorie.
for (const event of ["data-changed:operations", "nomenclatures-changed"]) {
  void listen(event, () => void reload());
}

void (async () => {
  await loadTexts(OF_A_PERIOD ? null : AXIS);
  await dress(false);
  const failure = await invoke<string | null>("startup_error");
  if (failure) {
    say(failure, true);
    return;
  }
  readParameters(window.location.search);
  await reload();
  onLanguageChanged(
    dress,
    OF_A_PERIOD
      ? { key: "window-period-charts-title" }
      : { key: "window-charts-title", argument: AXIS, argumentName: "kind" },
  );
})();
