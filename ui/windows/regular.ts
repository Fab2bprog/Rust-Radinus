// F50 — « Mes dépenses régulières » (Fabrice, 22/12/2026, P-85).
//
// **La fenêtre ne calcule rien et ne cherche rien.** Elle garde ce que la
// personne dit de chaque dépense — les choix —, l'envoie avec les comptes
// cochés, et reçoit tout écrit dans la langue. Le noyau rend aussi les choix,
// remis dans l'ordre des lignes : c'est lui qui sait quel avis va avec quelle
// dépense.

import "./shortcuts";
import { invoke } from "@tauri-apps/api/core";
import { listen } from "@tauri-apps/api/event";
import { save } from "@tauri-apps/plugin-dialog";
import { followTheCurve } from "./chart-hover";
import { askThreeWays, askYesNo } from "./dialog";
import { asMoneyField } from "./money-field";
import { loadTexts, onLanguageChanged, t, tError } from "./texts";

type Family = "none" | "stop" | "cheaper" | "fixed";

interface Opinion {
  family: Family;
  stop: boolean;
  hoped: string;
  selected?: boolean;
}

interface Choice {
  key: string;
  account: string;
  rhythm: string;
  amount: number;
  hidden: boolean;
  opinion: Opinion;
}

interface Manual {
  name: string;
  amount: string;
  rhythm: string;
  hidden: boolean;
  opinion: Opinion;
}

interface Study {
  accounts: number[];
  months: number;
  choices: Choice[];
  manuals: Manual[];
}

interface Row {
  origin: "found" | "manual";
  rank: number;
  name: string;
  detail: string;
  amount: string;
  yearly: string;
  saving: string;
  stopped: boolean;
  opinion: Opinion;
}

/// Une ligne de la corbeille.
interface Removed {
  origin: "found" | "manual";
  rank: number;
  name: string;
  amount: string;
  detail: string;
}

interface Written {
  choices: Choice[];
  rows: Row[];
  tiles: { label: string; yearly: string; monthly: string }[];
  total: string;
  total_saving: string;
  headline: string;
  removed_label: string;
  removed: Removed[];
  warning: string | null;
  chart: string;
  payments_title: string | null;
  payments: { day: string; amount: string; label: string }[];
}

interface Result {
  invalid: { origin: "found" | "manual"; rank: number; field: string } | null;
  message: string | null;
  written: Written | null;
}

interface Account {
  id: number;
  label: string;
  bank: string;
  balance: string;
  ticked: boolean;
}

interface Choices {
  accounts: Account[];
  histories: [number, string][];
  history: number;
  sign: string;
}

const FAMILIES: Family[] = ["none", "stop", "cheaper", "fixed"];
const RHYTHMS = ["weekly", "monthly", "two-months", "quarterly", "half-yearly", "yearly"];

const element = <T extends HTMLElement>(id: string): T =>
  document.getElementById(id) as T;

const infoBar = element<HTMLElement>("info-bar");
const history = element<HTMLSelectElement>("history");

function say(message: string, alert = false): void {
  infoBar.textContent = message;
  infoBar.classList.toggle("info-bar--alert", alert);
}

/// Un nœud, sa classe et son texte.
function make<K extends keyof HTMLElementTagNameMap>(
  tag: K,
  className = "",
  text = "",
): HTMLElementTagNameMap[K] {
  const node = document.createElement(tag);
  node.className = className;
  node.textContent = text;
  return node;
}

// --- Ce que la fenêtre garde ------------------------------------------------------

let accounts: Account[] = [];
const followed = new Set<number>();
let choices: Choice[] = [];
let manuals: Manual[] = [];
let sign = "";

const request = (): Study => ({
  accounts: accounts.filter((account) => followed.has(account.id)).map((account) => account.id),
  months: Number(history.value),
  choices,
  manuals,
});

/// Ce que la fenêtre garde d'une ligne : son avis, et si elle est retirée.
const keptOf = ({ origin, rank }: { origin: "found" | "manual"; rank: number }): Choice | Manual =>
  (origin === "found" ? choices : manuals)[rank];
const opinionOf = (row: Row): Opinion => keptOf(row).opinion;

// --- Le calcul ------------------------------------------------------------------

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
      const result = await invoke<Result>("regular_compute", { study: request() });
      // Un choix fait entre-temps : cette réponse est périmée, et la prendre
      // l'effacerait.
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
  const notice = element<HTMLElement>("notice");
  notice.textContent = result.message ?? "";
  notice.hidden = result.written !== null;
  document.querySelector(".loan")?.classList.toggle("loan--stale", !result.written);
  for (const marked of document.querySelectorAll(".form__field--invalid")) {
    marked.classList.remove("form__field--invalid");
  }
  if (!result.written) {
    if (result.invalid) {
      const { origin, rank, field } = result.invalid;
      document
        .querySelector(`[data-origin="${origin}"][data-rank="${rank}"] [data-field="${field}"]`)
        ?.classList.add("form__field--invalid");
    }
    return;
  }
  const written = result.written;
  choices = written.choices;

  const warning = element<HTMLElement>("warning");
  warning.textContent = written.warning ?? "";
  warning.hidden = written.warning === null;
  element<HTMLElement>("tiles").replaceChildren(
    ...written.tiles.map((tile) => {
      const box = make("div", "loan__tile");
      box.append(
        make("span", "loan__tile-label", tile.label),
        make("strong", "loan__tile-value", tile.yearly),
        make("span", "appliance__energy", tile.monthly),
      );
      return box;
    }),
  );
  showRows(written.rows);
  element<HTMLElement>("total").textContent = written.total;
  element<HTMLElement>("total-saving").textContent = written.total_saving;
  showBin(written);

  element<HTMLElement>("headline").textContent = written.headline;
  element<HTMLElement>("headline").hidden = written.rows.length === 0;
  element<HTMLElement>("chart-card").hidden = written.chart === "";
  element<HTMLElement>("chart").innerHTML = written.chart;
  element<HTMLElement>("payments-part").hidden = written.payments_title === null;
  element<HTMLElement>("payments-title").textContent = written.payments_title ?? "";
  element<HTMLElement>("payments").replaceChildren(
    ...written.payments.map((payment) => {
      const line = make("tr");
      line.append(
        make("td", "", payment.day),
        make("td", "", payment.label),
        make("td", "loan__number", payment.amount),
      );
      return line;
    }),
  );
}

/// Refait le tableau. Le champ où l'on se trouve garde la main : passer d'une
/// ligne à l'autre à la tabulation ne doit pas ramener en haut de la page.
function showRows(rows: Row[]): void {
  const active = document.activeElement as HTMLElement | null;
  const place = active?.closest<HTMLElement>("tr[data-origin]");
  const field = active?.dataset.field;
  element<HTMLElement>("rows").replaceChildren(...rows.map(rowOf));
  if (place && field) {
    document
      .querySelector<HTMLElement>(
        `[data-origin="${place.dataset.origin}"][data-rank="${place.dataset.rank}"] [data-field="${field}"]`,
      )
      ?.focus();
  }
}

function rowOf(row: Row): HTMLElement {
  const line = make("tr", row.stopped ? "regular__stopped" : "");
  line.dataset.origin = row.origin;
  line.dataset.rank = String(row.rank);
  const amount = make("td", "loan__number");
  if (row.origin === "found") {
    amount.textContent = row.amount;
  } else {
    amount.append(amountField(manuals[row.rank]));
  }
  line.append(
    nameCell(row),
    amount,
    make("td", "loan__number", row.yearly),
    familyCell(row),
    choiceCell(row),
    make("td", "loan__number regular__saving", row.saving),
    removeCell(row),
  );
  return line;
}

function nameCell(row: Row): HTMLElement {
  const cell = make("td");
  if (row.origin === "found") {
    const name = make("button", "regular__pick", row.name);
    name.type = "button";
    name.dataset.field = "pick";
    name.setAttribute("aria-pressed", String(row.opinion.selected === true));
    name.addEventListener("click", () => pick(row.opinion.selected ? null : row));
    cell.append(name);
  } else {
    const manual = manuals[row.rank];
    const name = make("input", "form__field regular__name");
    name.value = manual.name;
    name.maxLength = 60;
    name.placeholder = t("regular-manual-name");
    name.dataset.field = "name";
    whenValidated(name, () => (manual.name = name.value));
    const rhythm = selectOf(RHYTHMS, (key) => t(`regular-rhythm-${key}`), manual.rhythm);
    rhythm.dataset.field = "rhythm";
    rhythm.addEventListener("change", () => {
      manual.rhythm = rhythm.value;
      compute();
    });
    cell.append(name, " ", rhythm);
  }
  cell.append(make("span", "regular__detail", row.detail));
  return cell;
}

/// La dépense dont on regarde la courbe et les paiements ; `null`, toute
/// l'étude. Un second clic sur le même nom y revient aussi.
function pick(row: Row | null): void {
  for (const one of [...choices, ...manuals]) {
    one.opinion.selected = false;
  }
  if (row) {
    opinionOf(row).selected = true;
  }
  compute();
}

function amountField(manual: Manual): HTMLElement {
  return moneyField("amount", manual.amount, (text) => (manual.amount = text));
}

function familyCell(row: Row): HTMLElement {
  const cell = make("td");
  if (row.stopped) {
    return cell;
  }
  const opinion = opinionOf(row);
  const family = selectOf(FAMILIES, (key) => t(`regular-family-${key}`), opinion.family);
  family.dataset.field = "family";
  family.addEventListener("change", () => {
    opinion.family = family.value as Family;
    compute();
  });
  cell.append(family);
  return cell;
}

/// Ce qu'on peut décider dépend de la famille : arrêter, ou dire un prix.
function choiceCell(row: Row): HTMLElement {
  const cell = make("td");
  if (row.stopped) {
    return cell;
  }
  const opinion = opinionOf(row);
  if (opinion.family === "stop") {
    const label = make("label", "regular__stop");
    const check = make("input");
    check.type = "checkbox";
    check.checked = opinion.stop;
    check.dataset.field = "stop";
    check.addEventListener("change", () => {
      opinion.stop = check.checked;
      compute();
    });
    label.append(check, t("regular-stop"));
    cell.append(label);
  } else if (opinion.family === "cheaper") {
    const label = make("label", "regular__stop");
    label.append(
      t("regular-hoped"),
      moneyField("hoped", opinion.hoped, (text) => (opinion.hoped = text)),
    );
    cell.append(label);
  }
  return cell;
}

/// La croix envoie la ligne à la corbeille, d'où elle peut revenir. Un ajout
/// encore vide s'en va pour de bon : il n'y a rien à garder.
function removeCell(row: Row): HTMLElement {
  const cell = make("td", "regular__remove");
  const button = make("button", "regular__cross", "×");
  button.type = "button";
  button.title = t("regular-hide");
  button.setAttribute("aria-label", t("regular-hide"));
  button.addEventListener("click", () => {
    const line = keptOf(row);
    line.hidden = true;
    line.opinion.selected = false;
    manuals = manuals.filter(({ hidden, name, amount }) => !hidden || name.trim() !== "" || amount !== "");
    compute();
  });
  cell.append(button);
  return cell;
}

// --- La corbeille ---------------------------------------------------------------

const bin = element<HTMLButtonElement>("bin");

function openBin(open: boolean): void {
  bin.setAttribute("aria-expanded", String(open));
  element<HTMLElement>("removed-part").hidden = !open;
}

function showBin(written: Written): void {
  element<HTMLElement>("bin-label").textContent = written.removed_label;
  bin.disabled = written.removed.length === 0;
  if (bin.disabled) {
    openBin(false);
  }
  element<HTMLElement>("removed").replaceChildren(
    ...written.removed.map((line) => {
      const row = make("tr");
      const name = make("td");
      name.append(make("strong", "", line.name), make("span", "regular__detail", line.detail));
      const restore = make("button", "appliance__reset", t("regular-restore"));
      restore.type = "button";
      restore.addEventListener("click", () => {
        keptOf(line).hidden = false;
        compute();
      });
      const act = make("td", "regular__remove");
      act.append(restore);
      row.append(name, make("td", "loan__number", line.amount), act);
      return row;
    }),
  );
}

function moneyField(name: string, value: string, keep: (text: string) => void): HTMLElement {
  const box = make("span", "loan__input");
  const input = make("input", "form__field");
  asMoneyField(input, { unsigned: true, optional: true });
  input.value = value;
  input.dataset.field = name;
  whenValidated(input, () => keep(input.value));
  box.append(input, make("span", "loan__unit", sign));
  return box;
}

/// Un champ compte à la validation — Entrée ou la sortie du champ.
function whenValidated(input: HTMLInputElement, keep: () => void): void {
  input.addEventListener("change", () => {
    keep();
    compute();
  });
  input.addEventListener("keydown", (event) => {
    if (event.key === "Enter") {
      input.blur();
    }
  });
}

function selectOf(keys: readonly string[], name: (key: string) => string, value: string): HTMLSelectElement {
  const list = make("select", "form__field");
  list.append(...keys.map((key) => new Option(name(key), key)));
  list.value = value;
  return list;
}

// --- Les comptes ----------------------------------------------------------------

/// Relit les comptes. Une case déjà vue garde son état ; un compte nouveau
/// arrive coché ou non, comme le noyau le propose.
async function loadChoices(): Promise<void> {
  const read = await invoke<Choices>("regular_choices");
  const known = new Set(accounts.map((account) => account.id));
  accounts = read.accounts;
  sign = read.sign;
  for (const account of accounts) {
    if (!known.has(account.id) && account.ticked) {
      followed.add(account.id);
    }
  }
  const months = history.value || String(read.history);
  history.replaceChildren(...read.histories.map(([value, label]) => new Option(label, String(value))));
  history.value = months;
  showAccounts();
}

function showAccounts(): void {
  element<HTMLElement>("accounts").replaceChildren(
    ...accounts.map((account) => {
      const row = make("tr");
      const check = make("input");
      check.type = "checkbox";
      check.dataset.account = String(account.id);
      check.checked = followed.has(account.id);
      check.addEventListener("change", () => {
        if (check.checked) {
          followed.add(account.id);
        } else {
          followed.delete(account.id);
        }
        compute();
      });
      const cell = make("td");
      cell.append(check);
      const name = make("td", "", account.label);
      name.title = account.bank;
      row.append(cell, name, make("td", "loan__number", account.balance));
      row.addEventListener("click", (event) => {
        if (event.target !== check) {
          check.click();
        }
      });
      return row;
    }),
  );
}

// --- L'étude et ses fichiers -----------------------------------------------------

/// Ce qui serait perdu : les avis donnés et les ajouts. Les comptes cochés, la
/// durée et la ligne regardée se refont d'un clic, et ne comptent pas.
function state(): string {
  const said = choices.filter(
    ({ hidden, opinion }) => hidden || opinion.family !== "none" || opinion.stop || opinion.hoped !== "",
  );
  return JSON.stringify([
    said.map(({ key, account, rhythm, hidden, opinion }) => [key, account, rhythm, hidden, told(opinion)]),
    manuals.map(({ name, amount, rhythm, hidden, opinion }) => [name, amount, rhythm, hidden, told(opinion)]),
  ]);
}
const told = ({ family, stop, hoped }: Opinion): unknown[] => [family, stop, hoped];

/// L'étude telle qu'elle était à l'ouverture, au dernier enregistrement ou à
/// la dernière étude rouverte.
let kept = state();

/// Un nom de fichier que les trois systèmes acceptent, avec la date du jour.
function fileName(): string {
  const now = new Date();
  const two = (value: number): string => String(value).padStart(2, "0");
  const day = `${now.getFullYear()}-${two(now.getMonth() + 1)}-${two(now.getDate())}`;
  return `${t("window-regular-title").replace(/[\\/:*?\x22<>|…]/g, "").trim() || "Radinus"} ${day}`;
}

/// Demande où écrire, écrit, et dit ce qui s'est passé. Vrai si c'est fait.
async function writeFile(command: string, extension: string, filter: string): Promise<boolean> {
  const chosen = await save({
    defaultPath: `${fileName()}.${extension}`,
    filters: [{ name: filter, extensions: [extension] }],
  });
  if (chosen === null) {
    return false;
  }
  try {
    say(await invoke<string>(command, { study: request(), path: chosen }));
    return true;
  } catch (error) {
    say(String(error), true);
    return false;
  }
}

async function saveStudy(): Promise<boolean> {
  const now = state();
  const done = await writeFile("save_regular_study", "json", t("regular-file-filter"));
  if (done) {
    kept = now;
  }
  return done;
}

async function openStudy(): Promise<void> {
  if (state() !== kept && !(await askYesNo(t("tobacco-replace-question"), t("ui-yes"), t("ui-no")))) {
    return;
  }
  try {
    const opened = await invoke<{ study: Study; message: string } | null>("load_regular_study");
    if (opened) {
      followed.clear();
      opened.study.accounts.forEach((id) => followed.add(id));
      history.value = String(opened.study.months);
      ({ choices, manuals } = opened.study);
      kept = state();
      showAccounts();
      say(opened.message);
      compute();
    }
  } catch (error) {
    say(String(error), true);
  }
}

async function printReport(): Promise<void> {
  try {
    say(await invoke<string>("print_regular_report", { study: request() }));
  } catch (error) {
    say(String(error), true);
  }
}

/// **La porte oublie l'étude**, comme celle des autres outils. Avant, la même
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
  choices = [];
  manuals = [];
  kept = state();
  say("");
  compute();
  void invoke("close_regular");
}

// --- Les mots -------------------------------------------------------------------

function dress(): void {
  for (const node of document.querySelectorAll<HTMLElement>("[data-text]")) {
    node.textContent = t(node.dataset.text ?? "");
  }
  element<HTMLElement>("close").title = t("ui-title-close");
}

// --- Les gestes -----------------------------------------------------------------

history.addEventListener("change", compute);
element<HTMLButtonElement>("add").addEventListener("click", () => {
  manuals.push({
    name: "",
    amount: "",
    rhythm: "monthly",
    hidden: false,
    opinion: { family: "none", stop: false, hoped: "" },
  });
  compute();
});
bin.addEventListener("click", () => openBin(bin.getAttribute("aria-expanded") !== "true"));
element<HTMLButtonElement>("restore-all").addEventListener("click", () => {
  for (const line of [...choices, ...manuals]) {
    line.hidden = false;
  }
  compute();
});
// Promener la souris sur la courbe dit la date et les montants.
followTheCurve(element<HTMLElement>("chart"));
element<HTMLButtonElement>("show-study").addEventListener("click", () => pick(null));
element<HTMLButtonElement>("open").addEventListener("click", () => void openStudy());
element<HTMLButtonElement>("save").addEventListener("click", () => void saveStudy());
element<HTMLButtonElement>("pdf").addEventListener("click", () => void printReport());
element<HTMLButtonElement>("excel").addEventListener("click", () => {
  void writeFile("export_regular", "xlsx", "XLSX");
});
element<HTMLButtonElement>("close").addEventListener("click", () => void leave());

async function reload(): Promise<void> {
  await loadChoices();
  compute();
}
// Les comptes ont bougé sous la fenêtre : on relit. Les choix restent, chacun
// retrouve sa dépense.
for (const event of ["data-changed:operations", "data-changed:accounts-list", "data-changed:regular"]) {
  void listen(event, () => {
    void reload().catch(() => undefined);
  });
}

void (async () => {
  await loadTexts(null);
  dress();
  const failure = await invoke<string | null>("startup_error");
  if (failure) {
    say(failure, true);
    return;
  }
  try {
    await reload();
  } catch (error) {
    say(tError("ui-read-failed", error), true);
  }
  onLanguageChanged(
    async () => {
      dress();
      await reload();
    },
    { key: "window-regular-title" },
  );
})();
