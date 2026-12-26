// F49 — « Tabac et vapotage » (Fabrice, 22/12/2026, P-84).
//
// **La fenêtre ne calcule rien.** Elle envoie ses lignes telles qu'elles sont
// tapées ; le noyau les lit, calcule, et rend tout écrit dans la langue.
//
// **Aucun prix proposé** : il dépend de la marque, du pays et de l'année, et
// la personne connaît le sien. Seul le paquet de vingt est posé d'avance.

import "./shortcuts";
import { invoke } from "@tauri-apps/api/core";
import { save } from "@tauri-apps/plugin-dialog";
import { followTheCurve } from "./chart-hover";
import { askThreeWays, askYesNo } from "./dialog";
import { asMoneyField, asNumberField, guardFields } from "./money-field";
import { loadTexts, onLanguageChanged, t, tError } from "./texts";

interface Period {
  label: string;
  today: string;
  goal: string | null;
  gap: string | null;
}

interface Written {
  lines: ({
    today: string | null;
    goal: string | null;
    rises: { from: string; effect: string }[];
  } | null)[];
  periods: Period[];
  gap_label: string;
  people: { name: string; today: string; goal: string; gap: string; total: boolean }[];
  rises: string[];
  payback: string | null;
  since: string | null;
  headline: string;
  chart: string;
  years: string;
  start: string;
}

interface Result {
  /// Où se trouve le champ illisible, et son rang.
  place:
    | { kind: "line" | "person"; rank: number }
    | { kind: "rise"; rank: [number, number] }
    | { kind: "window" }
    | null;
  field: string | null;
  message: string | null;
  written: Written | null;
  names: string[];
  sign: string;
}

/// Toute la saisie : ce qui part au noyau, et ce que garde le fichier.
interface Study {
  people: { name: string; device: string }[];
  lines: (Record<string, string> & { person: number; rises: { from: string; price: string }[] })[];
  tobacco_rise: string;
  vaping_rise: string;
  start: string;
  years: number;
}

type Field = HTMLInputElement | HTMLSelectElement;

const element = <T extends HTMLElement>(id: string): T =>
  document.getElementById(id) as T;

const infoBar = element<HTMLElement>("info-bar");

/// Les deux onglets, et les produits de chacun.
const TABS = {
  tobacco: ["cigarettes", "rolling"],
  vaping: ["liquid", "coils"],
} as const;
type Tab = keyof typeof TABS;
const NAMES = Object.keys(TABS) as Tab[];
const linesOf = (tab: Tab): HTMLElement => element<HTMLElement>(`lines-${tab}`);

function say(message: string, alert = false): void {
  infoBar.textContent = message;
  infoBar.classList.toggle("info-bar--alert", alert);
}

// --- Les lignes -----------------------------------------------------------------

/// Les lignes des deux onglets, le tabac d'abord : l'ordre de l'envoi, et
/// celui des réponses.
const cards = (): HTMLElement[] =>
  [...document.querySelectorAll<HTMLElement>(".tobacco__line")];
const fieldOf = (card: HTMLElement, name: string): Field =>
  card.querySelector(`[data-field="${name}"]`) as Field;

/// Ajoute une ligne vide à un onglet, et la rend. Ses champs passent par le
/// filtre des chiffres, comme ceux de tous les outils.
function addLine(tab: Tab, kind: string = TABS[tab][0]): HTMLElement {
  const model = element<HTMLElement>("line") as unknown as HTMLTemplateElement;
  const card = (model.content.cloneNode(true) as DocumentFragment)
    .firstElementChild as HTMLElement;
  // Un onglet n'offre que ses produits.
  for (const option of [...(fieldOf(card, "kind") as HTMLSelectElement).options]) {
    if (!(TABS[tab] as readonly string[]).includes(option.value)) {
      option.remove();
    }
  }
  fieldOf(card, "kind").value = kind;
  for (const name of ["price", "extras"]) {
    asMoneyField(fieldOf(card, name) as HTMLInputElement, { unsigned: true, optional: true });
  }
  for (const [name, decimals] of [
    ["per_pack", 0],
    ["count", 2],
    ["goal_count", 2],
    ["lasts", 2],
    ["goal_lasts", 2],
  ] as const) {
    asNumberField(fieldOf(card, name) as HTMLInputElement, decimals);
  }
  for (const field of card.querySelectorAll<Field>("[data-field]")) {
    field.addEventListener("change", () => {
      arrange(card);
      compute();
    });
    field.addEventListener("keydown", (event) => {
      if ((event as KeyboardEvent).key === "Enter" && field instanceof HTMLInputElement) {
        field.blur();
      }
    });
  }
  (card.querySelector("[data-add-rise]") as HTMLElement).addEventListener("click", () => {
    (addRise(card).querySelector('[data-rise="from"]') as HTMLElement).focus();
  });
  (card.querySelector("[data-remove]") as HTMLElement).addEventListener("click", () => {
    card.remove();
    countLines();
    compute();
  });
  linesOf(tab).append(card);
  dressIn(card);
  // Une nouvelle ligne est à la personne de la précédente.
  const before = card.previousElementSibling as HTMLElement | null;
  namePeople(people().map((node) => nameOf(node).value || nameOf(node).placeholder));
  if (before) {
    fieldOf(card, "person").value = fieldOf(before, "person").value;
  }
  arrange(card);
  countLines();
  return card;
}

/// Montre les champs du produit choisi, et ceux de l'objectif s'il est
/// chiffré. L'objectif se dit dans la même unité que la consommation.
function arrange(card: HTMLElement): void {
  const kind = fieldOf(card, "kind").value;
  const paced = fieldOf(card, "goal").value === "pace";
  for (const node of card.querySelectorAll<HTMLElement>("[data-only]")) {
    node.hidden = !(node.dataset.only ?? "").split(" ").includes(kind) || ("pace" in node.dataset && !paced);
  }
  const unit = fieldOf(card, "unit") as HTMLSelectElement;
  (card.querySelector("[data-goal-unit]") as HTMLElement).textContent =
    unit.selectedOptions[0]?.textContent ?? "";
}

/// La dernière ligne d'un onglet ne se supprime pas : il en a toujours une.
function countLines(): void {
  for (const tab of NAMES) {
    const all = linesOf(tab).querySelectorAll<HTMLElement>("[data-remove]");
    for (const button of all) {
      button.hidden = all.length === 1;
    }
  }
}

// --- Les augmentations de prix ---------------------------------------------------

const risesOf = (card: HTMLElement): HTMLElement[] =>
  [...card.querySelectorAll<HTMLElement>(".tobacco__rise")];
const riseField = (rise: HTMLElement, name: "from" | "price"): HTMLInputElement =>
  rise.querySelector(`[data-rise="${name}"]`) as HTMLInputElement;
const typedRises = (card: HTMLElement): { from: string; price: string }[] =>
  risesOf(card).map((rise) => ({
    from: riseField(rise, "from").value,
    price: riseField(rise, "price").value,
  }));

function addRise(card: HTMLElement): HTMLElement {
  const model = element<HTMLElement>("rise") as unknown as HTMLTemplateElement;
  const rise = (model.content.cloneNode(true) as DocumentFragment)
    .firstElementChild as HTMLElement;
  asMoneyField(riseField(rise, "price"), { unsigned: true, optional: true });
  onValidated(riseField(rise, "from"));
  onValidated(riseField(rise, "price"));
  (rise.querySelector("[data-drop-rise]") as HTMLElement).addEventListener("click", () => {
    rise.remove();
    compute();
  });
  (rise.querySelector("[data-spread]") as HTMLElement).addEventListener("click", () => {
    void spread(card, rise);
  });
  (card.querySelector("[data-rises]") as HTMLElement).append(rise);
  dressIn(rise);
  (rise.querySelector("[data-sign]") as HTMLElement).textContent =
    card.querySelector("[data-sign]")?.textContent ?? "";
  return rise;
}

/// La même augmentation sur les autres lignes de l'onglet : le noyau dit les
/// prix. Une augmentation déjà posée ce jour-là prend le nouveau.
async function spread(card: HTMLElement, rise: HTMLElement): Promise<void> {
  try {
    const all = cards();
    const found = await invoke<{ line: number; rise: { from: string; price: string } }[]>(
      "tobacco_spread_rise",
      { study: request(), line: all.indexOf(card), rise: risesOf(card).indexOf(rise) },
    );
    for (const one of found) {
      const other = all[one.line];
      const same = risesOf(other).find((node) => riseField(node, "from").value === one.rise.from);
      const target = same ?? addRise(other);
      riseField(target, "from").value = one.rise.from;
      riseField(target, "price").value = one.rise.price;
    }
    compute();
  } catch (error) {
    say(tError("ui-read-failed", error), true);
  }
}

// --- Le foyer -------------------------------------------------------------------
//
// Une personne, c'est son nom en haut et son achat de départ dans l'onglet
// Vapotage. Partout, on la désigne par son rang.

const PEOPLE_LIMIT = 12;
const scope = element<HTMLSelectElement>("scope");
const people = (): HTMLElement[] =>
  [...document.querySelectorAll<HTMLElement>("#people > span")];
const nameOf = (box: HTMLElement): HTMLInputElement =>
  box.querySelector("input") as HTMLInputElement;
const devices = (): HTMLInputElement[] =>
  [...document.querySelectorAll<HTMLInputElement>("#devices input")];

/// Un champ compte à la validation — Entrée ou la sortie du champ.
function onValidated(input: HTMLInputElement): void {
  input.addEventListener("change", compute);
  input.addEventListener("keydown", (event) => {
    if (event.key === "Enter") {
      input.blur();
    }
  });
}

function addPerson(): void {
  const box = document.createElement("span");
  const name = document.createElement("input");
  name.className = "form__field";
  name.maxLength = 40;
  onValidated(name);
  const remove = document.createElement("button");
  remove.type = "button";
  remove.className = "tobacco__drop";
  remove.textContent = "×";
  remove.title = t("tobacco-remove-person");
  remove.setAttribute("aria-label", t("tobacco-remove-person"));
  remove.addEventListener("click", () => void removePerson(people().indexOf(box)));
  box.append(name, remove);
  element<HTMLElement>("people").append(box);

  const device = document.createElement("label");
  device.className = "loan__field";
  const owner = document.createElement("span");
  owner.className = "loan__label";
  owner.dataset.owner = "";
  const field = document.createElement("span");
  field.className = "loan__input";
  const input = document.createElement("input");
  input.className = "form__field";
  asMoneyField(input, { unsigned: true, optional: true });
  onValidated(input);
  const unit = document.createElement("span");
  unit.className = "loan__unit";
  unit.dataset.sign = "";
  field.append(input, unit);
  device.append(owner, field);
  element<HTMLElement>("devices").append(device);
  // Son rang est connu des listes avant que son nom n'arrive du noyau.
  namePeople(people().map((node) => nameOf(node).value || nameOf(node).placeholder));
}

/// Retire une personne et ses lignes. Les rangs suivants descendent d'un cran.
async function removePerson(rank: number): Promise<void> {
  const owned = cards().filter((card) => Number(fieldOf(card, "person").value) === rank);
  const typed = owned.some((card) => fieldOf(card, "price").value !== "");
  if (typed && !(await askYesNo(t("tobacco-remove-person-question"), t("ui-yes"), t("ui-no")))) {
    return;
  }
  const kept = cards().filter((card) => !owned.includes(card));
  const ranks = kept.map((card) => Number(fieldOf(card, "person").value));
  owned.forEach((card) => card.remove());
  people()[rank].remove();
  devices()[rank].closest("label")?.remove();
  scope.value = "";
  namePeople(people().map((node) => nameOf(node).value || nameOf(node).placeholder));
  kept.forEach((card, index) => {
    fieldOf(card, "person").value = String(ranks[index] > rank ? ranks[index] - 1 : ranks[index]);
  });
  for (const tab of NAMES) {
    if (!linesOf(tab).firstElementChild) {
      addLine(tab);
    }
  }
  countLines();
  compute();
}

/// Pose les noms partout où l'on choisit une personne. Seule, elle n'a ni nom
/// ni liste : la fenêtre reste celle d'une personne.
function namePeople(names: string[]): void {
  const several = names.length > 1;
  people().forEach((box, rank) => {
    if (nameOf(box).value.trim() === "") {
      nameOf(box).placeholder = names[rank];
    }
  });
  for (const node of document.querySelectorAll<HTMLElement>("[data-several], #people, #household-title")) {
    node.hidden = !several;
  }
  document.querySelectorAll<HTMLElement>("[data-owner]").forEach((node, rank) => {
    node.textContent = names[rank];
    node.hidden = !several;
  });
  for (const card of cards()) {
    fill(fieldOf(card, "person") as HTMLSelectElement, names.map((name, rank) => [String(rank), name]));
  }
  fill(scope, [["", t("tobacco-scope-household")], ...names.map((name, rank) => [String(rank), name] as const)]);
  element<HTMLButtonElement>("add-person").hidden = names.length >= PEOPLE_LIMIT;
}

/// Refait une liste en gardant son choix, ou le premier s'il n'y est plus.
function fill(list: HTMLSelectElement, choices: readonly (readonly [string, string])[]): void {
  const before = list.value;
  list.replaceChildren(...choices.map(([value, label]) => new Option(label, value)));
  list.value = choices.some(([value]) => value === before) ? before : choices[0][0];
}

// --- Le calcul ------------------------------------------------------------------

function request(): Study {
  return {
    people: devices().map((device, rank) => ({
      name: nameOf(people()[rank]).value,
      device: device.value,
    })),
    lines: cards().map((card) => ({
      ...Object.fromEntries(
        [...card.querySelectorAll<Field>("[data-field]")].map((field) => [
          field.dataset.field ?? "",
          field.value,
        ]),
      ),
      person: Number(fieldOf(card, "person").value),
      rises: typedRises(card),
    })),
    tobacco_rise: element<HTMLInputElement>("rise-tobacco").value,
    vaping_rise: element<HTMLInputElement>("rise-vaping").value,
    start: element<HTMLInputElement>("start").value,
    years: Number(element<HTMLInputElement>("years").value),
  } as Study;
}

/// La personne dont on regarde le résultat ; `null`, tout le foyer.
const shown = (): number | null => (scope.value === "" ? null : Number(scope.value));

/// Un seul calcul à la fois, et toujours le dernier demandé.
let running = false;
let again = false;

function compute(): void {
  if (running) {
    again = true;
    return;
  }
  running = true;
  void (async () => {
    try {
      const result = await invoke<Result>("tobacco_compute", {
        study: request(),
        person: shown(),
      });
      // Une ligne ajoutée ou retirée entre-temps : cette réponse est périmée.
      if (!again) {
        show(result);
      }
    } catch (error) {
      say(tError("ui-read-failed", error), true);
    } finally {
      running = false;
      if (again) {
        again = false;
        compute();
      }
    }
  })();
}

// --- L'affichage ----------------------------------------------------------------

function show(result: Result): void {
  for (const marked of document.querySelectorAll(".form__field--invalid")) {
    marked.classList.remove("form__field--invalid");
  }
  for (const unit of document.querySelectorAll<HTMLElement>("[data-sign]")) {
    unit.textContent = result.sign;
  }
  namePeople(result.names);
  const notice = element<HTMLElement>("notice");
  const written = result.written;
  // Un calcul refusé n'a pas de résultat : celui d'avant s'estompe.
  document.querySelector(".loan")?.classList.toggle("loan--stale", !written);
  notice.textContent = result.message ?? "";
  notice.hidden = written !== null;
  if (!written) {
    mark(result);
    return;
  }

  cards().forEach((card, index) => {
    const line = written.lines[index];
    for (const side of ["today", "goal"] as const) {
      (card.querySelector(`[data-result="${side}"]`) as HTMLElement).textContent =
        line?.[side] ?? "";
    }
    const alone = linesOf(card.closest("#pane-vaping") ? "vaping" : "tobacco").children.length === 1;
    for (const rise of risesOf(card)) {
      const found = line?.rises.find((one) => one.from === riseField(rise, "from").value);
      (rise.querySelector("[data-effect]") as HTMLElement).textContent = found?.effect ?? "";
      (rise.querySelector("[data-spread]") as HTMLElement).hidden = alone || !found;
    }
  });

  const tiles = element<HTMLElement>("tiles");
  element<HTMLElement>("empty").hidden = written.periods.length > 0;
  tiles.hidden = written.periods.length === 0;
  element<HTMLElement>("rises-result").replaceChildren(
    ...written.rises.map((sentence) => {
      const line = document.createElement("p");
      line.className = "appliance__standby";
      line.textContent = sentence;
      return line;
    }),
  );
  const payback = element<HTMLElement>("payback");
  payback.textContent = written.payback ?? "";
  payback.hidden = written.payback === null;
  element<HTMLElement>("chart-card").hidden = written.chart === "";
  element<HTMLElement>("chart").innerHTML = written.chart;
  element<HTMLElement>("headline").textContent = written.headline;
  element<HTMLElement>("years-text").textContent = written.years;
  const since = element<HTMLElement>("since");
  since.textContent = written.since ?? "";
  since.hidden = written.since === null;
  // Vide, le jour de l'étude est aujourd'hui : on le montre.
  const start = element<HTMLInputElement>("start");
  if (start.value === "") {
    start.value = written.start;
    supposed = written.start;
  }
  element<HTMLElement>("people-result").hidden = written.people.length === 0;
  element<HTMLElement>("people-rows").replaceChildren(
    ...written.people.map((person) => {
      const row = document.createElement("tr");
      row.className = person.total ? "appliance__total" : "";
      for (const [rank, value] of [person.name, person.today, person.goal, person.gap].entries()) {
        const cell = document.createElement("td");
        cell.className = rank > 0 ? "appliance__number" : "";
        cell.textContent = value;
        row.append(cell);
      }
      return row;
    }),
  );
  tiles.replaceChildren(...written.periods.map((period) => tile(period, written.gap_label)));
}

function faulty(place: NonNullable<Result["place"]>, name: string): Element | undefined {
  switch (place.kind) {
    case "person":
      return devices()[place.rank];
    case "line":
      return fieldOf(cards()[place.rank], name);
    case "rise": {
      const [line, rise] = place.rank;
      return riseField(risesOf(cards()[line])[rise], name as "from" | "price");
    }
    case "window":
      return element<HTMLElement>(
        { vaping_rise: "rise-vaping", tobacco_rise: "rise-tobacco" }[name] ?? "start",
      );
  }
}

/// Marque le champ illisible, et montre son onglet s'il est caché.
function mark(result: Result): void {
  if (!result.place || !result.field) {
    return;
  }
  const field = faulty(result.place, result.field);
  if (!field) {
    return;
  }
  field.classList.add("form__field--invalid");
  const pane = field.closest(".loan__pane");
  if (pane) {
    chooseTab(pane.id === "pane-vaping" ? "vaping" : "tobacco");
  }
}

function chooseTab(which: Tab): void {
  for (const tab of NAMES) {
    element<HTMLElement>(`tab-${tab}`).setAttribute("aria-selected", String(tab === which));
    element<HTMLElement>(`pane-${tab}`).hidden = tab !== which;
  }
}

/// Une tuile : ce que ça coûte aujourd'hui, puis l'objectif et l'écart.
function tile(period: Period, gapLabel: string): HTMLElement {
  const box = document.createElement("div");
  box.className = "loan__tile appliance__tile";
  const label = document.createElement("span");
  label.className = "loan__tile-label";
  label.textContent = period.label;
  const today = document.createElement("strong");
  today.className = "loan__tile-value";
  today.textContent = period.today;
  box.append(label, today);
  for (const [name, value, kind] of [
    [t("tobacco-goal-title"), period.goal, "goal"],
    [gapLabel, period.gap, "gap"],
  ] as const) {
    if (value === null) {
      continue;
    }
    const row = document.createElement("span");
    row.className = `tobacco__row tobacco__row--${kind}`;
    const what = document.createElement("span");
    what.textContent = name;
    const amount = document.createElement("strong");
    amount.textContent = value;
    row.append(what, amount);
    box.append(row);
  }
  return box;
}

// --- L'étude, posée d'un coup -----------------------------------------------------

/// Le jour de l'étude posé par la fenêtre, et non choisi : il ne compte pas
/// comme une saisie.
let supposed = "";
/// La saisie telle qu'elle était à l'ouverture, au dernier enregistrement ou à
/// la dernière étude rouverte. Tant qu'elle n'a pas bougé, rien ne se perd.
let kept = "";

function state(): string {
  const now = request();
  return JSON.stringify({ ...now, start: now.start === supposed ? "" : now.start });
}

const BLANK: Study = {
  people: [{ name: "", device: "" }],
  lines: [],
  tobacco_rise: "",
  vaping_rise: "",
  start: "",
  years: 1,
};

/// **Pose une étude dans la fenêtre**, à la place de ce qui s'y trouve. Un
/// onglet sans ligne reçoit les siennes, vides.
function place(study: Study): void {
  for (const id of ["people", "devices", "lines-tobacco", "lines-vaping"]) {
    element<HTMLElement>(id).replaceChildren();
  }
  study.people.forEach((person, rank) => {
    addPerson();
    nameOf(people()[rank]).value = person.name;
    devices()[rank].value = person.device;
  });
  for (const line of study.lines) {
    const tab = (TABS.vaping as readonly string[]).includes(line.kind) ? "vaping" : "tobacco";
    const card = addLine(tab, line.kind);
    for (const field of card.querySelectorAll<Field>("[data-field]")) {
      field.value = String(line[field.dataset.field ?? ""] ?? "");
    }
    for (const rise of line.rises) {
      const box = addRise(card);
      riseField(box, "from").value = rise.from;
      riseField(box, "price").value = rise.price;
    }
    arrange(card);
  }
  if (!linesOf("tobacco").firstElementChild) {
    addLine("tobacco");
  }
  if (!linesOf("vaping").firstElementChild) {
    addLine("vaping", "liquid");
    addLine("vaping", "coils");
  }
  element<HTMLInputElement>("rise-tobacco").value = study.tobacco_rise;
  element<HTMLInputElement>("rise-vaping").value = study.vaping_rise;
  element<HTMLInputElement>("start").value = study.start;
  element<HTMLInputElement>("years").value = String(study.years);
  supposed = "";
  scope.value = "";
  chooseTab(study.lines.some((line) => line.kind === "cigarettes" || line.kind === "rolling") || study.lines.length === 0 ? "tobacco" : "vaping");
  kept = state();
  compute();
}

// --- Les fichiers ---------------------------------------------------------------

/// Un nom de fichier que les trois systèmes acceptent.
const fileName = (): string =>
  `${t("window-tobacco-title").replace(/[\\/:*?\x22<>|…]/g, "").trim() || "Radinus"} ${element<HTMLInputElement>("start").value}`.trim();

/// Enregistre l'étude là où l'on choisit. Rend vrai si elle est écrite.
async function saveStudy(): Promise<boolean> {
  const chosen = await save({
    defaultPath: `${fileName()}.json`,
    filters: [{ name: t("tobacco-file-filter"), extensions: ["json"] }],
  });
  if (chosen === null) {
    return false;
  }
  try {
    const now = state();
    say(await invoke<string>("save_tobacco_study", { study: request(), path: chosen }));
    kept = now;
    return true;
  } catch (error) {
    say(String(error), true);
    return false;
  }
}

/// Le rapport et le classeur portent sur ce qu'on regarde : le foyer, ou la
/// personne choisie.
async function printReport(): Promise<void> {
  try {
    say(await invoke<string>("print_tobacco_report", { study: request(), person: shown() }));
  } catch (error) {
    say(String(error), true);
  }
}

async function exportBook(): Promise<void> {
  const chosen = await save({
    defaultPath: `${fileName()}.xlsx`,
    filters: [{ name: "XLSX", extensions: ["xlsx"] }],
  });
  if (chosen === null) {
    return;
  }
  try {
    say(await invoke<string>("export_tobacco", { study: request(), person: shown(), path: chosen }));
  } catch (error) {
    say(String(error), true);
  }
}

async function openStudy(): Promise<void> {
  if (state() !== kept && !(await askYesNo(t("tobacco-replace-question"), t("ui-yes"), t("ui-no")))) {
    return;
  }
  try {
    const opened = await invoke<{ study: Study; message: string } | null>("load_tobacco_study");
    if (opened) {
      place(opened.study);
      say(opened.message);
    }
  } catch (error) {
    say(String(error), true);
  }
}

/// **La porte efface tout**, comme celle des autres outils. Avant, la même
/// question qu'eux (P-69), posée seulement si quelque chose serait perdu.
async function leave(): Promise<void> {
  if (state() !== kept) {
    const answer = await askThreeWays(
      t("quick-leave-question"),
      t("quick-leave-save"),
      t("quick-leave-discard"),
      t("quick-leave-stay"),
    );
    if (answer === "stay" || (answer === "first" && !(await saveStudy()))) {
      return;
    }
  }
  place(BLANK);
  say("");
  void invoke("close_tobacco");
}

// --- Les mots -------------------------------------------------------------------

function dressIn(root: ParentNode): void {
  for (const node of root.querySelectorAll<HTMLElement>("[data-text]")) {
    node.textContent = t(node.dataset.text ?? "");
  }
  for (const node of root.querySelectorAll<HTMLElement>("[data-remove]")) {
    node.title = t("tobacco-remove-line");
    node.setAttribute("aria-label", t("tobacco-remove-line"));
  }
  for (const node of root.querySelectorAll<HTMLElement>("[data-drop-rise]")) {
    node.title = t("tobacco-remove-rise");
    node.setAttribute("aria-label", t("tobacco-remove-rise"));
  }
  for (const node of root.querySelectorAll<HTMLElement>("[data-spread]")) {
    node.title = t("tobacco-spread-rise-hint");
  }
}

function dress(): void {
  dressIn(document);
  cards().forEach(arrange);
  for (const box of people()) {
    const remove = box.querySelector("button") as HTMLButtonElement;
    remove.title = t("tobacco-remove-person");
    remove.setAttribute("aria-label", t("tobacco-remove-person"));
  }
  element<HTMLElement>("close").title = t("ui-title-close");
}

// --- Les gestes -----------------------------------------------------------------

// Promener la souris sur la courbe dit la date et les montants.
followTheCurve(element<HTMLElement>("chart"));

guardFields({
  "rise-tobacco": 2,
  "rise-vaping": 2,
});
for (const id of ["rise-tobacco", "rise-vaping", "start"]) {
  onValidated(element<HTMLInputElement>(id));
}
element<HTMLInputElement>("years").addEventListener("input", compute);

for (const tab of NAMES) {
  element<HTMLButtonElement>(`tab-${tab}`).addEventListener("click", () => chooseTab(tab));
  element<HTMLButtonElement>(`add-${tab}`).addEventListener("click", () => {
    const card = addLine(tab);
    card.scrollIntoView({ block: "nearest" });
    fieldOf(card, "kind").focus();
    compute();
  });
}
element<HTMLButtonElement>("add-person").addEventListener("click", () => {
  addPerson();
  nameOf(people()[people().length - 1]).focus();
  compute();
});
scope.addEventListener("change", compute);
element<HTMLButtonElement>("open").addEventListener("click", () => void openStudy());
element<HTMLButtonElement>("save").addEventListener("click", () => void saveStudy());
element<HTMLButtonElement>("pdf").addEventListener("click", () => void printReport());
element<HTMLButtonElement>("excel").addEventListener("click", () => void exportBook());
element<HTMLButtonElement>("close").addEventListener("click", () => void leave());

void (async () => {
  await loadTexts(null);
  dress();
  place(BLANK);
  // La langue change : les mots, et le résultat réécrit. Ce qui est tapé reste.
  onLanguageChanged(
    () => {
      dress();
      compute();
    },
    { key: "window-tobacco-title" },
  );
})();
