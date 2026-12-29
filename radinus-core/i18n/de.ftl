# Radinus — Meldungen der Core-Seite (Fluent), Deutsch.
# Wird nach und nach gefüllt, sobald die Core-Module umgesetzt werden, die für
# den Benutzer sichtbare Meldungen erzeugen. Siehe 08_ARCHITECTURE.md §2.1.

# Der Platzhalter „0 = Nicht angegeben“, den jede optionale Stammdaten-Verknüpfung
# verwendet (02_BASE_DE_DONNEES.md §7 Regel 2). Wird oben in jeder Combo gezeigt.
# ---------------------------------------------------------------------
# Der Name der Sprache, geschrieben in ihrer eigenen Sprache.
#
# Das ist es, was das Menü Einstellungen und die Auswahl beim ersten
# Start zeigen (01_CAHIER_DES_CHARGES.md §3.5: „jede Sprache in ihrer
# eigenen Sprache geschrieben“). Er steht hier und nicht im Code, weil das der
# einzige Ort ist, an dem er richtig sein kann: eine Sprache hinzufügen heißt,
# eine Datei abzulegen, die sich selbst zu benennen weiß.
# ---------------------------------------------------------------------
language-name = Deutsch

nomenclature-unspecified = Nicht angegeben

# Wird gefragt, bevor ein Stammdatenelement gelöscht wird, das Buchungen noch
# verwenden (02_BASE_DE_DONNEES.md §7 Regel 5). Wort für Wort aus der
# ursprünglichen WinDev-Quelle (Enreg_Supprimer) übernommen, Typografie
# eingeschlossen — die Formulierung stammt vom Autor, sie ist keine Übersetzung.
nomenclature-delete-confirm = Es wurden Buchungen (Banktransaktionen) festgestellt, die das Attribut vom Typ '{ $label }' besitzen. Bestätigen Sie, dass Sie dieses Attribut zurücksetzen möchten?

# Wird gefragt, bevor ein Stammdatenelement gelöscht wird, das niemand verwendet.
# Das Original löschte ein solches Element ohne ein Wort auf der Stelle; Fabrice
# hat am 25/07/2026 verlangt, dass ein Löschen immer bestätigt wird — eine bewusst
# in Kauf genommene Abweichung von seinem eigenen Code, die einzige in diesem Modul.
nomenclature-delete-plain = Bestätigen Sie das Löschen von „{ $label }“?

# Ablehnung, die gezeigt wird, wenn das Element, das der Benutzer löschen will,
# genau dasjenige ist, das sein Datenblatt anzeigt. Entscheidung von Fabrice vom
# 25/07/2026: Ein Element wird nicht unter seinem eigenen offenen Datenblatt weg
# gelöscht — das Datenblatt wird zuerst geschlossen, statt es einen Datensatz
# zeigen zu lassen, den es nicht mehr gibt.
nomenclature-delete-form-open = Das Datenblatt von „{ $label }“ ist geöffnet. Schließen Sie es, bevor Sie löschen.

# Ablehnung, die gezeigt wird, wenn die zu speichernde Bezeichnung bereits von
# einem anderen Element derselben Stammdaten getragen wird (Entscheidung des Autors,
# 25/07/2026: Zwei Elemente derselben Stammdaten dürfen sich keinen Namen teilen —
# eine Buchung unter eine von zwei identischen Bezeichnungen einzuordnen ist ein
# Münzwurf). `element` ist das Substantiv in seinem eigenen Geschlecht, „eine
# Kategorie“, „ein Zahlungspartner“; `label` ist die bestehende Bezeichnung, so wie
# sie gespeichert ist, damit der Benutzer sieht, was ihm im Weg steht.
nomenclature-duplicate = Es gibt bereits { $element } mit demselben Namen: „{ $label }“.

# ---------------------------------------------------------------------
# Was die Fenster über sich selbst sagen.
#
# Alles steht hier, auch das, was von den angezeigten Stammdaten abhängt: die
# Sätze sind ganz ausgeschrieben, Sprache für Sprache, statt aus Wörtern und
# Geschlechtern zusammengebaut zu werden. Ein Zusammenbau, der im Französischen
# richtig ist, ist in der nächsten Sprache falsch, und am Ende ist es der Code,
# der weiß, dass es ein Femininum gibt — das ist nicht seine Aufgabe (Regel des
# Autors, 25/07/2026: „die Software funktioniert von Anfang an mit Fluent auf
# Französisch und auf Englisch“).
# ---------------------------------------------------------------------

ui-loading = Wird geladen…
ui-editing = Bearbeitung.
ui-viewing = Ansicht.
ui-modified-suffix = — geändert
ui-label-required = Die Bezeichnung ist erforderlich.
ui-discard-question = Änderungen verwerfen?
ui-yes = Ja
ui-no = Nein
ui-select-record = Bitte wählen Sie einen Datensatz aus
ui-key-multiselect = STRG
ui-multiselect-help = Info: Verwenden Sie Mausklick + Taste [{ $modifier }] in der Tabelle, um mehrere Elemente auszuwählen
ui-no-match = Keine Bezeichnung entspricht dem Filter.
ui-filter-placeholder = Bezeichnungen filtern…
ui-column-label = BEZEICHNUNG
ui-field-label = Bezeichnung
ui-field-budget-line = Budgetposten
ui-identifier = Kennung
ui-deletion-abandoned = Löschen abgebrochen: Es wurde nichts geändert.
ui-unknown-nomenclature = Unbekannte Stammdaten:

ui-title-filter = Filtern
ui-title-create = Anlegen
ui-title-update = Auswahl bearbeiten
ui-title-delete = Auswahl löschen
ui-title-read = Auswahl anzeigen
ui-title-close = Schließen
ui-title-save = Speichern
ui-title-add = Hinzufügen
ui-title-modify = Bearbeiten

ui-load-failed = Laden nicht möglich:
ui-save-failed = Speichern nicht möglich:
ui-read-failed = Lesen nicht möglich:
ui-delete-failed = Löschen nicht möglich:
ui-open-failed = Öffnen nicht möglich:
ui-close-failed = Schließen nicht möglich:

# --- Sätze, die zu jeder Stammdatenart gehören -----------------------

nomenclature-identifier = { $kind ->
    [category] Kennung der Kategorie
    [assignment] Kennung der Zuordnung
    [payment-mode] Kennung der Zahlungsart
    [payee] Kennung des Zahlungspartners
    [project] Kennung des Projekts
    [budget-line] Kennung des Budgetpostens
   *[bank] Kennung der Bank
}

nomenclature-none = { $kind ->
    [category] Keine Kategorie.
    [assignment] Keine Zuordnung.
    [payment-mode] Keine Zahlungsart.
    [payee] Kein Zahlungspartner.
    [project] Kein Projekt.
    [budget-line] Kein Budgetposten.
   *[bank] Keine Bank.
}

nomenclature-nothing-to-show = { $kind ->
    [category] Keine Kategorie anzuzeigen.
    [assignment] Keine Zuordnung anzuzeigen.
    [payment-mode] Keine Zahlungsart anzuzeigen.
    [payee] Kein Zahlungspartner anzuzeigen.
    [project] Kein Projekt anzuzeigen.
    [budget-line] Kein Budgetposten anzuzeigen.
   *[bank] Keine Bank anzuzeigen.
}

nomenclature-gone = { $kind ->
    [category] Diese Kategorie gibt es nicht mehr.
    [assignment] Diese Zuordnung gibt es nicht mehr.
    [payment-mode] Diese Zahlungsart gibt es nicht mehr.
    [payee] Diesen Zahlungspartner gibt es nicht mehr.
    [project] Dieses Projekt gibt es nicht mehr.
    [budget-line] Diesen Budgetposten gibt es nicht mehr.
   *[bank] Diese Bank gibt es nicht mehr.
}

nomenclature-fresh = { $kind ->
    [category] Neue Kategorie.
    [assignment] Neue Zuordnung.
    [payment-mode] Neue Zahlungsart.
    [payee] Neuer Zahlungspartner.
    [project] Neues Projekt.
    [budget-line] Neuer Budgetposten.
   *[bank] Neue Bank.
}

nomenclature-created = { $kind ->
    [category] Kategorie hinzugefügt.
    [assignment] Zuordnung hinzugefügt.
    [payment-mode] Zahlungsart hinzugefügt.
    [payee] Zahlungspartner hinzugefügt.
    [project] Projekt hinzugefügt.
    [budget-line] Budgetposten hinzugefügt.
   *[bank] Bank hinzugefügt.
}

nomenclature-updated = { $kind ->
    [category] Kategorie geändert.
    [assignment] Zuordnung geändert.
    [payment-mode] Zahlungsart geändert.
    [payee] Zahlungspartner geändert.
    [project] Projekt geändert.
    [budget-line] Budgetposten geändert.
   *[bank] Bank geändert.
}

nomenclature-deleted = { $kind ->
    [category] { $count ->
        [one] 1 Kategorie gelöscht.
       *[other] { $count } Kategorien gelöscht.
      }
    [assignment] { $count ->
        [one] 1 Zuordnung gelöscht.
       *[other] { $count } Zuordnungen gelöscht.
      }
    [payment-mode] { $count ->
        [one] 1 Zahlungsart gelöscht.
       *[other] { $count } Zahlungsarten gelöscht.
      }
    [payee] { $count ->
        [one] 1 Zahlungspartner gelöscht.
       *[other] { $count } Zahlungspartner gelöscht.
      }
    [project] { $count ->
        [one] 1 Projekt gelöscht.
       *[other] { $count } Projekte gelöscht.
      }
    [budget-line] { $count ->
        [one] 1 Budgetposten gelöscht.
       *[other] { $count } Budgetposten gelöscht.
      }
   *[bank] { $count ->
        [one] 1 Bank gelöscht.
       *[other] { $count } Banken gelöscht.
      }
}

nomenclature-duplicate-name = { $kind ->
    [category] Es gibt bereits eine Kategorie mit demselben Namen: „{ $label }“.
    [assignment] Es gibt bereits eine Zuordnung mit demselben Namen: „{ $label }“.
    [payment-mode] Es gibt bereits eine Zahlungsart mit demselben Namen: „{ $label }“.
    [payee] Es gibt bereits einen Zahlungspartner mit demselben Namen: „{ $label }“.
    [project] Es gibt bereits ein Projekt mit demselben Namen: „{ $label }“.
    [budget-line] Es gibt bereits einen Budgetposten mit demselben Namen: „{ $label }“.
   *[bank] Es gibt bereits eine Bank mit demselben Namen: „{ $label }“.
}

# --- Fenstertitel, ohne Akzente wie auf den ursprünglichen Fenstern ---

window-list-title = { $kind ->
    [category] Liste der Kategorien
    [assignment] Liste der Zuordnungen
    [payment-mode] Liste der Zahlungsarten
    [payee] Liste der Zahlungspartner und Händler
    [project] Liste der Projekte
    [budget-line] Liste der Budgetposten
   *[bank] Liste der Banken
}

window-form-title = { $kind ->
    [category] Datenblatt Kategorie
    [assignment] Datenblatt Zuordnung
    [payment-mode] Datenblatt Zahlungsart
    [payee] Datenblatt Zahlungspartner
    [project] Datenblatt Projekt
    [budget-line] Datenblatt Budgetposten
   *[bank] Datenblatt Bank
}

# --- Menüleiste (01_CAHIER_DES_CHARGES.md §6) -------------------------

menu-file = Datei
menu-file-import-statements = Import von Kontoauszügen (OFX, CSV, QIF)
menu-file-import-excel = Import einer Excel-Datei
menu-file-import-structured = JSON-/XML-Datei importieren
menu-file-backup = Datensicherung
menu-file-restore = Wiederherstellung
menu-file-repair = Reparatur und Optimierung der Datenbank
menu-file-log = Log anzeigen
menu-tools-password = Datenbank mit einem Passwort schützen
menu-file-disconnect = Von der aktuellen Datenbank trennen
menu-file-quit = Beenden

menu-accounts = Konten
menu-accounts-manage = Verwaltung der Bankkonten
menu-accounts-balances = Salden Ihrer Konten ansehen
menu-accounts-operations = Buchungen eines Kontos verwalten
menu-accounts-quick-classify = Schnelle Kategorisierung der Buchungen
menu-accounts-duplicates = Assistent zur Dublettensuche
menu-accounts-recurring = Verwaltung der wiederkehrenden Buchungen
menu-accounts-transfer = Einen Betrag zwischen zwei Konten umbuchen
menu-accounts-checkbooks = Verwaltung der Scheckhefte

menu-statistics = Statistiken
menu-statistics-balance-chart = Diagramm Saldenentwicklung
menu-statistics-balance-analysis = Analyse Saldenentwicklung
menu-statistics-by-category = Statistik nach Kategorien
menu-statistics-by-assignment = Statistik nach Zuordnungen
menu-statistics-by-budget-line = Statistik nach Budgetposten
menu-statistics-by-payment-mode = Statistik nach Zahlungsarten
menu-statistics-by-payee = Statistik nach Zahlungspartnern und Händlern
menu-statistics-by-project = Statistik nach Projekten
menu-statistics-by-verification = Statistik nach Prüfungen
menu-statistics-dashboard = Übersicht der Buchungen
menu-statistics-crossed-balance = Kreuzbilanz

menu-budget = Budget
menu-budget-entry = Budgeterfassung
menu-budget-control = Budgetkontrolle

menu-nomenclatures = Stammdaten
menu-nomenclature = { $kind ->
    [category] Kategorien
    [assignment] Zuordnungen
    [payment-mode] Zahlungsarten
    [payee] Zahlungspartner und Händler
    [project] Projekte
    [budget-line] Budgetposten
   *[bank] Banken
}
menu-nomenclatures-templates = Buchungsvorlagen

# Le menu Outils (Fabrice, 09/10/2026), entre Nomenclatures et Paramètres.
menu-tools = Werkzeuge
menu-settings = Einstellungen
menu-settings-about-author = Über den Autor
menu-settings-about-radinus = Über Radinus
menu-settings-licence = Lizenz

menu-misc = Verschiedenes
menu-misc-calculator = Taschenrechner
menu-misc-website = Zur Radinus-Website gehen
menu-misc-updates = Nach Updates suchen
menu-misc-database-folder = Zugriff auf den Ordner mit der Datenbank

# L'avertissement posé devant ce dossier (Fabrice, 08/08/2026) : « un
# utilisateur ignorant peut faire des bêtises ». La question est posée
# avant l'ouverture, jamais après.
database-folder-warning-title = Den Ordner der Datenbank öffnen
database-folder-warning =
    Dieser Ordner enthält alle Ihre Daten. Eine Datei darin umzubenennen, zu verschieben oder zu löschen kann Ihre Konten verlieren, beschädigen oder Radinus unbrauchbar machen.
    Möchten Sie ihn wirklich öffnen?
menu-misc-application-folder = Zugriff auf den Ordner mit der Anwendung
menu-misc-attachments-folder = Zugriff auf den Ordner mit den Anhängen
# --- « Gestion des pièces jointes » (08/08/2026) -------------------------
#
# La fenêtre montre les pièces de toutes les opérations, plus les fichiers
# du dossier que la base ne réclame pas. Les cinq états ne sont pas trois :
# un fichier disparu, un fichier modifié et un fichier qu'on ne sait pas
# juger ne se traitent pas de la même façon.
menu-settings-attachments = Anhänge verwalten
window-attachments-manager-title = Anhänge verwalten
attachments-column-document = Dokument
attachments-column-size = Größe
attachments-column-added = Hinzugefügt am
attachments-column-state = Zustand
attachments-state-intact = Unverändert
attachments-state-altered = Seitdem geändert
attachments-state-missing = Datei fehlt
attachments-state-unknown = Nicht prüfbar
attachments-state-orphan = Verwaist
attachments-no-operation = Keine Buchung
attachments-orphan-remove-question = Diese Datei gehört zu keiner Buchung. In den Papierkorb verschieben?
attachments-manager-help = Doppelklicken Sie auf eine Zeile, um das Dokument zu öffnen.

# Les deux entrées du clic droit. « Afficher l'opération » n'apparaît pas
# sur un orphelin — il n'appartient à aucune opération — et « Révéler »
# disparaît quand le fichier n'est plus sur le disque.
attachments-show-operation = Die Buchung anzeigen
attachments-reveal = Im Dateimanager anzeigen
attachments-manager-summary = { $count } Anhänge, insgesamt { $size }.
attachments-disk-name = Name auf der Festplatte: { $name }

# L'avertissement du dossier des pièces jointes (Fabrice, 08/08/2026).
# Le danger n'y est pas le même que pour la base : on ne perd pas des
# comptes, on casse un lien — l'opération annonce une pièce qui ne
# s'ouvre plus. C'est ce que dit la phrase, plutôt que « ne faites pas
# n'importe quoi ».
attachments-folder-warning-title = Den Ordner der Anhänge öffnen
attachments-folder-warning =
    Dieser Ordner enthält die Dateien, die Sie Ihren Buchungen beigefügt haben. Radinus legt sie unter einem selbst gewählten Namen ab: eine Datei umzubenennen, zu verschieben oder zu löschen löst sie nicht von der Buchung — diese kündigt sie weiterhin an, und sie lässt sich nicht mehr öffnen.
    Möchten Sie ihn wirklich öffnen?

# ---------------------------------------------------------------------
# Bankkonten — F04, F06, F07, F08.
# Die Tippfehler der Version 1.9.3 („Bank Identifier Code“, „Solde
# initial prevu“, „Est Cloturé“, das Leerzeichen vor der Klammer der IBAN)
# sind korrigiert: Entscheidung von Fabrice vom 25/07/2026.
# ---------------------------------------------------------------------

window-accounts-title = Verwaltung der Bankkonten
window-accounts-select-title = Kontenliste
window-balances-title = Salden Ihrer Konten
window-account-title = Kontoblatt

accounts-none = Kein Konto.
accounts-nothing-to-show = Keine Konten zum Anzeigen.
accounts-gone = Dieses Konto existiert nicht mehr.
accounts-fresh = Neues Konto.
accounts-created = Konto hinzugefügt.
accounts-updated = Konto geändert.
accounts-deleted = { $count ->
    [one] 1 Konto gelöscht.
   *[other] { $count } Konten gelöscht.
}
accounts-duplicate-name = Es existiert bereits ein Konto mit demselben Namen: „{ $label }“.
accounts-multiselect-help = Hinweis: Verwenden Sie Mausklick + Taste [{ $modifier }] in der Tabelle, um mehrere Konten auszuwählen
accounts-select-question = Auf welchen Bankkonten sollen die Statistiken beruhen?

accounts-column-label = BEZEICHNUNG
accounts-column-bank = Bank
accounts-column-type = Kontoart
accounts-column-number = Kontonr.
accounts-column-account = Konto
accounts-column-bank-balance = Banksaldo
accounts-column-real-balance = Tatsächlicher Saldo
accounts-column-final-balance = Endsaldo
accounts-total = GESAMT

# Das Löschen eines Kontos nimmt seine Buchungen mit: Es ist die einzige
# Stelle der Software, an der ein Löschvorgang Historie zerstört.
accounts-delete-plain = Bestätigen Sie das Löschen des Kontos „{ $label }“?
accounts-delete-with-operations = Das Konto „{ $label }“ enthält { $count } Buchungen, die zusammen mit ihm gelöscht werden. Bestätigen Sie das Löschen?
accounts-delete-form-open = Das Kontoblatt des Kontos „{ $label }“ ist geöffnet. Schließen Sie es vor dem Löschen.

account-group-bank = Konto- und Bankdaten
account-group-holder = Kontoinhaber
account-group-rib = Bankverbindung (RIB)
account-group-activity = Aktivität
account-group-balances = Salden

account-field-label = Kontobezeichnung
account-field-bank = Bank
account-field-type = Kontoart
account-field-branch-address = Adresse der Bankfiliale
account-field-holder-name = Name
account-field-holder-address = Adresse
account-field-rib-bank = Bankcode
account-field-rib-branch = Filialcode
account-field-rib-number = Kontonummer
account-field-rib-key = RIB-Prüfziffer
account-field-bic = BIC (Bank Identifier Code)
account-field-iban = IBAN (International Bank Account Number)
account-field-opening-date = Eröffnungsdatum
account-field-closing-date = Schließungsdatum
account-field-closed = Ist geschlossen
account-field-opening-pointed = Abgeglichener Anfangssaldo
account-field-opening-committed = Vorgemerkter Anfangssaldo
account-field-opening-planned = Geplanter Anfangssaldo

account-label-required = Die Kontobezeichnung ist erforderlich.
account-iban-invalid = Diese IBAN ist nicht gültig: Prüfen Sie die Prüfziffer.
# Die blaue Zeile am unteren Rand des Kontoblatts, Wort für Wort die von 1.9.3
# — nur die Beträge folgen nun dem französischen Format der übrigen Felder.
account-control-line = Abgeglichener Anfangssaldo ({ $opening }) + Summe der Buchungen ({ $operations }) = Aktueller Banksaldo: { $balance }.

amount-not-readable = „{ $field }“ enthält keinen gültigen Betrag.

ui-thousands-separator = .
ui-decimal-separator = ,

# --- Buchungsliste (F02) ---------------------------------------------

window-operations-title = Buchungsliste des Kontos: { $account }

operations-none = Keine Buchung in diesem Zeitraum.
operations-bad-period = Die Grenzen des Zeitraums sind keine gültigen Datumsangaben.
operations-from = Anfangsdatum
operations-to = Enddatum
operations-delete-confirm = { $count ->
    [one] Bestätigen Sie das Löschen dieser Buchung?
   *[other] Bestätigen Sie das Löschen dieser { $count } Zeilen? Die Teilbuchungen der ausgewählten Buchungen werden mit ihnen gelöscht.
}
operations-deleted = { $count ->
    [one] 1 Buchung gelöscht.
   *[other] { $count } Buchungen gelöscht.
}
operations-selection-total = Gesamtbetrag der ausgewählten Buchungen: { $amount }

operations-column-date = Datum
operations-column-clearing-date = Abgleichdatum
operations-column-status = Buchungsstatus
operation-status-pointed = Abgeglichen
operation-status-committed = Vorgemerkt
operation-status-planned = Geplant
operations-column-verification = Prüfung
operation-verification-to-verify = Zu prüfen
operation-verification-verified = Geprüft
operation-verification-doubtful = Zweifelhaft
operation-verification-disputed = Beanstandet
operations-column-label = Bezeichnung
operations-column-reference = Zahlungsreferenz
operations-column-category = Kategorie
operations-column-assignment = Zuordnung
operations-column-payment-mode = ZahlArt
operations-column-payee = Zahlungspartner
operations-column-project = Projekte
operations-column-month = Monat
operations-column-debit = Soll
operations-column-credit = Haben
operations-column-balance = Saldo
operations-column-comments = Kommentare
operations-column-attachments = Anhänge
operations-column-check = Schecknr.

operations-foot-debit = Soll:
operations-foot-credit = Haben:
operations-foot-total = Gesamt:
operations-foot-bank = Banksaldo:
operations-foot-real = Tatsächlicher Saldo:
operations-foot-final = Endsaldo:

operations-menu-export = Export
operations-menu-print = Druck
operations-menu-filter = Filter
operations-menu-period = Zeitraum
operations-menu-misc = Verschiedenes

operations-title-point = Auswahl abgleichen
operations-title-sub = Teilbuchung hinzufügen
operations-title-duplicate = Auswahl duplizieren
operations-not-yet = Dieses Fenster existiert noch nicht: Es kommt später im Plan.

accounts-choose-question = Mit welchem Konto möchten Sie arbeiten?
ui-title-select = Auswahl treffen

month-january = Januar
month-february = Februar
month-march = März
month-april = April
month-may = Mai
month-june = Juni
month-july = Juli
month-august = August
month-september = September
month-october = Oktober
month-november = November
month-december = Dezember

operations-period-year = Laufendes Jahr

# --- Menü Zeitraum von F02 -------------------------------------------
# Neun Einträge, davon zwei, die ein Untermenü der zwölf Monate öffnen. Jeder
# tut nur eine Sache: daraus ein Anfangsdatum und ein Enddatum ableiten, die
# das Fenster in seine beiden Felder einträgt (Wunsch von Fabrice, 25/07/2026).

period-all = Alle
period-last-year = Letztes Jahr
period-this-year = Aktuelles Jahr
period-whole-year = Das ganze Jahr
period-last-month = Letzter Monat
period-this-month = Aktueller Monat
period-last-week = Letzte Woche
period-this-week = Aktuelle Woche
period-yesterday = Gestern
period-today = Heute

# --- Menü Filter von F02 ----------------------------------------------
# Filtert die Zeilen nach der Art der Buchung (Wunsch von Fabrice,
# 25/07/2026). Die drei Status sind die der Datenbank: 1 abgeglichen,
# 2 vorgemerkt, 3 geplant (02_BASE_DE_DONNEES.md §5.2).

filter-all = Alle Buchungen
filter-pointed = Nur die abgeglichenen Buchungen
filter-committed = Nur die vorgemerkten Buchungen
filter-planned = Nur die geplanten Buchungen
filter-by-status = Filter nach Status
filter-by-verification = Filter nach Prüfung
filter-show-all = Alle anzeigen

# --- Buchungsmaske (F03) ----------------------------------------------
# Die Beschriftungen sind die des Screenshots „Fiche operation transaction.png“,
# Tippfehler des Originals korrigiert (Freigabe von Fabrice, 25/07/2026:
# „les coquilles tu les corriges“): aus „Libelle“ wird „Libellé“,
# aus „Categorie“ wird „Catégorie“, aus „Statut Operation“ wird
# „Statut opération“.

window-operation-title = Buchung Konto: { $account }

operation-menu-identification = Identifikation
operation-menu-options = Optionen
operation-fitid-edit = FITID bearbeiten…
operation-fitid-delete = FITID löschen
operation-fitid-question = FITID dieser Transaktion:
operation-fitid-delete-question = FITID dieser Transaktion löschen?
operation-fitid-written = FITID gespeichert.
operation-fitid-removed = FITID gelöscht.

operation-group-identification = Identifikation der Buchung
operation-group-amount = Betrag der Buchung
operation-group-status = Status der Buchung
operation-group-classification = Einordnung der Buchung für die Berechnung der Statistiken
operation-group-check = Scheck in Verbindung mit der Buchung
operation-group-comment = Kommentar

operation-field-label = Bezeichnung
operation-field-reference = Zahlungsreferenz
operation-field-date = Datum
operation-field-direction = Buchungsart:
operation-field-amount = Betrag
operation-field-status = Buchungsstatus
operation-field-clearing-date = Abgleichdatum
operation-field-verification = Prüfung
operation-field-category = Kategorie
operation-field-assignment = Zuordnung
operation-field-payment-mode = Art
operation-field-payee = Zahlungspartner
operation-field-project = Projekt
operation-field-check = Mit Scheck verknüpfen

operation-direction-debit = Soll
operation-direction-credit = Haben

operation-check-info = Info.
operation-check-link = Verknüpfen
operation-check-unlink = Löschen

operation-fresh = Neue Buchung.
operation-created = Buchung hinzugefügt.
operation-updated = Buchung geändert.
operation-gone = Diese Buchung existiert nicht mehr.
operation-nothing-to-show = Keine Buchung anzuzeigen.
operation-label-required = Die Bezeichnung der Buchung ist erforderlich.
operation-date-required = Das Datum der Buchung ist erforderlich.
operation-clearing-date-invalid = Das Abgleichdatum ist kein gültiges Datum.
operation-clearing-date-required = Eine abgeglichene Buchung muss zwingend ein Abgleichdatum tragen.
operation-clearing-date-question =
    Eine abgeglichene Buchung muss zwingend ein Abgleichdatum tragen.
    Möchten Sie mit dem Datum der Buchung speichern, dem { $date }?
operation-is-a-sub = Diese Zeile ist eine Teilbuchung: Sie wird über ihre eigene Maske bearbeitet.
operation-delete-form-open = Die Maske von „{ $label }“ ist geöffnet. Schließen Sie sie vor dem Löschen.

operation-attachments = { $count ->
    [0] Kein Anhang
    [one] 1 Anhang
   *[other] { $count } Anhänge
}

operation-title-comment = Kommentar der Buchung
operation-title-sub = Teilbuchung anlegen
operation-title-template = Buchungsvorlagen
operation-title-attachment = Anhänge

# --- Maske Teilbuchung (F04) ------------------------------------------
# Verkleinerte Fassung von F03: weder Art noch Status noch Datum — eine
# Teilbuchung übernimmt sie von ihrer Mutter (`Maj_ProprieteSousOp`, von
# Fabrice am 26/07/2026 bestätigt: „dans une sous-opération, comme est le
# complément, on ne peut pas toucher au mode de paiement, cela serait
# illogique“).

window-sub-operation-title = Maske Teilbuchung

sub-operation-group-amount = Betrag der Teilbuchung
sub-operation-field-label = Name
sub-operation-fresh = Neue Teilbuchung.
sub-operation-created = Teilbuchung hinzugefügt.
sub-operation-updated = Teilbuchung geändert.
sub-operation-gone = Diese Teilbuchung existiert nicht mehr.
sub-operation-nothing-to-show = Keine Teilbuchung anzuzeigen.
sub-operation-label-required = Der Name der Teilbuchung ist erforderlich.
sub-operation-parent-gone = Die aufzuteilende Buchung existiert nicht mehr.
# Was die Maske sagt, wenn sie den Restbetrag zeigt. Er ist nicht geschützt:
# man kann ihn ändern, aber man muss wissen, was man sich damit einhandelt
# (Entscheidung von Fabrice, 26/07/2026).
sub-operation-is-the-complement = Dies ist der Restbetrag: das, was noch aufzuteilen ist. Wer ihn umbenennt oder seinen Betrag ändert, macht daraus eine gewöhnliche Teilbuchung.
sub-operation-of = Aufteilung von „{ $label }“ ({ $amount })

operations-pointed = { $count ->
    [0] Keine Buchung abzugleichen: Die Auswahl ist bereits abgeglichen.
    [one] 1 Buchung abgeglichen.
   *[other] { $count } Buchungen abgeglichen.
}
operations-select-one = Bitte wählen Sie nur eine einzige Buchung aus.

# --- Duplizieren und die Anzeige der Teilbuchungen (F02) ---------------
# Duplizieren öffnet eine vorausgefüllte Maske, die der Benutzer selbst
# bestätigt (Entscheidung von Fabrice, 26/07/2026): nichts wird geschrieben,
# solange er nicht gespeichert hat, und er kann vorher Datum oder Betrag
# korrigieren.

operation-copy = Kopie noch zu speichern: es ist noch nichts angelegt.
operations-show-children = Alle Teilbuchungen anzeigen
operations-hide-children = Alle Teilbuchungen ausblenden
operations-view-by-group = Gruppenansicht nach Sortierung
operations-view-group-on = Aktivieren
operations-view-group-off = Deaktivieren
operations-view-group-fold-all = Alle einklappen
operations-view-group-unfold-all = Alle ausklappen
operations-view-group-unavailable = (in der Gruppenansicht nicht verfügbar)
operations-view-group-active = Gruppenansicht: Teilbuchungen werden in diesem Modus nicht angezeigt.
operations-view-group-pick-column = Klicken Sie auf die Überschrift einer gruppierbaren Spalte (Datum, Kategorie, Zahlungspartner …), um zu gruppieren.
operations-group-empty = (leer)
operations-group-total = Gesamt
operations-recurring-from = Aus dieser Buchung eine wiederkehrende Buchung erstellen

# --- Zweite Bestätigung einer schwerwiegenden Löschung -----------------
# Ein Bankkonto zu löschen nimmt seine ganze Historie mit: ein Ja/Nein wird
# ungelesen weggeklickt, also verlangt man, das Wort zu tippen (Entscheidung
# von Fabrice, 26/07/2026). Das Wort ist das des Wörterbuchs — hier „Ja“, auf
# Englisch „Yes“ — hier ist also nichts ein zweites Mal zu übersetzen.

accounts-delete-second-question = Diese Löschung ist endgültig und nimmt die gesamte Historie des Kontos mit. Tippen Sie „{ $word }“, um sie zu bestätigen.

# --- F20-F24 — Die sechs Statistiken ----------------------------------
# Gemeinsame Vorlage, auf sechs Achsen abgewandelt. Die nach Kategorien hat
# als Modell gedient, und Fabrice hat sie am 26/07/2026 freigegeben, bevor
# die fünf anderen existierten — die Spaltennamen sind die des Originals.

window-statistics-title = { $kind ->
    [assignment] Statistiken nach Zuordnung
    [budget-line] Statistiken nach Budgetposten
    [payment-mode] Statistiken nach Zahlungsart
    [payee] Statistiken nach Zahlungspartner und Händler
    [project] Statistiken nach Projekt
    [verification] Statistiken nach Prüfung
   *[category] Statistiken nach Kategorie
}

statistics-axis-column = { $kind ->
    [assignment] Zuordnung
    [budget-line] BudgetPosten
    [payment-mode] BuchungsArt
    [payee] Zahlungspartner
    [project] Projekte
    [verification] Prüfung
   *[category] KategorieName
}

statistics-unclassified = { $kind ->
    [assignment] Ohne Zuordnung
    [budget-line] Ohne Budgetposten
    [payment-mode] Ohne Zahlungsart
    [payee] Ohne Zahlungspartner
    [project] Ohne Projekt
    [verification] Zu prüfen
   *[category] Ohne Kategorie
}
statistics-total = Gesamt
statistics-sum = Summe
statistics-cumulative = Kumuliert

# Die fünf Schalter der Leiste. Die Beschriftung wechselt ON/OFF, wie im
# Original: der Schalter selbst sagt, wo er steht.
statistics-switch-pointed = Abgeglichene Buchungen { $state }
statistics-switch-committed = Vorgemerkte Buchungen { $state }
statistics-switch-planned = Geplante Buchungen { $state }
statistics-switch-debits = Sollbeträge { $state }
statistics-switch-credits = Habenbeträge { $state }
statistics-switch-on = ON
statistics-switch-off = OFF

statistics-no-account = Es wurde kein Konto gewählt: die Statistik bezieht sich auf nichts.
statistics-no-data = Keine Buchung in diesem Jahr für die gewählten Konten.
statistics-detail-empty = Klicken Sie auf ein Feld mit Zahl, um die Buchungen zu sehen, die es zählt.
statistics-detail-none = Keine Buchung hinter diesem Feld.
statistics-accounts = { $count ->
    [one] 1 Konto
   *[other] { $count } Konten
}
statistics-year-next = Nächstes Jahr
statistics-year-previous = Vorheriges Jahr

statistics-column-date = Datum
statistics-column-clearing-date = AbgleichDatum
statistics-column-label = Bezeichnung
statistics-column-amount = Betrag
statistics-column-comments = Kommentare

accounts-stats-multiselect-help = Info: Verwenden Sie Mausklick + Taste [{ $modifier }] auf der Tabelle, um mehrere Konten zu wählen

# Der Jahrgang der Statistiken: man klickt darauf und gibt ein Jahr ein.
# Die Grenzen sind die des „Alle“ aus dem Menü Zeitraum — ein Jahr von Radinus
# ist eine ganze Zahl zwischen 1950 und 2550 (Fabrice, 26/07/2026).
statistics-year-question = Mit welchem Jahr möchten Sie arbeiten? Radinus geht von { $first } bis { $last }.
statistics-year-choose = Jahr wählen

# --- F27, le bilan croisé (Fabrice, 25/08/2026) ---------------------
# Les catégories en lignes, les affectations en colonnes, sur un mois.
# Tout le reste de son vocabulaire est celui des statistiques : Total,
# Somme, les interrupteurs, « Sans … », les colonnes du détail.
window-crossed-balance-title = Kreuzbilanz
crossed-balance-window-name = Kreuzbilanz
crossed-balance-column = Kategorie
crossed-balance-no-data = Keine Buchung in diesem Monat für die gewählten Konten.
crossed-balance-month-question = Welchen Monat möchten Sie bearbeiten? Eine Zahl zwischen { $first } und { $last }.
crossed-balance-month-choose = Monat wählen
crossed-balance-next = Nächster Monat
crossed-balance-previous = Voriger Monat

# --- Export der Tabellen (Rechtsklick) --------------------------------
# Eine Funktion der Tabelle, nicht eines Fensters: alle Listen haben sie.

export-to-excel = Nach Excel exportieren (.xlsx)
export-to-word = Nach Word exportieren (.docx)
export-to-tsv = Nach TSV exportieren (.tsv)
export-to-ini = Nach INI exportieren (.ini)
export-to-toml = Nach TOML exportieren (.toml)
export-to-yaml = Nach YAML exportieren (.yaml)
export-to-ofx = Nach OFX exportieren (.ofx)
export-to-qif = Nach QIF exportieren (.qif)
export-to-ods = Nach LibreOffice Calc exportieren (.ods)
export-to-csv = Nach CSV exportieren (.csv)
export-to-xml = Nach XML exportieren (.xml)
# Das Menü Export des Statistikfensters: ein Reiter pro Jahr, benannt
# AN_2026. Die leeren Jahre — unter den gesetzten Schaltern — sind nicht dabei.
export-menu = Export
export-to = Exportieren nach
# Copying from a table (Fabrice, 07/10/2026): the two entries at the head of
# the right-click menu, and what is said when the clipboard refuses.
copy-cell = Zelle kopieren
copy-rows = Ausgewählte Zeilen kopieren
copy-failed = Das Kopieren in die Zwischenablage ist fehlgeschlagen.
export-all-years-excel = Alle Jahre nach Excel exportieren
export-all-years-ods = Alle Jahre nach LibreOffice Calc exportieren
export-all-months-excel = Alle Monate des angezeigten Jahres nach Excel exportieren
export-all-months-ods = Alle Monate des angezeigten Jahres nach LibreOffice Calc exportieren
export-no-year = Kein Jahr trägt eine Buchung: es gibt nichts zu exportieren.
export-years-done = { $years } Jahre nach „{ $file }“ exportiert.
export-to-json = Nach JSON exportieren (.json)
export-done = Nach „{ $file }“ exportiert.
export-failed = Export nicht möglich: { $reason }
export-nothing = Es gibt nichts zu exportieren.
export-context = { $window } — { $detail }
statistics-window-name = { $kind ->
    [assignment] Statistiken nach Zuordnung
    [budget-line] Statistiken nach Budgetposten
    [payment-mode] Statistiken nach Zahlungsart
    [payee] Statistiken nach Zahlungspartner und Händler
    [project] Statistiken nach Projekt
    [verification] Statistiken nach Prüfung
   *[category] Statistiken nach Kategorie
}
statistics-detail-name = Detail der Statistiken

# --- F19 — Übersicht --------------------------------------------------
# Ein Zeitraum und drei Schalter; zwei Ringe je Budgetposten; drei große
# Zahlen. Die Farben der Sektoren sind die des Originals, abgelesen vom
# Bildschirmfoto von Fabrice.

window-dashboard-title = Übersicht
dashboard-menu-period = Zeitraum
dashboard-menu-misc = Verschiedenes
dashboard-from = Startdatum:
dashboard-to = Enddatum:
dashboard-switch-pointed = Abgeglichene Buchungen einbeziehen
dashboard-switch-committed = Vorgemerkte Buchungen einbeziehen
dashboard-switch-planned = Geplante Buchungen einbeziehen
dashboard-spending = Ausgaben
dashboard-earning = Einnahmen
dashboard-debits = Summe der Sollbuchungen
dashboard-credits = Summe der Habenbuchungen
dashboard-balance = Bilanz
dashboard-unclassified = Ohne Budgetposten
dashboard-nothing = Keine Buchung in diesem Zeitraum.
dashboard-no-account = Es wurde kein Konto gewählt: Die Übersicht bezieht sich auf nichts.
dashboard-enlarge = Vergrößert öffnen

# --- F25 — Saldoentwicklung --------------------------------------------
# Eine Kurve je gewähltem Konto, dazu die der Summe — die es erst ab zwei
# Konten gibt (Regel von Fabrice, 26/07/2026). Die Kurven verlaufen als
# Treppe: Der Saldo behält seinen Wert bis zur nächsten Buchung.

window-curve-title = Saldoentwicklung
curve-heading = Saldoentwicklung pro Tag
curve-menu-period = Zeitraum
curve-total = Gesamt
curve-from = Startdatum:
curve-to = Enddatum:
curve-axis-balance = Saldo
curve-nothing = Es wurde kein Konto gewählt: Es gibt keine Kurve zu zeichnen.
curve-empty = Keine Buchung in diesem Zeitraum.

# F40 — « Analyse Évolution du solde » (Fabrice, 05/10/2026): the chart of F25,
# on which one drags a zone, and under it the operations of that zone. The
# chart's own words are F25's (curve-*); these are the summary of the zone.
window-analysis-title = Analyse der Saldoentwicklung
analysis-heading = Analyse der Saldoentwicklung
analysis-hint = Ziehen Sie mit gedrückter Maustaste einen Bereich im Diagramm auf, um die Buchungen dieses Zeitraums zu sehen.
analysis-zone = Bereich:
analysis-opening = Anfangssaldo:
analysis-closing = Endsaldo:
analysis-variation = Veränderung:
analysis-detail-name = Saldoanalyse
analysis-detail-none = Keine Buchung in diesem Bereich.

# --- F05 — Schnelle Klassifizierung der Buchungen ----------------------
# Das Fenster, in dem man **in Masse** klassifiziert: Man wählt Zeilen aus,
# hakt die zu ändernden Merkmale an und wendet sie auf einen Schlag an — im
# Arbeitsspeicher. Nichts wird geschrieben, solange nicht gespeichert wurde,
# und das Speichern schreibt nur, was von dem abweicht, was gelesen wurde
# (Regeln von Fabrice, 27/07/2026).

window-quick-classification-title = Schnelle Klassifizierung der Buchungen: { $account }
window-duplicates-title-1 = Assistent zur Dublettensuche: { $account } (Schritt 1/2)
window-duplicates-title-2 = Assistent zur Dublettensuche: { $account } (Schritt 2/2)
quick-dates-title = Anfangs- und Enddatum der Liste.
quick-from = Startdatum
quick-to = Enddatum
quick-menu-period = Zeitraum
quick-change-title = Merkmale der Auswahl ändern in:
quick-check-category = Kategorie
quick-check-assignment = Zuordnung
quick-check-payment-mode = Art
quick-check-payee = Zahlungspartner
quick-check-project = Projekt
quick-check-status = Status
quick-check-verification = Prüfung
quick-column-date = Datum
quick-column-label = Bezeichnung
quick-column-amount = Betrag
quick-column-category = Kategorie
quick-column-assignment = Zuordnung
quick-column-payment-mode = Zahlungsart
quick-column-payee = Zahlungspartner
quick-column-project = Projekte
quick-column-status = Status
quick-column-verification = Prüfung
# Auf einem Mac ist Strg + Klick ein Rechtsklick: Die Taste, die zu einer
# Auswahl hinzufügt, ist dort ⌘, und die Hilfe muss die nennen, die geht.
quick-multiselect-help = Info: Benutzen Sie Mausklick + Taste [{ $modifier }] auf der Tabelle, um mehrere Elemente auszuwählen
quick-none = Keine Buchung in diesem Zeitraum.
quick-select-lines = Wählen Sie mindestens eine Zeile aus und haken Sie mindestens ein Merkmal an.
quick-applied = { $count ->
    [0] Nichts hat sich geändert: Diese Zeilen trugen diese Einordnung bereits.
    [one] 1 Zeile eingeordnet. Es ist noch nichts gespeichert.
   *[other] { $count } Zeilen eingeordnet. Es ist noch nichts gespeichert.
}
quick-pending = { $count ->
    [0] Keine ausstehende Änderung.
    [one] 1 Zeile geändert, nicht gespeichert.
   *[other] { $count } Zeilen geändert, nicht gespeichert.
}
quick-save-question = { $count ->
    [one] Die ausstehende Änderung speichern?
   *[other] Die { $count } ausstehenden Änderungen speichern?
}
quick-saved = { $count ->
    [0] Es gab nichts zu speichern.
    [one] 1 Zeile gespeichert.
   *[other] { $count } Zeilen gespeichert.
}
quick-nothing-to-save = Keine ausstehende Änderung.
quick-leave-question = Es sind Änderungen nicht gespeichert. Was möchten Sie tun?
quick-leave-save = Speichern und verlassen
quick-leave-discard = Verwerfen und verlassen
quick-leave-stay = Bleiben
quick-title-apply = Auf die gewählten Zeilen anwenden ( im Arbeitsspeicher )
quick-title-save = Auf die Festplatte speichern

# --- F17 / F18 — Import eines Kontoauszugs -----------------------------
# Man wählt ein Konto, öffnet eine OFX-Datei — die im RAM bleibt —, die
# Zeilen, die die Datenbank schon kennt, erscheinen in Pastell, und das
# dritte Symbol übernimmt sie: in Masse, wenn mehrere gewählt sind, sonst
# einzeln über die Abgleichmaske (Vorgehen von Fabrice, 27/07/2026).

window-statement-import-title = Import von Bankkontoauszügen: { $account }
window-statement-form-title = Eine Transaktion abgleichen (Übernimmt eine Buchung in den Verlauf Ihres Kontos)
statement-menu-filter = Filter
statement-filter-all = Alle Zeilen
statement-filter-pending = Zu übernehmen
statement-filter-known = Schon übernommen
statement-column-id = ID
statement-column-reconciled = Abgeglichen
statement-column-fitid = FITID
statement-column-date = Datum
statement-column-label = Bezeichnung
statement-column-reference = Zahlungsreferenz
statement-column-debit = Soll
statement-column-credit = Haben
statement-account = Konto
statement-file = Datei
statement-difference = Differenz
statement-none = Es ist kein Kontoauszug geöffnet: Klicken Sie auf den gelben Ordner, um eine Datei (OFX, CSV, QIF) zu wählen.
statement-empty = Dieser Kontoauszug enthält keine Buchung.
statement-no-match = Keine Zeile entspricht dem Filter.
statement-help = Info: Benutzen Sie Mausklick + Taste [{ $modifier }] auf der Tabelle, um mehrere Zeilen auszuwählen
statement-choose-account = Diese Datei enthält mehrere Konten. Welches möchten Sie importieren?
statement-select-line = Wählen Sie mindestens eine Zeile des Kontoauszugs aus.
statement-title-open = Eine Kontoauszugsdatei öffnen (OFX, QIF, CSV)
statement-title-info = Informationen zur geöffneten Datei
statement-title-integrate = Die Auswahl in das Konto übernehmen
statement-title-validate = Diese Buchung in das Konto übernehmen
statement-duplicate = Achtung Dublette: Diese Transaktion scheint schon in die Datenbank übernommen worden zu sein (Financial Institution Transaction ID vorhanden)
statement-no-fitid = Achtung: Diese Datei gibt für diese Zeile keine Kennung (FITID) an. Eine Dublette kann nicht erkannt werden.
statement-loaded = { $count ->
    [0] Diese Datei enthält keine Buchung für dieses Konto.
   *[other] { $count } Zeilen gelesen, davon { $known } schon in Ihrem Konto vorhanden.
}
statement-loaded-unidentified = { $alike ->
    [0] { $count } Zeilen gelesen; keine ähnelt einer schon in Ihrem Konto vorhandenen Buchung.
    [one] { $count } Zeilen gelesen, davon eine, die einer schon in Ihrem Konto vorhandenen Buchung ähnelt (gleiches Datum, gleiche Bezeichnung, gleicher Betrag).
   *[other] { $count } Zeilen gelesen, davon { $alike }, die schon in Ihrem Konto vorhandenen Buchungen ähneln (gleiches Datum, gleiche Bezeichnung, gleicher Betrag).
}
statement-loaded-also-alike = { $alike ->
    [one] Eine weitere ähnelt einer schon vorhandenen Buchung (gleiches Datum, gleiche Bezeichnung, gleicher Betrag).
   *[other] { $alike } weitere ähneln schon vorhandenen Buchungen (gleiches Datum, gleiche Bezeichnung, gleicher Betrag).
}
statement-integrated = { $count ->
    [0] Nichts wurde übernommen: Diese Zeilen sind schon in Ihrem Konto.
    [one] 1 Buchung übernommen.
   *[other] { $count } Buchungen übernommen.
}
# **Die Meldungen des Originals, Wort für Wort** (Anweisung von Fabrice,
# 28/07/2026: dem ursprünglichen Code treu bleiben). Seine warnt vor dem
# Stapel, fragt Zeile für Zeile vor einer Dublette und legt am Ende Rechenschaft ab.

statement-mass-question =
    Sind Sie sicher, dass Sie mehrere Buchungen gleichzeitig in Ihr Konto übernehmen wollen?
    Sie müssen sie später kategorisieren und näher bestimmen, um genaue Statistiken zu machen
    Bei Ofx-Dateien: Wenn Dubletten erkannt werden, müssen Sie das Verhalten des Programms wählen
    Bei den anderen Dateitypen: Sie müssen auf Dubletten achten
statement-duplicate-question =
    Die Transaktion: { $date } { $label }: { $amount }
    scheint schon in den Transaktionsverlauf Ihres Bankkontos übernommen worden zu sein.
    Möchten Sie den Abgleich wirklich durchführen?
statement-already-reconciled = Sie haben diese Transaktion schon abgeglichen: Sie ist schon im Transaktionsverlauf Ihres Kontos übernommen
statement-integration-report =
    Ende der Übernahme.
    Anzahl der übernommenen Datensätze: { $added }
    Anzahl der übergangenen Datensätze: { $ignored }
statement-integration-abandoned =
    Abbruch der Übernahme!
    Anzahl der übernommenen Datensätze: { $added }
    Anzahl der übergangenen Datensätze: { $ignored }
statement-yes = Ja
statement-no = Nein
statement-cancel = Abbrechen
statement-file-info =
    Konto der Datei: { $account }
    Zeitraum: vom { $from } bis { $to }
    Von der Bank angegebener Saldo: { $balance }
statement-qif-question = Nichts in dieser Datei sagt, ob das Datum „{ $date }“ als Tag/Monat oder als Monat/Tag geschrieben ist. Es bedeutet:
statement-qif-day-month = Tag { $day }, Monat { $month } (Tag/Monat)
statement-qif-month-day = Tag { $day }, Monat { $month } (Monat/Tag)
statement-qif-dates-mixed = Diese Datei schreibt ihre Datumsangaben auf zwei Arten: „{ $first }“ liest sich als Tag/Monat, „{ $second }“ als Monat/Tag. Sie wird nicht importiert, damit kein Datum verfälscht wird.
statement-qif-amounts-mixed = Diese Datei schreibt ihre Beträge auf zwei Arten: „{ $first }“ mit einem Punkt, „{ $second }“ mit einem Komma. Sie wird nicht importiert, damit kein Betrag verfälscht wird.
statement-qif-opening = Anfangssaldo von { $amount } am { $date }: Das ist keine Buchung, er wird nicht importiert.
statement-qif-opening-undated = Anfangssaldo von { $amount }: Das ist keine Buchung, er wird nicht importiert.
statement-qif-suspect = Die Zeile { $rank }, „{ $label }“ ({ $amount }), sieht wie ein Anfangssaldo aus: Prüfen Sie sie, bevor Sie sie übernehmen.
statement-qif-rejected = { $count ->
    [one] Eine unlesbare Zeile wird nicht importiert: { $lines }.
   *[other] { $count } unlesbare Zeilen werden nicht importiert: { $lines }.
}
statement-qif-reason-date = Datum
statement-qif-reason-amount = Betrag
statement-qif-reason-differ = widersprüchliche Beträge
statement-qif-no-account = Dieses Konto ist nicht mehr in der Datei: Öffnen Sie die Datei erneut.
statement-balance-unknown = in der Datei nicht angegeben
statement-group-identification = Kennzeichnung der Buchung
statement-group-amount = Betrag der Buchung
statement-group-classification = Einordnung der Buchung für die Berechnung der Statistiken
statement-group-status = Status der Buchung
statement-field-date = Datum
statement-field-label = Bezeichnung
statement-field-reference = Zahlungsreferenz
statement-field-type = Buchungsart
statement-field-amount = Betrag
statement-field-mode = Zahlungsart
statement-field-category = Kategorie
statement-field-assignment = Zuordnung
statement-field-payee = Zahlungspartner
statement-field-project = Projekt
statement-field-status = Status
statement-field-clearing = Abgleichdatum

# --- Das Fenster zum Zerlegen eines CSV-Auszugs ------------------------
# Ein CSV trägt keinen verlässlichen Feldnamen: Man stellt ein, testet,
# schaut, fängt von vorn an. Die Vorschau zeigt alles, Kauderwelsch inbegriffen
# — so sieht man, dass man sich geirrt hat —, aber nur die gültigen Zeilen
# wechseln in das Fenster der Übernahme (Regel von Fabrice, 27/07/2026).

window-csv-statement-title = Import von Daten aus einer csv-Datei
csv-preview-title = Vorschau der Datei:
csv-settings-title = Parameter zum Zerlegen der Datei im Hinblick auf die Datenextraktion:
csv-extraction-title = Anzeige der Datenextraktion nach den Parametern des Zerlegens  ( die Stimmigkeit der Daten prüfen ):
csv-column-line = Zeilen-Nr.
csv-column-content = Inhalt
csv-header-lines = Anzahl der zu ignorierenden Kopfzeilen der Datei
csv-separator = Die Daten (Spalten) sind getrennt durch das Zeichen:
csv-date-at = Position Feld Datum
csv-label-at = Position Feld Bezeichnung
csv-debit-at = Position Feld Betrag Soll
csv-credit-at = Position Feld Betrag Haben
csv-test = Parameter testen
csv-separator-semicolon = Semikolon   ;
csv-separator-comma = Komma   ,
csv-separator-tab = Tabulator
csv-separator-pipe = Senkrechter Strich   |
csv-separator-space = Leerzeichen
csv-help = Stellen Sie ein, testen Sie, schauen Sie: Nur Zeilen mit lesbarem Datum und lesbarem Betrag werden importiert.
csv-none = Die Datei ist leer.
csv-not-tested = Klicken Sie auf „Parameter testen“, um zu sehen, was das Zerlegen ergibt.
csv-extraction = { $count ->
    [0] Das Zerlegen ergibt keine Zeile: Prüfen Sie die Anzahl der Kopfzeilen und das Trennzeichen.
   *[other] { $count } Zeilen zerlegt: { $valid } werden importiert, { $dropped } verworfen mangels lesbarem Datum oder Betrag.
}
csv-nothing-valid = Keine Zeile trägt zugleich ein lesbares Datum und einen lesbaren Betrag: Es gibt nichts zu importieren. Prüfen Sie die Anzahl der Kopfzeilen, das Trennzeichen und die Position der Felder.
csv-title-validate = Die gültigen Zeilen zum Import übergeben

# --- F13 / F31 / F14 / F12 — Scheckhefte und Schecks (Phase 9) ----------
# Portierung seiner fünf WinDev-Codes und seiner sieben Screenshots, geliefert
# am 28/07/2026. Seine genauen Sätze dort, wo er einen hat; meine überall sonst.
#
# Drei Treuepflichten, die er an jenem Tag entschieden hat und die man den
# Wörtern anhört: die doppelte Referenz wird nicht gemeldet (sein
# `Existe_Reference` wird nie aufgerufen), die Anzahl der Schecks wird nicht
# gegen die Grenzwerte geprüft, und der Buchungszähler zählt die
# Teilbuchungen mit, die die Listen ablehnen.

window-chequebooks-title = Liste der Scheckhefte
window-chequebook-title = Scheckheft-Einstellungen
window-cheques-title = Zusammensetzung des Scheckhefts: Liste der Schecks.
window-cheque-title = Scheckdatenblatt
window-cheque-operations-title = Liste der Buchungen.

# Die Liste der Scheckhefte (F13) — alle Hefte, über alle Konten hinweg: seine
# beiden Kontospalten wären bei einem einzigen Konto nutzlos.
chequebooks-column-reference = BEZEICHNUNG
chequebooks-column-date = Datum
chequebooks-column-account = Kontoname
chequebooks-column-account-number = Kontonr.
chequebooks-column-comments = Kommentare
chequebooks-none = Es ist kein Scheckheft gespeichert.
chequebooks-nothing-to-show = Kein Scheckheft entspricht dieser Suche.
chequebooks-title-composition = Zusammensetzung des Scheckhefts ansehen
chequebooks-delete-question = Es wurden Buchungen (Banktransaktionen) erkannt, die mit Scheckheft verknüpft sind. Bestätigen Sie, dass Sie dieses Scheckheft löschen möchten?
chequebooks-deleted = { $count ->
    [one] Ein Scheckheft gelöscht.
   *[other] { $count } Scheckhefte gelöscht.
}
chequebooks-gone = Dieses Scheckheft existiert nicht mehr.
chequebooks-created = Scheckheft gespeichert, mit allen seinen Schecks.
chequebooks-updated = Scheckheft geändert.
# Das Schweigen seines `HAjoute`: das Fenster sagt nicht, dass die Referenz
# schon vergeben ist. Es sagt nur, dass nichts gespeichert wurde — sonst
# hielte man das Heft für angelegt.
# Die acht Vorsichtsmaßnahmen aus seinem „Precauttion enregistrement
# cheque.txt“, Wort für Wort und in seiner Reihenfolge. Die ersten sieben sind
# `Erreur()`, die achte ein `Info()` — und die Reihenfolge entscheidet, was man
# sieht, wenn zwei Dinge gleichzeitig schieflaufen.
chequebook-refusal-duplicate = Eine Referenz mit demselben Namen existiert bereits
chequebook-refusal-reference-required = Die Eingabe einer Referenz ist obligatorisch
chequebook-refusal-number-too-big = Die Nummern des ersten und/oder des letzten Schecks sind zu groß (Höchstwert 999 999 999)
chequebook-refusal-date = Bitte geben Sie ein gültiges Empfangsdatum ein
chequebook-refusal-numbers-required = Bitte füllen Sie die Nummern des ersten und des letzten Schecks aus
chequebook-refusal-order = Die Nummer des ersten Schecks muss kleiner sein als die Nummer des letzten Schecks
chequebook-refusal-account = Wählen Sie unbedingt das Konto aus, das mit diesem Scheckheft in Verbindung steht
chequebook-refusal-too-many = Höchstzahl der Schecks für ein Scheckheft: 1000, Grenze erreicht
# Seine Rückfrage, die nur beim Anlegen gestellt wird: sie fasst zusammen, was
# angelegt wird, und warnt, dass davon nachher nichts mehr änderbar ist.
chequebook-creation-question =
    Anlegen des Scheckhefts mit den folgenden Merkmalen:
    - Anzahl der zu erzeugenden Schecks:{ $count }
    - Schecks nummeriert von { $first } bis { $last }
    Achtung, diese Daten sind nach dem Anlegen nicht mehr änderbar!

# Das Scheckheft-Datenblatt (F31). Die ersten fünf Felder sind grau, sobald das
# Heft existiert: seine Schecks sind schon da.
chequebook-field-id = Scheckheft-Kennung
chequebook-field-reference = Referenz
chequebook-field-received = Hergestellt oder erhalten am
chequebook-field-first = Nummer des ersten Schecks
chequebook-field-last = Nummer des letzten Schecks
chequebook-field-quantity = Anzahl der Schecks
chequebook-field-account = Mit dem Bankkonto verknüpfen:
chequebook-field-comments = Kommentare
chequebook-locked = Die Schecks dieses Hefts sind bereits angelegt: seine Nummerierung lässt sich nicht mehr ändern.
# Sein Satz, Wort für Wort (`Enreg_Lire`).
chequebook-account-missing = Das Bankkonto, mit dem dieses Scheckheft verknüpft wurde, fehlt oder wurde gelöscht!

# Die Zusammensetzung des Scheckhefts (F14). Der Status wird im Feld geändert.
cheques-column-number = Scheck-Nr.
cheques-column-date = Datum
cheques-column-place = Ort
cheques-column-payee = Empfänger
cheques-column-amount = Betrag
cheques-column-status = Status
cheques-column-comments = Kommentare
cheques-column-operations = Anz. verkn. Buchungen
cheques-none = Dieses Scheckheft enthält keinen Scheck.
cheques-nothing-to-show = Kein Scheck entspricht dieser Suche.
cheques-help = Klicken Sie in das Feld Status, um ihn zu ändern; die Lupe zeigt die verknüpften Buchungen, das Kettenglied verknüpft eine.
cheques-title-linked = Die bereits mit diesem Scheck verknüpften Buchungen ansehen
cheques-title-link = Eine Buchung mit diesem Scheck verknüpfen
cheques-status-changed = Status des Schecks geändert.

# Das Scheckdatenblatt (F12).
cheque-field-id = Scheck-Kennung
cheque-field-number = Schecknummer
cheque-field-issued = Ausstellungsdatum
cheque-field-place = Ausstellungsort
cheque-field-payee = Empfänger
cheque-field-amount = Betrag
cheque-field-comments = Kommentare
cheque-field-status = Status des Schecks
cheque-gone = Dieser Scheck existiert nicht mehr.
cheque-updated = Scheck geändert.

# Die beiden Gesichter des Verknüpfungsfensters.
cheque-operations-linked-title = Liste der bereits mit diesem Scheck verknüpften Buchungen.
cheque-operations-choose-title = Wählen Sie eine Buchung, die mit dem Scheck verknüpft werden soll
cheque-operations-column-account = Konto
cheque-operations-column-label = Name
cheque-operations-column-date = Datum
cheque-operations-column-clearing = Abgleichdatum
cheque-operations-column-amount = Betrag
cheque-operations-column-cheque = Verknüpfter Scheck
cheque-operations-none-linked = Mit diesem Scheck ist keine Buchung verknüpft.
cheque-operations-none = Dieses Konto enthält keine Buchung.
cheque-operations-nothing-to-show = Keine Buchung entspricht dieser Suche.
cheque-operations-help = Die fett dargestellten Buchungen tragen bereits einen Scheck.
cheque-operations-linked-help = Das rote Kreuz löst den Scheck von der Buchung: nichts wird gelöscht.
cheque-operations-linked = Buchung mit dem Scheck verknüpft.
cheque-operations-dissociated = Scheck von der Buchung gelöst.
cheque-operations-menu-filter = Filter
cheque-title-associate = Diese Buchung mit dem Scheck verknüpfen
cheque-title-dissociate = Den Scheck von dieser Buchung lösen

# Das Banner „Scheck in Verbindung mit der Buchung“ des Buchungsdatenblatts und
# die zwei Schritte des Scheckfangs — erst das Heft, dann der Scheck.
chequebooks-select-question = Wählen Sie das Scheckheft
cheques-select-question = Wählen Sie den Scheck, der mit der Buchung verknüpft werden soll
operation-check-save-first = Speichern Sie zuerst die Buchung: ein Scheck wird mit einer Buchung verknüpft, die existiert.
operation-check-none = Diese Buchung trägt keinen Scheck.

# --- F36 / F37 — Die Buchungsvorlagen (Phase 10) ------------------------
# Eine Vorlage ist eine fertige Eingabe: man wendet sie an, um nicht neu zu
# tippen, und sie **überschreibt**, was im Datenblatt steht. Nichts geht auf
# die Festplatte, solange das Buchungsdatenblatt nicht bestätigt ist (Regel von
# Fabrice, 29/07/2026).

window-operation-templates-title = Liste der Buchungsvorlagen
window-operation-template-title = Datenblatt Buchungsvorlage

operation-templates-none = Es ist keine Buchungsvorlage gespeichert.
operation-templates-nothing-to-show = Keine Vorlage entspricht dieser Suche.
operation-templates-select-question = Wählen Sie die anzuwendende Vorlage
operation-templates-delete-question = Bestätigen Sie das Löschen der ausgewählten Vorlagen?
operation-templates-deleted = { $count ->
    [one] Eine Vorlage gelöscht.
   *[other] { $count } Vorlagen gelöscht.
}
operation-template-gone = Diese Vorlage existiert nicht mehr.
operation-template-fresh = Neue Vorlage.
operation-template-created = Vorlage gespeichert.
operation-template-updated = Vorlage geändert.
operation-template-label-required = Die Eingabe eines Namens ist obligatorisch
operation-template-duplicate = Eine Vorlage mit demselben Namen existiert bereits

# Das Datenblatt F36, Abschnitt für Abschnitt — seine genauen Beschriftungen.
operation-template-field-id = ID Buchungsvorlage
operation-template-group-name = Standardname der künftigen Buchung nach Anwendung der Vorlage
operation-template-field-label = Name
operation-template-group-amount = In dieser Vorlage vordefinierter Standardbetrag der Buchung
operation-template-field-direction = Buchungsart
operation-template-field-amount = Betrag
operation-template-group-status = Standardstatus der Buchung in dieser Vorlage
operation-template-field-status = Buchungsstatus
operation-template-group-classification = Angaben der Vorlage zur Einordnung und Berechnung der Statistiken
operation-template-field-category = Kategorie
operation-template-field-assignment = Zuordnung
operation-template-field-mode = Zahlungsart
operation-template-field-payee = Zahlungspartner
operation-template-field-project = Projekt

# Die Schaltfläche „Vorlage“ des Buchungsdatenblatts: ein Symbol, zwei Gesten.
operation-template-question = Was möchten Sie mit den Buchungsvorlagen tun?
operation-template-apply = Vorlage anwenden
operation-template-save-as = Als Vorlage speichern
operation-template-applied = Vorlage angewendet. Bestätigen Sie das Datenblatt, um sie zu speichern.
operation-template-saved-as = Buchung als Vorlage gespeichert.
operation-template-needs-label = Geben Sie der Buchung einen Namen, bevor Sie daraus eine Vorlage machen.

# --- F26 / F27 — Das Budget (Phase 11) ----------------------------------
# Zwei Türen, zwei Fragen: man gibt sein Budget ein, oder man kontrolliert, ob
# es eingehalten wurde. Die Achse ist der Budgetposten, die Einheit ist das
# Jahr, und die Vorzeichenkonvention ist die der Buchungen — eine Ausgabe wird
# negativ geschrieben.

window-budget-entry-title = Budgeteingabe: geplante Ausgaben(-) und Einnahmen(+) für ein Jahr
window-budget-control-title = Budgetkontrolle

budget-column-line = Budgetposten
budget-none = Es ist kein Budgetposten gespeichert: das Budget wird je Posten eingegeben.
budget-planned = Geplant
budget-actual = Realisiert
budget-sum = Summe
budget-cumulative = Kumuliert
budget-total = Gesamt
# Die Erinnerung an die Vorzeichenkonvention, in Rot unter der Eingabetabelle.
# Sein Satz, Wort für Wort und einschließlich der Leerzeichen (Screenshot
# „POINT 004 saisie budget.png“): er steht in Rot unter der Tabelle, und der
# Fenstertitel wiederholt ihn verkürzt. Ohne ihn erriete niemand die Konvention.
budget-sign-warning = Erfassen Sie unbedingt die Ausgaben  mit negativem Vorzeichen und die geplanten Einnahmen mit positiven Beträgen
budget-entry-help = Tippen Sie die Beträge in die Felder und speichern Sie anschließend.
budget-saved = Budget gespeichert.
budget-nothing-changed = Keine Änderung zu speichern.
budget-discard-question = Änderungen am Budget verwerfen?

# Das Menü Anzeige der Kontrolle: die zwei Arten, dieselbe Abweichung zu lesen.
budget-menu-display = Anzeige
budget-display-money = Werte
budget-display-percent = Prozentwerte
budget-control-help = Grün: mindestens so gut wie geplant. Rot: schlechter.

# --- F09 — Übertragung eines Betrags zwischen zwei Konten (Phase 12) -----
# Eine Umbuchung ist nicht eine Buchung, es sind zwei: eine Belastung auf dem
# Quellkonto, eine Gutschrift auf dem Zielkonto. Sie gehen zusammen los oder
# gar nicht.

window-transfer-title = Einen Betrag zwischen zwei Konten übertragen

transfer-group-source = Den Betrag von diesem Quellkonto abbuchen
transfer-group-target = Den Betrag diesem Zielkonto gutschreiben
transfer-group-description = Beschreibung der Buchung
transfer-group-nomenclature = Angaben zu den Stammdaten
transfer-group-amount = Betrag der zu übertragenden Summe
transfer-field-source = Quellkonto
transfer-field-target = Zielkonto
transfer-field-label = Bezeichnung
transfer-field-reference = Zahlungsreferenz
transfer-field-date = Datum
transfer-field-status = Buchungsstatus
transfer-field-clearing = Abgleichdatum
transfer-field-category = Kategorie
transfer-field-mode = Zahlungsart
transfer-field-assignment = Zuordnung
transfer-field-payee = Zahlungspartner / Händler
transfer-field-project = Projekt
transfer-field-amount = Betrag

# Der einzige Knopf der Fenster, die etwas mitteilen, statt zu fragen.
ui-ok = OK
transfer-help = Wählen Sie die beiden Konten: Ihre Salden werden hier angezeigt.
transfer-title-validate = Überweisung ausführen
# Die drei Salden des gewählten Kontos, damit man sieht, was die Überweisung bedeutet.
transfer-balances = { $account } — Bank: { $bank } · Tatsächlich: { $real } · Endsaldo: { $final }
# Das Fenster, das zusammenfasst, was gerade geschrieben wurde.
transfer-done = Überweisung ausgeführt. { $amount } vom Konto { $source } auf das Konto { $target }, am { $date }.

transfer-refusal-accounts-required = Wählen Sie das Quellkonto und das Zielkonto
transfer-refusal-same-account = Quellkonto und Zielkonto können nicht dasselbe sein: eine Überweisung geht von einem Konto auf ein anderes
transfer-refusal-account-gone = Eines der beiden Konten existiert nicht mehr
transfer-refusal-label-required = Die Bezeichnung ist erforderlich
transfer-refusal-date-required = Das Datum ist erforderlich
transfer-refusal-amount = Der zu überweisende Betrag muss strikt positiv sein

# ---------------------------------------------------------------------------
# Phase 13 — der Import eines Excel-Blatts (F34, F35, Zuordnung).
# ---------------------------------------------------------------------------

window-excel-import-title = Import eines Excel-Blatts [ Schritt 1/3 ]: Festlegung des Erfassungsbereichs
window-excel-fields-title = Import eines Excel-Blatts [ Schritt 2/3 ]: Zuordnung der Felder
window-excel-association-title = Import eines Excel-Blatts: Zuordnung der Daten
window-structured-import-title = Import einer JSON-/XML-Datei [ Schritt 1/3 ]: Lesen der Datei
window-structured-fields-title = Import einer JSON-/XML-Datei [ Schritt 2/3 ]: Zuordnung der Felder
window-structured-association-title = Import einer JSON-/XML-Datei: Zuordnung der Daten

# Die Frage, die beim Öffnen gestellt wird. Eine Excel-Datei wird von Hand
# gebaut: sie enthält, was sie enthält, und ein Teil des Unsinns, den sie
# mitbringt, ist nicht erkennbar. Also bieten wir das Netz an, bevor gesprungen wird.
excel-backup-question = Ein Excel-Blatt wird von Hand gebaut: es kann Datumsangaben enthalten, die gültig und trotzdem falsch sind, Beträge im richtigen Format mit falschem Vorzeichen — und das kann keine Prüfung erkennen. Der Import schreibt diese Zeilen in Ihr Konto. Möchten Sie Ihre Daten sichern, bevor Sie beginnen?
structured-backup-question = Eine JSON- oder XML-Datei stammt aus einem anderen Programm: Datumsangaben und Beträge können anders geschrieben sein, als Sie denken. Der Import schreibt diese Zeilen in Ihr Konto. Möchten Sie Ihre Daten vor dem Start sichern?
structured-group-file = 1 - Die zu importierende JSON- oder XML-Datei auswählen
structured-pick = JSON- oder XML-Datei auswählen
structured-list = Zu importierende Liste:
structured-group-dates = 2 - Festlegen: Wie Ihre Datei Datumsangaben schreibt
structured-date-format = Datumsformat:
structured-group-amounts = 3 - Festlegen: Wie Ihre Datei Beträge schreibt
structured-amount-format = Betragsformat:
structured-group-test = 4 - Testansicht: Die Tabelle, die Ihre Einstellungen ergeben
structured-test = Testen Sie die in den Schritten 2 und 3 festgelegten Einstellungen.
structured-test-note = Hinweis: Jedes Element der Liste wird zu einer Zeile, jedes seiner Felder zu einer Spalte. Vergleichen Sie die Datumsangaben und Beträge unten mit den Beispielen der beiden Menüs.
structured-help = Datei auswählen, Liste wählen, Formate angeben, dann testen: Zu Schritt 2 geht es erst, nachdem Sie die erhaltene Tabelle angesehen haben.
structured-no-file = Wählen Sie zuerst die zu importierende JSON- oder XML-Datei aus.
structured-test-first = Bevor Sie zu Schritt 2 übergehen, starten Sie die Testansicht in Gruppe 4, um die erhaltene Tabelle zu prüfen.
structured-no-list = Diese Datei enthält keine Liste von Elementen zum Importieren.
structured-empty = Die gewählte Liste enthält keine Zeile.
structured-list-entry = { $path } — Elemente: { $count }
structured-tested = Liste gelesen: { $rows } Zeilen, { $columns } Spalten; die Vorschau zeigt { $shown }. Prüfen Sie, ob die Tabelle unten Ihrer Datei entspricht.
structured-skipped = Nicht importiert, da es verschachtelte Listen sind: { $columns }.
structured-unreadable = Die Datei kann nicht gelesen werden: { $detail }
structured-not-json = Diese Datei ist kein lesbares JSON: { $detail }
structured-not-xml = Diese Datei ist kein lesbares XML: { $detail }
structured-not-utf8 = Diese Datei ist nicht in { $detail } geschrieben.
structured-encoding = Die Kodierung „{ $detail }“ wird nicht unterstützt: Nur UTF-8 und ISO-8859-1 werden gelesen.
structured-column-file = Kopfzeile_Datei
structured-column-item = Element
structured-nothing-refused = Alle Elemente Ihrer Datei sind übernommen worden: keine Ablehnung.
structured-links-help = Geben Sie neben jeder Spalte Ihrer Datei an, welche Rubrik von Radinus sie speist. Spalten, die auf [IGNORE] stehen bleiben, werden nicht importiert.
structured-refusal-required = Die Rubriken Datum, Bezeichnung und Betrag müssen zwingend auf Spalten der Datei verweisen
structured-refusal-column-twice = Verschiedene Radinus-Rubriken verweisen auf dieselbe Spalte der Datei: eine Spalte kann nur eine einzige Rubrik speisen
structured-refusal-field-twice = Dieselbe Radinus-Rubrik ist zwei Spalten der Datei zugeordnet: sie kann nur eine haben
structured-column-data = Daten_Datei
structured-association-help = Wählen Sie neben jedem Wert aus Ihrer Datei den Wert von Radinus, unter dem er eingeordnet werden soll. Eine leer gelassene Zeile bleibt ohne Einordnung.
structured-association-none = Kein unbekannter Wert: alles, was Ihre Datei enthält, gibt es bereits in Radinus.
structured-format-iso = { $example } (Jahr-Monat-Tag)
structured-format-iso-time = { $example } (mit Uhrzeit)
structured-format-day-month-slash = { $example } (Tag/Monat/Jahr)
structured-format-month-day-slash = { $example } (Monat/Tag/Jahr)
structured-format-day-month-dot = { $example } (Tag.Monat.Jahr)
structured-format-day-month-dash = { $example } (Tag-Monat-Jahr)
structured-format-year-month-slash = { $example } (Jahr/Monat/Tag)
structured-format-unix-seconds = { $example } (Sekunden seit 1970)
structured-format-unix-millis = { $example } (Millisekunden seit 1970)
structured-format-point = { $example } (Dezimalpunkt)
structured-format-comma = { $example } (Dezimalkomma)
structured-format-dot-thousands = { $example } (Punkt als Tausendertrennzeichen, Dezimalkomma)
structured-format-comma-thousands = { $example } (Komma als Tausendertrennzeichen, Dezimalpunkt)
structured-format-cents = { $example } (in Cent)
structured-format-thousandths = { $example } (in Tausendsteln)

# Microsoft Money import (05/11/2026): names given to imported data.
mny-transfer-to = Überweisung an { $account }
mny-transfer-from = Überweisung von { $account }
mny-payment-mode = Money-Zahlungsart Nr. { $code }
mny-no-label = Money-Buchung

# The Money import wizard (05/11/2026).
menu-file-import-mny = Money-Datei importieren (MNY)
window-mny-import-title-1 = Money-Importassistent: { $account } (Schritt 1/4)
window-mny-import-title-2 = Money-Importassistent: { $account } (Schritt 2/4)
window-mny-import-title-3 = Money-Importassistent: { $account } (Schritt 3/4)
window-mny-import-title-4 = Money-Importassistent: { $account } (Schritt 4/4)
mny-field-file = Money-Datei:
mny-pick = Datei wählen…
mny-field-password = Passwort:
mny-unlock = Öffnen
mny-field-account = Money-Konto:
mny-field-label = Welchen Buchungstext sollen die Buchungen erhalten?
mny-field-cleared = Was wird aus den in Money abgehakten Buchungen?
mny-field-not-cleared = Was wird aus den nicht abgehakten Buchungen?
mny-field-scheduled = Was tun mit den anstehenden geplanten Zahlungen?
mny-recap-title = Was der Import tun wird
mny-close = Assistent schließen
mny-close-question = Assistent schließen? Die gelesene Datei und Ihre Auswahl gehen verloren; es wurde nichts importiert.
mny-help-1 = Wählen Sie die Money-Datei und dann das zu importierende Konto: Die Vorschau zeigt seine Buchungen.
mny-help-2 = Prüfen Sie, wohin Radinus jede Money-Angabe legt, und beantworten Sie die Fragen: Die Vorschau folgt jeder Änderung.
mny-help-3 = Wählen Sie für jeden Money-Wert das Radinus-Element, das ihn aufnimmt, oder lassen Sie „Anlegen“.
mny-help-4 = Prüfen Sie, was der Import tun wird, und speichern Sie dann mit der Diskette.
mny-need-account = Wählen Sie zuerst eine Money-Datei und eines ihrer Konten.
mny-empty-no-file = Es ist keine Money-Datei gewählt.
mny-empty = Dieses Money-Konto hat keine Buchung zum Importieren.
mny-values-empty = Kein Wert zuzuordnen.
mny-column-others = Weitere
mny-column-destination = Radinus-Feld
mny-column-value = Money-Wert
mny-column-uses = Zeilen
mny-column-choice = In Radinus
mny-choice-create = Anlegen
mny-choice-unspecified = Nicht angegeben
mny-source-category = Kategorie
mny-source-sub-category = Unterkategorie
mny-source-payee = Empfänger
mny-source-payment-mode = Zahlungsart
mny-source-classification-1 = Klassifizierung 1
mny-source-classification-2 = Klassifizierung 2
mny-source-reference = Schecknr. / Referenz
mny-source-memo = Notiz
mny-destination-ignore = Nicht importieren
mny-destination-budget-line = Budgetposten
mny-destination-category = Kategorie
mny-destination-payee = Empfänger
mny-destination-payment-mode = Zahlungsart
mny-destination-assignment = Zuordnung
mny-destination-project = Projekt
mny-destination-reference = Zahlungsreferenz
mny-destination-comment = Kommentar
mny-label-payee = Der Empfänger
mny-label-memo = Die Notiz
mny-label-payee-and-memo = Der Empfänger, gefolgt von der Notiz
mny-status-pointed = Abgehakt
mny-status-committed = Gebunden
mny-status-planned = Geplant
mny-scheduled-skip = Nicht importieren
mny-scheduled-planned = Als „Geplant“ importieren
mny-payees-none = Nein, keine Empfänger
mny-payees-frequent = Nur Empfänger, die häufig vorkommen (mindestens 3 Buchungen)
mny-payees-all = Ja, ein Empfänger für jeden
mny-payee-hint = Er dient auch als Buchungstext (siehe unten).
mny-routes-intro = Links steht, was Ihre Money-Datei enthält, mit einem Beispiel. Rechts, wo Radinus es ablegt. Die Auswahl ist bereits für Sie getroffen; ändern Sie sie nur, wenn Sie möchten.
mny-column-money = In Ihrer Money-Datei
mny-column-example = Beispiel aus der Datei
mny-settings-title = Wie die Buchungen importiert werden
mny-sample-value = { $value } ({ $count ->
    [one] { $count } Zeile
   *[other] { $count } Zeilen
})
mny-sample-absent = nicht in dieser Datei
mny-sample-payees = Verschiedene Empfänger: { $count }, davon { $frequent } mindestens { $min }-mal
mny-sample-operations = { $count ->
    [one] { $count } Buchung
   *[other] { $count } Buchungen
}
mny-account-detail = Anfangssaldo: { $opening } — { $count ->
    [one] { $count } Buchung
   *[other] { $count } Buchungen
}
mny-problem-password = Diese Money-Datei ist mit einem Passwort geschützt: Geben Sie es ein und drücken Sie „Öffnen“.
mny-problem-wrong-password = Dieses Passwort öffnet die Money-Datei nicht.
mny-problem-not-money = Diese Datei ist keine Microsoft-Money-Datei.
mny-problem-unreadable = Die Money-Datei lässt sich nicht lesen: { $detail }
mny-refusal-same = „{ $first }“ und „{ $second }“ gehen beide in „{ $destination }“: Ein Radinus-Feld nimmt nur eine Angabe auf.
mny-refusal-not-offered = „{ $source }“ kann nicht in „{ $destination }“ gehen.
mny-refusal-budget-line = Ein Budgetposten braucht eine Kategorie: In Radinus erhält eine Buchung ihren Posten über ihre Kategorie.
mny-note-split = Aufgeteilt ({ $count })
mny-note-transfer = Überweisung
mny-preview-summary = { $count ->
    [one] { $count } Buchung zu importieren
   *[other] { $count } Buchungen zu importieren
}, Summe { $sum }
mny-preview-limited = die Vorschau zeigt die ersten { $shown }
mny-preview-scheduled = { $count ->
    [one] { $count } geplante Zahlung beiseitegelassen
   *[other] { $count } geplante Zahlungen beiseitegelassen
}
mny-recap-operations = { $count ->
    [one] { $count } Buchung wird importiert
   *[other] { $count } Buchungen werden importiert
}, Summe { $sum }{ $splits ->
    [0] {""}
   *[other] , davon { $splits } aufgeteilt
}.
mny-recap-balance = Endsaldo des Kontos: { $before } vorher, { $after } nachher.
mny-recap-created = { $destination }: { $count ->
    [one] { $count } Element wird angelegt
   *[other] { $count } Elemente werden angelegt
}.
mny-recap-overlap = Achtung: Dieses Konto hat bereits { $count ->
    [one] { $count } Buchung
   *[other] { $count } Buchungen
} zwischen dem { $from } und dem { $to }. Doppelte Buchungen sind möglich.
mny-recap-opening = Den Money-Anfangssaldo ({ $amount }) als abgehakten Anfangssaldo des Kontos übernehmen
mny-save = Import speichern
mny-save-question = Diese Buchungen in das Konto importieren? Die Elemente „Anlegen“ werden angelegt.
mny-done = { $count ->
    [one] { $count } Buchung importiert
   *[other] { $count } Buchungen importiert
} in „{ $account }“, Summe { $sum }.
mny-done-created = { $destination }: { $count ->
    [one] { $count } Element angelegt
   *[other] { $count } Elemente angelegt
}.
journal-step-mny-begin = Beginn des Money-Imports
journal-step-mny-create = Anlegen eines Elements
journal-step-mny-end = Ende des Money-Imports
mny-journal-created = { $destination }: { $label }

excel-group-file = 1 - Die zu importierende Excel-Datei bestimmen
excel-pick = Die Excel-Datei bestimmen
excel-sheet = Blatt der Arbeitsmappe:
excel-group-header = 2 - Festlegen: Zellkoordinaten der Kopfzeile der Tabelle, in der die Spaltennamen stehen.
excel-header-row = Nummer der ersten Zeile, in der die Spaltennamen stehen
excel-first-column = Erste Spalte der Kopfzeile ( Spalte ganz links ):
excel-column-count = Anzahl der Spalten der Tabelle
excel-group-rows = 3 - Festlegen: Nummern der ersten und der letzten Zeile der Liste mit den Daten der Tabelle ( unterhalb der Kopfzeile und ohne diese )
excel-first-data-row = Erste Zeile mit Daten
excel-last-data-row = Letzte Zeile mit Daten:
excel-group-shape = 4 - Festlegen: Wie Ihre Datei die Beträge schreibt
excel-shape-single = Eine einzige Spalte mit Beträgen, mit Vorzeichen ( Ausgaben negativ )
excel-shape-debit-credit = Zwei getrennte Spalten: eine Spalte Soll und eine Spalte Haben
excel-shape-note = Im Modus mit zwei Spalten wird das Vorzeichen in der Spalte Soll nicht berücksichtigt: eine Sollbuchung nimmt immer Geld weg, ob dort „-50“ oder „50“ steht.
excel-group-test = 5 - Testansicht: Sehen Sie sich die Erfassung an, wie Ihre Einstellungen sie ergeben
excel-test = Testen Sie die Einstellungen, die Sie in den Schritten 2, 3 und 4 festgelegt haben.
excel-test-note = Hinweis: Die Namen der Kopfzeile und der Inhalt der Tabelle unten müssen denen Ihrer Excel-Tabelle entsprechen. Der Erfassungsbereich darf nicht über den Bereich der Tabelle hinausgehen.

excel-help = Gehen Sie die fünf Gruppen der Reihe nach durch, dann testen Sie: Sie können erst zu Schritt 2 wechseln, wenn Sie gesehen haben, was der Bereich erfasst.
excel-no-file = Bestimmen Sie zuerst die zu importierende Excel-Datei.
excel-not-tested = Ihre Einstellungen haben sich seit der letzten Testansicht geändert: Starten Sie sie vor dem Bestätigen erneut.
excel-test-first = Bevor Sie zu Schritt 2 übergehen, starten Sie die Testansicht in Gruppe 5, um zu prüfen, was Ihre Angaben erfassen.
excel-tested = Erfasster Bereich: { $rows } Zeilen, { $columns } Spalten. Prüfen Sie, ob die Tabelle unten Ihrem Blatt ähnelt.
excel-empty-capture = Der Bereich, den Sie angegeben haben, erfasst keine einzige Zeile: prüfen Sie die Zeilen- und Spaltennummern.
excel-title-next = Zum nächsten Schritt wechseln
excel-into-account = Import in das Konto { $account }.

excel-tab-links = Verknüpfungen zwischen Feldern
excel-tab-settings = Importeinstellungen
excel-column-excel = Kopfzeile_Excel
excel-column-radinus = Rubrik_Radinus
excel-links-help = Geben Sie neben jeder Spalte Ihres Blatts an, welche Rubrik von Radinus sie speist. Spalten, die auf [IGNORE] stehen bleiben, werden nicht importiert.
excel-group-category = Kategorien ohne Entsprechung
excel-group-payment-mode = Zahlungsart ohne Entsprechung
excel-group-assignment = Zuordnung ohne Entsprechung
excel-policy-create = { $kind ->
    [payment-mode] Nicht vorhandene Zahlungsarten automatisch anlegen
    [assignment] Nicht vorhandene Zuordnungen automatisch anlegen
   *[category] Nicht vorhandene Kategorien automatisch anlegen
}
excel-policy-ask = { $kind ->
    [payment-mode] Für jede nicht vorhandene Zahlungsart fragen, wohin die Daten übertragen werden
    [assignment] Für jede nicht vorhandene Zuordnung fragen, wohin die Daten übertragen werden
   *[category] Für jede nicht vorhandene Kategorie fragen, wohin die Daten übertragen werden
}
excel-policy-blank = { $kind ->
    [payment-mode] Die Zahlungsart leer lassen
    [assignment] Die Zuordnung leer lassen
   *[category] Die Kategorie leer lassen
}
excel-policy-default = { $kind ->
    [payment-mode] Nicht vorhandene Zahlungsarten in eine Standard-Zahlungsart übertragen
    [assignment] Nicht vorhandene Zuordnungen in eine Standard-Zuordnung übertragen
   *[category] Nicht vorhandene Kategorien in eine Standard-Kategorie übertragen
}
excel-define-destination = Ziel festlegen
excel-not-linked = { $kind ->
    [payment-mode] Keine Spalte speist die Zahlungsart: diese Einstellung gilt nicht.
    [assignment] Keine Spalte speist die Zuordnung: diese Einstellung gilt nicht.
   *[category] Keine Spalte speist die Kategorie: diese Einstellung gilt nicht.
}
excel-fields-help = Stellen Sie die Entsprechungen ein, dann die drei Regeln, bevor Sie den Import starten.
excel-title-import = Import starten

excel-refusal-required = Die Rubriken Datum, Bezeichnung und Betrag müssen zwingend auf Excel-Spalten verweisen
excel-refusal-column-twice = Verschiedene Radinus-Rubriken verweisen auf dieselbe Excel-Spalte: eine Spalte kann nur eine einzige Rubrik speisen
excel-refusal-field-twice = Dieselbe Radinus-Rubrik ist zwei Excel-Spalten zugeordnet: sie kann nur eine haben
excel-refusal-ask-unset = { $kind ->
    [payment-mode] Sie haben gewählt, bei unbekannten Zahlungsarten zu fragen, wohin sie übertragen werden: drücken Sie „Ziel festlegen“, bevor Sie den Import starten.
    [assignment] Sie haben gewählt, bei unbekannten Zuordnungen zu fragen, wohin sie übertragen werden: drücken Sie „Ziel festlegen“, bevor Sie den Import starten.
   *[category] Sie haben gewählt, bei unbekannten Kategorien zu fragen, wohin sie übertragen werden: drücken Sie „Ziel festlegen“, bevor Sie den Import starten.
}

excel-column-data = Daten_Excel
excel-column-destination = { $kind ->
    [payment-mode] Zahlungsart_Radinus
    [assignment] Zuordnung_Radinus
   *[category] Kategorie_Radinus
}
excel-association-help = Wählen Sie neben jedem Wert aus Ihrem Blatt den Wert von Radinus, unter dem er eingeordnet werden soll. Eine leer gelassene Zeile bleibt ohne Einordnung.
excel-association-none = Kein unbekannter Wert: alles, was Ihr Blatt enthält, gibt es bereits in Radinus.

excel-imported = Import abgeschlossen: { $count } Buchungen geschrieben, { $refused } Zeilen abgelehnt, { $created } Stammdatenwerte angelegt.
excel-report-title = Bericht über den Import
excel-column-row = Excel-Zeile
excel-column-content = Inhalt
excel-column-reason = Grund der Ablehnung
excel-nothing-refused = Alle Zeilen Ihres Blatts sind übernommen worden: keine Ablehnung.

excel-refused-date = Datum fehlt oder ist unlesbar
excel-refused-amount = Betrag fehlt oder ist unlesbar
excel-refused-amount-both = Ein Betrag in der Spalte Soll und ein weiterer in der Spalte Haben: die Wahl ist unmöglich
excel-refused-amount-missing = Weder Soll noch Haben in dieser Zeile

# ---------------------------------------------------------------------------
# Phase 16 — die wiederkehrenden Buchungen (F15, F38, F16).
# ---------------------------------------------------------------------------

window-recurring-list-title = Liste der wiederkehrenden Buchungen
window-recurring-form-title = Karte zur Definition der Regel für die Erzeugung wiederkehrender Buchungen
window-recurring-calendar-title = Kalendervorschlag für die Buchungen, die in Ihre Bankkonten eingefügt werden sollen

recurring-column-label = BEZEICHNUNG
recurring-none = Keine wiederkehrende Regel gespeichert.
recurring-help = Wählen Sie eine Regel, dann den Kalender, um die Fälligkeiten zu sehen, die sie vorschlägt.
recurring-title-calendar = Kalender der Fälligkeiten vorschlagen
recurring-deleted = { $count ->
    [0] Keine Regel gelöscht.
    [one] Eine Regel gelöscht. Ihre Buchungen bleiben im Konto.
   *[other] { $count } Regeln gelöscht. Ihre Buchungen bleiben in den Konten.
}
recurring-gone = Diese Regel existiert nicht mehr.
recurring-delete-question = Die ausgewählten Regeln löschen? Die Buchungen, die sie bereits eingefügt haben, bleiben in Ihren Konten.

recurring-group-identity = Kennung und betroffenes Bankkonto
recurring-group-nomenclature = Stammdaten
recurring-group-amount = Festlegung des Betrags der Buchung
recurring-group-period = Festlegung des Intervalls
recurring-group-ending = Bedingungen für das Ende des Intervalls
recurring-group-produced = Informationen zu bereits eingefügten Buchungen ( nur zur Ansicht )

recurring-field-id = Kennung der Buchung
recurring-field-account = Zielkonto
recurring-field-label = Bezeichnung
recurring-field-category = Kategorie
recurring-field-mode = Zahlungsart
recurring-field-assignment = Zuordnung
recurring-field-payee = Zahlungspartner / Händler
recurring-field-project = Projekt
recurring-field-direction = Art der Buchung
recurring-field-amount = Betrag
recurring-field-next = Datum der nächsten Buchung
recurring-field-every = Dann alle
recurring-field-end-date = Enddatum
recurring-field-repeat = Anzahl Wiederholungen
recurring-field-guid = GUID der Buchung
recurring-field-produced-count = Anzahl eingefügter Buchungen
recurring-field-produced-last = Datum der letzten eingefügten Buchung
recurring-field-produced-total = Summe der erzeugten Beträge

recurring-unit-day = Tag
recurring-unit-week = Woche
recurring-unit-month = Monat
recurring-unit-quarter = Quartal
recurring-unit-year = Jahr
recurring-ending-no-limit = Ohne Begrenzung
recurring-ending-until-date = Mit Enddatum
recurring-ending-repeat-count = Anzahl Wiederholungen

recurring-title-erase = Die von dieser Regel bereits eingefügten Buchungen löschen
recurring-erase-question = { $count ->
    [one] Diese Regel hat eine Buchung in Ihre Konten eingefügt. Möchten Sie sie löschen? Die Salden werden neu berechnet, und die Regel geht nicht zurück.
   *[other] Diese Regel hat { $count } Buchungen in Ihre Konten eingefügt. Möchten Sie alle löschen? Die Salden werden neu berechnet, und die Regel geht nicht zurück.
}
recurring-erase-none = Diese Regel hat noch keine Buchung eingefügt.
recurring-erased = { $count ->
    [0] Keine Buchung gelöscht.
    [one] Eine Buchung gelöscht, Salden neu berechnet.
   *[other] { $count } Buchungen gelöscht, Salden neu berechnet.
}

recurring-calendar-help = Entfernen Sie mit dem Papierkorb die Fälligkeiten, die Sie nicht wollen, und bestätigen Sie dann, um sie einzufügen.
recurring-calendar-none = Keine Fälligkeit vorzuschlagen: prüfen Sie das Datum der nächsten Buchung und das Konto Ihrer Regeln.
recurring-calendar-column-account = Konto
recurring-calendar-column-date = Datum
recurring-calendar-column-label = Beschreibung
recurring-calendar-column-amount = Betrag
recurring-calendar-column-category = Kategorie
recurring-calendar-column-assignment = Zuordnung
recurring-calendar-column-mode = Zahlungsart
recurring-calendar-column-payee = Zahlungspartner
recurring-calendar-column-project = Projekte
recurring-calendar-removed = { $count ->
    [one] Eine Fälligkeit aus dem Vorschlag entfernt.
   *[other] { $count } Fälligkeiten aus dem Vorschlag entfernt.
}
recurring-title-insert = Die behaltenen Fälligkeiten in die Konten einfügen
recurring-nothing = Es bleibt keine Fälligkeit mehr zum Einfügen.
# Die Frage, die vor dem Schreiben gestellt wird: einen Kalender einzufügen legt
# echte Buchungen in echten Konten an, und das geschieht nicht auf einen zerstreuten Klick.
recurring-insert-question = { $count ->
    [one] Diese Fälligkeit in Ihr Konto einfügen? Eine Buchung wird angelegt und die Salden werden neu berechnet.
   *[other] Diese { $count } Fälligkeiten in Ihre Konten einfügen? Ebenso viele Buchungen werden angelegt und die Salden werden neu berechnet.
}
recurring-inserted = { $count ->
    [one] Eine Buchung eingefügt. Die Regel läuft nach der letzten eingefügten Fälligkeit weiter.
   *[other] { $count } Buchungen eingefügt. Die Regeln laufen nach ihrer letzten eingefügten Fälligkeit weiter.
}

recurring-refusal-label-required = Die Eingabe einer Bezeichnung ist obligatorisch
recurring-refusal-date-required = Die Eingabe des Datums der nächsten Buchung ist obligatorisch
recurring-refusal-date-too-old = Das Datum der nächsten Buchung muss im Jahr 2000 oder später liegen
recurring-refusal-account-gone = Das angegebene Bankkonto ist nicht auffindbar, bitte wählen Sie ein neues aus, damit die Regel anwendbar wird
recurring-refusal-end-required = Bei einem Enddatum muss das Datum eingegeben werden
recurring-refusal-end-before-start = Das Enddatum kann nicht vor dem Datum der nächsten Buchung liegen
recurring-refusal-end-too-far = Der Abstand zwischen dem Datum der nächsten Buchung und dem Enddatum darf 10 000 Tage nicht überschreiten

# --- Phase 15 — die Ausdrucke und Berichte ------------------------------
# Der große Titel des Bandes, wortwörtlich aus dem ursprünglichen WinDev-Bericht übernommen.
print-operations-title = Liste der Banktransaktionen und Teilbuchungen
print-menu-operations-pdf = Druck in PDF-Datei
print-recap-title = Übersicht nach Kategorie
print-recap-count = Zeilen
print-row-count = Anzahl Zeilen:
print-total-debit = Summe Soll:
print-total-credit = Summe Haben:
print-final-balance = Endsaldo:
print-licence = Radinus ist freie Software unter der GNU GPL v3 oder einer späteren Version
print-nothing = Es gibt nichts zu drucken.
print-done = Bericht gedruckt und geöffnet: „{ $file }“.
print-failed = Drucken nicht möglich: { $reason }
# Das PDF ist ordentlich geschrieben, aber das System konnte es nicht öffnen: wir
# sagen es, ohne einen Fehlschlag vorzutäuschen, denn die Datei ist da.
print-not-opened = Bericht in „{ $file }“ gedruckt, aber Ihr System konnte die Datei nicht von selbst öffnen.

# --- Der RIB-Bericht (F32) ---------------------------------------------
# Die Beschriftungen der Bankverbindung, aus dem Originaldokument übernommen.
rib-title = BANKVERBINDUNG
rib-bank = Bank:
rib-national = RIB - Nationale Kontokennung
rib-establishment = INSTITUT
rib-branch = FILIALE
rib-number = KONTONUMMER
rib-key = RIB-PRÜFZIFFER
rib-domiciliation = KONTOFÜHRENDE STELLE
rib-iban = IBAN - Internationale Kontokennung
rib-bic = BIC - Internationale Institutskennung
rib-holder = Kontoinhaber

# --- Das Fenster F32 ---------------------------------------------------
window-rib-title = Druck der Bankverbindung ( Relevé d'Identité Bancaire )
rib-group-bank = Bank
rib-group-holder = Kontoinhaber
rib-group-details = Bankverbindung
rib-field-bank = Name der Bank
rib-field-domiciliation = Kontoführende Stelle
rib-field-holder = Name des Inhabers
rib-field-address = Anschrift
rib-field-establishment = Institut
rib-field-branch = Filiale
rib-field-number = Kontonummer
rib-field-key = RIB-Prüfziffer
rib-field-bic = BIC (Bank Identifier Code)
rib-field-iban = IBAN (International Bank Account Number )
rib-conditions = Wichtige Nutzungsbedingungen, die im Fall eines Ausdrucks zwingend einzuhalten sind
rib-declaration = Ich, der unterzeichnende Benutzer der Software, erkläre an Eides statt:
rib-declaration-first = - Ich bestätige, bei meiner Bank überprüft zu haben, dass die in diesem Fenster enthaltenen Bankdaten korrekt sind und meinem Willen entsprechen . Ebenso bestätige ich, dass ich mich verpflichte zu prüfen, dass die im Ausdruck der Bankverbindung enthaltenen Angaben korrekt sind und meinem Willen entsprechen. Dieser Ausdruck und die Verwendung der Bankverbindung erfolgen unter meiner alleinigen Verantwortung
rib-declaration-second = - Der Inhaber des Kontos zu sein, dessen Bankverbindung gedruckt wird, und die Funktionen dieser Software nicht zu einem gesetzeswidrigen Zweck zu nutzen.
rib-title-print = Druck auf Drucker
rib-title-pdf = Druck in PDF-Datei
# Das Kästchen ist keine schmückende Warnung: Solange es nicht angehakt ist,
# sind die beiden Schaltflächen ausgeschaltet (Entscheidung von Fabrice, 01/08/2026).
rib-declaration-required = Haken Sie die Erklärung an Eides statt an, um drucken zu können.
rib-help = Prüfen Sie Ihre Bankdaten, haken Sie die Erklärung an und drucken Sie dann.
rib-account-gone = Dieses Bankkonto ist nicht auffindbar.
rib-fields-read-only = Diese Bankdaten stammen aus dem Kontoblatt: Korrigieren Sie sie dort, um sie hier zu ändern.
rib-printed = Bankverbindung an Ihren Standarddrucker gesendet.
rib-print-failed = Drucken nicht möglich: { $reason }
rib-pdf-done = Bankverbindung gedruckt und geöffnet: „{ $file }“.
rib-pdf-not-opened = Bankverbindung in „{ $file }“ gedruckt, aber Ihr System konnte die Datei nicht von selbst öffnen.
menu-accounts-bank-details = Eine Bankverbindung ausgeben

# Die Wahl des Druckers. Radinus stellt die Frage selbst: keines der drei
# Webviews öffnet den Druckdialog des Systems.
print-choose-printer = Auf welchem Drucker möchten Sie drucken?
print-do-print = Drucken
rib-printed-on = Bankverbindung an den Drucker „{ $printer }“ gesendet.
ui-cancel = Abbrechen

# Das System konnte keinen Drucker benennen: Wir drucken trotzdem auf dem
# Standarddrucker, statt den Benutzer zu blockieren.
print-printers-unknown = Ihr System konnte keinen Drucker benennen: Das Dokument ist an den Standarddrucker gegangen.

print-menu-operations-printer = Druck auf Drucker
print-sent-on = Bericht an den Drucker „{ $printer }“ gesendet.
print-sent-default = Bericht an Ihren Standarddrucker gesendet.

# --- Phase 17 — die Vorgänge an der Datenbank ---------------------------
backup-archive = Radinus-Archiv
backup-no-database = Es ist keine Datenbank geöffnet.
backup-done = Die Datenbank „{ $base }“ wurde in „{ $file }“ gesichert. Die anderen Datenbanken sind nicht betroffen.
backup-failed = Datensicherung nicht möglich: { $reason }
backup-not-started = Die Datensicherung konnte nicht gestartet werden:
restore-unreadable = Diese Datei ist kein lesbares Radinus-Archiv: { $reason }
# Die Frage sagt, was verloren geht, bevor es verloren geht. Das Archiv ist zu
# diesem Zeitpunkt bereits gelesen worden: Was sie ankündigt, ist sicher.
restore-question = „{ $file }“ in die Datenbank „{ $base }“ wiederherstellen? Der gesamte aktuelle Inhalt dieser Datenbank wird gelöscht und ersetzt, und was sich darin befindet, geht verloren. Die anderen Datenbanken bleiben unberührt.
restore-done = Die Datenbank „{ $base }“ wurde wiederhergestellt: { $accounts } Konten und { $operations } Buchungen. Die anderen Datenbanken bleiben unberührt.
restore-failed = Wiederherstellung nicht möglich: { $reason }
restore-empty-fields = Leere Felder als Nullwert gelesen: { $count }.


# --- Das Protokoll der technischen Vorgänge (Phase 17) ------------------
# Die drei Status seines Ajoute_Log, in Großbuchstaben wie bei ihm.
journal-status-success = ERFOLG
journal-status-failure = FEHLGESCHLAGEN
journal-status-repaired = REPARIERT
journal-step-reindex = Reparatur der Datenbanktabelle
journal-step-refill = Systemstammdaten leer: Standardwerte wiederhergestellt
journal-step-table-created = Tabelle in der Datenbank nicht vorhanden: leer neu erstellt
journal-step-column-added = Spalte in der Tabelle nicht vorhanden: mit ihrem Standardwert hinzugefügt

# --- Protection par mot de passe (05/08/2026) ---
password-protect = Kennwortschutz
window-password-form-title = Kennwortschutz
password-ask = Diese Datenbank ist geschützt. Geben Sie ihr Kennwort ein.
password-group-database = Betroffene Datenbank
password-group-password = Kennwort
password-group-warning = Vor dem Bestätigen
password-field-old = Altes Kennwort
password-field-new = Neues Kennwort
password-field-repeat = Neues Kennwort wiederholen
password-hint = Lassen Sie das alte leer, wenn die Datenbank noch nicht geschützt ist. Lassen Sie beide neuen leer, um den Schutz aufzuheben.
password-lost-warning = Ein verlorenes Kennwort ist eine verlorene Datenbank: nichts kann sie wiederherstellen. Die Datensicherungen bleiben dagegen unverschlüsselt.
password-show = Kennwort anzeigen
password-remove-question = Schutz dieser Datenbank aufheben?
password-mismatch = Die beiden Eingaben des neuen Kennworts sind verschieden
password-wrong = Das Kennwort passt nicht
database-too-recent = Diese Datenbank wurde mit einer neueren Version von Radinus gespeichert (Datenbankversion { $found }; diese Version liest bis Version { $supported }). Aktualisieren Sie Radinus, um sie zu öffnen.
database-not-radinus = Diese Datei ist keine Radinus-Datenbank.
database-unreadable = Die Datenbank konnte nicht gelesen werden: { $reason }
password-close-first = Schließen Sie diese Datenbank, bevor Sie ihr Kennwort ändern
password-now-protected = Die Datenbank ist durch ein Kennwort geschützt
password-now-clear = Die Datenbank ist nicht mehr geschützt
journal-step-date-fixed = Korrektur einer Buchung ohne Datum
journal-step-circular = Löschung einer widersprüchlichen Buchung: Zirkelbezug
journal-step-flag-parent-true = Falsches Kennzeichen EstParent=Falsch bei einer Hauptbuchung
journal-step-flag-parent-false = Falsches Kennzeichen EstParent=Wahr bei einer Hauptbuchung
journal-step-flag-child = Falsches Kennzeichen EstParent=Wahr bei einer Teilbuchung
journal-step-orphan = Löschung einer verwaisten Teilbuchung
journal-step-third-level = Löschung einer Teilbuchung, die an eine andere Teilbuchung gehängt war
journal-step-coherence = Allgemeine Neuberechnung der Stimmigkeit zwischen Teilbuchungen und Hauptbuchungen
journal-step-balances = Neuberechnung aller Salden aller Konten
journal-step-vacuum = Optimierung der Datenbankdatei
journal-step-analyze = Aktualisierung der Suchstatistiken
journal-step-backup-begin = Beginn der Datensicherung der Datenbank
journal-step-backup-end = Ende der Datensicherung der Datenbank
journal-step-restore-begin = Beginn der Wiederherstellung der Datenbank aus dem Archiv
journal-step-restore-end = Ende der Wiederherstellung der Datenbank aus dem Archiv
journal-step-restore-read = Lesen des Archivs

# --- Das Fenster des Protokolls (⌘H) ------------------------------------
window-journal-title = Protokoll des letzten technischen Vorgangs
journal-column-step = Schritt
journal-column-file = Datei
journal-column-table = Tabelle
journal-column-status = Status
journal-column-error = Fehler
journal-column-comments = Kommentare
journal-empty = Seit dem Start der Software wurde noch kein technischer Vorgang durchgeführt.
journal-help = Das Protokoll bewahrt nur den letzten technischen Vorgang: Datensicherung, Wiederherstellung, Reparatur, Löschung oder Öffnen einer Datenbank.

# --- Die Reparatur ------------------------------------------------------
menu-file-repair-running = Reparatur und Optimierung laufen…
repair-done = { $anomalies ->
    [0] Reparatur der Datenbank „{ $base }“ abgeschlossen: keine Anomalie gefunden. { $lines } Schritte protokolliert. Die anderen Datenbanken sind nicht betroffen.
    [one] Reparatur der Datenbank „{ $base }“ abgeschlossen: eine Anomalie repariert. { $lines } Schritte protokolliert. Die anderen Datenbanken sind nicht betroffen.
   *[other] Reparatur der Datenbank „{ $base }“ abgeschlossen: { $anomalies } Anomalien repariert. { $lines } Schritte protokolliert. Die anderen Datenbanken sind nicht betroffen.
}
repair-failed = Reparatur nicht möglich: { $reason }

journal-status-started = LÄUFT
journal-status-finished = BEENDET
journal-step-backup-table = Schreiben der Tabelle in das Archiv
journal-step-backup-write = Schreiben des Archivs
journal-step-backup-verified = Prüfung des geschriebenen Archivs: Dateien erneut gelesen / erwartet, Datensätze erneut gelesen / geschrieben
journal-step-backup-total = Gesichert insgesamt: Datensätze, Daten, Dateigröße
journal-step-restore-table = Lesen der Tabelle im Archiv
journal-step-restore-missing = Datei fehlt im Archiv: Diese Tabelle wird nicht wiederhergestellt
journal-step-restore-wipe = Vollständige Löschung des Datenbankinhalts vor der Wiederherstellung
journal-step-restore-write = Schreiben in die Datenbank
journal-step-restore-total = Wiederhergestellt insgesamt: Konten, Buchungen
journal-step-restore-empty-fields = Beim Lesen ergänzte leere Felder
backup-verify-mismatch = Das geschriebene Archiv liest sich nicht so zurück, wie es geschrieben wurde: Verlassen Sie sich nicht darauf, machen Sie die Datensicherung erneut.

# --- Die Anhänge einer Buchung (F28, Phase 17) --------------------------
window-attachments-title = Anhänge der Buchung
attachment-filter = Zugelassene Dokumente
attachment-none = Diese Buchung trägt keinen Anhang.
attachment-title-add = Ein Dokument an diese Buchung anhängen
attachment-title-open = Den Anhang öffnen
attachment-title-remove = Den Anhang entfernen und seine Datei in den Papierkorb verschieben
# Der Zustand der Datei auf der Festplatte. „Nicht prüfbar“ ist kein grundloses Eingeständnis
# von Unwissen: Die aus Radinus 1.9.3 stammenden Prüfsummen sind durch das Sicherungsformat
# verstümmelt, und eine Datei danach zu beurteilen hieße, aufs Geratewohl anzuklagen.
attachment-state-ok = Unversehrt
attachment-state-changed = Geändert
attachment-state-missing = Datei fehlt
attachment-state-unknown = Nicht prüfbar
attachment-added = „{ $name }“ wurde der Buchung beigefügt.
attachment-removed = Anhang entfernt, seine Datei liegt im Papierkorb.
attachment-removed-kept = Anhang entfernt, aber seine Datei konnte nicht in den Papierkorb verschoben werden.
attachment-remove-question = „{ $name }“ aus dieser Buchung entfernen? Die Datei wird in den Papierkorb verschoben.
attachment-opened = „{ $name }“ wurde geöffnet.
attachment-opened-changed = „{ $name }“ wurde geöffnet, aber der Inhalt hat sich geändert, seit die Datei angehängt wurde.
attachment-gone = Dieser Anhang existiert nicht mehr.
attachment-file-missing = Die Datei von „{ $name }“ ist auf der Festplatte nicht auffindbar.
attachment-failed = Vorgang nicht möglich: { $reason }
attachment-save-first = Speichern Sie zuerst die Buchung: Ein Anhang hängt an einer Buchung, die es gibt.
attachment-refusal-missing = Diese Datei existiert nicht.
attachment-refusal-extension = Dieser Dateityp wird nicht akzeptiert. Akzeptiert werden: pdf, jpeg, jpg, png, bmp, tiff, gif, webp, xls, xlsx, doc, docx, odt, rtf, txt, json, xml.
attachment-refusal-operation = Die Buchung, an die dieses Dokument angehängt werden soll, existiert nicht.
journal-step-backup-attachments = Anhänge dem Archiv hinzugefügt
journal-step-backup-attachment-missing = Anhang auf der Festplatte nicht auffindbar: Er wird im Archiv fehlen
journal-step-restore-attachments = Anhänge aus dem Archiv entnommen
attachment-title-replace = Das Dokument dieses Anhangs ersetzen
attachment-replaced = Das Dokument wurde durch „{ $name }“ ersetzt.

# ---------------------------------------------------------------------
# F08 — das Menü „Extras“ des Kontoblatts.
#
# Seine drei Einträge sind Portierungen aus Fabrices WLangage (Ordner
# „Information import export base piece jointe“): die Berechnung des
# abgeglichenen Anfangssaldos, die Statistiken des Kontos und die Löschung
# aller seiner Transaktionen. Das Menü wirkt nur im Bearbeitungsmodus
# (Entscheidung vom 02/08/2026): Beim Anlegen gibt es nichts zu zählen, in
# der Ansicht zeigt das Blatt nur.
# ---------------------------------------------------------------------

account-tools = Extras
account-tools-initial-balance = Abgeglichenen Anfangssaldo festlegen
account-tools-statistics = Statistiken Bankkonto
account-tools-delete-operations = Alle Transaktionen des Kontos löschen

# Die Frage der Berechnung, wortwörtlich die des Originals. { $total } ist die
# Summe der abgeglichenen Buchungen, bereits im Währungsformat geschrieben.
account-initial-balance-question =
    Um den abgeglichenen Anfangssaldo im Hinblick auf die auf diesem Konto vorhandenen Buchungen zu berechnen, geben Sie bitte den aktuellen Saldo Ihrer Bank an
    Der abgeglichene Anfangssaldo wird berechnet als:
    { "[" }Aktueller Banksaldo] - [Summe der abgeglichenen Buchungen ({ $total }) ].
    { "" }
    Um diesen Wert nicht erneut eingeben zu müssen, müssen Sie bei der Liste der Bankbuchungen dieses Kontos vollständig auf dem neuesten Stand sein.

account-statistics-none = Keine Transaktion

# Die vierzehn Zeilen seines Info(). Der Tippfehler „pengagés“ des Originals
# ist korrigiert, nach Entscheidung von Fabrice vom 02/08/2026 — wie „Bank
# Identifier Code“ auf ebendiesem Blatt.
account-statistics =
    Gesamtzahl der Transaktionen in diesem Konto: { $count }
    { "" }
    Anzahl der abgeglichenen Transaktionen in diesem Konto: { $pointed }
    Betrag der abgeglichenen Sollbuchungen: { $pointedDebits }
    Betrag der abgeglichenen Habenbuchungen: { $pointedCredits }
    Differenz zwischen abgeglichenen Haben- und Sollbuchungen: { $pointedDifference }
    { "" }
    Anzahl der vorgemerkten Transaktionen in diesem Konto: { $committed }
    Betrag der vorgemerkten Sollbuchungen: { $committedDebits }
    Betrag der vorgemerkten Habenbuchungen: { $committedCredits }
    Differenz zwischen vorgemerkten Haben- und Sollbuchungen: { $committedDifference }
    { "" }
    Anzahl der geplanten Transaktionen in diesem Konto: { $planned }
    Betrag der geplanten Sollbuchungen: { $plannedDebits }
    Betrag der geplanten Habenbuchungen: { $plannedCredits }
    Differenz zwischen geplanten Haben- und Sollbuchungen: { $plannedDifference }
    { "" }
    Älteste Transaktion: { $first }
    Neueste Transaktion: { $last }

# Die doppelte Schranke vor dem Löschen. { $word } ist das „Ja“ der aktuellen
# Sprache — ein Spanischsprachiger, den man OUI schreiben ließe, verstünde
# nicht (Entscheidung von Fabrice, 02/08/2026).
account-delete-operations-question =
    Möchten Sie wirklich alle Buchungen dieses Bankkontos löschen?
    Schreiben Sie zur Bestätigung { $word } in das Feld unten und bestätigen Sie

account-delete-operations-done =
    { $count ->
        [0] Keine Transaktion gelöscht.
        [one] 1 Transaktion gelöscht.
       *[other] { $count } Transaktionen gelöscht.
    }

# ---------------------------------------------------------------------
# Die Datenbankauswahl und die Wahl der Sprache (02/08/2026)
#
# In der Besprechung mit Fabrice entschieden: Radinus legt keine Datenbank
# mehr ohne Erlaubnis an; steht keine Sprache in der Konfiguration, fragt
# es vor allem anderen nach der Sprache; eine Datenbank ist jeder Ordner
# in databases/, der eine radinus.sqlite enthält, wie er auch heiße.
#
# Das Fenster der Sprachwahl hat hier keinen einzigen Schlüssel: es
# verwendet keinen einzigen Satz, und gerade das erlaubt ihm, verstanden
# zu werden, bevor man weiß, welche Sprache der Benutzer spricht.
# ---------------------------------------------------------------------

window-database-selector-title = Datenbanken
window-database-form-title = Neue Datenbank
database-group-identity = Identifikation der Datenbank
database-group-restore = Datenbank mit den Daten einer Sicherung initialisieren
database-choose-backup = Sicherungsdatei auswählen
database-no-backup = Keine Sicherung gewählt: die Datenbank entsteht leer.

databases-column-label = Datenbank
databases-column-comment = Kommentar
databases-column-folder = Ordner
databases-column-created = Angelegt am

databases-none = Noch keine Datenbank: Legen Sie eine an.
databases-help = Wählen Sie die Datenbank, die Sie öffnen wollen, oder legen Sie eine neue an.
databases-select = Wählen Sie zuerst eine Datenbank in der Liste.
databases-tools = Extras
databases-title-open = Diese Datenbank öffnen

database-created = Die Datenbank „{ $label }“ ist angelegt.
database-field-label = Name der Datenbank
database-field-comment = Kommentar
database-label-required = Geben Sie dieser Datenbank einen Namen: Er unterscheidet sie von den anderen.
database-gone = Diese Datenbank ist nicht mehr da: Sie wurde seit dem Öffnen dieses Fensters verschoben oder gelöscht.

# Das Löschen einer Datenbank (02/08/2026). Der Ordner wandert in den
# Papierkorb des Systems, wie die Anhänge: eine versehentlich gelöschte
# Datenbank holt ein Rechtsklick zurück. Die geöffnete Datenbank wird
# abgelehnt — Radinus hält ihre Datei.
databases-title-delete = Diese Datenbank löschen
database-delete-question =
    Möchten Sie die Datenbank „{ $label }“ wirklich löschen?
    { "" }
    Ihr ganzer Ordner wandert in den Papierkorb: die Buchungen, die Konten und die Anhänge.
    Schreiben Sie zur Bestätigung { $word } in das Feld unten und bestätigen Sie.
database-in-use = Diese Datenbank ist geöffnet: Radinus kann sie nicht löschen. Öffnen Sie zuerst eine andere.
database-deleted = Die Datenbank „{ $label }“ ist im Papierkorb.

# **Only in the snap** (29/12/2026, P-95): a database is erased for good there,
# and the question says so.
database-delete-question-forever =
    Möchten Sie die Datenbank „{ $label }“ wirklich löschen?
    { "" }
    Ihr ganzer Ordner wird endgültig gelöscht, ohne Umweg über den Papierkorb: die Buchungen, die Konten und die Anhänge. Nichts davon lässt sich wiederherstellen.
    Schreiben Sie zur Bestätigung { $word } in das Feld unten und bestätigen Sie.
database-deleted-forever = Die Datenbank „{ $label }“ wurde endgültig gelöscht.

# Die Auswahl hat zwei Modi (Fabrice, 02/08/2026). Während der Arbeit
# geöffnet, kann sie nicht mehr öffnen: ein Fenster von Radinus wird einmal
# gebaut und nie zerstört, und nichts könnte es die Datenbank vergessen
# lassen, die es zeigt. Man sieht nach, legt an, löscht — und um die Datenbank
# zu wechseln, beendet man das Programm.
database-quit-first = Um diese Datenbank zu öffnen, beenden Sie Radinus und starten Sie es neu: die Auswahl bietet sie Ihnen beim Start an.


# --- F01 — das Startfenster (Phase 17 bis, 03/08/2026) --------------------
#
# Erste Ergänzung der 2.0.0 gegenüber der 1.9.3: das Startfenster trägt nicht
# mehr nur das Banner. Die Regel, die es bestimmt, steht im Dokument 04 F01:
# es ist die Ansicht OHNE EINEN KLICK, und nichts, was eine Einstellung
# verlangt, kommt hinein.
#
# Die beiden Ringtitel tragen den ganzen Monat, statt vom Fenster Stück an
# Stück gesetzt zu werden: „Ausgaben ... — August 2026“ hat in den drei
# Sprachen nicht dieselbe Wortstellung, und nur Fluent weiß, wo das Loch ist.

window-main-title = Radinus
welcome-month = { $month } { $year }
welcome-accounts-count = { $count ->
    [0] Kein Konto offen
    [one] 1 Konto offen
   *[other] { $count } Konten offen
}
welcome-total-bank = Banksaldo
welcome-total-real = Tatsächlicher Saldo
welcome-total-final = Endsaldo
welcome-total-real-detail = abgeglichen + vorgemerkt
welcome-total-final-detail = abgeglichen + vorgemerkt + geplant
welcome-accounts = Ihre Konten
# The tick box of an account on the home window (Fabrice, 07/10/2026), and the
# line that says so when not every account is counted. No plural on purpose:
# « counted: 3 of 5 » reads the same whatever the numbers.
welcome-accounts-counted = In den Summen berücksichtigte Konten: { $count } von { $total }
welcome-tile-counted = Dieses Konto in den Summen berücksichtigen
welcome-tile-bank = In der Bank
welcome-tile-real = Tatsächlich
welcome-tile-final = Endgültig
welcome-spending = Ausgaben — { $month }
welcome-earning = Einnahmen — { $month }
ui-legend-budget-lines = Budgetposten
ui-legend-categories = Kategorien
welcome-nothing = Keine Buchung in diesem Monat.
welcome-open-account = Info: Klicken Sie auf ein Konto, um seine Buchungen zu öffnen.
welcome-no-account = Noch kein Bankkonto vorhanden.
welcome-no-account-create = Hier klicken, um ein Bankkonto anzulegen
welcome-previous-month = Voriger Monat
welcome-next-month = Nächster Monat
welcome-refresh = Alles neu einlesen


# --- F39 — die Voreinstellungen (Phase 17 ter, 03/08/2026) ----------------
#
# Die Stellung des Währungszeichens wohnt hier, neben den beiden Trennzeichen:
# sie folgt der Sprache und nicht der Währung. „before“ setzt das Zeichen vor
# die Zahl, jeder andere Wert setzt es dahinter. KEIN Währungszeichen steht in
# dieser Datei: „deutsch“ heißt nicht „Euro“.

ui-money-sign-position = after
window-preferences-title = Voreinstellungen
menu-settings-preferences = Voreinstellungen…
menu-settings-show-main = Hauptfenster anzeigen
menu-settings-folders = Radinus-Ordner
preferences-branch-display = Anzeige
preferences-leaf-language = Sprache
preferences-leaf-currency = Währung
preferences-field-language = Sprache der Software:
preferences-field-currency = Angezeigte Währung:
preferences-field-custom = Währungszeichen:
preferences-currency-system = Systemwährung
preferences-currency-euro = Euro
preferences-currency-dollar = Dollar
preferences-currency-canadian = Kanadische Dollar
preferences-currency-cfa = CFA-Franc
preferences-currency-cfp = CFP-Franc
preferences-currency-swiss = Schweizer Franken
preferences-currency-none = Keine
preferences-currency-custom = Benutzerdefiniert
preferences-currency-system-is = Ihr System meldet:
preferences-currency-system-silent = Ihr System meldet keine Währung: die Beträge werden in Euro angezeigt.
preferences-custom-required = Tippen Sie Ihr Währungszeichen ein, bevor Sie speichern.
preferences-saved = Voreinstellungen gespeichert.
preferences-help = Wählen Sie eine Option im Baum, dann speichern Sie.
preferences-sign-too-long = Ein Währungszeichen umfasst höchstens 8 Zeichen.
preferences-sign-not-a-number = Ein Währungszeichen darf weder Ziffer noch Rechenzeichen noch Komma enthalten: Radinus entfernt sie, wenn es einen Betrag liest, und aus „120“ würde „12“.
preferences-leaf-zoom = Größe der Anzeige
preferences-field-zoom = Vergrößerung:
preferences-zoom-reset = Standardwert
preferences-zoom-hint = Alles wird zusammen größer: der Text, die Symbole, die Spalten. Unter 100 % passt mehr auf den Bildschirm. Die Menüleiste des Systems und seine Dialogfenster dagegen folgen den Einstellungen Ihres Rechners und nicht diesen hier.

# The appearance sheet (Fabrice, 30/10/2026): light is the default.
preferences-leaf-appearance = Erscheinungsbild
preferences-field-appearance = Design:
preferences-appearance-system = Dem System folgen
preferences-appearance-light = Hell
preferences-appearance-sepia = Sepia
preferences-appearance-dark = Dunkel
preferences-appearance-hint = Gilt für alle Fenster, sobald es gespeichert ist. „Dem System folgen“ übernimmt den hellen oder dunklen Modus Ihres Rechners und wechselt mit ihm. Ausdrucke und PDFs bleiben hell.
preferences-branch-import = Import
preferences-leaf-verification = Prüfung
preferences-field-verification = Importierte Buchungen:
preferences-verification-hint = „Geprüft“: Sie vertrauen Ihrer Bank, eine importierte Buchung gilt als in Ordnung. „Zu prüfen“: Jede importierte Buchung wartet auf Ihre Kontrolle; danach setzen Sie sie in der Buchungsliste selbst auf „Geprüft“. Diese Einstellung gilt nur für künftige Importe.
preferences-leaf-ofx = OFX-Kontoauszüge
preferences-field-ofx-label = Bezeichnung der Buchung:
preferences-field-ofx-reference = Zahlungsreferenz:
preferences-ofx-choice-name = Der Name der Buchung
preferences-ofx-choice-memo = Das Memo der Bank
preferences-ofx-choice-name-and-memo = Der Name, gefolgt vom Memo
preferences-ofx-choice-empty = Nichts (leer lassen)
preferences-ofx-label-help = Was in die Bezeichnung einer importierten Buchung übernommen wird. Der Name ist der, den die Bank anzeigt, zum Beispiel „PRLV SEPA“; manche Banken fügen ein ausführliches Memo hinzu: den Gläubiger einer Lastschrift, den Empfänger und den Verwendungszweck einer Überweisung. Hat eine Buchung kein Memo, behält ihre Bezeichnung den Namen.
preferences-ofx-reference-help = Was in die Zahlungsreferenz einer importierten Buchung übernommen wird; dort können Sie sie sehen und danach filtern. Hat eine Buchung kein Memo, lässt „Das Memo der Bank“ die Referenz leer. Wiederholt das Memo bereits den Namen, wird es nicht zweimal geschrieben.
preferences-ofx-hint = Diese Einstellungen gelten für alle OFX-Kontoauszüge, unabhängig von der geöffneten Datenbank. Sie werden ab dem nächsten geöffneten Kontoauszug angewendet.
preferences-leaf-qif = QIF-Kontoauszüge
preferences-field-qif-order = Reihenfolge von Tag und Monat:
preferences-qif-order-ask = Mich jedes Mal fragen
preferences-qif-order-day-month = Immer Tag/Monat (05/03 = 5. März)
preferences-qif-order-month-day = Immer Monat/Tag (05/03 = 3. Mai)
preferences-qif-order-help = Wird nur verwendet, wenn kein Datum in der Datei die Frage entscheidet. Sobald ein Datum wie 24/11 die Reihenfolge beweist, entscheidet die Datei, unabhängig von dieser Einstellung.
preferences-field-qif-label = Bezeichnung der Buchung:
preferences-qif-label-both = Zahlungspartner + Memo
preferences-qif-label-payee = Nur Zahlungspartner
preferences-qif-label-memo = Nur Memo
preferences-qif-label-help = Wenn eine Buchung sowohl einen Zahlungspartner als auch ein Memo enthält. Enthält sie nur eines von beiden, wird dieses verwendet, unabhängig von dieser Einstellung.
preferences-qif-hint = Diese Einstellungen gelten für alle QIF-Kontoauszüge, unabhängig von der geöffneten Datenbank. „Mich jedes Mal fragen“ ist am sichersten: Eine Datei mit mehrdeutigen Datumsangaben wird nie aufs Geratewohl gelesen.
preferences-leaf-duplicates = Dublettenerkennung
preferences-field-duplicates-days = Größter Datumsabstand (in Tagen):
preferences-duplicates-days-help = Zwei Buchungen mit gleichem Betrag werden nur verglichen, wenn ihre Daten nahe genug beieinanderliegen. Eine Kartenzahlung erreicht die Bank oft zwei oder drei Tage nach dem Kauf; 0 vergleicht nur Buchungen desselben Tages.
preferences-field-duplicates-likeness = Ähnlichkeit der Texte:
preferences-duplicates-likeness-strict = Streng
preferences-duplicates-likeness-normal = Normal
preferences-duplicates-likeness-large = Großzügig
preferences-duplicates-likeness-help = Wie sehr sich zwei Texte ähneln müssen, um als gleich zu gelten. „Streng“ findet weniger und irrt sich selten; „Großzügig“ findet mehr, das genauer anzusehen ist. Im Text geschriebene Daten und Uhrzeiten, Groß- und Kleinschreibung, Akzente und Satzzeichen zählen nicht.
preferences-field-duplicates-texts = Verglichene Texte:
preferences-duplicates-text-label = Die Bezeichnung
preferences-duplicates-text-reference = Die Zahlungsreferenz
preferences-duplicates-texts-help = Sind beide angekreuzt, wird die Bezeichnung der einen auch mit der Referenz der anderen verglichen: Je nach Einstellung der OFX-Kontoauszüge landet derselbe Banktext im einen oder im anderen Feld. Eine gleiche Referenz hebt die Stufe an; zwei verschiedene Referenzen setzen sie auf „Zu prüfen“.
preferences-field-duplicates-levels = Beim Öffnen gezeigte Stufen:
duplicates-level-identical = Identisch
duplicates-level-probable = Wahrscheinlich
duplicates-level-possible = Möglich
duplicates-level-to-verify = Zu prüfen
preferences-duplicates-levels-help = „Identisch“: gleicher Betrag, gleiches Datum und gleicher Text, oder dieselbe Kennung der Bank. „Zu prüfen“: gleicher Betrag im Abstand weniger Tage, ohne weiteren Anhaltspunkt, oder mit einer Referenz oder einem im Text geschriebenen Datum, das dagegen spricht.
preferences-field-duplicates-ventilation = Aufteilung einer gelöschten Buchung:
preferences-duplicates-ventilation-take = Auf die behaltene Buchung übertragen
preferences-duplicates-ventilation-warn = Nur warnen
preferences-duplicates-ventilation-help = Wenn die gelöschte Buchung Teilbuchungen hat und die behaltene keine. Beide haben denselben Betrag: Die Aufteilung geht genau auf. Sind beide aufgeteilt, wird nichts übernommen.
preferences-duplicates-defaults = Standardwerte wiederherstellen
preferences-duplicates-hint = Diese Einstellungen gelten für das Fenster „Assistent zur Dublettensuche“ im Menü Konten, unabhängig von der geöffneten Datenbank. Eine Dublette hat immer denselben Betrag, auf den Cent genau.
preferences-duplicates-no-level = Kreuzen Sie mindestens eine anzuzeigende Stufe an.
duplicates-levels = Stufen:
duplicates-nature-double = Dublette
duplicates-nature-triple = Dreifach
duplicates-nature-more = X{ $count }
duplicates-group-title = { $level } — { $nature }
duplicates-empty = Keine vermutete Dublette.
duplicates-none = Keine vermutete Dublette in diesem Zeitraum, mit den Einstellungen der Präferenzen.
duplicates-found = Vermutete Gruppen: { $groups } — Buchungen: { $operations }.
duplicates-hidden = Durch abgewählte Stufen ausgeblendete Gruppen: { $count }.
duplicates-column-keep = Diese behalten
duplicates-state-kept = Behalten
duplicates-state-doomed = Zu löschen
duplicates-total = Summe:
duplicates-after = Nach der Bereinigung:
duplicates-foot-groups = Bearbeitete Gruppen:
duplicates-foot-doomed = Zu löschende Buchungen:
duplicates-foot-amount = Zu löschender Betrag:
duplicates-foot-before = Vor der Bereinigung
duplicates-foot-after = Nach der Bereinigung
duplicates-foot-gap = Differenz
duplicates-next = Nächster Schritt
duplicates-previous = Vorheriger Schritt
duplicates-save = Speichern
duplicates-close = Assistent schließen
duplicates-close-question = Assistent schließen? Die Markierung geht verloren; nichts wird gelöscht.
duplicates-column-state = Zustand
duplicates-column-takes = Übernimmt
duplicates-recap-title = Übersicht vor dem Löschen
duplicates-recap-help = Prüfen Sie, was gelöscht und was behalten wird. Die Diskette speichert diese Auswahl; der Pfeil „Vorheriger Schritt“ führt ohne Änderung zur Dublettentabelle zurück.
duplicates-confirm-takes = übernimmt: { $what }
duplicates-confirm-warnings = Achtung:
duplicates-warning-several = „{ $label }“: mehrere Zeilen behalten, nichts wird übernommen.
duplicates-warning-both-ventilated = „{ $label }“: beide Zeilen sind aufgeteilt, die Aufteilung der gelöschten Zeile geht mit ihr.
duplicates-warning-ventilation-lost = „{ $label }“: ihre Aufteilung geht mit ihr.
duplicates-confirm-question = Dies kann nicht rückgängig gemacht werden. Bestätigen Sie das Löschen?
duplicates-nothing = Keine Zeile ist zu löschen: Kreuzen Sie „Diese behalten“ bei den zu behaltenden Zeilen an.
duplicates-stale = Die Buchungen haben sich seit der Suche geändert: Starten Sie sie vor dem Bestätigen neu.
duplicates-done = Gelöschte Buchungen: { $count }. Die Einzelheiten stehen im Journal.
duplicates-journal-total = Gelöschte Buchungen: { $count } — Betrag: { $amount }
duplicates-journal-kept = behalten: { $operation }
journal-step-duplicates-begin = Beginn des Löschens der Dubletten
journal-step-duplicates-delete = Löschen einer Dublette
journal-step-duplicates-end = Ende des Löschens der Dubletten
duplicates-field-category = Kategorie
duplicates-field-assignment = Zuordnung
duplicates-field-payment-mode = Zahlungsart
duplicates-field-payee = Empfänger
duplicates-field-project = Projekt
duplicates-field-cheque = Scheck
duplicates-field-reference = Zahlungsreferenz
duplicates-field-fitid = FitID
duplicates-field-statement = Auszugsnummer
duplicates-field-comment = Kommentar
duplicates-field-attachments = Anhänge
duplicates-field-ventilation = Aufteilung

# The columns of a table (Fabrice, 04/10/2026): each user has his own. The
# first is the last entry of the right-click menu on a table's header; the
# others are the « Table columns » leaf of the preferences, one line per
# table whose columns can be arranged, a « Reset » button facing it.
columns-reset = Standardspalten wiederherstellen
# The header menu's two sub-menus (Fabrice, 05/10/2026). « columns-colour » is
# followed by the column's own title, hence its colon. Then the nine tints a
# column can take, and the entry that takes it off.
columns-show-hide = Ein-/Ausblenden
columns-colour = Spalte einfärben:
columns-colour-none = Keine Farbe
columns-colour-red = Rot
columns-colour-orange = Orange
columns-colour-pink = Rosa
columns-colour-pastel-green = Pastellgrün
columns-colour-green = Grün
columns-colour-pastel-blue = Pastellblau
columns-colour-blue = Blau
columns-colour-pastel-yellow = Pastellgelb
columns-colour-yellow = Gelb
preferences-leaf-columns = Tabellenspalten
preferences-table-operations-list = Buchungsliste
preferences-columns-reset = Zurücksetzen
preferences-columns-reset-all = Alle zurücksetzen
preferences-columns-done = Die Spalten haben wieder ihre ursprüngliche Anordnung.
preferences-columns-hint = Jede Tabelle merkt sich die Reihenfolge ihrer Spalten, die von Ihnen ausgeblendeten Spalten und deren Breite. „Zurücksetzen“ stellt sofort die ursprüngliche Anordnung wieder her.

# The reset of the comfort settings (Fabrice, 07/10/2026): columns, home
# window, display size — and nothing else.
preferences-branch-reset = Zurücksetzen
preferences-leaf-comfort = Komforteinstellungen
preferences-comfort-reset = Komforteinstellungen zurücksetzen
preferences-comfort-hint = Stellt die Spalten aller Tabellen, die Reihenfolge und die Kontrollkästchen der Konten im Startfenster, die Größe der Anzeige sowie das Design wieder her. Sprache, Währung und die Prüfung importierter Buchungen bleiben unverändert.
preferences-comfort-question = Komforteinstellungen zurücksetzen? Die Tabellenspalten, das Startfenster, die Größe der Anzeige und das Design kehren in ihren ursprünglichen Zustand zurück.
preferences-comfort-done = Die Komforteinstellungen wurden zurückgesetzt.

# --- Das Banner des Startfensters ----------------------------------------
#
# Diese Sätze standen seit Phase 0 fest in `index.html` und wurden daher nicht
# übersetzt (von Fabrice am 03/08/2026 bemerkt). Der Wahlspruch ist seine
# Stimme: die englische und die spanische Fassung sind Vorschläge, von ihm zu
# berichtigen — ein Slogan wird nicht Wort für Wort übersetzt.
ui-language-tag = de
welcome-banner-title = Radinus
welcome-mascot-alt = Radinus — das Eichhörnchen als Maskottchen, im Anzug, umgeben von einem Euro, einem Taschenrechner und Diagrammen
welcome-slogan-one = Eine Software zur Verwaltung persönlicher Finanzen, die Ihnen hilft, weniger auszugeben, um mehr zu gewinnen
welcome-slogan-two = Mit Radinus verstehen Sie, warum kleine Bäche große Flüsse machen.

# --- „Über den Autor“ ----------------------------------------------------
#
# Der Name und die Anschrift stehen in den drei Dateien gleichlautend: sie
# werden nicht übersetzt. Sie stehen trotzdem hier und nicht in der Seite,
# damit die Ansicht keinen einzigen Satz trägt — und damit sie an einer
# einzigen Stelle zu berichtigen sind, wenn der Autor eines Tages umzieht.
about-author-name = Auteur : Fabrice Garcia
about-author-place = 20290 Borgo, Corsica, France
window-about-author-title = Über den Autor
about-author-flag-alt = Flagge Korsikas — der Maurenkopf

# --- „Über Radinus“ ------------------------------------------------------
#
# `about-radinus-version` trägt ein Loch: die Nummer kommt aus der laufenden
# Binärdatei, nie aus einer abgeschriebenen Zeichenkette. Sie steht daher
# nicht im Wörterbuch der Fenster — der Befehl `app_version` füllt sie.
window-about-radinus-title = Über Radinus
about-radinus-name = Radinus
about-radinus-version = Version { $version }
about-radinus-rust-alt = Das Logo der Sprache Rust
about-radinus-tauri-alt = Das Logo von Tauri
about-radinus-built = Radinus ist in Rust geschrieben und mit Tauri gebaut. Das erste berechnet Ihre Konten, das zweite macht daraus eine Desktop-Anwendung.
about-radinus-licence = Freie Software, unter der GNU GPL v3.

# --- « Licence d'utilisation » (08/08/2026) -------------------------------
#
# The window names the licence and says, in four lines, what it gives the
# person using Radinus. The legal text itself is not translated here: the
# button opens the official page, published and maintained by the Free
# Software Foundation, which knows its own wording better than we do.
window-licence-title = Lizenz
licence-heading = NUTZUNGSLIZENZ DER SOFTWARE RADINUS
licence-logo-alt = Das Logo der GNU General Public License Version 3
licence-name = GNU GPL v3 oder später
licence-intro = Radinus ist freie Software.
licence-freedoms-title = Ihre Lizenz gibt Ihnen vier Freiheiten:
licence-freedom-use = Es zu verwenden, wie und wofür Sie wollen.
licence-freedom-study = Seinen Quellcode zu studieren, der allen offensteht.
licence-freedom-share = Es zu kopieren und weiterzugeben.
licence-freedom-improve = Es zu ändern und Ihre Änderungen weiterzugeben.
licence-read = Den vollständigen Lizenztext lesen

# The two notices the GPL asks an interactive interface to display, next
# to the right to redistribute and the way to read the licence, which the
# window already carried (LICENSE, definition of « Appropriate Legal
# Notices »). The copyright is a name and a year: identical everywhere,
# here all the same so that the view holds no sentence of its own.
licence-copyright = Copyright © 2026 Fabrice Garcia
licence-no-warranty = Dieses Programm wird ohne jede Gewährleistung bereitgestellt, soweit gesetzlich zulässig.
licence-info = Der offizielle Text öffnet sich in Ihrem Browser, auf gnu.org.

# --- F41 — Simulation de crédit (Fabrice, 08/10/2026) ------------------------
# Le calcul d'un prêt à taux fixe, et ce que l'historique de la base dit de la
# capacité à le rembourser. Les phrases sont écrites par le noyau ; la fenêtre
# n'en compose aucune.
menu-tools-loan-simulation = Kreditsimulation
window-loan-title = Kreditsimulation
loan-tab-credit = Der Kredit
loan-tab-afford = Kann ich ihn zurückzahlen?
loan-field-kind = Kreditart
loan-kind-consumer = Verbraucherkredit
loan-kind-mortgage = Immobilienkredit
loan-field-amount = Kreditbetrag
loan-field-payment = Monatsrate
loan-field-months = Laufzeit
loan-field-rate = Fester Sollzins
loan-field-fees = Bearbeitungsgebühr
loan-field-insurance = Versicherung pro Monat
loan-unit-months = Monate
loan-unit-percent = %
loan-invalid-field = Dieser Wert ist keine Zahl: Korrigieren Sie ihn, um die Berechnung neu zu starten.
loan-report-button = PDF-Bericht
loan-monthly-table = Tabelle Monat für Monat
loan-months-count = { $count ->
        [one] { $count } Monat
       *[other] { $count } Monate
    }
loan-percent = { $value } %
loan-notice-payment-too-low = Diese Monatsrate deckt die Zinsen nicht: Der Kredit würde nie zurückgezahlt. Die Laufzeit bleibt bei 600 Monaten.
loan-notice-too-long = Diese Monatsrate würde mehr als 600 Monate erfordern: Die Laufzeit bleibt bei 600 Monaten.
loan-figure-payment = Monatsrate
loan-figure-payment-insured = Monatsrate inkl. Versicherung
loan-figure-taeg = Effektiver Jahreszins
loan-figure-interest = Zinskosten
loan-figure-insurance = Versicherungskosten
loan-figure-cost = Gesamtkosten des Kredits
loan-figure-total-due = Zu zahlender Gesamtbetrag
loan-figure-all-in = Insgesamt zurückgezahlt, inkl. Versicherung
loan-part-capital = Kreditbetrag
loan-part-interest = Zinsen
loan-part-fees = Bearbeitungsgebühr
loan-part-insurance = Versicherung
loan-donut-cost-caption = insgesamt
loan-chart-cost = Was dieser Kredit kostet
loan-chart-capital = Restschuld
loan-schedule-title = Tilgungsplan
loan-schedule-yearly = Tilgungsplan, Jahr für Jahr
loan-column-number = Nr.
loan-column-year = Jahr
loan-column-date = Fälligkeit
loan-column-payment = Rate
loan-column-payments = Raten
loan-column-interest = Zinsen
loan-column-capital = Tilgung
loan-column-insurance = Versicherung
loan-column-remaining = Restschuld
loan-history-label = Untersuchter Zeitraum
loan-period-last-12 = Letzte 12 Monate
loan-accounts-title = Untersuchte Konten
loan-period-title = Zeitraum
loan-column-account = Konto
loan-column-bank = Bank
loan-column-balance = Realer Saldo
loan-unavailable-no-account = Markieren Sie mindestens ein Konto, um Ihren Verlauf zu untersuchen.
loan-unavailable-no-month = Dieser Zeitraum hat noch keinen vollständigen Monat: Wählen Sie einen anderen.
loan-verdict-title = Kurz gesagt
loan-verdict-green = Machbar
loan-verdict-orange = Knapp
loan-verdict-red = Riskant
loan-verdict-no-income = Keine Einnahmen in diesem Zeitraum: Die Verschuldungsquote lässt sich nicht berechnen.
loan-check-debt-green = Verschuldungsquote { $ratio }: unter der Schwelle von { $green } dieser Methode.
loan-check-debt-orange = Verschuldungsquote { $ratio }: zwischen { $green } und { $red }, an der Grenze.
loan-check-debt-red = Verschuldungsquote { $ratio }: über { $red }.
loan-check-effort = Die Rate von { $payment } beansprucht { $share } dessen, was Sie { $kind ->
        [good] in einem guten Monat
        [hard] in einem schwierigen Monat
       *[usual] in einem gewöhnlichen Monat
    } zurücklegen ({ $margin }).
loan-check-effort-none = { $kind ->
        [good] Ein guter Monat
        [hard] Ein schwieriger Monat
       *[usual] Ein gewöhnlicher Monat
    } lässt Ihnen nichts übrig: Die Rate von { $payment } ginge von Ihrer Reserve ab.
loan-check-reserve-green = Ihr Saldo bleibt bis zum Ende des Kredits positiv.
loan-check-reserve-red = Ihr Saldo fiele im { $month } unter null, wegen dieses Kredits.
loan-check-reserve-sooner = Ihr Saldo fiele im { $month } unter null, { $count ->
        [one] einen Monat
       *[other] { $count } Monate
    } früher als ohne diesen Kredit.
loan-check-reserve-anyway = Ihr Saldo fiele um { $month } auch ohne diesen Kredit unter null; der Kredit ändert daran kaum etwas.
loan-check-reserve-floor-green = Ihr Saldo bleibt bis zum Ende des Kredits über Ihrer Sicherheitsreserve ({ $floor }).
loan-check-reserve-floor-red = Ihr Saldo fiele im { $month } unter Ihre Sicherheitsreserve ({ $floor }), wegen dieses Kredits.
loan-check-reserve-floor-sooner = Ihr Saldo fiele im { $month } unter Ihre Sicherheitsreserve ({ $floor }), { $count ->
        [one] einen Monat
       *[other] { $count } Monate
    } früher als ohne diesen Kredit.
loan-check-reserve-floor-anyway = Ihr Saldo fiele um { $month } auch ohne diesen Kredit unter Ihre Sicherheitsreserve ({ $floor }); der Kredit ändert daran kaum etwas.
loan-warning-deficit = Achtung: In diesem Zeitraum übersteigen Ihre Ausgaben Ihre Einnahmen bereits um durchschnittlich { $amount } pro Monat, vor jedem Kredit.
loan-figure-reference = Ersparnis { $kind ->
        [good] in einem guten Monat
        [hard] in einem schwierigen Monat
       *[usual] in einem gewöhnlichen Monat
    }
loan-figure-tipped = Monate, die der Kredit ins Minus brächte
loan-gauge-caption = Verschuldung
loan-figure-income = Durchschnittliche Einnahmen pro Monat
loan-figure-spending = Durchschnittliche Ausgaben pro Monat
loan-figure-saving = Durchschnittliche Ersparnis pro Monat
loan-figure-running = Laufende Kredite pro Monat
loan-figure-new = Neue Rate, inkl. Versicherung
loan-figure-rest = Zum Leben pro Monat
loan-figure-debt = Verschuldungsquote
loan-red-months-value = { $count } von { $total }
loan-figure-balance-now = Realer Saldo heute
loan-figure-balance-end = Voraussichtlicher Saldo am Kreditende
loan-chart-income = Wohin Ihr Durchschnittseinkommen geht
loan-donut-income-caption = Durchschnittseinkommen
loan-part-spending = Laufende Ausgaben
loan-part-running = Laufende Kredite
loan-part-new = Neuer Kredit
loan-part-rest = Rest
loan-part-missing = Fehlbetrag
loan-chart-history = Ihr Verlauf mit diesem Kredit
loan-chart-history-hint = Was jeden Monat übrig geblieben wäre, nach Zahlung der Rate. Leuchtend rot die Monate, die der Kredit ins Minus brächte; blassrot die Monate, die es schon ohne ihn waren.
loan-chart-projection = Ihr voraussichtlicher Saldo
loan-mark-loan-end = Ende: { $label }
loan-mark-negative = Im Minus
loan-mark-floor = Unter der Reserve
loan-mark-floor-line = Sicherheitsreserve
loan-running-title = Berücksichtigte laufende Kredite
loan-running-column-label = Wiederkehrender Vorgang
loan-running-column-monthly = Pro Monat
loan-running-column-end = Letzte Rate
loan-no-running = Unter Ihren wiederkehrenden Vorgängen wurde kein laufender Kredit erkannt.
loan-period-caption = von { $from } bis { $to } ({ $count ->
        [one] { $count } Monat
       *[other] { $count } Monate
    })
loan-transfers = { $count ->
        [0] Keine Überweisung zwischen Ihren markierten Konten wurde erkannt.
        [one] Eine Überweisung zwischen Ihren markierten Konten wurde erkannt und herausgerechnet.
       *[other] { $count } Überweisungen zwischen Ihren markierten Konten wurden erkannt und herausgerechnet.
    }
loan-method = Durchschnitte über die vollständigen Monate des Zeitraums, abgeglichene und gebuchte Vorgänge, ohne Überweisungen zwischen Ihren markierten Konten.
loan-report-title = Kreditsimulation
loan-report-made-on = Simulation vom { $date }
loan-disclaimer = Unverbindliche Simulation ohne Vertragswert. Maßgeblich ist allein das Angebot der Bank.
loan-tab-rules = Einstellungen der Bewertung
loan-method-optimistic = Optimistisch
loan-method-neutral = Neutral
loan-method-severe = Streng
loan-method-line = Bewertungsmethode: { $method }
loan-method-verdict = { $method }: { $verdict }
loan-rules-intro = Das Urteil beantwortet drei Fragen, und jede Methode stellt eigene Anforderungen. Wählen Sie die, die zu Ihnen passt: Das Urteil im Reiter „Kann ich ihn zurückzahlen?“ folgt ihr. Die letzte Zeile nimmt an, dass Ihre Ausgaben jedes Jahr um den angegebenen Prozentsatz steigen; die Rate bleibt gleich.
loan-rule-row-debt = Akzeptierte Verschuldung
loan-rule-row-reference = Referenz-Ersparnis
loan-rule-row-share = Anteil dieser Ersparnis, den die Rate beanspruchen darf
loan-rule-row-floor = Schwelle, die der Saldo nicht unterschreiten darf
loan-rule-row-sooner = Wenn der Saldo sie auch ohne den Kredit unterschreitet
loan-rule-row-growth = Anstieg Ihrer Ausgaben pro Jahr
loan-rule-limits = grün bis { $green }, orange bis { $red }
loan-rule-reference = { $kind ->
        [good] ein guter Monat
        [hard] ein schwieriger Monat
       *[usual] ein gewöhnlicher Monat
    }: { $amount }
loan-rule-floor-zero = null
loan-rule-floor-cushion = ein Monat Ausgaben: { $amount }
loan-rule-sooner = orange, wenn er es um { $orange } vorzieht, rot ab { $red }
loan-unit-percent-year = % pro Jahr
loan-method-optimistic-explain = Die optimistische Methode nimmt einen guten Monat an, akzeptiert eine Verschuldung bis 40 % und hält keine Reserve: Sie zeigt, was möglich ist, wenn alles gut geht.
loan-method-neutral-explain = Die neutrale Methode nimmt einen gewöhnlichen Monat an und folgt der Regel der Banken, 33 bis 35 % Verschuldung: Sie ist das Referenzurteil.
loan-method-severe-explain = Die strenge Methode nimmt einen schwierigen Monat an und hält einen Monat Ausgaben als Reserve für Unvorhergesehenes: Sie zeigt, was auch dann hält, wenn es schlecht läuft.

# --- F42 — Consommation d'un appareil électrique (Fabrice, 09/10/2026) -------
# Ce que coûte un appareil, allumé et en veille, en heures pleines et en
# heures creuses. Le tarif est une préférence de la base (« tarif.electricite »).
menu-tools-appliance-cost = Stromverbrauch eines Elektrogeräts
window-appliance-title = Stromverbrauch eines Elektrogeräts
appliance-device-title = Das Gerät
appliance-on-title = Eingeschaltet
appliance-standby-title = Im Standby
appliance-field-on-watts = Leistung im Betrieb
appliance-field-on-hours = Betriebsdauer pro Tag
appliance-field-days = Nutzungstage pro Woche
appliance-field-share = Anteil der Betriebszeit im Niedertarif
appliance-field-standby-watts = Standby-Leistung
appliance-field-standby-hours = Standby-Dauer pro Nutzungstag
appliance-unit-watts = W
appliance-unit-hours = h
appliance-unit-days = von 7
appliance-unit-percent = %
appliance-unit-price = { $sign }/kWh
appliance-standby-hint = Bleibt das Feld leer, dauert der Standby den Rest des Tages. An Tagen ohne Nutzung bleibt das Gerät eingesteckt: Diese ganze Zeit zählt als Standby. Ist der Stecker gezogen, beträgt die Standby-Leistung 0 W.
appliance-contract-title = Ihr Vertrag
appliance-field-option = Tarifoption
appliance-option-base = Eintarif (ein einziger Preis)
appliance-option-off-peak = Hochtarif / Niedertarif
appliance-field-base = Preis pro kWh
appliance-field-peak = Preis pro kWh im Hochtarif
appliance-field-off-peak = Preis pro kWh im Niedertarif
appliance-field-off-peak-hours = Niedertarifstunden pro Tag
appliance-contract-hint = Diese Preise gelten nur für diese Berechnung. Den gespeicherten Tarif legen Sie unter Einstellungen › Voreinstellungen › Werkzeuge fest.
appliance-contract-reset = Gespeicherten Tarif wieder verwenden
appliance-period-day = Pro Tag
appliance-period-month = Pro Monat
appliance-period-year = Pro Jahr
appliance-energy = { $value } kWh
appliance-less-than = weniger als { $amount }
appliance-detail-title = Aufschlüsselung für ein Jahr
appliance-column-part = Posten
appliance-column-energy = Energie
appliance-column-cost = Kosten
appliance-column-share = Anteil
appliance-line-on = Eingeschaltet
appliance-line-standby = Im Standby
appliance-line-on-peak = Eingeschaltet, Hochtarif
appliance-line-on-off-peak = Eingeschaltet, Niedertarif
appliance-line-standby-peak = Im Standby, Hochtarif
appliance-line-standby-off-peak = Im Standby, Niedertarif
appliance-line-total = Gesamt
appliance-chart-title = Wohin das Geld geht
appliance-chart-caption = pro Jahr
appliance-standby-sentence = Allein der Standby kostet { $amount } pro Jahr: { $share } der Kosten des Geräts.
appliance-note-plate = Die auf dem Gerät oder in der Anleitung angegebene Leistung ist ein Höchstwert: Im Betrieb verbrauchen die meisten Geräte weniger. Für einen echten Wert messen Sie mit einem Steckdosen-Strommessgerät und tragen Sie den angezeigten Wert ein.
appliance-note-subscription = Der Grundpreis wird nicht berücksichtigt: Sie zahlen ihn, ob das Gerät eingesteckt ist oder nicht.
appliance-invalid-watts = Bitte geben Sie eine Leistung von 0 bis 100.000 W ein.
appliance-invalid-hours = Bitte geben Sie eine Dauer von 0 bis 24 Stunden pro Tag ein.
appliance-invalid-days = Bitte geben Sie eine ganze Zahl von Tagen zwischen 0 und 7 ein.
appliance-invalid-share = Bitte geben Sie einen Anteil von 0 bis 100 % ein.
appliance-invalid-day-overflow = Betrieb und Standby ergeben zusammen mehr als 24 Stunden pro Tag.
appliance-invalid-price = Bitte geben Sie einen kWh-Preis von 0 bis 100 ein.
appliance-invalid-off-peak-hours = Bitte geben Sie eine ganze Zahl von Niedertarifstunden zwischen 0 und 24 ein.
preferences-branch-tools = Werkzeuge
preferences-leaf-electricity = Stromtarif
preferences-electricity-blue = Zurück zum EDF-Tarif Bleu
preferences-electricity-hint = Der Tarif Ihres Vertrags, den das Werkzeug „Stromverbrauch eines Elektrogeräts“ übernimmt. Standard: der Tarif Bleu von EDF (Frankreich) zum 1. August 2026, Preise inkl. Steuern, Zähler mit 3 bis 6 kVA. Diese Preise ändern sich oft im Februar und im August: Übernehmen Sie die Preise von Ihrer Rechnung.

# --- F43 — Mon matelas de sécurité (Fabrice, 09/10/2026) -------------------------
# Combien de mois l'épargne tiendrait si les revenus s'arrêtaient. Les
# phrases sont écrites par le noyau ; la fenêtre n'en compose aucune.
menu-tools-safety-cushion = Mein Notgroschen
window-cushion-title = Mein Notgroschen
cushion-question = Wenn Ihr Einkommen morgen wegfiele, wie viele Monate kämen Sie mit Ihren Ersparnissen aus?
cushion-accounts-title = Ihre Konten
cushion-column-account = Konto
cushion-column-balance = Realer Saldo
cushion-column-savings = Ersparnisse
cushion-column-spending = Ausgaben
cushion-accounts-hint = „Ersparnisse“: das Geld, auf das Sie im Notfall zählen. „Ausgaben“: die Konten, von denen Ihre täglichen Ausgaben abgehen.
cushion-history-label = Betrachteter Zeitraum
cushion-backup-label = Ersatzeinkommen pro Monat
cushion-backup-hint = Was weiterhin eingehen würde: Arbeitslosengeld, Gehalt des Partners… Leer: kein Einkommen.
cushion-categories-title = Berücksichtigte Ausgaben
cushion-categories-hint = Entfernen Sie das Häkchen bei allem, was Sie im Notfall streichen würden.
cushion-categories-empty = Keine Ausgaben in diesem Zeitraum.
cushion-verdict-title = Ihr Notgroschen
cushion-targets-title = Die Vorsichtsschwellen
cushion-projection-title = Ihre Ersparnisse im Notfall
cushion-projection-hint = Was jeden Monat übrig bliebe, wenn Ihr Einkommen heute wegfiele.
cushion-note = Eine Schätzung auf Grundlage Ihres Verlaufs: Die Ausgaben in einem schwierigen Monat können vom Durchschnitt abweichen.
cushion-invalid-backup = Dieser Betrag ist nicht lesbar: Korrigieren Sie ihn, um die Berechnung neu zu starten.
cushion-no-spending-account = Haken Sie mindestens ein Konto unter „Ausgaben“ an.
cushion-no-month = Dieser Zeitraum enthält noch keinen vollständigen Monat.
cushion-months = { $value } Monate
cushion-per-month = { $amount } pro Monat
cushion-figure-holds = Unbegrenzt
cushion-gauge-caption = an gedeckten Ausgaben
cushion-verdict-short = Weniger als drei Monate: Ein finanzieller Rückschlag würde Sie schnell in Schwierigkeiten bringen.
cushion-verdict-fair = Zwischen drei und sechs Monaten: ein ordentlicher Notgroschen, den Sie nach Möglichkeit aufstocken sollten.
cushion-verdict-solid = Sechs Monate oder mehr: Ihr Notgroschen ist solide.
cushion-verdict-holds = Ihr Ersatzeinkommen deckt Ihre Ausgaben: Ihre Ersparnisse würden nicht schrumpfen.
cushion-verdict-nothing = Keine berücksichtigten Ausgaben im Zeitraum: Es gibt nichts zu decken.
cushion-tile-savings = Verfügbare Ersparnisse
cushion-tile-spending = Berücksichtigte Ausgaben
cushion-tile-backup = Ersatzeinkommen
cushion-tile-burn = Abbau der Ersparnisse
cushion-tile-rhythm = Sparrate
cushion-burn-none = Keiner
cushion-target-title = { $months } Monate Ausgaben: { $amount }
cushion-target-reached = Erreicht.
cushion-target-date = Es fehlen { $missing }. Bei Ihrer Sparrate erreicht etwa im { $month }.
cushion-target-never = Es fehlen { $missing }. Ihre Ersparnisse sind im Zeitraum nicht gewachsen: Bei diesem Tempo wird diese Schwelle nicht erreicht.
cushion-mark-empty = Aufgebraucht: { $month }
cushion-period = Durchschnitt aus { $count ->
        [one] { $count } vollständigen Monat
       *[other] { $count } vollständigen Monaten
    }, von { $from } bis { $to }. { $transfers ->
        [0] Keine Umbuchung zwischen Ihren Konten.
        [one] Eine Umbuchung zwischen Ihren Konten, herausgerechnet.
       *[other] { $transfers } Umbuchungen zwischen Ihren Konten, herausgerechnet.
    }

# --- F44 — Objectif Épargne (Fabrice, 10/10/2026) --------------------------------
# Quand aurai-je ce montant, combien aurai-je à cette date, combien épargner.
# Les phrases sont écrites par le noyau ; la fenêtre n'en compose aucune.
menu-tools-savings-goal = Sparziel
window-goal-title = Sparziel
goal-accounts-title = Verfolgte Konten
goal-column-account = Konto
goal-column-balance = Realer Saldo
goal-accounts-hint = Eine Umbuchung zwischen zwei verfolgten Konten hebt sich auf; eine Überweisung auf ein nicht verfolgtes Konto zählt als Abgang.
goal-period-label = Referenzzeitraum
goal-period-range = Jahresspanne…
goal-range-from = von
goal-range-to = bis
goal-question-title = Ihre Frage
goal-question-when = Wann werde ich diesen Betrag haben?
goal-question-amount = Wie viel werde ich zu diesem Datum haben?
goal-question-effort = Wie viel muss ich sparen, um diesen Betrag zu diesem Datum zu haben?
goal-field-target = Zielbetrag
goal-field-date = Zieldatum
goal-field-rate = Jahreszins der Ersparnisse
goal-field-extra = Und wenn ich zusätzlich spare, pro Monat
goal-options-hint = Leer: keine Zinsen, nichts zusätzlich.
goal-answer-title = Die Antwort
goal-chart-title = Ihr Saldo, gestern und morgen
goal-chart-hint = Durchgezogene Linie: der reale Saldo der letzten zwölf Monate; gestrichelt: die Projektion; hell: die Spanne je nach Monaten.
goal-disclaimer = Eine Projektion aus Ihrem Verlauf, kein Versprechen: Ein unvorhergesehenes Ereignis kann alles ändern.
goal-no-account = Haken Sie mindestens ein zu verfolgendes Konto an.
goal-no-month = Dieser Zeitraum enthält noch keinen vollständigen Monat.
goal-invalid-target = Bitte geben Sie einen zu erreichenden Betrag ein.
goal-invalid-date = Bitte wählen Sie ein zukünftiges Datum innerhalb der nächsten fünfzig Jahre.
goal-invalid-rate = Bitte geben Sie einen Zinssatz von 0 bis 100 % ein.
goal-invalid-extra = Dieser Betrag ist nicht lesbar: Korrigieren Sie ihn, um die Berechnung neu zu starten.
goal-per-month = { $amount } pro Monat
goal-tile-balance = Saldo heute
goal-tile-rhythm = Durchschnittliche Sparrate
goal-tile-target = Ziel
goal-tile-reached = Erreicht etwa
goal-tile-date = Zieldatum
goal-tile-projected = Projizierter Saldo
goal-tile-saved = Bis dahin gespart
goal-tile-interest = Davon Zinsen
goal-tile-needed = Zu sparen
goal-when-already = Sie haben bereits { $amount }: Ihre verfolgten Konten belaufen sich insgesamt auf { $balance }.
goal-when-reached = Sie werden { $amount } etwa im { $month } haben, in { $months ->
        [one] einem Monat
       *[other] { $months } Monaten
    }.
goal-when-range = Je nach Monaten zwischen { $early } und { $late }.
goal-when-range-open = Frühestens etwa im { $early }; bei schwachen Monaten würde das Ziel nicht erreicht.
goal-when-never = Bei diesem Tempo werden Sie { $amount } nicht erreichen.
goal-zero = Ihr Saldo würde etwa im { $month } auf null fallen.
goal-amount = Im { $month } hätten Sie etwa { $amount }.
goal-amount-range = Je nach Monaten zwischen { $low } und { $high }.
goal-effort-more = Um im { $month } { $amount } zu haben, müssten Sie durchschnittlich { $monthly } pro Monat sparen, also { $gap } mehr als heute.
goal-effort-less = Um im { $month } { $amount } zu haben, würden { $monthly } pro Monat genügen, also { $gap } weniger als heute: Sie sind Ihrem Ziel voraus.
goal-effort-range = Je nach Monaten läge die Abweichung von Ihrer Sparrate zwischen { $low } und { $high } pro Monat.
goal-chart-target = Ziel: { $amount }
goal-chart-today = Heute
goal-note-seasons = Die Projektion folgt den Jahreszeiten: Jeder kommende Monat übernimmt den Durchschnitt derselben Monate im Zeitraum.
goal-note-range = Die Spanne ergibt sich aus den schwachen und starken Monaten des Zeitraums: dem untersten und dem obersten Viertel.
goal-note-loan = Der Kredit „{ $label }“ endet im { $month }: danach { $amount } mehr pro Monat.
goal-note-interest = Zinsen werden jeden Monat zum Satz von { $rate } % pro Jahr berechnet: eine Annäherung an die halbmonatliche Zinsberechnung von Sparkonten.
goal-period = Sparrate berechnet über { $count ->
        [one] { $count } vollständigen Monat
       *[other] { $count } vollständige Monate
    }, von { $from } bis { $to }. { $transfers ->
        [0] Keine Umbuchung zwischen Ihren verfolgten Konten.
        [one] Eine Umbuchung zwischen Ihren verfolgten Konten, herausgerechnet.
       *[other] { $transfers } Umbuchungen zwischen Ihren verfolgten Konten, herausgerechnet.
    }

# --- F45 — Et si je réduisais… ? (Fabrice, 10/10/2026) ----------------------------
# Réduire des postes de dépense, et voir ce que ça change dans le temps.
# Les phrases sont écrites par le noyau ; la fenêtre n'en compose aucune.
menu-tools-spending-cut = Was wäre, wenn ich weniger ausgäbe …?
window-cut-title = Was wäre, wenn ich weniger ausgäbe …?
cut-axis-label = Gruppieren nach
cut-axis-category = Kategorien
cut-axis-payee = Zahlungspartner
cut-axis-budget-line = Budgetposten
cut-table-title = Ihre Ausgaben, Posten für Posten
cut-table-hint = Geben Sie eine Kürzung in % oder in { $sign } pro Monat bei den Posten ein, die Sie entlasten möchten. Eine Kürzung kann die Ausgabe selbst nicht übersteigen.
cut-column-monthly = Pro Monat
cut-column-cut = Kürzung
cut-column-after = Nachher
cut-column-yearly = Ersparnis pro Jahr
cut-total = Gesamt
cut-horizon-label = Horizont
cut-settings-title = Einstellungen
cut-options-hint = Zinssatz und Zielbetrag sind optional.
cut-report-button = PDF-Bericht
cut-chart-title = Ihr Saldo, ohne und mit den Kürzungen
cut-chart-hint = Durchgezogene Linie: der reale Saldo der letzten zwölf Monate; grau gestrichelt: die Projektion ohne Kürzung; blau: mit Kürzungen; grün: das eingesparte Geld.
cut-donut-title = Ihre monatlichen Ausgaben nach den Kürzungen
cut-donut-caption = pro Monat nach Kürzung
cut-donut-others = Übrige Posten
cut-donut-saved = Gespart
cut-legend-with = Mit den Kürzungen
cut-legend-without = Ohne Kürzung
cut-years = { $years ->
        [one] { $years } Jahr
       *[other] { $years } Jahre
    }
cut-headline-none = Geben Sie eine Kürzung in der Tabelle ein, um ihre Wirkung zu sehen.
cut-headline = Wenn Sie { $count ->
        [one] diesen Posten
       *[other] diese { $count } Posten
    } kürzen, würden Sie { $monthly } mehr pro Monat zurücklegen, also { $yearly } pro Jahr.
cut-tile-monthly = Ersparnis pro Monat
cut-tile-yearly = Ersparnis pro Jahr
cut-tile-horizon = Ersparnis über { $years ->
        [one] { $years } Jahr
       *[other] { $years } Jahre
    }
cut-tile-spending = Ausgaben pro Monat
cut-target-already = Sie haben bereits { $amount }.
cut-target-sooner = Sie würden { $amount } etwa im { $with } erreichen statt im { $without }: { $months ->
        [0] nicht früher
        [one] einen Monat früher
       *[other] { $months } Monate früher
    }.
cut-target-only-with = Mit diesen Kürzungen würden Sie { $amount } etwa im { $with } erreichen; ohne sie, bei Ihrem aktuellen Tempo, nie.
cut-target-never = Selbst mit diesen Kürzungen würden Sie { $amount } bei Ihrem aktuellen Tempo nicht erreichen.
cut-note-seasons = Jede Kürzung folgt den Jahreszeiten ihres Postens: Ein Posten, der vor allem im Sommer ins Gewicht fällt, bringt vor allem im Sommer eine Ersparnis.
cut-note-capped = Eine eingegebene Kürzung überstieg die Ausgabe: Sie wurde auf die Ausgabe selbst begrenzt.
cut-invalid-cut = Diese Kürzung ist nicht lesbar: ein Prozentsatz von 0 bis 100 oder ein Betrag pro Monat.
cut-report-settings = Die Einstellungen
cut-report-result = Das Ergebnis
cut-report-accounts = Verfolgte Konten

# --- F46 — Préparer mes vacances (Fabrice, 10/10/2026) -----------------------------
# Ce que coûtera le prochain voyage, séjour ou croisière.
# Les phrases sont écrites par le noyau ; la fenêtre n'en compose aucune.
menu-tools-holiday = Meinen Urlaub planen
window-holiday-title = Meinen Urlaub planen
holiday-trip-title = Die Reise
holiday-field-trip = Art der Reise
holiday-trip-stay = Aufenthalt
holiday-trip-cruise = Kreuzfahrt
holiday-field-adults = Erwachsene
holiday-field-children = Kinder
holiday-field-nights = Aufenthaltsdauer in Nächten
holiday-field-days = Tage
holiday-field-months = Monate bis zur Abreise
holiday-field-stops = Anzahl der Anlaufhäfen
holiday-saved-title = Bereits gespart
holiday-saved-hint = Haken Sie die Konten an, auf denen das Urlaubsgeld bereits zurückgelegt ist: Ihr realer Saldo zählt als bereits gespart.
holiday-budget-title = Das Budget
holiday-budget-hint = Für jeden Posten ein Betrag, für wen er gilt und für wie lange. Ein leerer Posten zählt nicht.
holiday-optional-title = Optionale Posten
holiday-result-title = Das Ergebnis
holiday-donut-title = Wohin das Reisegeld fließt
holiday-donut-caption = für die Reise
holiday-child-label = Kinderpreis
holiday-count-label = Kabinen
holiday-open = Projekt öffnen…
holiday-save = Projekt speichern…
holiday-pdf = PDF-Bericht
holiday-excel = Nach Excel exportieren
holiday-file-filter = Urlaubsprojekt
holiday-replace-question = Das Öffnen dieses Projekts ersetzt, was im Fenster eingegeben ist. Fortfahren?
holiday-file-saved = Projekt gespeichert: { $file }
holiday-file-opened = Projekt geöffnet: { $file }
holiday-file-not-project = Diese Datei ist kein Urlaubsprojekt von Radinus.
holiday-file-too-recent = Dieses Projekt stammt aus einer neueren Version von Radinus: Aktualisieren Sie Radinus, um es zu öffnen.
holiday-file-failed = Die Datei konnte nicht gelesen oder geschrieben werden: { $reason }
holiday-line-transport = Hin- und Rückreise
holiday-line-lodging = Unterkunft
holiday-line-meals = Mahlzeiten und laufende Ausgaben
holiday-line-visits = Besichtigungen und Freizeit
holiday-line-port = Anreise zum Hafen
holiday-line-cabins = Kabinen
holiday-line-service = Servicepauschale (Trinkgelder)
holiday-line-drinks = Getränkepaket
holiday-line-excursions = Landausflüge
holiday-line-port-taxes = Hafengebühren
holiday-line-wifi = WLAN an Bord
holiday-line-onboard = Ausgaben an Bord und an Land
holiday-line-other = Sonstige Kosten und Unvorhergesehenes
holiday-line-insurance = Reiserücktrittsversicherung
holiday-line-stay-tax = Kurtaxe
holiday-line-car = Auto vor Ort, Kraftstoff und Maut
holiday-line-parking = Parken am Flughafen oder Bahnhof
holiday-line-bank = Bankgebühren im Ausland
holiday-line-formalities = Formalitäten (Reisepass, Visum, Impfungen)
holiday-line-pets = Tierbetreuung
holiday-span-trip = für den Aufenthalt
holiday-span-night = pro Nacht
holiday-span-day = pro Tag
holiday-span-stop = pro Anlaufhafen
holiday-who-all = für alle
holiday-who-person = pro Person
holiday-who-adults = pro Erwachsenen
holiday-cabins-count = { $count ->
        [one] { $count } Kabine
       *[other] { $count } Kabinen
    }
holiday-days = { $days ->
        [one] { $days } Tag
       *[other] { $days } Tage
    }
holiday-invalid-count = Bitte geben Sie eine ganze Zahl ein.
holiday-invalid-amount = Dieser Betrag ist nicht lesbar: eine positive Zahl oder ein Prozentsatz von 0 bis 100.
holiday-headline-empty = Geben Sie die Beträge des Budgets ein, um zu sehen, was die Reise kosten wird.
holiday-headline-stay = Dieser Aufenthalt würde { $total } kosten, für { $people ->
        [one] eine Person
       *[other] { $people } Personen
    } und { $nights ->
        [0] keine Nacht
        [one] eine Nacht
       *[other] { $nights } Nächte
    }.
holiday-headline-cruise = Diese Kreuzfahrt würde { $total } kosten, für { $people ->
        [one] eine Person
       *[other] { $people } Personen
    } und { $nights ->
        [0] keine Nacht
        [one] eine Nacht
       *[other] { $nights } Nächte
    }.
holiday-tile-total = Gesamtkosten
holiday-tile-person = Pro Person
holiday-tile-person-day = Pro Person und Tag
holiday-tile-saved = Bereits gespart
holiday-tile-remaining = Noch zu finanzieren
holiday-tile-monthly = Nötige Sparrate
holiday-remaining-none = Nichts: Es ist gedeckt
holiday-monthly-none = Nichts zurückzulegen
holiday-monthly-now = Abreise diesen Monat
holiday-note-days = Tage sind die Nächte plus eins: Sieben Nächte ergeben acht Tage.
holiday-note-child = Pro Person zahlt ein Kind den Kinderpreis, sofern einer angegeben ist; bleibt er leer, zahlt es wie ein Erwachsener.
holiday-note-percent = Ein Prozentsatz bei der Versicherung bezieht sich auf die Hauptposten der Reise; der bei den Bankgebühren auf die Ausgaben vor Ort.
holiday-sheet-budget = Budget
holiday-sheet-result = Ergebnis
holiday-column-line = Posten
holiday-column-amount = Betrag
holiday-column-child = Kinderpreis
holiday-column-who = Für wen
holiday-column-span = Für wie lange
holiday-column-cost = Kosten
holiday-disclaimer = Eine Schätzung auf Grundlage Ihrer eigenen Beträge: Die tatsächlichen Preise können abweichen.

# --- F45 (suite) — le projet de réduction en fichier (Fabrice, 10/10/2026) --------
# « Rajoute enregistrement et chargement JSON et aussi export Excel. »
cut-file-filter = Kürzungsprojekt
cut-file-not-project = Diese Datei ist kein Kürzungsprojekt von Radinus.
cut-file-too-recent = Dieses Projekt stammt aus einer neueren Version von Radinus: Aktualisieren Sie Radinus, um es zu öffnen.
cut-sheet-items = Posten

# --- F47 — Carnet de ma voiture (Fabrice, 10/10/2026) --------------------------------
# L'historique de la voiture : énergie, entretien, pièces, pneus, pannes, assurance, contrôle.
# Les phrases sont écrites par le noyau ; la fenêtre n'en compose aucune.
menu-tools-car = Mein Auto-Logbuch
window-car-title = Mein Auto-Logbuch
car-unnamed = Mein Auto
car-sheet-title = Das Auto
car-field-plate = Kennzeichen
car-field-make = Marke
car-field-model = Modell
car-field-engine = Antrieb
car-field-first-hand = Aus erster Hand
car-field-registered = Erstzulassung
car-field-acquired = Datum des Erwerbs
car-field-acquired-km = Kilometerstand beim Erwerb
car-field-service = Inspektion alle
car-field-service-or = oder alle
car-unit-months-short = Monate
car-unit-km = km
car-tariff-title = Stromtarif für das Laden zu Hause
car-tariff-hint = Dieser Tarif wird im Logbuch des Autos gespeichert: Er ändert nicht den Tarif in den Voreinstellungen.
car-tariff-reset = Tarif aus den Voreinstellungen übernehmen
car-engine-petrol = Benzin
car-engine-diesel = Diesel
car-engine-lpg = Autogas (LPG)
car-engine-e85 = E85 (Bioethanol)
car-engine-hybrid = Hybrid
car-engine-plug-in = Plug-in-Hybrid
car-engine-electric = Elektro
car-engine-hydrogen = Wasserstoff
car-energy-petrol = Benzin
car-energy-diesel = Diesel
car-energy-lpg = Autogas
car-energy-e85 = E85
car-energy-electricity = Strom
car-energy-hydrogen = Wasserstoff
car-unit-litre = L
car-unit-kwh = kWh
car-unit-kg = kg
car-rubric-energy = Energie
car-rubric-upkeep = Laufende Pflege
car-rubric-service = Inspektion
car-rubric-wear = Verschleißteile
car-rubric-tyres = Reifen
car-rubric-breakdown = Pannen
car-rubric-insurance = Versicherung
car-rubric-inspection = Hauptuntersuchung (HU)
car-part-brake-pads = Bremsbeläge
car-part-brake-discs = Bremsscheiben
car-part-timing-belt = Zahnriemen
car-part-clutch = Kupplung
car-part-battery-12v = 12-V-Batterie
car-part-shock-absorbers = Stoßdämpfer
car-part-wipers = Scheibenwischer
car-part-spark-plugs = Zündkerzen
car-part-glow-plugs = Glühkerzen
car-part-particulate-filter = Partikelfilter
car-part-catalytic-converter = Katalysator
car-part-fuel-cell-filter = Filter der Brennstoffzelle
car-part-exhaust = Auspuff
car-part-other = Anderes Teil…
car-axle-all = Alle vier Reifen
car-axle-front = Vorderreifen
car-axle-rear = Hinterreifen
car-verdict-pass = Bestanden
car-verdict-counter = Nachprüfung erforderlich
car-charge-station = An einer Ladesäule
car-charge-home = Zu Hause
car-slot-peak = Hochtarif
car-slot-off-peak = Niedertarif
car-entry-new = Neuer Eintrag
car-entry-edit = Eintrag ändern
car-field-date = Datum
car-field-km = Kilometerstand
car-field-rubric = Rubrik
car-field-amount = Betrag
car-field-garage = Werkstatt oder Tankstelle
car-field-note = Notiz
car-field-energy = Energie
car-field-quantity = Menge
car-field-charge = Laden
car-field-slot = Ladezeit
car-field-part = Teil
car-field-part-name = Name des Teils
car-field-axle = Gewechselte Reifen
car-field-verdict = Ergebnis
car-field-months = Abgedeckte Monate
car-field-battery = Batteriezustand
car-home-amount-hint = Der Betrag einer Ladung zu Hause wird mit dem Tarif des Autos berechnet.
car-entry-add = Zum Logbuch hinzufügen
car-entry-update = Eintrag speichern
car-entry-cancel = Abbrechen
car-entry-delete = Eintrag löschen
car-delete-question = Diesen Eintrag aus dem Logbuch löschen?
car-from-operation = Eine Buchung übernehmen…
car-pick-account = Von welchem Konto stammt die Ausgabe?
car-pick-operation = Welche Buchung?
car-pick-take = Übernehmen
car-pick-none = Keine Ausgabe auf diesem Konto.
car-pick-taken = Buchung übernommen: Ergänzen Sie den Kilometerstand und die Rubrik und fügen Sie dann den Eintrag hinzu.
car-history-title = Der Verlauf
car-filter-all = Alle Rubriken
car-history-empty = Noch keine Einträge.
car-history-hint = Klicken Sie auf einen Eintrag, um ihn zu ändern.
car-column-date = Datum
car-column-km = Km
car-column-rubric = Rubrik
car-column-detail = Detail
car-column-amount = Betrag
car-column-garage = Werkstatt
car-column-note = Notiz
car-column-share = Anteil
car-column-per-km = Pro km
car-column-energy = Energie
car-column-quantity = Menge
car-column-price = Durchschnittspreis
car-column-consumption = Verbrauch
car-column-part = Teil
car-column-changes = Wechsel
car-column-last = Letzter Wechsel
car-column-life = Lebensdauer
car-column-next = Nächster Wechsel
car-total = Gesamt
car-summary-title = Was das Auto kostet
car-headline-empty = Füllen Sie das Datenblatt aus und fügen Sie dann einen ersten Eintrag hinzu: eine Tankfüllung, eine Inspektion, eine Werkstattrechnung…
car-headline = Seit { $since } hat Ihr Auto Sie { $total } gekostet.
car-headline-km = Seit { $since } hat Ihr Auto Sie { $total } für { $km } Fahrstrecke gekostet: { $cost } pro Kilometer.
car-tile-total = Gesamtkosten
car-tile-month = Pro Monat
car-tile-km = Pro Kilometer
car-tile-driven = Gefahrene Kilometer
car-tile-consumption = Verbrauch
car-tile-energy-km = Energie pro Kilometer
car-km = { $value } km
car-quantity = { $value } { $unit }
car-per-100 = { $value } { $unit } / 100 km
car-per-unit = { $price } / { $unit }
car-months = { $months ->
        [one] { $months } Monat
       *[other] { $months } Monate
    }
car-detail-battery = Batterie: { $value } %
car-battery-line = { $when }: { $value } %
car-rubrics-title = Nach Rubrik
car-energy-title = Die Energie
car-parts-title = Verschleißteile
car-tyres-title = Reifen
car-battery-title = Batteriezustand
car-years-title = Was das Auto jedes Jahr gekostet hat
car-donut-title = Wohin das Geld fließt
car-donut-caption = insgesamt
car-deadlines-title = Die Fälligkeiten
car-deadlines-empty = Noch keine Fälligkeiten: Notieren Sie eine Inspektion, eine Hauptuntersuchung, eine Versicherung oder zwei Wechsel desselben Teils.
car-deadline-service = Inspektion
car-deadline-inspection = Hauptuntersuchung
car-deadline-counter = Nachprüfung der Hauptuntersuchung
car-deadline-insurance = Ende der Versicherung
car-when-date = am { $date }
car-when-km = bei { $km }
car-when-km-reached = bei { $km }, bei Ihrem Tempo etwa im { $month }
car-when-date-km = am { $date } oder bei { $km }, je nachdem, was zuerst eintritt
car-when-inspection-unknown = Notieren Sie die letzte Hauptuntersuchung, um das Datum der nächsten zu erfahren.
car-tone-late = Überfällig
car-tone-soon = Bald
car-note-since = Alles wird ab dem Erwerb gezählt: Datum und Kilometerstand laut Datenblatt.
car-note-consumption = Der Verbrauch wird von Volltanken zu Volltanken gemessen: Tanken Sie jedes Mal voll und notieren Sie den Kilometerstand.
car-note-e85 = Ein E85-Auto verbrennt, was man ihm gibt: Die Kilometer nach einer Tankfüllung zählen für deren Kraftstoff.
car-note-home = Eine Ladung zu Hause wird zum Tarif des Autos am Tag ihrer Eintragung berechnet und behält diese Kosten.
car-note-inspection = Die Hauptuntersuchung folgt der französischen Regel: die erste innerhalb von vier Jahren nach der Erstzulassung, danach alle zwei Jahre; eine Nachprüfung innerhalb von zwei Monaten.
car-disclaimer = Die Fälligkeiten und Lebensdauern sind Schätzungen aus dem Logbuch: Maßgeblich ist allein das Serviceheft des Herstellers.
car-invalid-date = Bitte ein gültiges Datum, das nicht in der Zukunft liegt.
car-invalid-acquired = Das Datum des Erwerbs kann nicht vor der Erstzulassung liegen.
car-invalid-km = Bitte einen Kilometerstand in ganzen Kilometern.
car-invalid-amount = Dieser Betrag ist nicht lesbar.
car-invalid-quantity = Geben Sie die Menge ein: Liter, kWh oder Kilo.
car-invalid-part = Wählen Sie das gewechselte Teil oder geben Sie seinen Namen ein.
car-invalid-rubric = Wählen Sie eine Rubrik.
car-invalid-months = Bitte eine ganze Zahl von Monaten.
car-invalid-battery = Bitte einen Batteriezustand von 0 bis 100 %.
car-open = Logbuch öffnen…
car-save = Logbuch speichern…
car-report-button = PDF-Dossier
car-file-filter = Auto-Logbuch
car-file-saved = Logbuch gespeichert: { $file }
car-file-opened = Logbuch geöffnet: { $file }
car-file-not-logbook = Diese Datei ist kein Auto-Logbuch von Radinus.
car-file-too-recent = Dieses Logbuch stammt aus einer neueren Version von Radinus: Aktualisieren Sie Radinus, um es zu öffnen.
car-replace-question = Wenn Sie dieses Logbuch öffnen, ersetzt es das Logbuch im Fenster. Fortfahren?
car-sheet-history = Logbuch
car-sheet-summary = Übersicht

analysis-history-hint = Je länger Ihre Historie ist, desto besser wird diese Analyse: Ideal ist mindestens ein Jahr an Buchungen.

# --- F48 — Ausgabe aufteilen (Fabrice, 11/10/2026, P-71) ---
menu-tools-sharing = Ausgabe aufteilen
window-sharing-title = Ausgabe aufteilen
sharing-question = Wer zahlt was?
sharing-setup-title = Die Aufteilung
sharing-field-label = Bezeichnung
sharing-label-hint = Zum Beispiel „Restaurant am 12.10.“ oder „Bretagne-Reise 2027“: Sie benennt die Dateien und die Berichte.
sharing-field-total = Gesamtbetrag
sharing-total-hint = Leer gelassen, ist der Gesamtbetrag die Summe der Posten und der Extras jedes Einzelnen.
sharing-field-rule = Regel
sharing-field-rounding = Rundung
sharing-field-people = Personen
sharing-mode-whole = Eine Regel für die ganze Ausgabe
sharing-mode-item = Eine Regel pro Posten
sharing-rule-equal = Gleiche Anteile
sharing-rule-parts = Nach Anteilen
sharing-rule-percent = In Prozent
sharing-rule-income = Im Verhältnis zum Einkommen
sharing-rounding-cent = Auf den Cent
sharing-rounding-euro = Auf die ganze Einheit
sharing-round-euro = Auf ganze Einheiten runden
sharing-hide-incomes = Einkommen in den Berichten und im Export ausblenden
sharing-people-title = Die Personen
sharing-people-hint = Eine Zeile pro Person, eine Spalte pro Posten: Haken Sie an, wer woran teilnimmt. Alles andere ist optional. Jemand, der abspringt und seine Anzahlung dalässt: ein genauer Betrag in Höhe seiner Zahlung und kein angehaktes Feld.
sharing-add-person = Person hinzufügen
sharing-person-default = Person { $number }
sharing-items-title = Die Posten
sharing-items-hint = Nur das, was nicht alle betrifft, zum Beispiel der Wein. Der Rest des Gesamtbetrags geht in den gemeinsamen Posten.
sharing-add-item = Posten hinzufügen
sharing-common = Gemeinsam
sharing-payments-title = Die Zahlungen
sharing-payments-hint = Wer hat bezahlt, wie viel und wann. Eine Zeile ohne Betrag zählt noch nicht.
sharing-payments-none = Noch keine Zahlung.
sharing-add-payment = Zahlung hinzufügen
sharing-result-title = Das Ergebnis
sharing-balances-title = Stand der Zahlungen
sharing-transfers-title = Vorgeschlagene Überweisungen
sharing-delete = Löschen
sharing-delete-person-question = Diese Person hat Zahlungen: mit ihr löschen?
sharing-disclaimer = Radinus schlägt eine Aufteilung vor: Unter Freunden bleibt es jedem freigestellt, sich anders zu einigen.
sharing-column-person = Person
sharing-column-household = Haushalt
sharing-column-income = Einkommen
sharing-column-parts = Anteile
sharing-column-percent = %
sharing-column-floor = Mindestens
sharing-column-cap = Höchstens
sharing-column-fixed = Genauer Betrag
sharing-column-alone = Eigene Extras
sharing-column-gift = Überschuss geschenkt
sharing-column-share = Anteil
sharing-column-typed = Eingegebene %
sharing-column-constraint = Was gegriffen hat
sharing-column-due = Zu zahlen
sharing-column-item = Posten
sharing-column-amount = Betrag
sharing-column-rule = Regel
sharing-column-participants = Teilnehmer
sharing-column-unit = Haushalt oder Person
sharing-column-members = Mitglieder
sharing-column-paid = Bezahlt
sharing-column-balance = Saldo
sharing-column-date = Datum
sharing-column-who = Wer
sharing-column-label = Bezeichnung
sharing-help-household = Personen im selben Haushalt begleichen gemeinsam: ihre Zahlungen und das, was sie schulden, werden addiert, und sie erhalten eine einzige Abrechnung. Beispiel: „Familie Martin“ für die Eltern und die Kinder.
sharing-help-income = Wird nur von der Regel „Im Verhältnis zum Einkommen“ verwendet: Je höher das Einkommen, desto größer der Anteil. Geben Sie das monatliche Einkommen ein.
sharing-help-parts = Eine Person mit 2 Anteilen zahlt doppelt so viel wie eine Person mit 1 Anteil. Beispiel: Erwachsener 1, Kind 0,5.
sharing-help-percent = Der Anteil an der Ausgabe, den die Person zahlt. Die Prozentsätze müssen zusammen 100 % ergeben.
sharing-help-floor = Die Person zahlt mindestens diesen Betrag, auch wenn ihr berechneter Anteil kleiner ist. Die Differenz entlastet die anderen.
sharing-help-cap = Die Person zahlt nie mehr als diesen Betrag. Was sie nicht zahlt, fällt auf die anderen Teilnehmer ihrer Posten.
sharing-help-fixed = Die Person zahlt diesen Betrag, was auch geschieht, und der Rest wird auf die anderen verteilt. Beispiel: jemand, der abspringt und seine Anzahlung dalässt.
sharing-help-alone = Was die Person nur für sich genommen hat, etwa ein Dessert oder einen Kaffee. Sie zahlt es vollständig, zusätzlich zu ihrem Anteil.
sharing-help-gift = Wenn die Person mehr als ihren Anteil gezahlt hat: angehakt, ist der Überschuss ein Geschenk an die Gruppe; nicht angehakt, wird er ihr zurückgezahlt.
sharing-help-items = Haken Sie die Personen an, die an diesem Posten teilnehmen. Der Posten „Gemeinsam“ ist das, was vom Gesamtbetrag übrig bleibt, wenn die anderen Posten abgezogen sind.
sharing-help-due = Was die Person insgesamt schuldet: ihr Anteil an den Posten, ihre Extras und die Rundung.
sharing-help-share = Was ihr Anteil ausmacht, in Prozent der aufzuteilenden Summe.
sharing-help-typed = Der Prozentsatz, den Sie eingegeben haben. Er kann vom tatsächlichen Anteil abweichen, wenn ein Minimum, ein Maximum oder ein genauer Betrag gegriffen hat.
sharing-help-constraint = Zeigt an, ob der Anteil der Person durch ein Minimum, ein Maximum, einen genauen Betrag oder einen geschenkten Überschuss verändert wurde.
sharing-help-item = Nur das, was nicht alle betrifft, zum Beispiel der Wein. Der Rest des Gesamtbetrags geht in den Posten „Gemeinsam“, aufgeteilt auf die dort Angehakten.
sharing-help-rule = Wie dieser Posten aufgeteilt wird: gleiche Anteile, nach Anteilen, in Prozent oder im Verhältnis zum Einkommen.
sharing-help-paid = Was der Haushalt oder die Person bereits gezahlt hat, laut den eingegebenen Zahlungen.
sharing-help-balance = Was noch zu zahlen ist, oder was über den eigenen Anteil hinaus gezahlt wurde. Beispiel: „Noch zu zahlen: 61,54 €“.
sharing-advice-equal = { $count ->
        [one] { $total } für eine einzige Person.
       *[other] { $total } ÷ { $count } Personen = { $amount } pro Person.
    }
sharing-advice-equal-varied = Zu gleichen Anteilen unter denen, die teilnehmen, unter Berücksichtigung der Grenzen und Ausschlüsse.
sharing-advice-parts = Insgesamt { $parts } Anteile: Ein Anteil entspricht { $amount }.
sharing-advice-parts-varied = Jeder zahlt nach seinen Anteilen, unter Berücksichtigung der Grenzen und Ausschlüsse. Ein leeres Feld zählt als 1 Anteil.
sharing-advice-percent-rest = Bis 100 % fehlen noch { $rest } %.
sharing-advice-percent-over = Die Prozentsätze liegen { $over } % über 100 %.
sharing-advice-percent-ok = Die Prozentsätze ergeben genau 100 %.
sharing-advice-percent-nobody = Die Prozentsätze ergeben bereits 100 %: { $names } { $count ->
        [one] würde nichts zahlen.
       *[other] würden nichts zahlen.
    }
sharing-advice-income = Jeder zahlt { $rate } % seines Einkommens.
sharing-advice-income-missing = Geben Sie das Einkommen jeder Person ein, um im Verhältnis zum Einkommen aufzuteilen.
sharing-advice-income-varied = Jeder zahlt denselben Anteil seines Einkommens, unter Berücksichtigung der Grenzen und Ausschlüsse.
sharing-advice-empty = Geben Sie den aufzuteilenden Betrag ein.
sharing-apply-advice = Vorgeschlagene Werte übernehmen
sharing-help-apply-advice = Füllt die leeren Felder mit den grauen Werten. Bereits ausgefüllte Felder bleiben unverändert.
sharing-from-incomes = Prozentsätze nach Einkommen
sharing-help-from-incomes = Ersetzt die Prozentsätze durch den Anteil jedes Einkommens an der Summe aller Einkommen. Sie ergeben 100 %.
sharing-reset-percents = Alles neu verteilen
sharing-help-reset-percents = Löscht die Prozentsätze und verteilt sie zu gleichen Teilen auf alle. Nützlich, nachdem Sie eine Person hinzugefügt haben.
sharing-reset-percents-question = Alle Prozentsätze löschen und zu gleichen Teilen auf alle verteilen?
sharing-open = Projekt öffnen…
sharing-save = Projekt speichern…
sharing-pdf-distribution = Aufteilung (PDF)
sharing-pdf-payments = Zahlungsstand (PDF)
sharing-pdf-statements = Einzelabrechnungen (PDF)…
sharing-statements-everyone = Alle
sharing-excel = Nach Excel exportieren
sharing-file-filter = Aufteilungsprojekt
sharing-replace-question = Das Öffnen dieses Projekts ersetzt, was im Fenster eingegeben ist. Fortfahren?
sharing-file-saved = Projekt gespeichert: { $file }
sharing-file-opened = Projekt geöffnet: { $file }
sharing-file-not-project = Diese Datei ist kein Aufteilungsprojekt von Radinus.
sharing-file-too-recent = Dieses Projekt stammt aus einer neueren Version von Radinus: Aktualisieren Sie Radinus, um es zu öffnen.
sharing-file-failed = Die Datei konnte nicht gelesen oder geschrieben werden: { $reason }
sharing-statements-replace-question = { $count ->
        [one] Im Ordner existiert bereits eine Abrechnung. Ersetzen?
       *[other] Im Ordner existieren bereits { $count } Abrechnungen. Ersetzen?
    }
sharing-statements-written = { $count ->
        [one] Eine Abrechnung in „{ $folder }“ geschrieben.
       *[other] { $count } Abrechnungen in „{ $folder }“ geschrieben.
    }
sharing-too-many-people = Eine Aufteilung umfasst höchstens 40 Personen.
sharing-too-many-items = Eine Aufteilung umfasst höchstens 20 Posten.
sharing-too-many-payments = Eine Aufteilung umfasst höchstens 400 Zahlungen.
sharing-invalid-amount = Dieser Betrag ist nicht lesbar: eine positive Zahl.
sharing-invalid-number = Diese Zahl ist nicht lesbar: eine positive Zahl.
sharing-invalid-percent = Ein Prozentsatz reicht von 0 bis 100.
sharing-invalid-date = Dieses Datum ist nicht lesbar.
sharing-name-missing = Jede Person muss einen Namen haben.
sharing-name-duplicate = „{ $name }“ gibt es bereits: Unterscheiden Sie die beiden, zum Beispiel durch einen Anfangsbuchstaben.
sharing-floor-above-cap = Der Mindestbetrag liegt über dem Höchstbetrag.
sharing-item-label-missing = Dieser Posten hat keinen Namen.
sharing-items-above-total = Die Posten und die Extras jedes Einzelnen übersteigen den Gesamtbetrag um { $amount }.
sharing-payment-person = Wählen Sie, wer bezahlt hat.
sharing-percent-total = Die Prozentsätze ergeben { $sum } %: Es müssen 100 % sein.
sharing-percent-total-item = „{ $item }“: Die Prozentsätze ergeben { $sum } %: Es müssen 100 % sein.
sharing-item-nobody = Niemand nimmt an „{ $item }“ teil.
sharing-item-no-weight = Niemand hat bei „{ $item }“ ein Gewicht: Alle Teilnehmer stehen auf null.
sharing-income-missing = Das Einkommen von { $name } fehlt.
sharing-fixed-above = Die genauen Beträge übersteigen die aufzuteilende Summe um { $amount }.
sharing-floors-above = Die Mindestbeträge übersteigen die aufzuteilende Summe um { $amount }.
sharing-cap-alone = Nur { $name } nimmt an „{ $item }“ teil: Der Höchstbetrag kann nicht eingehalten werden.
sharing-caps-short = Die Höchstbeträge reichen nicht aus, um die Summe zu decken: Es fehlen { $amount }.
sharing-impossible = Diese Bedingungen können nicht alle eingehalten werden: Lockern Sie einen Mindest- oder Höchstbetrag.
sharing-constraint-floor = Minimum erreicht
sharing-constraint-cap = Maximum erreicht
sharing-constraint-fixed = Genauer Betrag
sharing-constraint-gift = Überschuss geschenkt
sharing-and = { $first } und { $last }
sharing-outside = Außerhalb der Posten
sharing-alone = Eigene Extras
sharing-rounding = Rundung
sharing-headline-empty = Fügen Sie die Personen hinzu, die sich die Ausgabe teilen.
sharing-headline-no-amount = Geben Sie den Gesamtbetrag ein oder die aufzuteilenden Posten.
sharing-headline-equal = { $total } aufzuteilen: Jeder zahlt { $amount }.
sharing-headline-range = { $total } aufzuteilen: von { $min } bis { $max } je nach Person.
sharing-participants = { $count ->
        [0] Kein Teilnehmer
        [one] Ein Teilnehmer
       *[other] { $count } Teilnehmer
    }
sharing-balance-due = Noch zu zahlen: { $amount }
sharing-balance-over = Hat { $amount } mehr als den eigenen Anteil gezahlt
sharing-balance-even = Beglichen
sharing-summary-collected = { $collected } von { $total } bezahlt.
sharing-summary-owing = { $count ->
        [0] Alle sind beglichen.
        [one] Nur eine Person schuldet noch { $amount }.
       *[other] { $count } Personen schulden noch insgesamt { $amount }.
    }
sharing-remaining-outside = Noch zu zahlen für die Ausgabe: { $amount }
sharing-remaining-reimburse = An { $name } zurückzuzahlen: { $amount }
sharing-all-settled = Alles ist beglichen: Niemand schuldet niemandem etwas.
sharing-transfer = { $from } schuldet { $to } { $amount }
sharing-warning-over-paid = Die Zahlungen übersteigen die Ausgabe um { $amount }: Prüfen Sie die Beträge.
sharing-note-income-zero = { $name } zahlt nichts für { $items }: Das Einkommen beträgt 0.
sharing-note-excluded = { $name } nimmt nicht an „{ $item }“ teil: Der Anteil wird auf die anderen verteilt.
sharing-note-gift = Der Überschuss, den { $giver } geschenkt hat, senkt den Anteil der anderen: { $name } hat nun mehr als den eigenen Anteil gezahlt.
sharing-note-outside = { $name } zahlt { $amount } außerhalb der eigenen Posten: Die Summe wird von dem abgezogen, was die anderen teilen.
sharing-note-keeper = Auf ganze Einheiten gerundet: { $name } behält die Cent, damit der Gesamtbetrag genau aufgeht.
sharing-report-distribution = Aufteilung
sharing-report-sharing = Die Aufteilung
sharing-report-who-pays = Wer zahlt was
sharing-report-items = Die Einzelheiten nach Posten
sharing-report-payments = Zahlungsstand
sharing-report-as-of = Stand am { $date }
sharing-report-balances = Anteil, bezahlt, Saldo
sharing-report-statement = Abrechnung — { $name }
sharing-report-your-share = Ihr Anteil
sharing-statement-total = Gesamtbetrag für den Haushalt: { $amount }
sharing-statement-pay = An { $name } zu zahlen: { $amount }
sharing-statement-receive = Von { $name } zu erhalten: { $amount }
sharing-sheet-people = Personen
sharing-sheet-items = Posten
sharing-sheet-result = Ergebnis
sharing-sheet-payments = Zahlungen
sharing-sheet-balances = Rückzahlungen

## Der Exportassistent für eine Datenbank (P-74, Fabrice, 19/10/2026).
window-database-export-title = Exportassistent für die Datenbank „{ $base }“
menu-tools-export = Exportassistent für die Datenbank…
base-export-only-this = Nur die in der Liste ausgewählte Datenbank „{ $base }“ wird exportiert. Die anderen Datenbanken bleiben unberührt.
base-export-purpose = Dieser Assistent kopiert die Daten der Datenbank in Dateien, die andere Programme lesen können: eine Tabellenkalkulation, eine Datenbank wie Access, ein anderes Finanzprogramm. Die Datenbank selbst wird nicht verändert.
base-export-step-format = 1. Format
base-export-step-options = 2. Optionen
base-export-step-place = 3. Speicherort
base-export-step-summary = 4. Zusammenfassung
base-export-format-xlsx = Excel (.xlsx)
base-export-format-xlsx-hint = Eine Arbeitsmappe mit einem Blatt pro Tabelle, lesbar mit Excel und den meisten Tabellenkalkulationen.
base-export-format-ods = Calc (.ods)
base-export-format-ods-hint = Das freie Format von LibreOffice und OpenOffice, mit einem Blatt pro Tabelle.
base-export-format-csv = CSV (.csv)
base-export-format-csv-hint = Eine Textdatei pro Tabelle, Werte durch Semikolons getrennt: das Format, das fast jedes Programm importieren kann, auch Access.
base-export-format-json = JSON (.json)
base-export-format-json-hint = Für Programmierer und Anwendungen: jede Tabelle unter ihrem Namen, mit einem Kopfteil, der den Export beschreibt.
base-export-format-xml = XML (.xml)
base-export-format-xml-hint = Derselbe Inhalt wie beim JSON, als XML geschrieben.
base-export-format-sql = SQL-Skript (.sql)
base-export-format-sql-hint = Die Anweisungen, die die Tabellen und ihre Daten in einer anderen Datenbank neu anlegen (MySQL, PostgreSQL, SQLite…).
base-export-format-sqlite = SQLite-Datenbank (.sqlite)
base-export-format-sqlite-hint = Eine eigenständige Datenbank ohne Passwort, die viele Werkzeuge direkt öffnen.
base-export-format-qif = QIF, eine Datei pro Konto (.qif)
base-export-format-qif-hint = Um Ihre Konten in ein anderes Finanzprogramm zu übernehmen (Money, Quicken, GnuCash, Grisbi…).
base-export-format-ofx = OFX, eine Datei pro Konto (.ofx)
base-export-format-ofx-hint = Das Format der Kontoauszüge, das die meisten Finanzprogramme importieren können.
base-export-lossy = Achtung: QIF und OFX können nicht alles abbilden. Übernommen werden nur die Buchungen der Konten, mit ihren Zahlungspartnern, Kategorien und Kommentaren; eine Umbuchung wird auf jeder Seite zu einer gewöhnlichen Buchung, und der Rest (Budgets, wiederkehrende Buchungen, Projekte, Zuordnungen…) bleibt zurück. Um alles zu behalten, wählen Sie ein anderes Format.
base-export-planned-note = Geplante Buchungen und Buchungen ohne Datum werden nicht exportiert: Sie sind noch nicht bei der Bank angekommen. Ihre Anzahl wird am Ende angezeigt.
base-export-dates-hint = Datumsangaben werden als Jahr-Monat-Tag geschrieben (2026-12-31) und Beträge in der Währung der Datenbank: So kann sich kein Programm irren.
base-export-group-layout = Dateien
base-export-layout-one = Alles in einer einzigen Datei
base-export-layout-per-table = Eine Datei pro Tabelle, in einem Ordner
base-export-group-decimal = Dezimaltrennzeichen der Beträge
base-export-decimal-point = Punkt (1234.56)
base-export-decimal-comma = Komma (1234,56)
base-export-group-quotes = Anführungszeichen
base-export-quotes-all = Jeder Wert in Anführungszeichen
base-export-quotes-none = Keine Anführungszeichen
base-export-csv-replacements-hint = Damit sich jede Datei fehlerfrei wieder einlesen lässt, wird ein Semikolon in einem Text zu einem Ausrufezeichen, ein Zeilenumbruch zu einem Leerzeichen und, ohne Anführungszeichen, ein Anführungszeichen zu einem Apostroph. Die Anzahl der Ersetzungen wird am Ende angezeigt.
base-export-group-qif-order = Reihenfolge im Datum
base-export-qif-day-month = Tag vor Monat (31/12/2026)
base-export-qif-month-day = Monat vor Tag (12/31/2026)
base-export-qif-order-hint = Wählen Sie die Reihenfolge, die das Programm erwartet, das die Dateien lesen wird: in Europa zuerst der Tag, in den Vereinigten Staaten zuerst der Monat.
base-export-no-option = Dieses Format hat keine Optionen.
base-export-choose-file = Datei wählen…
base-export-choose-folder = Ordner wählen…
base-export-place-file = Der Export wird in diese Datei geschrieben:
base-export-place-folder = Der Export wird in diesen Ordner geschrieben, der dafür angelegt wird:
base-export-place-none = Noch kein Speicherort gewählt.
base-export-place-needed = Wählen Sie zuerst, wohin der Export geschrieben werden soll.
base-export-folder-exists = Der Ordner „{ $name }“ existiert bereits. Gleichnamige Dateien darin werden ersetzt. Fortfahren?
base-export-summary-base = Datenbank
base-export-summary-format = Format
base-export-summary-options = Optionen
base-export-summary-place = Speicherort
base-export-unprotected = Diese Datenbank ist durch ein Passwort geschützt, der Export jedoch nicht: Wer diese Dateien hat, kann Ihre Konten lesen. Bewahren Sie sie an einem sicheren Ort auf.
base-export-previous = Zurück
base-export-next = Weiter
base-export-run = Exportieren
base-export-running = Export läuft…
base-export-done = Die Datenbank „{ $base }“ wurde exportiert: { $tables ->
        [one] eine Tabelle
       *[other] { $tables } Tabellen
    }, { $rows ->
        [one] eine Zeile
       *[other] { $rows } Zeilen
    }.
base-export-done-accounts = Die Datenbank „{ $base }“ wurde exportiert: { $accounts ->
        [one] ein Konto
       *[other] { $accounts } Konten
    }, { $operations ->
        [one] eine Buchung
       *[other] { $operations } Buchungen
    }.
base-export-done-replacements = { $count ->
        [one] Ein Zeichen wurde in den CSV-Dateien ersetzt.
       *[other] { $count } Zeichen wurden in den CSV-Dateien ersetzt.
    }
base-export-done-controls = { $count ->
        [one] { $count } Steuerzeichen, das dieses Format nicht enthalten kann, wurde durch „�“ ersetzt.
       *[other] { $count } Steuerzeichen, die dieses Format nicht enthalten kann, wurden durch „�“ ersetzt.
    }
base-export-done-excel-cut = { $count ->
        [one] { $count } Text war länger als 32.767 Zeichen, die Grenze von Excel: Er wurde in der Arbeitsmappe gekürzt. Die anderen Formate behalten ihn vollständig.
       *[other] { $count } Texte waren länger als 32.767 Zeichen, die Grenze von Excel: Sie wurden in der Arbeitsmappe gekürzt. Die anderen Formate behalten sie vollständig.
    }
base-export-done-anomalies = { $count ->
        [one] Ein unlesbarer Wert wurde unverändert übernommen.
       *[other] { $count } unlesbare Werte wurden unverändert übernommen.
    }
base-export-done-planned = { $count ->
        [one] Eine geplante Buchung wurde ausgelassen.
       *[other] { $count } geplante Buchungen wurden ausgelassen.
    }
base-export-done-undated = { $count ->
        [one] Eine Buchung ohne Datum wurde ausgelassen.
       *[other] { $count } Buchungen ohne Datum wurden ausgelassen.
    }
base-export-done-adjusted = { $count ->
        [one] Ein Wert wurde an das Format angepasst.
       *[other] { $count } Werte wurden an das Format angepasst.
    }
base-export-too-old = Diese Datenbank stammt aus einer älteren Version von Radinus. Öffnen Sie sie zuerst einmal in Radinus, das sie aktualisiert, und exportieren Sie sie dann.
base-export-too-recent = Diese Datenbank wurde mit einer neueren Version von Radinus gespeichert. Aktualisieren Sie Radinus, um sie zu exportieren.
base-export-not-radinus = Diese Datei ist keine Radinus-Datenbank.
base-export-failed = Der Export konnte nicht durchgeführt werden: { $reason }

## Das Menü Extras des Datenbankfensters nennt die Datenbank (Fabrice, 19.10.2026).
databases-tools-selected = Ausgewählte Datenbank: „{ $base }“
databases-tools-none = Keine Datenbank ausgewählt
menu-tools-backup = Datenbank „{ $base }“ sichern…
menu-tools-backup-none = Ausgewählte Datenbank sichern…
menu-tools-restore = Datenbank „{ $base }“ wiederherstellen…
menu-tools-restore-none = Ausgewählte Datenbank wiederherstellen…
menu-tools-repair = Datenbank „{ $base }“ reparieren und optimieren…
menu-tools-repair-none = Ausgewählte Datenbank reparieren und optimieren…

# « Rechercher des mises à jour » (menu Divers, P-83).
window-updates-title = Nach Updates suchen
updates-heading = Radinus-Updates
updates-installed = Installierte Version
updates-system = Ihr System
updates-published = Auf radinus.fr veröffentlichte Version
updates-checking = Suche läuft…
updates-newer = Eine neue Version von Radinus ist verfügbar.
updates-current = Radinus ist auf dem neuesten Stand.
updates-no-build = Für Ihr System ist keine Version verfügbar.
updates-unknown-install = Radinus kann nicht sicher bestimmen, welche Datei zu Ihnen passt. Die Download-Seite führt alle auf.
updates-unavailable = Die Update-Suche ist derzeit nicht verfügbar. Bitte versuchen Sie es später erneut.
updates-unknown-service = Der Update-Dienst hat sich geändert. Bitte sehen Sie auf der Download-Seite nach.
updates-warning = Achtung: Die installierte Version sollte nicht verwendet werden.
updates-recommended = Empfohlene Version
updates-message-title = Nachricht von radinus.fr
updates-portable = Radinus läuft im portablen Modus: Aktualisieren Sie über die Download-Seite.
updates-download = Herunterladen
updates-open-page = Download-Seite öffnen
updates-retry = Erneut prüfen
updates-cancel = Abbrechen
updates-backup-question = Sichern Sie Ihre Konten, bevor Sie eine neue Version installieren. Jetzt herunterladen?
updates-downloading = Wird heruntergeladen…
updates-downloaded = Die Datei wurde heruntergeladen und geprüft. Beenden Sie Radinus, bevor Sie die Installation starten.
updates-show-file = Datei anzeigen
updates-download-failed = Der Download ist fehlgeschlagen. Bitte versuchen Sie es später erneut.
updates-corrupt = Die empfangene Datei ist fehlerhaft und wurde gelöscht. Bitte versuchen Sie es später erneut.
updates-cancelled = Download abgebrochen.
updates-disk = Die Datei konnte nicht im Ordner „Downloads“ gespeichert werden.
updates-table-title = Auf radinus.fr verfügbare Versionen
updates-column-system = System
updates-column-architecture = Architektur
updates-column-version = Version
updates-column-size = Größe
updates-column-date = Datum
updates-yours = Ihr System
updates-system-unknown = Unbekannt
updates-privacy = Es werden keine Daten an radinus.fr gesendet: Der Vergleich erfolgt auf Ihrem Computer.

# --- F49 — Tobacco and vaping (22/12/2026) ---
menu-tools-tobacco = Tabak und Vapen
window-tobacco-title = Tabak und Vapen
tobacco-tab-tobacco = Tabak
tobacco-field-kind = Produkt
tobacco-kind-cigarettes = Zigaretten in Schachteln
tobacco-kind-rolling = Dreh- oder Stopftabak
tobacco-field-price = Preis
tobacco-field-packaging = Für
tobacco-packaging-pack = eine Schachtel
tobacco-packaging-carton = eine Stange mit 10 Schachteln
tobacco-field-per-pack = Zigaretten pro Schachtel
tobacco-field-extras = Blättchen, Filter und Hülsen, pro Monat
tobacco-today-title = Heute
tobacco-goal-title = Mein Ziel
tobacco-field-count = Verbrauch
tobacco-unit-cigarettes-day = Zigaretten pro Tag
tobacco-unit-packs-day = Schachteln pro Tag
tobacco-unit-cigarettes-week = Zigaretten pro Woche
tobacco-unit-packs-week = Schachteln pro Woche
tobacco-field-lasts = Eine Packung reicht
tobacco-unit-days = Tage
tobacco-field-goal = Ich möchte
tobacco-goal-same = nichts ändern
tobacco-goal-stop = aufhören
tobacco-goal-pace = meinen Verbrauch ändern
tobacco-add-line = Zeile hinzufügen
tobacco-remove-line = Diese Zeile löschen
tobacco-empty = Geben Sie Ihren Verbrauch und Ihren Preis ein: Hier erscheint dann, was es kostet.
tobacco-saving = Ersparnis
tobacco-extra-cost = Mehrausgabe
tobacco-line-year = { $amount } pro Jahr
tobacco-note = Ein Jahr hat 365 Tage, ein Monat ist ein Zwölftel davon. Blättchen, Filter und Hülsen richten sich nach dem Verbrauch: halb so viel Tabak, halb so viele Blättchen.
tobacco-invalid-price = Bitte geben Sie einen Preis über null ein.
tobacco-invalid-count = Bitte geben Sie eine Menge von 0 bis 1 000 ein.
tobacco-invalid-per-pack = Bitte geben Sie eine ganze Zahl von Zigaretten pro Schachtel ein, von 1 bis 1 000.
tobacco-invalid-lasts = Bitte geben Sie eine Dauer über null ein, höchstens 1 000 Tage.
tobacco-invalid-extras = Bitte geben Sie einen positiven Betrag oder nichts ein.
tobacco-tab-vaping = Vapen
tobacco-kind-liquid = Liquid
tobacco-kind-coils = Verdampferköpfe
tobacco-field-duration = Ein Kauf reicht
tobacco-vaping-hint = Sie vapen noch nicht? Lassen Sie „Heute“ leer und geben Sie nur Ihr Ziel ein.
tobacco-device-title = Erstanschaffung
tobacco-device-hint = Die E-Zigarette selbst, falls Sie sie noch kaufen müssen. Sie zählt nur einmal und nicht in den Beträgen unten.
tobacco-payback = Erstanschaffung von { $amount }: durch die Ersparnis am { $date } ausgeglichen.
tobacco-payback-never = Erstanschaffung von { $amount }: Die Ersparnis gleicht sie in zehn Jahren nicht aus.
tobacco-invalid-device = Bitte geben Sie für die Erstanschaffung einen positiven Betrag oder nichts ein.
tobacco-household = Haushalt
tobacco-person = Person { $rank }
tobacco-field-person = Person
tobacco-add-person = Person hinzufügen
tobacco-remove-person = Diese Person entfernen
tobacco-remove-person-question = Beim Entfernen dieser Person werden auch ihre Zeilen gelöscht. Fortfahren?
tobacco-scope-household = Ganzer Haushalt
tobacco-field-scope = Ergebnis für
tobacco-people-title = Pro Person, im Jahr
tobacco-add-rise = Preiserhöhung hinzufügen
tobacco-field-from = Ab dem
tobacco-field-new-price = Neuer Preis
tobacco-remove-rise = Diese Erhöhung löschen
tobacco-spread-rise = Auf die anderen Zeilen anwenden
tobacco-spread-rise-hint = Derselbe Prozentsatz, zum selben Datum, für die anderen Zeilen der Registerkarte.
tobacco-yearly-rise = Danach angenommene Preiserhöhung, pro Jahr
tobacco-rise-effect = { $rest } bis zum 31. Dezember { $year }, { $full } über ein ganzes Jahr.
tobacco-rise-total = Alle Erhöhungen { $year }: { $rest } bis zum 31. Dezember, { $full } über ein ganzes Jahr.
tobacco-same-budget = Für dasselbe Budget: { $value } { $unit }.
tobacco-same-budget-lasts = Für dasselbe Budget müsste ein Kauf { $value } Tage reichen.
tobacco-invalid-rise = Bitte geben Sie ein gültiges Datum und nur eine Erhöhung pro Tag ein.
tobacco-invalid-yearly-rise = Bitte geben Sie einen Prozentsatz von 0 bis 100 ein.
tobacco-chart-title = Was es mit der Zeit kostet
tobacco-chart-hint = Die Ausgaben summieren sich ab dem Tag der Studie, einschließlich Preiserhöhungen und Erstanschaffung.
tobacco-field-start = Tag der Studie
tobacco-legend-today = wenn ich so weitermache
tobacco-legend-goal = mit meinem Ziel
tobacco-headline-saved = Nach { $years }, mit Ihrem Ziel: { $amount } gespart.
tobacco-headline-more = Nach { $years }, mit Ihrem Ziel: { $amount } mehr ausgegeben.
tobacco-headline-spent = Nach { $years }, wenn sich nichts ändert: { $amount } ausgegeben.
tobacco-since = Seit dem { $date }: { $amount } gespart, wenn Sie Ihr Ziel eingehalten haben.
tobacco-invalid-start = Bitte geben Sie für den Tag der Studie ein Datum zwischen 2000 und 2100 ein.
tobacco-open = Studie öffnen…
tobacco-save = Studie speichern…
tobacco-file-filter = Studie Tabak und Vapen
tobacco-replace-question = Das Öffnen dieser Studie ersetzt, was im Fenster eingegeben ist. Fortfahren?
tobacco-file-saved = Studie gespeichert: { $file }
tobacco-file-opened = Studie geöffnet: { $file }
tobacco-file-not-study = Diese Datei ist keine Radinus-Studie „Tabak und Vapen“.
tobacco-file-too-recent = Diese Studie stammt aus einer neueren Version von Radinus: Aktualisieren Sie Radinus, um sie zu öffnen.
tobacco-pace-lasts = ein Kauf alle { $value } Tage
tobacco-report-lines = Ihr Verbrauch
tobacco-report-rises = Die Preiserhöhungen
tobacco-report-note = Eine Berechnung mit Ihren Zahlen und Ihren Preisen, kein Versprechen.

# --- F50 — My regular expenses (22/12/2026) ---
menu-tools-regular = Meine regelmäßigen Ausgaben
window-regular-title = Meine regelmäßigen Ausgaben
regular-accounts-hint = Haken Sie die zu untersuchenden Konten an. Überweisungen zwischen Ihren Konten sind keine Ausgaben: Sie zählen nicht.
regular-history = Untersuchter Zeitraum
regular-months = { $months } Monate
regular-history-hint = In fünfundzwanzig Monaten kommt eine jährliche Zahlung zweimal vor.
regular-short = Diese Konten haben weniger als ein Jahr Verlauf: Jährliche Ausgaben können nicht erkannt werden.
regular-none = Keine regelmäßige Ausgabe gefunden. Haken Sie andere Konten an oder fügen Sie selbst eine Ausgabe hinzu.
regular-no-account = Haken Sie mindestens ein Konto an.
regular-table-title = Was von selbst abgeht
regular-table-hint = Ordnen Sie jede Ausgabe ein: Nur Sie wissen, ob Sie darauf verzichten können. Klicken Sie auf einen Namen, um die Zahlungen zu sehen.
regular-column-name = Ausgabe
regular-column-amount = Betrag
regular-column-family = Gruppe
regular-column-choice = Meine Wahl
regular-rhythm-weekly = jede Woche
regular-rhythm-monthly = jeden Monat
regular-rhythm-two-months = alle zwei Monate
regular-rhythm-quarterly = jedes Quartal
regular-rhythm-half-yearly = jedes Halbjahr
regular-rhythm-yearly = jedes Jahr
regular-family-none = Einzuordnen
regular-family-stop = Darauf kann ich verzichten
regular-family-cheaper = Das bekomme ich günstiger
regular-family-fixed = Kurzfristig nicht zu ändern
regular-stop = Ich höre auf
regular-hoped = Erhoffter Preis
regular-variable = im Durchschnitt
regular-next = nächste um den { $date }
regular-stopped = Beendet? Letzte Zahlung am { $date }
regular-periodic = bereits eine wiederkehrende Buchung
regular-hide = Aus der Liste entfernen
regular-hidden = Entfernte Zeilen: { $count }
regular-restore-all = Alle wiederherstellen
regular-add = Ausgabe hinzufügen
regular-manual = von Ihnen hinzugefügt
regular-manual-name = Name der Ausgabe
regular-total = Summe
regular-monthly = { $amount } pro Monat
regular-invalid-amount = Bitte geben Sie einen Betrag über null ein.
regular-headline = Mit Ihrer Wahl: { $month } pro Monat gespart, { $year } pro Jahr.
regular-headline-more = Mit Ihrer Wahl: { $month } pro Monat mehr ausgegeben, { $year } pro Jahr.
regular-headline-none = Ordnen Sie Ihre Ausgaben ein und sagen Sie dann, was Sie beenden oder günstiger bezahlen möchten.
regular-chart-title = Ein Jahr zurück, ein Jahr voraus
regular-chart-hint = Links, was tatsächlich Tag für Tag bezahlt wurde. Rechts, was das kommende Jahr kosten würde, ohne und mit Ihrer Wahl.
regular-legend-past = bereits bezahlt
regular-legend-goal = mit meiner Wahl
regular-payments-title = Zahlungen von „{ $name }“
regular-show-study = Zurück zur ganzen Studie
regular-file-filter = Studie der regelmäßigen Ausgaben
regular-file-not-study = Diese Datei ist keine Radinus-Studie „Meine regelmäßigen Ausgaben“.
regular-note = Die Kosten eines Jahres gehen vom zuletzt gezahlten Betrag aus oder, wenn der Betrag schwankt, von den Zahlungen des letzten Jahres. Radinus ändert keine Buchung.
regular-column-remove = Entfernen
regular-restore = Wiederherstellen
regular-bin-hint = Das Entfernen einer Zeile ändert nichts an Ihren Konten: Sie verlässt nur diese Studie.
quick-from-history = Aus dem Verlauf ableiten
quick-history-question = Einige der ausgewählten Zeilen sind bereits eingeordnet. „Ergänzen“ füllt nur die leeren Felder. „Ersetzen“ ändert auch die anderen, wenn der Verlauf eine Antwort hat.
quick-history-complete = Ergänzen
quick-history-replace = Ersetzen
quick-history-cell = Aus dem Verlauf abgeleitet, noch nicht gespeichert
preferences-leaf-history = Einordnung nach dem Verlauf
preferences-field-history-scope = Wo suchen:
preferences-history-scope-all = Alle Konten
preferences-history-scope-open-first = Zuerst das geöffnete Konto
preferences-history-scope-open-only = Nur das geöffnete Konto
preferences-history-scope-help = „Zuerst das geöffnete Konto“: Die anderen Konten werden nur befragt, wenn dieses keine Antwort hat.
preferences-field-history-doubt = Bei mehreren Antworten:
preferences-history-doubt-frequent = Die häufigste Einordnung
preferences-history-doubt-recent = Die neueste Einordnung
preferences-history-doubt-nothing = Nichts vorschlagen
preferences-history-doubt-help = Was zu tun ist, wenn Buchungen mit demselben Namen verschieden eingeordnet wurden. Bei gleicher Häufigkeit gilt die neueste.
preferences-field-history-names = Ähnlichkeit der Namen:
preferences-history-names-nearest = Gleicher Name, sonst der ähnlichste
preferences-history-names-same = Nur der gleiche Name
preferences-history-names-help = Die Namen werden ohne Datumsangaben, Nummern und Bankwörter verglichen.
preferences-field-history-years = Wie weit zurück:
preferences-history-years-all = Der gesamte Verlauf
preferences-history-years-help = Der Zeitraum wird um das Datum der einzuordnenden Buchung gerechnet, davor und danach, nicht ab heute.
preferences-history-hint = Diese Einstellungen gelten für „Aus dem Verlauf ableiten“ im Fenster „Schnelle Klassifizierung der Buchungen“, unabhängig von der geöffneten Datenbank.
preferences-history-years-1 = 1 Jahr
preferences-history-years-2 = 2 Jahre
preferences-history-years-3 = 3 Jahre
preferences-history-years-4 = 4 Jahre
preferences-history-years-5 = 5 Jahre
quick-deduced = { $count ->
    [one] 1 Buchung nach dem Verlauf eingeordnet.
   *[other] { $count } Buchungen nach dem Verlauf eingeordnet.
}
quick-deduced-silent = { $count ->
    [one] 1 ohne Antwort.
   *[other] { $count } ohne Antwort.
}
quick-deduced-nothing = Nichts hat sich geändert: Diese Zeilen tragen bereits, was der Verlauf sagt.
operations-from-history = Einordnung aus dem Verlauf ableiten
operations-history-question = Die ausgewählten Buchungen nach dem Verlauf einordnen? Die Einordnung wird sofort gespeichert.
operations-history-many = Sie haben { $count } Buchungen ausgewählt, das sind viele. Möchten Sie ihre Einordnung wirklich ändern? Sie wird sofort gespeichert.
goal-hover-range = Zwischen { $low } und { $high }, je nach Monat
goal-hover-current = Bei Ihrem jetzigen Tempo
charts-open = Diagramme anzeigen
charts-share-spending = Wohin geht das Geld?
charts-share-earning = Woher kommt das Geld?
charts-ranking-title = Die Rangliste
charts-year-title = Der Verlauf des Jahres
charts-show-all = Alles anzeigen
charts-hint = Fahren Sie mit der Maus über ein Diagramm, um die Werte zu lesen. Klicken Sie auf ein Element, um es im ganzen Fenster zu verfolgen.
charts-steps-title = { $kind ->
    [day] Tag für Tag
    [week] Woche für Woche
    [year] Jahr für Jahr
   *[month] Monat für Monat
}
charts-steps-of = { $kind ->
    [day] { $label }, Tag für Tag
    [week] { $label }, Woche für Woche
    [year] { $label }, Jahr für Jahr
   *[month] { $label }, Monat für Monat
}
charts-others = Übrige ({ $count })
charts-average = Durchschnitt: { $amount }
charts-difference = Differenz
charts-average-spending = { $kind ->
    [day] Ausgaben im Tagesdurchschnitt
    [week] Ausgaben im Wochendurchschnitt
    [year] Ausgaben im Jahresdurchschnitt
   *[month] Ausgaben im Monatsdurchschnitt
}
charts-no-spending = Keine Ausgaben in diesem Jahr.
charts-no-earning = Keine Einnahmen in diesem Jahr.
window-charts-title = Diagramme — { window-statistics-title }
charts-unclassified = Diese Buchungen in den Diagrammen ein- oder ausblenden
cube-open = 3D-Ansicht öffnen
cube-all = Alles
cube-hint = Ziehen dreht den Würfel, das Mausrad zoomt, ein Doppelklick stellt die Anfangsansicht wieder her. Zeigen Sie auf einen Balken, um seinen Betrag zu lesen, klicken Sie darauf, um seiner Reihe zu folgen.
cube-nothing = In diesem Jahr gibt es nichts anzuzeigen.
window-cube-title = 3D-Ansicht — { window-statistics-title }
charts-period-title = Der Verlauf des Zeitraums
charts-subject = Ansicht nach
charts-period-no-spending = Keine Ausgaben in diesem Zeitraum.
charts-period-no-earning = Keine Einnahmen in diesem Zeitraum.
window-period-charts-title = Diagramme — { menu-statistics-balance-analysis }
cube-period-nothing = In diesem Zeitraum gibt es nichts anzuzeigen.
window-period-cube-title = 3D-Ansicht — { menu-statistics-balance-analysis }

initial-category-1 = Lebensmittel
initial-category-2 = Versicherung
initial-category-3 = Heimwerken
initial-category-4 = Geschenke
initial-category-5 = Friseur
initial-category-6 = Internetanschluss
initial-category-7 = Persönliche Ausgaben
initial-category-8 = Verschiedenes
initial-category-9 = Spenden
initial-category-10 = Drogerie
initial-category-11 = Wasser
initial-category-12 = Strom oder Gas
initial-category-13 = Kredite
initial-category-14 = Fahrzeugwartung
initial-category-15 = Sparen
initial-category-16 = Kraftstoff
initial-category-17 = Gerichtskosten
initial-category-18 = Bankgebühren
initial-category-19 = Porto
initial-category-20 = Steuern
initial-category-21 = Computer
initial-category-22 = Zinsen
initial-category-23 = Garten
initial-category-24 = Bücher und Zeitungen
initial-category-25 = Fahrzeugmiete
initial-category-26 = Wohnen
initial-category-27 = Freizeit und Veranstaltungen
initial-category-28 = Möbel
initial-category-29 = Krankenversicherung
initial-category-30 = Parken
initial-category-31 = Maut
initial-category-32 = Unterhalt
initial-category-33 = Invalidenrente
initial-category-34 = Altersrente
initial-category-35 = Restaurants
initial-category-36 = Mieteinnahmen
initial-category-37 = Gehalt
initial-category-38 = Gesundheit
initial-category-39 = Sport
initial-category-40 = Telefon
initial-category-41 = Gebührenmarke
initial-category-42 = Verkehrsmittel
initial-category-43 = Urlaub
initial-category-44 = Tierarzt
initial-category-45 = Kleidung
initial-budget-line-1 = Alltag
initial-budget-line-2 = Versicherungen
initial-budget-line-3 = Verschiedenes
initial-budget-line-4 = Fahrzeuge
initial-budget-line-5 = Wohnen
initial-budget-line-6 = Finanzen
initial-budget-line-7 = Steuern
initial-budget-line-8 = Freizeit
initial-budget-line-9 = Einnahmen
initial-budget-line-10 = Gesundheit
initial-payment-mode-1 = Bankkarte
initial-payment-mode-2 = Scheck
initial-payment-mode-3 = Bargeld
initial-payment-mode-4 = Lastschrift
initial-payment-mode-5 = Einzahlung
initial-payment-mode-6 = Barabhebung
initial-payment-mode-7 = Zahlschein
initial-payment-mode-8 = Überweisung
initial-assignment-1 = Herr
initial-assignment-2 = Frau
initial-assignment-3 = Kinder
initial-assignment-4 = Familie
initial-assignment-5 = Haus
initial-assignment-6 = Auto
initial-assignment-7 = Haustiere
cheque-status-1 = Noch nicht verwendet
cheque-status-2 = Ausgestellt
cheque-status-3 = Zum Einzug eingereicht
cheque-status-4 = In Einzug
cheque-status-5 = Bezahlt / Verrechnet
cheque-status-6 = Abgelehnt / Unbezahlt
cheque-status-7 = Gesperrt
cheque-status-8 = Storniert / Vernichtet
cheque-status-9 = Verjährt
cheque-status-10 = Verloren / Gestohlen
cheque-status-11 = Strittig
cheque-status-12 = Duplikat ausgestellt
cheque-status-13 = Zurückgegeben
cheque-status-14 = Unbekannt
cheque-status-15 = Sonstiges
account-type-1 = Girokonto
account-type-6 = Sparkonto
account-type-10 = Festgeldkonto
account-type-11 = Sonstige

date-format = %d.%m.%Y
date-format-short = %d.%m.
preferences-leaf-dates = Datumsformat
preferences-field-dates = Datum:
preferences-dates-language = Je nach Sprache
preferences-dates-hint = Gilt für den Bildschirm, die Berichte und exportierte Tabellen. Ihre Datenbank, Ihre Sicherungen und Ihre Bankdateien ändern sich nicht. Bei 12/31/2026 steht in exportierten Tabellen 2026-12-31, damit Tag und Monat nie verwechselt werden. Die Felder zur Datumseingabe richten sich nach Ihrem Computer.
