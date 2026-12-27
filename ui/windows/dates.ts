// Une date telle qu'on la montre (Fabrice, 27/12/2026, P-91).
//
// Le noyau écrit presque toutes les dates (`i18n::date_text`). Ces quelques
// fenêtres-ci partent d'une date ISO : elles la montrent avec **le même modèle**,
// celui du fichier de langue. Rien de ce qui repart vers le noyau ne passe par
// ici.

import { t } from "./texts";

function inPattern(key: string, french: string, iso: string): string {
  const [year, month, day] = iso.split("-");
  const pattern = t(key);
  return (pattern.includes("%d") ? pattern : french)
    .replace("%d", day)
    .replace("%m", month)
    .replace("%Y", year);
}

/// « 27/12/2026 », depuis « 2026-12-27 » ; rien, depuis rien.
export function shownDate(iso: string): string {
  return iso === "" ? "" : inPattern("date-format", "%d/%m/%Y", iso);
}

/// « 27/12 » : le jour et le mois, sous un graphique.
export function shownDayAndMonth(iso: string): string {
  return inPattern("date-format-short", "%d/%m", iso);
}

/// **Une cellule de date, telle qu'elle part dans un fichier** (P-92). Avec le
/// mois en premier, 04/03/2026 se relirait 4 mars : le fichier reçoit
/// 2026-04-03. Tout le reste part comme on le lit. `key` est ce sur quoi la
/// colonne se trie — l'ISO, pour une date —, ce qui évite de toucher à un
/// libellé qui aurait l'air d'une date.
export function dateForFile(shown: string, key: string | number | undefined): string {
  return typeof key === "string" &&
    t("date-format").startsWith("%m") &&
    /^\d{4}-\d\d-\d\d$/.test(key) &&
    shown === shownDate(key)
    ? key
    : shown;
}
