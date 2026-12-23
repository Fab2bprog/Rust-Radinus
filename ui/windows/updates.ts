// « Rechercher des mises à jour ».
//
// Ouvrir la fenêtre — ou presser « Vérifier à nouveau » — est la demande de
// l'utilisateur : c'est le seul moment où Radinus interroge radinus.fr. La
// fenêtre ne détient aucune adresse : elle demande « télécharge », « ouvre la
// page », « montre le fichier », et Rust sait lesquels.
//
// **Rien n'est jamais lancé** : le fichier est montré, l'utilisateur
// installe.

import "./shortcuts";
import { invoke } from "@tauri-apps/api/core";
import { listen } from "@tauri-apps/api/event";
import { askYesNo } from "./dialog";
import { closeCurrentWindow } from "./window-frame";
import { loadTexts, onLanguageChanged, t } from "./texts";

interface Row {
  key: string;
  version: string;
  size: number;
  date: string;
  mine: boolean;
  downloadable: boolean;
}

interface Report {
  status: "ready" | "unavailable" | "unknown-service";
  current: string;
  verdict: "newer" | "current" | "no-build" | "unknown-install" | null;
  latest: string | null;
  avoided: boolean;
  recommended: string | null;
  download: { key: string; version: string; size: number } | null;
  portable: boolean;
  information: string | null;
  page: string;
  rows: Row[];
  system: string | null;
}

type Transfer =
  | { state: "idle" }
  | { state: "running"; percent: number }
  | { state: "done"; fileName: string; key: string }
  | { state: "failed"; reason: string };

const element = <T extends HTMLElement>(id: string): T =>
  document.getElementById(id) as T;

/** Le système et le format, puis le processeur : des noms propres, qui ne se
 *  traduisent pas. */
const SYSTEMS: Record<string, [string, string]> = {
  "WIN-SETUP": ["Windows (.exe)", "Intel / AMD (x64)"],
  "WIN-MSI": ["Windows (.msi)", "Intel / AMD (x64)"],
  "WIN-ARM-SETUP": ["Windows (.exe)", "ARM64"],
  "WIN-ARM-MSI": ["Windows (.msi)", "ARM64"],
  "MAC-UNIV": ["macOS (.dmg)", "Apple Silicon + Intel"],
  "MAC-ARM": ["macOS (.dmg)", "Apple Silicon"],
  "MAC-INTEL": ["macOS (.dmg)", "Intel"],
  "LIN-DEB": ["Linux (.deb)", "Intel / AMD (x64)"],
  "LIN-RPM": ["Linux (.rpm)", "Intel / AMD (x64)"],
  "LIN-APPIMAGE": ["Linux (AppImage)", "Intel / AMD (x64)"],
  "LIN-ARM-DEB": ["Linux (.deb)", "ARM64"],
  "LIN-ARM-RPM": ["Linux (.rpm)", "ARM64"],
  "LIN-ARM-APPIMAGE": ["Linux (AppImage)", "ARM64"],
};

const systemName = (key: string): string => SYSTEMS[key]?.[0] ?? key;
const architecture = (key: string): string => SYSTEMS[key]?.[1] ?? "";

let report: Report | null = null;
let transfer: Transfer = { state: "idle" };
/** Le numéro de la recherche en cours : une réponse plus ancienne est ignorée. */
let search = 0;
let checking = false;

/** La langue des nombres et des dates ; celle du système si l'étiquette
 *  venait à manquer. */
function locale(): string | undefined {
  try {
    return Intl.getCanonicalLocales(t("ui-language-tag"))[0];
  } catch {
    return undefined;
  }
}

function megabytes(bytes: number): string {
  return new Intl.NumberFormat(locale(), {
    style: "unit",
    unit: "megabyte",
    maximumFractionDigits: 1,
  }).format(bytes / 1_000_000);
}

function day(date: string): string {
  const parsed = new Date(`${date}T00:00:00Z`);
  return Number.isNaN(parsed.getTime())
    ? date
    : new Intl.DateTimeFormat(locale(), { timeZone: "UTC" }).format(parsed);
}

function show(id: string, visible: boolean): void {
  element<HTMLElement>(id).hidden = !visible;
}

function write(id: string, text: string): void {
  element<HTMLElement>(id).textContent = text;
}

function verdictText(): string {
  if (checking) return t("updates-checking");
  if (!report) return t("updates-unavailable");
  if (report.status === "unavailable") return t("updates-unavailable");
  if (report.status === "unknown-service") return t("updates-unknown-service");
  switch (report.verdict) {
    case "newer":
      return t("updates-newer");
    case "current":
      return t("updates-current");
    case "no-build":
      return t("updates-no-build");
    default:
      return t("updates-unknown-install");
  }
}

function dress(): void {
  document.documentElement.lang = t("ui-language-tag");
  write("heading", t("updates-heading"));
  write("installed-label", t("updates-installed"));
  write("system-label", t("updates-system"));
  write("published-label", t("updates-published"));
  write("warning-text", t("updates-warning"));
  write("recommended-label", t("updates-recommended"));
  write("portable", t("updates-portable"));
  write("message-title", t("updates-message-title"));
  write("page", t("updates-open-page"));
  write("cancel", t("updates-cancel"));
  write("retry", t("updates-retry"));
  write("show-file", t("updates-show-file"));
  write("table-title", t("updates-table-title"));
  write("column-system", t("updates-column-system"));
  write("column-architecture", t("updates-column-architecture"));
  write("column-version", t("updates-column-version"));
  write("column-size", t("updates-column-size"));
  write("column-date", t("updates-column-date"));
  write("info-bar", t("updates-privacy"));
  element<HTMLElement>("close").title = t("ui-title-close");
  paint();
}

/** Tout ce qui dépend de la réponse. */
function paint(): void {
  const answer = checking ? null : report;
  const ready = answer?.status === "ready";

  write("installed", report?.current ?? "");
  write(
    "system",
    report?.system
      ? `${systemName(report.system)} — ${architecture(report.system)}`
      : report ? t("updates-system-unknown") : "",
  );
  show("published-label", !!answer?.latest);
  show("published", !!answer?.latest);
  write("published", answer?.latest ?? "");

  write("verdict", verdictText());
  element<HTMLElement>("verdict").className =
    `updates__verdict${answer?.verdict === "newer" ? " updates__verdict--newer" : ""}`;

  show("warning", !!answer?.avoided);
  show("recommended-line", !!answer?.recommended);
  write("recommended", answer?.recommended ?? "");
  show("portable", !!ready && answer.portable);
  show("message", !!answer?.information);
  write("message-text", answer?.information ?? "");

  const running = transfer.state === "running";
  const download = answer?.download ?? null;
  show(
    "download",
    !!download && !running && !(transfer.state === "done" && transfer.key === download.key),
  );
  if (download) {
    write("download", `${t("updates-download")} ${download.version} (${megabytes(download.size)})`);
  }
  // La page : tout ce qui ne se résout pas ici s'y résout.
  show(
    "page",
    !!answer &&
      answer.status !== "unavailable" &&
      (answer.status === "unknown-service" ||
        answer.verdict !== "current" ||
        answer.avoided),
  );
  show("cancel", checking || running);
  show("retry", !checking && !running);

  show("download-area", transfer.state !== "idle");
  show("progress", running);
  if (transfer.state === "running") {
    element<HTMLProgressElement>("progress").value = transfer.percent;
  }
  show("show-file", transfer.state === "done");
  write(
    "download-status",
    transfer.state === "running"
      ? `${t("updates-downloading")} ${transfer.percent} %`
      : transfer.state === "done"
        ? `${t("updates-downloaded")} (${transfer.fileName})`
        : transfer.state === "failed"
          ? failureText(transfer.reason)
          : "",
  );

  const rows = answer?.rows ?? [];
  show("published-list", rows.length > 0);
  element<HTMLElement>("rows").replaceChildren(
    ...rows.map((row) => {
      const line = document.createElement("tr");
      if (row.mine) line.className = "updates__mine";
      const name = row.mine
        ? `${systemName(row.key)} — ${t("updates-yours")}`
        : systemName(row.key);
      for (const text of [name, architecture(row.key), row.version, megabytes(row.size), day(row.date)]) {
        const cell = document.createElement("td");
        cell.textContent = text;
        line.append(cell);
      }
      // Chaque fichier se prend d'ici, y compris pour un autre ordinateur.
      const action = document.createElement("td");
      if (row.downloadable) {
        const button = document.createElement("button");
        button.type = "button";
        button.className = "dialog__button";
        button.textContent = t("updates-download");
        button.title = `${systemName(row.key)} ${architecture(row.key)} ${row.version}`;
        button.disabled = running;
        button.addEventListener("click", () => void takeFile(row.key));
        action.append(button);
      }
      line.append(action);
      return line;
    }),
  );
}

function failureText(reason: string): string {
  switch (reason) {
    case "corrupt":
      return t("updates-corrupt");
    case "cancelled":
      return t("updates-cancelled");
    case "disk":
      return t("updates-disk");
    default:
      return t("updates-download-failed");
  }
}

async function check(): Promise<void> {
  // Un téléchargement en cours n'est pas interrompu par un nouveau passage
  // par le menu.
  if (transfer.state === "running") return;
  const mine = ++search;
  checking = true;
  transfer = { state: "idle" };
  paint();
  let answer: Report | null = null;
  try {
    answer = await invoke<Report>("check_updates");
  } catch {
    answer = null;
  }
  if (mine !== search) return;
  report = answer;
  checking = false;
  paint();
}

async function takeFile(key: string): Promise<void> {
  const wanted = await askYesNo(t("updates-backup-question"), t("ui-yes"), t("ui-no"));
  if (!wanted) return;
  transfer = { state: "running", percent: 0 };
  paint();
  try {
    const done = await invoke<{ fileName: string }>("download_update", { key });
    transfer = { state: "done", fileName: done.fileName, key };
  } catch (reason) {
    transfer = { state: "failed", reason: String(reason) };
  }
  paint();
}

function cancel(): void {
  if (checking) {
    search += 1;
    checking = false;
    report = null;
    paint();
    return;
  }
  void invoke("cancel_update_download");
  transfer = { state: "failed", reason: "cancelled" };
  paint();
}

element<HTMLButtonElement>("download").addEventListener("click", () => {
  if (report?.download) void takeFile(report.download.key);
});
element<HTMLButtonElement>("page").addEventListener("click", () => void invoke("open_update_page"));
element<HTMLButtonElement>("show-file").addEventListener(
  "click",
  () => void invoke("show_downloaded_update"),
);
element<HTMLButtonElement>("retry").addEventListener("click", () => void check());
element<HTMLButtonElement>("cancel").addEventListener("click", cancel);
element<HTMLButtonElement>("close").addEventListener("click", () => closeCurrentWindow());

window.addEventListener("keydown", (event) => {
  if (event.key === "Escape") {
    event.preventDefault();
    void closeCurrentWindow();
  }
});

void listen<number>("update-progress", (event) => {
  if (transfer.state !== "running") return;
  transfer = { state: "running", percent: event.payload };
  paint();
});

// Repasser par le menu, c'est redemander.
void listen("window-parameters:updates", () => void check());

void (async () => {
  await loadTexts(null);
  dress();
  onLanguageChanged(dress, { key: "window-updates-title" });
  await check();
})();
