// « Vue en 3D » — la matrice d'une statistique, en relief (Fabrice,
// 25/12/2026).
//
// **Une seule page pour les sept statistiques**, comme « Graphiques » : l'axe
// arrive dans l'adresse, et **le tableau commande** — comptes, année,
// interrupteurs. Le noyau choisit les lignes et écrit les montants
// (`statistics_cube`), `cube.ts` les met en perspective. Ici, on choisit ce
// qu'on regarde et l'élément que l'on suit.

import "./shortcuts";
import { invoke } from "@tauri-apps/api/core";
import { listen } from "@tauri-apps/api/event";
import { Cube, type CubeData } from "./cube";
import { loadTexts, onLanguageChanged, t, tError } from "./texts";
import { closeCurrentWindow } from "./window-frame";

interface View extends CubeData {
  empty: string | null;
  unclassified: [string, boolean] | null;
  accounts: string;
}

const element = <T extends HTMLElement>(id: string): T => document.getElementById(id) as T;

const AXIS = new URLSearchParams(window.location.search).get("axis") ?? "category";
/// La vue de l'analyse du solde : deux dates, et une liste de sujets.
const OF_A_PERIOD = AXIS === "period";

/// Ce que celle-là reçoit en plus.
interface PeriodView extends View {
  dates: string;
  shown_year: number;
  subjects: [string, string][];
}

let subject = OF_A_PERIOD ? "category" : AXIS;
let [from, to] = ["", ""];

const SHOWN = ["all", "spending", "earning"] as const;

let accountIds: number[] = [];
let year = new Date().getFullYear();
let switches = { pointed: true, committed: true, planned: true, debits: true, credits: true };
let shown: (typeof SHOWN)[number] = "all";
let view: View | null = null;
/// L'élément suivi. Gardé d'une année à l'autre, oublié s'il n'y est plus.
let focus: number | null = null;
/// « Sans projet » : caché tant qu'on ne le demande pas.
let unclassified = false;

const cube = new Cube(
  element<HTMLElement>("cube") as unknown as HTMLCanvasElement,
  document.getElementById("palette") as unknown as SVGSVGElement,
  follow,
);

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

/// Met une ligne en valeur sur ses douze mois, ou relâche.
function follow(id: number | null): void {
  const row = view?.rows.find((one) => one.id === id);
  focus = row?.id ?? null;
  element<HTMLElement>("focus").hidden = row === undefined;
  element<HTMLElement>("focus-name").textContent = row?.total ?? "";
  cube.follow(focus);
}

function show(next: View, grow: boolean): void {
  view = next;
  const empty = element<HTMLElement>("empty");
  empty.textContent = next.empty ?? "";
  empty.hidden = next.empty === null;
  for (const one of SHOWN) {
    element<HTMLElement>(`shown-${one}`).setAttribute("aria-pressed", String(one === shown));
  }
  const without = element<HTMLElement>("unclassified");
  without.hidden = next.unclassified === null;
  if (next.unclassified !== null) {
    element<HTMLElement>("unclassified-name").textContent = next.unclassified[0];
    without.setAttribute("aria-pressed", String(next.unclassified[1]));
  }
  element<HTMLElement>("accounts-line").textContent = next.accounts;
  cube.show(next, grow);
  follow(focus);
}

/// Le sujet, les deux dates, et le millésime de l'analyse.
function showPeriod(next: PeriodView): void {
  element<HTMLElement>("period").hidden = false;
  element<HTMLElement>("dates").textContent = next.dates;
  element<HTMLElement>("year").textContent = String(next.shown_year);
  element<HTMLSelectElement>("subject").replaceChildren(
    ...next.subjects.map(([key, word]) => new Option(word, key, false, key === subject)),
  );
}
element<HTMLSelectElement>("subject").addEventListener("change", (event) => {
  subject = (event.target as HTMLSelectElement).value;
  focus = null;
  void reload(true);
});

/// Deux demandes peuvent se croiser quand on clique vite : seule la dernière
/// se montre.
let asked = 0;

async function reload(grow = false): Promise<void> {
  if (!OF_A_PERIOD) {
    element<HTMLElement>("year").textContent = String(year);
  }
  if (accountIds.length === 0) {
    say(t("statistics-no-account"), true);
    return;
  }
  const mine = (asked += 1);
  try {
    const look = { shown, unclassified };
    const next = OF_A_PERIOD
      ? await invoke<PeriodView>("period_cube", { axis: subject, accountIds, from, to, look })
      : await invoke<View>("statistics_cube", { axis: AXIS, accountIds, year, switches, look });
    if (mine !== asked) {
      return;
    }
    if (OF_A_PERIOD) {
      showPeriod(next as PeriodView);
    }
    show(next, grow);
    say(t("cube-hint"));
  } catch (error) {
    say(tError("ui-read-failed", error), true);
  }
}

for (const one of SHOWN) {
  element<HTMLElement>(`shown-${one}`).addEventListener("click", () => {
    if (shown !== one) {
      shown = one;
      void reload(true);
    }
  });
}
element<HTMLElement>("focus").addEventListener("click", () => follow(null));
element<HTMLElement>("unclassified").addEventListener("click", () => {
  unclassified = !unclassified;
  void reload(true);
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
    ["subject-label", "charts-subject"],
    ["shown-all", "cube-all"],
    ["shown-spending", "dashboard-spending"],
    ["shown-earning", "dashboard-earning"],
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
void listen<string>(`window-parameters:cube-${AXIS}`, (event) => {
  const before = [year, from, to].join();
  readParameters(event.payload);
  void reload([year, from, to].join() !== before);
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
  await reload(true);
  onLanguageChanged(
    dress,
    OF_A_PERIOD
      ? { key: "window-period-cube-title" }
      : { key: "window-cube-title", argument: AXIS, argumentName: "kind" },
  );
})();
