//! Native macOS menu bar for Radinus.
//!
//! Phase 0 only needs the seven menus and their entries to *exist*, in the
//! right structure and order — see 01_CAHIER_DES_CHARGES.md §6 for the exact
//! entry list and its accelerators (Ctrl -> Cmd on macOS). Les entrées sont
//! branchées une à une au fil des phases ; celles dont la fenêtre n'existe
//! pas encore restent grisées.
//!
//! **Toute étiquette vient de Fluent** (règle de l'auteur, 25/07/2026). La
//! barre est bâtie au démarrage dans la langue que déclare la base ouverte,
//! et **refaite entière** quand l'utilisateur change de langue : une entrée de
//! menu ne se renomme pas, elle se refait.
//!
//! **La langue ne se choisit plus ici** (Fabrice, 03/08/2026 : « elle fait
//! doublon avec les préférences ») : elle se règle en F39, feuille « Langue »,
//! qui appelle `switch_language` ci-dessous. Un seul chemin.
//!
//! **The Nomenclatures menu is live**: its seven first entries each open
//! their own list (F11). They share one page, told which nomenclature it is
//! working on — see `windows.rs`. The eighth, "Modèles d'opérations", stays
//! inert: its window belongs to phase 10.

use radinus_core::i18n::{self, Language};
use radinus_core::nomenclatures::{Nomenclature, ALL};
use radinus_core::statistics::{Axis, AXES};
use tauri::menu::{Menu, MenuItem, PredefinedMenuItem, Submenu};
use tauri::{AppHandle, Emitter, Manager, Runtime};
use tauri_plugin_dialog::{DialogExt, MessageDialogButtons, MessageDialogKind};

/// Menu id of a nomenclature entry: its key, prefixed so nothing else can
/// collide with it.
fn item_id(kind: Nomenclature) -> String {
    format!("nomenclature:{}", kind.key())
}

/// The two entries of the Comptes menu whose window exists (phase 4).
pub const ACCOUNTS_ITEM_ID: &str = "accounts-manage";
pub const BALANCES_ITEM_ID: &str = "accounts-balances";
/// « Préférences… » (F39, phase 17 ter) — **la seule entrée de ce menu qui
/// règle quelque chose**.
///
/// « Choix de la langue » y était encore le matin même ; Fabrice l'a retirée
/// le 03/08/2026, « elle fait doublon avec les préférences ». Son sous-menu à
/// cases, son préfixe d'identifiant et la branche d'écoute qui le décodait
/// sont partis avec elle : ils n'existaient que pour lui.
pub const PREFERENCES_ITEM_ID: &str = "settings-preferences";

/// Les quatre entrées du menu Divers (03/08/2026). Elles annonçaient toutes
/// quelque chose et ne faisaient rien ; elles font désormais ce qu'elles
/// disent. **La calculatrice n'existe pas sous Linux** — voir
/// `system::open_calculator`, elle y est masquée et non grisée.
#[cfg(any(target_os = "macos", target_os = "windows"))]
pub const CALCULATOR_ITEM_ID: &str = "misc-calculator";
pub const WEBSITE_ITEM_ID: &str = "misc-website";
/// « Rechercher des mises à jour » (Fabrice, 22/12/2026), juste sous le site.
pub const UPDATES_ITEM_ID: &str = "misc-updates";
/// **Grisée dans le snap** (Fabrice, 29/12/2026, P-95) : le Snap Store y met
/// Radinus à jour tout seul, et un `.deb` téléchargé n'y servirait à rien.
const UPDATES_ENABLED: bool = !cfg!(feature = "snap");
/// « Simulation de crédit » (Fabrice, 08/10/2026). D'abord dans Divers, sous
/// la calculatrice ; **déplacée le lendemain dans un menu à elle, Outils**,
/// inséré entre Nomenclatures et Paramètres (Fabrice, 09/10/2026). Elle
/// demande une base qui porte un compte — l'onglet « Puis-je le
/// rembourser ? » lit l'historique.
pub const LOAN_ITEM_ID: &str = "tools-loan-simulation";

/// « Consommation d'un appareil électrique » (Fabrice, 09/10/2026), dans
/// Outils sous la simulation de crédit. Son tarif est une préférence de la
/// base.
pub const APPLIANCE_ITEM_ID: &str = "tools-appliance-cost";

/// « Tabac et vapotage » (Fabrice, 22/12/2026), dans Outils sous la
/// consommation d'un appareil électrique. Il ne lit rien dans la base.
pub const TOBACCO_ITEM_ID: &str = "tools-tobacco";

/// « Mes dépenses régulières » (Fabrice, 22/12/2026), dans Outils avant « Et
/// si je réduisais… ? ». Il cherche dans les opérations des comptes.
pub const REGULAR_ITEM_ID: &str = "tools-regular";

/// « Mon matelas de sécurité » (Fabrice, 09/10/2026), dans Outils sous la
/// consommation d'un appareil électrique.
pub const CUSHION_ITEM_ID: &str = "tools-safety-cushion";

/// « Objectif Épargne » (Fabrice, 10/10/2026), dans Outils sous le matelas
/// de sécurité.
pub const GOAL_ITEM_ID: &str = "tools-savings-goal";

/// « Et si je réduisais… ? » (Fabrice, 10/10/2026), dans Outils sous
/// l'objectif d'épargne.
pub const CUT_ITEM_ID: &str = "tools-spending-cut";

/// « Préparer mes vacances » (Fabrice, 10/10/2026), dans Outils sous « Et si
/// je réduisais… ? ».
pub const HOLIDAY_ITEM_ID: &str = "tools-holiday";

/// « Carnet de ma voiture » (Fabrice, 10/10/2026), dans Outils sous
/// « Préparer mes vacances ».
pub const CAR_ITEM_ID: &str = "tools-car";

/// « Partager une dépense » (Fabrice, 11/10/2026, P-71), dans Outils sous le
/// carnet. **Toujours allumée** : l'outil ne lit rien dans la base (« oui on
/// peut utiliser l'outil sans base ouverte »).
pub const SHARING_ITEM_ID: &str = "tools-sharing";

/// « À propos de l'auteur » (menu Paramètres, 03/08/2026). Les deux autres
/// entrées de ce menu — l'historique et « À propos de Radinus » — restent
/// inertes : Fabrice a demandé qu'on s'en tienne là pour l'instant.
/// « Afficher la fenêtre principale » (menu Paramètres, 03/08/2026).
///
/// La fenêtre d'accueil n'est jamais détruite ni cachée par Radinus — mais
/// elle se réduit, et elle s'enterre sous les autres. Cette entrée la ramène
/// devant : montrée, désréduite, au premier plan. Les trois gestes, parce que
/// deux ne suffisent pas — une fenêtre réduite que l'on « montre » reste dans
/// le Dock.
/// « Se déconnecter de la base en cours » (Fabrice, 05/08/2026).
///
/// Elle referme la base et ramène le sélecteur, **sans quitter Radinus**. Elle
/// vit dans le menu Fichier, juste au-dessus de Quitter : ce sont deux gestes
/// de la même famille — on s'en va —, et celui-ci est le plus doux des deux.
///
/// Elle n'est vivante que si une base est ouverte, et elle ne demande **pas**
/// qu'il y ait un compte : une base vide dont on veut ressortir est exactement
/// le cas où l'on en a besoin.
pub const DISCONNECT_ITEM_ID: &str = "file-disconnect";

pub const SHOW_MAIN_ITEM_ID: &str = "settings-show-main";

pub const ABOUT_AUTHOR_ITEM_ID: &str = "settings-about-author";
/// « À propos de Radinus » (menu Paramètres, 03/08/2026). Seul l'historique
/// des versions reste inerte dans ce menu.
pub const ABOUT_RADINUS_ITEM_ID: &str = "settings-about-radinus";

/// « Licence d'utilisation » (menu Paramètres, 08/08/2026). It sits with the
/// two « À propos » entries because it answers the same kind of question —
/// what is this software — and not with the folders and the web site.
pub const LICENCE_ITEM_ID: &str = "settings-licence";
pub const DATABASE_FOLDER_ITEM_ID: &str = "misc-database-folder";
pub const APPLICATION_FOLDER_ITEM_ID: &str = "misc-application-folder";
/// « Accès au dossier contenant les pièces jointes » (Fabrice, 08/08/2026).
pub const ATTACHMENTS_FOLDER_ITEM_ID: &str = "misc-attachments-folder";
/// « Gestion des pièces jointes » (Fabrice, 08/08/2026).
pub const ATTACHMENTS_MANAGER_ITEM_ID: &str = "settings-attachments";

/// Le site de Radinus, celui du document 01 §6.
const WEBSITE: &str = "https://www.radinus.fr";
/// « Gérer les opérations d'un compte » — it asks which account first, through
/// the accounts list in its choosing mode (F06).
pub const OPERATIONS_ITEM_ID: &str = "accounts-operations";
/// « Classification rapide des opérations » (F05) — elle aussi demande
/// **un** compte d'abord, et un seul (règle de Fabrice, 27/07/2026). Elle
/// emprunte donc la même porte que la liste des opérations ; ce qui les
/// distingue voyage avec la question, sous le nom `target`.
pub const QUICK_CLASSIFY_ITEM_ID: &str = "accounts-quick-classify";
/// « Recherche des doublons » (29/10/2026) : un compte d'abord, comme la
/// classification rapide.
pub const DUPLICATES_ITEM_ID: &str = "accounts-duplicates";
/// « Importation de relevés bancaires » (F17) — elle aussi demande **un**
/// compte d'abord : on importe toujours dans un compte, jamais « quelque part ».
pub const IMPORT_ITEM_ID: &str = "file-import-statements";
/// « Importation de fichier Excel » (F34/F35, phase 13) — elle aussi passe par
/// le choix d'**un** compte : on importe toujours dans un compte. C'est la
/// première étape de la marche à suivre que Fabrice a dictée le 29/07/2026.
pub const IMPORT_EXCEL_ITEM_ID: &str = "file-import-excel";
/// « Importation de fichier JSON / XML » (Fabrice, 28/10/2026), juste sous
/// l'Excel : le même assistant, la même philosophie, le même choix d'un compte
/// d'abord.
pub const IMPORT_STRUCTURED_ITEM_ID: &str = "file-import-structured";
/// « Importation de fichier Money (MNY) » (Fabrice, 05/11/2026), juste sous le
/// JSON / XML : un compte d'abord, comme les autres imports.
pub const IMPORT_MNY_ITEM_ID: &str = "file-import-mny";
/// Les six statistiques. Chacune demande d'abord sur quels comptes la
/// calculer, par la liste des comptes dans son usage multi-comptes ; l'axe
/// voyage avec la question, et c'est le choix des comptes qui ouvrira la bonne.
///
/// L'identifiant de l'entrée porte la clef de l'axe, si bien qu'ajouter une
/// statistique un jour ne demandera pas d'ajouter une branche de plus ici.
/// « Gestion des chéquiers » (F13, ⌘F7) — **elle ne demande pas de compte**,
/// contrairement aux trois précédentes : ses colonnes NomCompte et Num Compte
/// ne serviraient à rien sur un seul compte (arbitrage de Fabrice, 28/07/2026).
pub const CHEQUEBOOKS_ITEM_ID: &str = "accounts-checkbooks";
/// « Gestion des opérations périodiques » (F38, ⌘F5) — **elle ne demande pas
/// de compte** : chaque règle porte le sien.
pub const RECURRING_ITEM_ID: &str = "accounts-recurring";
/// « Modèles d'opérations » — la huitième entrée du menu Nomenclatures, vivante
/// depuis la phase 10.
pub const TEMPLATES_ITEM_ID: &str = "nomenclatures-templates";
/// Les deux portes du budget — **deux entrées distinctes**, et non deux onglets
/// d'une même fenêtre (règle de Fabrice, 29/07/2026).
/// « Transférer un montant entre deux comptes » (F09, ⌘F6).
pub const TRANSFER_ITEM_ID: &str = "accounts-transfer";

// **Ce qui documentait le sous-menu « Base de données » s'arrête ici**, et
// les constantes qui allaient avec ont disparu avec lui le 04/08/2026 :
// sauvegarder, restaurer, réparer et consulter le journal sont passés au menu
// « Outils » de la fenêtre de gestion des bases, où ils portent sur la base
// *sélectionnée* et non plus sur la base ouverte ; « Gestion de base de
// données… » était devenue un doublon de la procédure de démarrage ; et
// « Tout supprimer ! » avait été retirée la veille — le sélecteur sait
// supprimer une base en l'envoyant à la corbeille, avec ses pièces jointes.
// Le raisonnement complet est en P-30 de `docs/Decisions.md` ; ces deux
// paragraphes ne décrivaient plus rien.

/// F32 — l'édition et l'impression du relevé d'identité bancaire (phase 15).
/// Comme les autres fenêtres portant sur un compte unique, elle passe par la
/// liste des comptes en mode choix.
pub const BANK_DETAILS_ITEM_ID: &str = "accounts-bank-details";
pub const BUDGET_ENTRY_ITEM_ID: &str = "budget-entry";
pub const BUDGET_CONTROL_ITEM_ID: &str = "budget-control";
pub const DASHBOARD_ITEM_ID: &str = "statistics-dashboard";

/// **Bilan croisé** (F39, demande de Fabrice du 25/08/2026) : la dernière
/// entrée du menu Statistiques, après le tableau de bord.
pub const CROSSED_BALANCE_ITEM_ID: &str = "statistics-crossed-balance";
pub const CURVES_ITEM_ID: &str = "statistics-curves";

/// **Analyse Évolution du solde** (F40, Fabrice, 05/10/2026) : « dans le menu
/// Statistiques général elle sera en dessous de Graphique Évolution Solde ».
/// Sans raccourci, comme convenu.
pub const ANALYSIS_ITEM_ID: &str = "statistics-balance-analysis";

fn statistics_item_id(axis: Axis) -> String {
    format!("statistics-by:{}", axis.key())
}

// ------------------------------------------------------------------------
// Les raccourcis clavier
// ------------------------------------------------------------------------

/// **Les dix raccourcis fixes du menu, écrits une seule fois.**
///
/// `build` les pose sur les entrées, et [`shortcut_table`] les traduit pour les
/// fenêtres : deux lectures d'une même liste, jamais deux listes.
///
/// **`CmdOrCtrl` et non `Cmd`** (dossier de portage du 05/08/2026, §5.1).
/// `muda` traduit « CMD » par META, et META sous Windows est **la touche
/// Windows** : `Cmd+I` y ouvrait les Paramètres de Windows, `Cmd+G` la barre de
/// jeu Xbox, `Cmd+T` la barre des tâches. `CmdOrCtrl` devient ⌘ sur macOS et
/// Ctrl ailleurs — **rien ne change sur le Mac**, et Windows retrouve les
/// raccourcis Ctrl que Radinus 1.9.3 avait toujours eus. Il n'y avait aucun jeu
/// de touches à inventer : seulement à écrire ce que l'en-tête de ce fichier
/// annonçait depuis le premier jour.
const ACCELERATORS: &[(&str, &str)] = &[
    (IMPORT_ITEM_ID, "CmdOrCtrl+I"),
    (ACCOUNTS_ITEM_ID, "CmdOrCtrl+F1"),
    (BALANCES_ITEM_ID, "CmdOrCtrl+F2"),
    (OPERATIONS_ITEM_ID, "CmdOrCtrl+F3"),
    (QUICK_CLASSIFY_ITEM_ID, "CmdOrCtrl+F4"),
    (RECURRING_ITEM_ID, "CmdOrCtrl+F5"),
    (TRANSFER_ITEM_ID, "CmdOrCtrl+F6"),
    (CHEQUEBOOKS_ITEM_ID, "CmdOrCtrl+F7"),
    (CURVES_ITEM_ID, "CmdOrCtrl+G"),
    (DASHBOARD_ITEM_ID, "CmdOrCtrl+T"),
    // Le bilan croisé prend la suite des sept statistiques, dont les
    // raccourcis sont ⌘⇧1 à ⌘⇧7 : il est le huitième de la même famille.
    //
    // **Il portait ⌘⇧7 jusqu'au 03/10/2026.** La statistique par vérification
    // est venue se placer avant lui dans le menu, et Fabrice a préféré
    // renuméroter — « je n'ai pas encore publié » — pour que les chiffres
    // suivent l'ordre du menu plutôt que l'ordre d'arrivée.
    (CROSSED_BALANCE_ITEM_ID, "CmdOrCtrl+Shift+8"),
];

/// Le raccourci d'une entrée, ou rien si elle n'en porte pas.
fn accelerator(id: &str) -> Option<&'static str> {
    ACCELERATORS
        .iter()
        .find(|(item, _)| *item == id)
        .map(|(_, keys)| *keys)
}

/// Le raccourci de la statistique de rang `rank` — les sept sont calculées, pas
/// énumérées, comme les entrées qu'elles servent.
fn statistics_shortcut(rank: usize) -> String {
    format!("CmdOrCtrl+Shift+{}", rank + 1)
}

/// Une frappe qu'une fenêtre doit reconnaître.
///
/// `code` est la **position** de la touche au sens de `KeyboardEvent.code`, et
/// non le caractère produit : sur un clavier AZERTY, le « 1 » de la rangée du
/// haut ne s'obtient qu'avec Majuscule, et comparer le caractère ferait
/// répondre le raccourci sur une autre touche que celle qu'annonce le menu.
#[derive(serde::Serialize)]
pub struct Shortcut {
    /// L'identifiant de l'entrée de menu à déclencher.
    pub id: String,
    /// La valeur de `KeyboardEvent.code` attendue.
    pub code: String,
    /// Si la frappe demande Majuscule en plus de Ctrl.
    pub shift: bool,
}

/// Traduit la fin d'un accélérateur en `KeyboardEvent.code`.
///
/// **Compilée sous Windows seulement**, comme sa voisine : ailleurs la table
/// est vide et personne ne l'appelle. Sans ce `cfg`, le compilateur signale à
/// juste titre deux fonctions mortes — signalé par Fabrice le 08/08/2026.
#[cfg(target_os = "windows")]
fn code_of(key: &str) -> Option<String> {
    if key.len() == 1 {
        let letter = key.chars().next()?;
        if letter.is_ascii_alphabetic() {
            return Some(format!("Key{}", letter.to_ascii_uppercase()));
        }
        if letter.is_ascii_digit() {
            return Some(format!("Digit{letter}"));
        }
        return None;
    }
    // F1 à F12, écrites telles quelles des deux côtés.
    if key.starts_with('F') && key[1..].parse::<u8>().is_ok() {
        return Some(key.to_string());
    }
    None
}

#[cfg(target_os = "windows")]
fn shortcut_of(id: &str, accelerator: &str) -> Option<Shortcut> {
    let mut parts = accelerator.split('+').collect::<Vec<_>>();
    let key = parts.pop()?;
    Some(Shortcut {
        id: id.to_string(),
        code: code_of(key)?,
        shift: parts.iter().any(|part| part.eq_ignore_ascii_case("shift")),
    })
}

/// **Ce que les fenêtres doivent écouter, parce que le menu ne les entend
/// pas** (dossier de portage du 05/08/2026, §5.2).
///
/// Sous Windows, **aucune frappe faite dans une fenêtre de Radinus n'atteint la
/// table d'accélérateurs**. Tauri installe pourtant le nécessaire, mais son
/// crochet ne voit que les messages de la boucle de l'application, et les
/// frappes faites dans un WebView2 n'y passent pas : le moteur les traite dans
/// son propre processus, et `wry` ne pose aucun gestionnaire pour les lui
/// reprendre. Une application Tauri étant un webview de bord à bord, aucun
/// raccourci de menu ne peut fonctionner. C'est ouvert chez eux et sans
/// correctif (`wry#451`, `tauri#6365`).
///
/// D'où le partage : **la fenêtre écoute, Rust décide**. La fenêtre reconnaît
/// une frappe et rend un identifiant d'entrée ; c'est [`trigger`] qui juge si
/// cette entrée est active et qui l'exécute, par le chemin ordinaire.
///
/// **Vide partout sauf sous Windows**, et c'est essentiel : là où la barre
/// native entend, une fenêtre qui écouterait aussi déclencherait chaque entrée
/// **deux fois**. La décision reste dans le seul fichier qui connaît les
/// raccourcis, pas éparpillée dans quarante-et-une fenêtres.
///
/// **Pourquoi Windows seul, et pas « tout sauf macOS »** (arbitrage de Fabrice,
/// 08/08/2026, après qu'il eut demandé si Linux souffrirait du même mal) : la
/// panne diagnostiquée est celle de **WebView2**, qui traite les frappes dans
/// son propre processus sans que rien ne les lui reprenne. Sous Linux, `muda`
/// accroche un `AccelGroup` à la fenêtre et GTK examine ses accélérateurs avant
/// de passer la touche au widget qui a le focus : il est probable qu'ils y
/// fonctionnent nativement. On n'affirme donc que ce qui a été constaté. Si un
/// essai sous Linux montre un jour des raccourcis muets, il suffira d'élargir
/// ce `cfg` — un mot à changer, ici et sur les deux fonctions ci-dessus.
pub fn shortcut_table() -> Vec<Shortcut> {
    #[cfg(not(target_os = "windows"))]
    {
        Vec::new()
    }
    #[cfg(target_os = "windows")]
    {
        let mut table: Vec<Shortcut> = ACCELERATORS
            .iter()
            .filter_map(|(id, keys)| shortcut_of(id, keys))
            .collect();
        for (rank, axis) in AXES.iter().enumerate() {
            if let Some(shortcut) =
                shortcut_of(&statistics_item_id(*axis), &statistics_shortcut(rank))
            {
                table.push(shortcut);
            }
        }
        table
    }
}

/// L'entrée `id` est-elle active dans la barre en vigueur ?
///
/// ⚠ **`Menu::get` n'est pas récursif** : il ne regarde que ses enfants
/// directs, c'est-à-dire les sept sous-menus. La descente se fait donc ici.
///
/// **Et elle descend aussi loin qu'il le faut** : depuis le 08/08/2026, la
/// barre porte un sous-menu dans un sous-menu — « Paramètres › Accès dossiers
/// Radinus › … ». Une descente d'un seul niveau aurait rendu « non » pour ces
/// entrées-là. Aucune ne porte de raccourci aujourd'hui, mais un piège qui
/// n'attend qu'une ligne de plus pour se refermer n'est pas un piège qu'on
/// laisse.
///
/// Une barre introuvable répond « non » : mieux vaut un raccourci muet qu'un
/// raccourci qui agit sur une base fermée.
fn is_enabled<R: Runtime>(app: &AppHandle<R>, id: &str) -> bool {
    let bar = app
        .get_webview_window("main")
        .and_then(|main| main.menu())
        .or_else(|| app.menu());
    let Some(bar) = bar else {
        return false;
    };
    let Ok(items) = bar.items() else {
        return false;
    };
    enabled_among(&items, id).unwrap_or(false)
}

/// Cherche `id` dans ces entrées et dans tous leurs sous-menus.
///
/// Rend `None` quand l'entrée n'est nulle part — ce qui n'est pas la même chose
/// que « trouvée et grisée », et c'est pourquoi ce n'est pas un `bool`.
fn enabled_among<R: Runtime>(items: &[tauri::menu::MenuItemKind<R>], id: &str) -> Option<bool> {
    for kind in items {
        if let Some(item) = kind.as_menuitem()
            && item.id() == id
        {
            return Some(item.is_enabled().unwrap_or(false));
        }
        if let Some(submenu) = kind.as_submenu()
            && let Ok(children) = submenu.items()
            && let Some(found) = enabled_among(&children, id)
        {
            return Some(found);
        }
    }
    None
}

/// Exécute l'entrée `id` comme si l'utilisateur l'avait choisie à la souris.
///
/// **Aucune logique n'est redite** : on fabrique le `MenuEvent` que le système
/// aurait envoyé et on le confie à [`on_event`]. Les deux structures sont
/// publiques et à champ public — c'est ce qui évite de réécrire quarante
/// branches.
///
/// **Une entrée grisée ne se déclenche pas.** L'état est relu dans la barre en
/// vigueur à l'instant de la frappe, et non supposé : la moitié du menu est
/// éteinte tant qu'aucune base n'est ouverte.
pub fn trigger<R: Runtime>(app: &AppHandle<R>, id: &str) {
    if !is_enabled(app, id) {
        return;
    }
    on_event(
        app,
        tauri::menu::MenuEvent {
            id: tauri::menu::MenuId::new(id),
        },
    );
}

/// La clef Fluent de l'entrée de menu d'un axe.
pub(crate) fn statistics_menu_key(axis: Axis) -> &'static str {
    match axis {
        Axis::Category => "menu-statistics-by-category",
        Axis::Assignment => "menu-statistics-by-assignment",
        Axis::BudgetLine => "menu-statistics-by-budget-line",
        Axis::PaymentMode => "menu-statistics-by-payment-mode",
        Axis::Payee => "menu-statistics-by-payee",
        Axis::Project => "menu-statistics-by-project",
        Axis::Verification => "menu-statistics-by-verification",
    }
}

/// La langue dans laquelle le menu se bâtit — la même que partout ailleurs.
///
/// Elle demandait à la base ouverte, et à la configuration seulement si aucune
/// base ne l'était. Il n'y a plus qu'une source depuis le 03/08/2026 : le menu
/// et les fenêtres ne peuvent donc plus se contredire, ce qu'ils faisaient à
/// chaque ouverture de base.
fn menu_language<R: Runtime>(_app: &AppHandle<R>) -> Language {
    i18n::in_use()
}

/// Change la langue du logiciel, **tout de suite** (décision de Fabrice,
/// 01/08/2026).
///
/// Trois choses bougent, et dans cet ordre, parce qu'il compte :
///
/// 1. **la base**, parce que la langue est une donnée d'elle et non un réglage
///    d'interface rangé à côté : elle voyage avec la base et avec sa
///    sauvegarde. Le verrou est rendu aussitôt — la reconstruction du menu le
///    reprendra, et un verrou tenu deux fois est le figeage du 30/07/2026 ;
/// 2. **le dictionnaire de la nouvelle langue**, préparé avant que quoi que
///    ce soit ne le demande, pour que la barre de menus ne se reconstruise pas
///    en attendant l'analyse d'un fichier de soixante-dix-huit mille
///    caractères ;
/// 3. **la barre de menus, puis les fenêtres ouvertes**. La barre est
///    reconstruite entière : une entrée de menu ne se renomme pas, elle se
///    refait. Les fenêtres, elles, sont bâties une fois et jamais détruites —
///    on ne peut donc pas les reconstruire, on leur dit de se rhabiller, et
///    chacune redemande son vocabulaire et le repose sur ses étiquettes.
pub fn switch_language<R: Runtime>(app: &AppHandle<R>, code: i64) -> Result<(), String> {
    let language = Language::from_id(code);

    {
        let state = app
            .try_state::<crate::state::AppState>()
            .ok_or_else(|| "état non disponible".to_string())?;

        // **La langue s'écrit dans `settings/radinus_config.json`, et là
        // seulement** (décision de Fabrice, 03/08/2026). Elle appartient au
        // logiciel et non aux données : changer de base ou remonter une
        // sauvegarde ne doit pas changer la langue de quelqu'un.
        //
        // Cette écriture ne demande **aucune base ouverte**, et c'est une
        // réparation au passage : jusqu'ici elle passait par la base, si bien
        // que changer la langue depuis les Préférences avant d'avoir ouvert
        // une base échouait.
        let root = state.data_root.clone();
        let mut config =
            radinus_core::location::read_config(&root).map_err(|error| error.to_string())?;
        config.language = Some(language.tag().to_string());
        radinus_core::location::write_config(&root, &config).map_err(|error| error.to_string())?;

        // Et si une base est ouverte, on lui recopie la nouvelle langue —
        // une copie pour Radinus 1.9.3, que rien ici ne relira. L'échec est
        // toléré : la langue de l'utilisateur est déjà écrite là où elle
        // compte, et une base en lecture seule ne doit pas l'en empêcher.
        //
        // **Le résultat est nommé avant d'être ouvert**, et ce n'est pas une
        // coquetterie : écrit `if let Ok(conn) = state.database()`, le Result
        // temporaire vit jusqu'à la fin du bloc, donc plus longtemps que
        // `state` dont il emprunte la connexion, et le compilateur refuse.
        // Nommé, il se range avec les autres variables et s'efface avant lui.
        let held = state.database();
        if let Ok(conn) = &held {
            let _ = i18n::store_language(conn, language);
        }
        drop(held);
    } // le verrou repart ici, avant tout le reste.

    i18n::prepare(language);

    let menu = build(app).map_err(|error| error.to_string())?;
    install(app, menu).map_err(|error| error.to_string())?;

    // Chaque fenêtre ouverte se rhabille d'elle-même. On ne nomme personne :
    // une fenêtre ajoutée demain sera prévenue sans qu'on y pense.
    app.emit(LANGUAGE_CHANGED_EVENT, language.tag())
        .map_err(|error| error.to_string())?;
    Ok(())
}

/// **Pose la barre de menus là où ce système l'attend.**
///
/// `app.set_menu` est global, et ce mot ne veut pas dire la même chose des deux
/// côtés. Sur macOS la barre appartient à **l'application** : une seule, en haut
/// de l'écran, quelle que soit la fenêtre devant. Sur Windows et sous Linux elle
/// appartient à **chaque fenêtre**, et `set_menu` la recopie donc sur les
/// quarante-et-une — puis toute fenêtre créée ensuite en hérite. Radinus
/// s'affichait avec un menu général au-dessus de la liste des chèques
/// (dossier de portage du 05/08/2026, §2).
///
/// Fabrice le veut sur la seule fenêtre d'accueil, celle qui porte la devise.
/// Ailleurs qu'à macOS, la barre est donc posée sur `main` et sur personne
/// d'autre.
///
/// **Vérifié avant d'être écrit, dans les sources de Tauri** : `on_menu_event`
/// est un écouteur *global*, et chaque `MenuEvent` est distribué à tous les
/// écouteurs globaux quelle que soit la fenêtre qui porte la barre. Sans cette
/// vérification, le menu serait devenu inerte — plus laid encore que partout.
///
/// **Ce que ça coûte hors macOS** : une barre attachée à une fenêtre n'est
/// atteignable que quand cette fenêtre est devant. « Paramètres › Afficher la
/// fenêtre principale » est le chemin de retour, et il existait déjà.
pub fn install<R: Runtime>(app: &AppHandle<R>, menu: Menu<R>) -> tauri::Result<()> {
    #[cfg(target_os = "macos")]
    {
        app.set_menu(menu)?;
        Ok(())
    }
    #[cfg(not(target_os = "macos"))]
    {
        if let Some(main) = app.get_webview_window("main") {
            main.set_menu(menu)?;
        }
        Ok(())
    }
}

/// L'événement que reçoit toute fenêtre ouverte quand la langue change :
/// « redemande ton vocabulaire et repose-le ». Sa charge utile est
/// l'étiquette de la nouvelle langue, pour qu'une fenêtre puisse s'en servir
/// sans redemander.
pub const LANGUAGE_CHANGED_EVENT: &str = "language-changed";

/// Refait la barre de menus telle qu'elle doit être maintenant.
///
/// **Le premier compte allume la moitié du logiciel** (Fabrice, 04/08/2026), et
/// le dernier compte effacé la rééteint. La barre est bâtie une fois par
/// ouverture de base ; sans ce rappel, elle resterait grise jusqu'au prochain
/// lancement, et l'utilisateur qui vient de créer son compte croirait que rien
/// ne s'est passé.
///
/// **À appeler le verrou rendu.** Elle relit la base pour savoir s'il y a un
/// compte, et un verrou tenu deux fois est le figeage du 30/07/2026.
///
/// Une barre qui ne se refait pas n'est pas une raison d'échouer sur ce qu'on
/// venait de faire : le compte est créé, on le dit, et la barre se remettra
/// d'aplomb au prochain geste qui la reconstruit.
pub fn refresh<R: Runtime>(app: &AppHandle<R>) {
    match build(app) {
        Ok(menu) => {
            let _ = install(app, menu);
        }
        Err(error) => eprintln!("[radinus] Could not rebuild the menu bar: {error}"),
    }
}

pub fn build<R: Runtime>(app: &AppHandle<R>) -> tauri::Result<Menu<R>> {
    let language = menu_language(app);
    let t = |key: &str| i18n::text(language, key);

    // **Tant qu'aucune base n'est ouverte, presque tout est gris** (décision
    // de Fabrice, 04/08/2026). Radinus s'ouvre sur la liste des bases : avant
    // qu'on en ait désigné une, il n'y a ni compte, ni opération, ni budget —
    // et une entrée de menu qui s'allume sur rien est un piège, pas une
    // commodité.
    //
    // **Quatre choses restent vivantes**, et ce sont les seules qui ne
    // demandent pas de base : Quitter, « À propos de l'auteur », « À propos de
    // Radinus », et tout le menu Divers — la calculatrice, le site, les deux
    // dossiers.
    //
    // Les menus qui n'ont **que** des entrées à base sont éteints en entier :
    // Comptes, Statistiques, Budget, Nomenclatures. C'est plus franc qu'un
    // menu qui s'ouvre sur quatre lignes grises.
    //
    // **La barre se refait quand une base s'ouvre** — `connect_and_start` la
    // rebâtit déjà —, donc rien à réveiller ici : elle renaît allumée.
    let state = app.try_state::<crate::state::AppState>();
    let opened = state
        .as_ref()
        .map(|state| state.has_database())
        .unwrap_or(false);

    // **Une base sans compte bancaire n'ouvre presque rien non plus** (Fabrice,
    // 04/08/2026) : « le but est d'orienter l'utilisateur vers la création d'un
    // compte bancaire en priorité et qu'il ne se perde pas à explorer d'autres
    // options ». Sans compte il n'y a ni opération, ni solde, ni statistique,
    // ni budget — les fenêtres s'ouvriraient toutes sur du vide.
    //
    // Trois entrées de plus s'allument alors que la barre n'en avait que
    // quatre : **la gestion des comptes**, qui est la sortie, plus les
    // Préférences et l'affichage de la fenêtre principale, qui ne demandent
    // pas de compte.
    //
    // **Le verrou est pris ici et rendu tout de suite.** `switch_language` le
    // rend exprès avant de refaire la barre — « un verrou tenu deux fois est le
    // figeage du 30/07/2026 » —, et cette lecture-ci est celle qu'il avait
    // annoncée. Une base illisible répond « aucun compte » : la barre montre
    // alors la sortie plutôt que de tout allumer sur une base muette.
    let mut has_accounts = false;
    if opened
        && let Some(state) = state.as_ref()
        && let Ok(conn) = state.database()
    {
        has_accounts = radinus_core::accounts::any(&conn).unwrap_or(false);
    }
    // Le verrou repart ici, à la fin du `if`, avant qu'une seule entrée ne
    // soit bâtie.

    // Tout ce qui demande un compte : la base est ouverte **et** elle en porte
    // au moins un.
    let usable = opened && has_accounts;
    // --- Fichier ---
    //
    // **Le sous-menu « Base de données » n'existe plus** (Fabrice, 04/08/2026 :
    // « c'est devenu un doublon, je veux que l'on accède à la gestion de la
    // base de données que durant la procédure de démarrage »).
    //
    // Il ne portait plus qu'une entrée, celle qui ouvrait la fenêtre des bases
    // — et cette fenêtre s'ouvre déjà d'elle-même à chaque lancement : c'est
    // par elle qu'on entre dans Radinus, aucune base n'étant ouverte avant
    // qu'on l'ait désignée. L'entrée ne menait donc nulle part où l'on n'était
    // pas déjà passé.
    //
    // Ce qu'on y fait — sauvegarder, restaurer, réparer, lire le journal — s'y
    // fait maintenant **avant d'ouvrir une base**, dans son menu Outils.
    let file_menu = Submenu::with_items(
        app,
        t("menu-file"),
        true,
        &[
            &MenuItem::with_id(
                app,
                IMPORT_ITEM_ID,
                t("menu-file-import-statements"),
                usable,
                accelerator(IMPORT_ITEM_ID),
            )?,
            &MenuItem::with_id(
                app,
                IMPORT_EXCEL_ITEM_ID,
                t("menu-file-import-excel"),
                usable,
                None::<&str>,
            )?,
            &MenuItem::with_id(
                app,
                IMPORT_STRUCTURED_ITEM_ID,
                t("menu-file-import-structured"),
                usable,
                None::<&str>,
            )?,
            &MenuItem::with_id(
                app,
                IMPORT_MNY_ITEM_ID,
                t("menu-file-import-mny"),
                usable,
                None::<&str>,
            )?,
            // **Deux traits, et « Se déconnecter » seule entre les deux**
            // (Fabrice, 05/08/2026 : « ils sont trop proches »). Les deux
            // gestes se ressemblent — on s'en va — et se collent l'un à
            // l'autre ; le second trait est là pour qu'on ne clique pas sur
            // Quitter en voulant se déconnecter.
            //
            // Il y en avait eu trois d'affilée à un moment, cicatrices des
            // entrées parties le 04/08/2026, et cela se voyait sur un menu
            // aussi court. Deux qui séparent trois choses, c'est autre chose.
            &PredefinedMenuItem::separator(app)?,
            &MenuItem::with_id(
                app,
                DISCONNECT_ITEM_ID,
                t("menu-file-disconnect"),
                opened,
                None::<&str>,
            )?,
            &PredefinedMenuItem::separator(app)?,
            &PredefinedMenuItem::quit(app, Some(&t("menu-file-quit")))?,
        ],
    )?;

    // --- Comptes ---
    let accounts_menu = Submenu::with_items(
        app,
        t("menu-accounts"),
        opened,
        &[
            &MenuItem::with_id(
                app,
                ACCOUNTS_ITEM_ID,
                t("menu-accounts-manage"),
                // **La sortie.** Elle reste allumée dès qu'une base est
                // ouverte : c'est par elle qu'on crée le premier compte, et
                // l'éteindre enfermerait l'utilisateur dans une base où il ne
                // pourrait plus rien faire.
                opened,
                accelerator(ACCOUNTS_ITEM_ID),
            )?,
            &MenuItem::with_id(
                app,
                BALANCES_ITEM_ID,
                t("menu-accounts-balances"),
                usable,
                accelerator(BALANCES_ITEM_ID),
            )?,
            &MenuItem::with_id(
                app,
                OPERATIONS_ITEM_ID,
                t("menu-accounts-operations"),
                usable,
                accelerator(OPERATIONS_ITEM_ID),
            )?,
            &MenuItem::with_id(
                app,
                QUICK_CLASSIFY_ITEM_ID,
                t("menu-accounts-quick-classify"),
                usable,
                accelerator(QUICK_CLASSIFY_ITEM_ID),
            )?,
            &MenuItem::with_id(
                app,
                DUPLICATES_ITEM_ID,
                t("menu-accounts-duplicates"),
                usable,
                None::<&str>,
            )?,
            &MenuItem::with_id(
                app,
                RECURRING_ITEM_ID,
                t("menu-accounts-recurring"),
                usable,
                accelerator(RECURRING_ITEM_ID),
            )?,
            &MenuItem::with_id(
                app,
                TRANSFER_ITEM_ID,
                t("menu-accounts-transfer"),
                usable,
                accelerator(TRANSFER_ITEM_ID),
            )?,
            &MenuItem::with_id(
                app,
                CHEQUEBOOKS_ITEM_ID,
                t("menu-accounts-checkbooks"),
                usable,
                accelerator(CHEQUEBOOKS_ITEM_ID),
            )?,
            &MenuItem::with_id(
                app,
                BANK_DETAILS_ITEM_ID,
                t("menu-accounts-bank-details"),
                usable,
                None::<&str>,
            )?,
        ],
    )?;

    // --- Statistiques ---
    //
    // Les six sont vivantes depuis que Fabrice a validé celle des catégories
    // (26/07/2026) et demandé d'en tirer les cinq autres. Leurs raccourcis
    // ⌘⇧1 à ⌘⇧6 suivent l'ordre de la liste, celui de l'original.
    let balance_chart = MenuItem::with_id(
        app,
        CURVES_ITEM_ID,
        t("menu-statistics-balance-chart"),
        true,
        accelerator(CURVES_ITEM_ID),
    )?;
    let balance_analysis = MenuItem::with_id(
        app,
        ANALYSIS_ITEM_ID,
        t("menu-statistics-balance-analysis"),
        true,
        accelerator(ANALYSIS_ITEM_ID),
    )?;
    let dashboard = MenuItem::with_id(
        app,
        DASHBOARD_ITEM_ID,
        t("menu-statistics-dashboard"),
        true,
        accelerator(DASHBOARD_ITEM_ID),
    )?;
    let by_axis: Vec<MenuItem<R>> = AXES
        .iter()
        .enumerate()
        .map(|(rank, axis)| {
            MenuItem::with_id(
                app,
                statistics_item_id(*axis),
                t(statistics_menu_key(*axis)),
                true,
                Some(statistics_shortcut(rank).as_str()),
            )
        })
        .collect::<tauri::Result<Vec<_>>>()?;

    let mut statistics_entries: Vec<&dyn tauri::menu::IsMenuItem<R>> =
        vec![&balance_chart, &balance_analysis];
    for item in &by_axis {
        statistics_entries.push(item);
    }
    statistics_entries.push(&dashboard);
    let crossed_balance = MenuItem::with_id(
        app,
        CROSSED_BALANCE_ITEM_ID,
        t("menu-statistics-crossed-balance"),
        true,
        accelerator(CROSSED_BALANCE_ITEM_ID),
    )?;
    statistics_entries.push(&crossed_balance);
    let statistics_menu =
        Submenu::with_items(app, t("menu-statistics"), usable, &statistics_entries)?;

    // --- Budget ---
    let budget_menu = Submenu::with_items(
        app,
        t("menu-budget"),
        usable,
        &[
            &MenuItem::with_id(
                app,
                BUDGET_ENTRY_ITEM_ID,
                t("menu-budget-entry"),
                true,
                None::<&str>,
            )?,
            &MenuItem::with_id(
                app,
                BUDGET_CONTROL_ITEM_ID,
                t("menu-budget-control"),
                true,
                None::<&str>,
            )?,
        ],
    )?;

    // --- Nomenclatures ---
    // Seven live entries, in ALL's order, which is the author's; then
    // "Modèles d'opérations", whose window is phase 10 and stays inert.
    let mut nomenclature_items: Vec<MenuItem<R>> = Vec::with_capacity(8);
    for kind in ALL {
        nomenclature_items.push(MenuItem::with_id(
            app,
            item_id(kind),
            i18n::about(language, "menu-nomenclature", kind.key()),
            true,
            None::<&str>,
        )?);
    }
    nomenclature_items.push(MenuItem::with_id(
        app,
        TEMPLATES_ITEM_ID,
        t("menu-nomenclatures-templates"),
        true,
        None::<&str>,
    )?);
    // **Two rules, asked for by Fabrice on 05/08/2026.** They cut the submenu
    // into three groups that are three different things: the banks, which are
    // the one list a bank statement fills on its own; the six nomenclatures a
    // user writes; and the operation templates, which are not a nomenclature at
    // all — they are ready-made entries waiting to be used.
    //
    // The positions are read from the list rather than counted by hand: after
    // the first entry, and before the last. Adding a nomenclature to `ALL`
    // therefore leaves both rules where they belong.
    let after_banks = PredefinedMenuItem::separator(app)?;
    let before_templates = PredefinedMenuItem::separator(app)?;
    let mut nomenclature_entries: Vec<&dyn tauri::menu::IsMenuItem<R>> =
        Vec::with_capacity(nomenclature_items.len() + 2);
    for (rank, item) in nomenclature_items.iter().enumerate() {
        if rank + 1 == nomenclature_items.len() {
            nomenclature_entries.push(&before_templates);
        }
        nomenclature_entries.push(item);
        if rank == 0 {
            nomenclature_entries.push(&after_banks);
        }
    }
    let nomenclature_menu =
        Submenu::with_items(app, t("menu-nomenclatures"), usable, &nomenclature_entries)?;

    // --- Outils ---
    //
    // **Un menu principal à lui, entre Nomenclatures et Paramètres** (Fabrice,
    // 09/10/2026 : « nous allons créer une nouvelle option principale entre
    // Nomenclatures et Paramètres : Outils »). Il porte la simulation de
    // crédit, venue de Divers, la consommation d'un appareil électrique, le
    // matelas de sécurité (même jour), l'objectif d'épargne, « Et si je
    // réduisais… ? » et « Préparer mes vacances » (10/10/2026). Comme Comptes ou Statistiques, **il s'éteint en entier**
    // tant qu'il n'y a pas de base portant un compte : la simulation lit
    // l'historique, et le tarif d'électricité est une préférence de la base.
    let tools_menu = Submenu::with_items(
        app,
        t("menu-tools"),
        usable,
        &[
            &MenuItem::with_id(
                app,
                LOAN_ITEM_ID,
                t("menu-tools-loan-simulation"),
                usable,
                None::<&str>,
            )?,
            &MenuItem::with_id(
                app,
                APPLIANCE_ITEM_ID,
                t("menu-tools-appliance-cost"),
                usable,
                None::<&str>,
            )?,
            &MenuItem::with_id(
                app,
                TOBACCO_ITEM_ID,
                t("menu-tools-tobacco"),
                true,
                None::<&str>,
            )?,
            &MenuItem::with_id(
                app,
                CUSHION_ITEM_ID,
                t("menu-tools-safety-cushion"),
                usable,
                None::<&str>,
            )?,
            &MenuItem::with_id(
                app,
                GOAL_ITEM_ID,
                t("menu-tools-savings-goal"),
                usable,
                None::<&str>,
            )?,
            &MenuItem::with_id(
                app,
                REGULAR_ITEM_ID,
                t("menu-tools-regular"),
                usable,
                None::<&str>,
            )?,
            &MenuItem::with_id(
                app,
                CUT_ITEM_ID,
                t("menu-tools-spending-cut"),
                usable,
                None::<&str>,
            )?,
            &MenuItem::with_id(
                app,
                HOLIDAY_ITEM_ID,
                t("menu-tools-holiday"),
                usable,
                None::<&str>,
            )?,
            &MenuItem::with_id(
                app,
                CAR_ITEM_ID,
                t("menu-tools-car"),
                usable,
                None::<&str>,
            )?,
            &MenuItem::with_id(
                app,
                SHARING_ITEM_ID,
                t("menu-tools-sharing"),
                true,
                None::<&str>,
            )?,
        ],
    )?;

    // --- Paramètres ---
    //
    // **Les deux dossiers y montent, les trois « à propos » en descendent**
    // (Fabrice, 08/08/2026). Le rangement suit le sens : Paramètres réunit ce
    // qui touche à l'installation — les réglages, la fenêtre, les dossiers —,
    // et Divers ce qui n'agit sur rien : la calculatrice, le site, et ce que
    // Radinus dit de lui-même.
    //
    // « Accès dossiers Radinus » **n'ouvre rien** : c'est un sous-menu, et les
    // deux entrées qu'il déroule gardent chacune leur gestionnaire, y compris
    // l'avertissement posé devant le dossier de la base.
    let folders_menu = Submenu::with_items(
        app,
        t("menu-settings-folders"),
        true,
        &[
            &MenuItem::with_id(
                app,
                DATABASE_FOLDER_ITEM_ID,
                t("menu-misc-database-folder"),
                true,
                None::<&str>,
            )?,
            &MenuItem::with_id(
                app,
                ATTACHMENTS_FOLDER_ITEM_ID,
                t("menu-misc-attachments-folder"),
                opened,
                None::<&str>,
            )?,
            &MenuItem::with_id(
                app,
                APPLICATION_FOLDER_ITEM_ID,
                t("menu-misc-application-folder"),
                true,
                None::<&str>,
            )?,
        ],
    )?;
    let settings_menu = Submenu::with_items(
        app,
        t("menu-settings"),
        true,
        &[
            &MenuItem::with_id(
                app,
                PREFERENCES_ITEM_ID,
                t("menu-settings-preferences"),
                opened,
                None::<&str>,
            )?,
            &MenuItem::with_id(
                app,
                SHOW_MAIN_ITEM_ID,
                t("menu-settings-show-main"),
                opened,
                None::<&str>,
            )?,
            &folders_menu,
            &MenuItem::with_id(
                app,
                ATTACHMENTS_MANAGER_ITEM_ID,
                t("menu-settings-attachments"),
                opened,
                None::<&str>,
            )?,
        ],
    )?;

    // --- Divers ---
    // La calculatrice n'entre dans la liste que là où le système en a une :
    // masquée et non grisée, décision de Fabrice du 03/08/2026.
    let mut misc_items: Vec<MenuItem<R>> = Vec::new();
    #[cfg(any(target_os = "macos", target_os = "windows"))]
    misc_items.push(MenuItem::with_id(
        app,
        CALCULATOR_ITEM_ID,
        t("menu-misc-calculator"),
        true,
        None::<&str>,
    )?);
    misc_items.push(MenuItem::with_id(
        app,
        WEBSITE_ITEM_ID,
        t("menu-misc-website"),
        true,
        None::<&str>,
    )?);
    misc_items.push(MenuItem::with_id(
        app,
        UPDATES_ITEM_ID,
        t("menu-misc-updates"),
        UPDATES_ENABLED,
        None::<&str>,
    )?);
    // **Le trait suit ce qu'il sépare.** Il était dans Paramètres, devant les
    // trois « à propos » ; il les accompagne ici, et coupe au même endroit : ce
    // qui fait quelque chose d'un côté, ce que Radinus dit de lui-même de
    // l'autre.
    let after_website = misc_items.len();
    for (id, key) in [
        (ABOUT_AUTHOR_ITEM_ID, "menu-settings-about-author"),
        (ABOUT_RADINUS_ITEM_ID, "menu-settings-about-radinus"),
        (LICENCE_ITEM_ID, "menu-settings-licence"),
    ] {
        misc_items.push(MenuItem::with_id(app, id, t(key), true, None::<&str>)?);
    }
    let separator = PredefinedMenuItem::separator(app)?;
    let mut misc_entries: Vec<&dyn tauri::menu::IsMenuItem<R>> = Vec::new();
    for (rank, item) in misc_items.iter().enumerate() {
        if rank == after_website {
            misc_entries.push(&separator);
        }
        misc_entries.push(item);
    }
    let misc_menu = Submenu::with_items(app, t("menu-misc"), true, &misc_entries)?;

    Menu::with_items(
        app,
        &[
            &file_menu,
            &accounts_menu,
            &statistics_menu,
            &budget_menu,
            &nomenclature_menu,
            &tools_menu,
            &settings_menu,
            &misc_menu,
        ],
    )
}

/// Aiguille un clic de menu. Un identifiant dont la fenêtre n'existe pas
/// encore est ignoré en silence.
pub fn on_event<R: Runtime>(app: &AppHandle<R>, event: tauri::menu::MenuEvent) {
    let language = menu_language(app);

    // **La langue n'est plus dans ce menu** (Fabrice, 03/08/2026 : « elle fait
    // doublon avec les préférences »). Elle se règle dans F39, feuille
    // « Langue », qui appelle la commande `set_language` — laquelle passe par
    // `switch_language` ci-dessus. Un seul chemin, une seule fonction.

    if event.id() == ACCOUNTS_ITEM_ID {
        let list = crate::windows::accounts_list_window(
            language,
            crate::windows::AccountsPurpose::Manage,
        );
        if let Err(error) = crate::windows::open(app, &list, None) {
            eprintln!("[radinus] Could not open the accounts window: {error}");
        }
        return;
    }
    // Les deux fenêtres qui travaillent sur **un** compte passent par la même
    // question. Ce qu'on vient y faire voyage avec elle : sans cela, choisir un
    // compte ouvrirait toujours la même chose, quelle que soit l'entrée de menu
    // cliquée — la faute exacte des six statistiques du 26/07/2026.
    for (id, target) in [
        (OPERATIONS_ITEM_ID, "operations"),
        (QUICK_CLASSIFY_ITEM_ID, "quick-classify"),
        (DUPLICATES_ITEM_ID, "duplicates"),
        (IMPORT_ITEM_ID, "statement-import"),
        (IMPORT_EXCEL_ITEM_ID, "excel-import"),
        (IMPORT_STRUCTURED_ITEM_ID, "structured-import"),
        (IMPORT_MNY_ITEM_ID, "mny-import"),
        (BANK_DETAILS_ITEM_ID, "bank-details"),
    ] {
        if event.id() == id {
            let list = crate::windows::accounts_list_window(
                language,
                crate::windows::AccountsPurpose::OneAccount,
            );
            if let Err(error) = crate::windows::open(app, &list, Some(&format!("target={target}")))
            {
                eprintln!("[radinus] Could not open the accounts chooser: {error}");
            }
            return;
        }
    }
    for (id, axis) in [
        (DASHBOARD_ITEM_ID, "dashboard"),
        (CURVES_ITEM_ID, "curves"),
        (ANALYSIS_ITEM_ID, "analysis"),
        (CROSSED_BALANCE_ITEM_ID, "crossed-balance"),
    ] {
        if event.id() == id {
            // Comme les statistiques : on demande d'abord sur quels comptes.
            let list = crate::windows::accounts_list_window(
                language,
                crate::windows::AccountsPurpose::ManyAccounts,
            );
            if let Err(error) = crate::windows::open(app, &list, Some(&format!("axis={axis}"))) {
                eprintln!("[radinus] Could not open the accounts chooser: {error}");
            }
            return;
        }
    }
    for axis in AXES {
        if event.id() == statistics_item_id(axis) {
            // Une statistique se calcule sur plusieurs comptes : on demande
            // lesquels avant d'ouvrir quoi que ce soit. **L'axe voyage avec la
            // question** — le choix des comptes ouvrira la statistique
            // demandée, et non celle d'une fois précédente.
            let list = crate::windows::accounts_list_window(
                language,
                crate::windows::AccountsPurpose::ManyAccounts,
            );
            if let Err(error) =
                crate::windows::open(app, &list, Some(&format!("axis={}", axis.key())))
            {
                eprintln!("[radinus] Could not open the accounts chooser: {error}");
            }
            return;
        }
    }
    for (id, control) in [(BUDGET_ENTRY_ITEM_ID, false), (BUDGET_CONTROL_ITEM_ID, true)] {
        if event.id() == id {
            let window = crate::windows::budget_window(language, control);
            if let Err(error) = crate::windows::open(app, &window, None) {
                eprintln!("[radinus] Could not open the budget window: {error}");
            }
            return;
        }
    }
    if event.id() == TRANSFER_ITEM_ID {
        let window = crate::windows::transfer_window(language);
        if let Err(error) = crate::windows::open(app, &window, None) {
            eprintln!("[radinus] Could not open the transfer window: {error}");
        }
        return;
    }
    if event.id() == TEMPLATES_ITEM_ID {
        let window = crate::windows::operation_templates_window(language, false);
        if let Err(error) = crate::windows::open(app, &window, None) {
            eprintln!("[radinus] Could not open the templates window: {error}");
        }
        return;
    }
    if event.id() == CHEQUEBOOKS_ITEM_ID {
        // Tous les carnets, tous comptes confondus : pas de question à poser.
        let window = crate::windows::chequebooks_window(language);
        if let Err(error) = crate::windows::open(app, &window, None) {
            eprintln!("[radinus] Could not open the chequebooks window: {error}");
        }
        return;
    }
    if event.id() == RECURRING_ITEM_ID {
        // Chaque règle porte son compte : la liste s'ouvre directement, comme
        // celle des chéquiers.
        let window = crate::windows::recurring_list_window(language);
        if let Err(error) = crate::windows::open(app, &window, None) {
            eprintln!("[radinus] Could not open the recurring rules window: {error}");
        }
        return;
    }
    // --- Divers : chaque entrée fait ce qu'elle annonce ---------------------
    #[cfg(any(target_os = "macos", target_os = "windows"))]
    if event.id() == CALCULATOR_ITEM_ID {
        if let Err(error) = crate::system::open_calculator() {
            eprintln!("[radinus] Could not open the system calculator: {error}");
        }
        return;
    }
    if event.id() == LOAN_ITEM_ID {
        let window = crate::windows::loan_simulation_window(language);
        if let Err(error) = crate::windows::open(app, &window, None) {
            eprintln!("[radinus] Could not open the loan simulation: {error}");
        }
        return;
    }
    if event.id() == APPLIANCE_ITEM_ID {
        let window = crate::windows::appliance_cost_window(language);
        if let Err(error) = crate::windows::open(app, &window, None) {
            eprintln!("[radinus] Could not open the appliance consumption: {error}");
        }
        return;
    }
    if event.id() == TOBACCO_ITEM_ID {
        let window = crate::windows::tobacco_window(language);
        if let Err(error) = crate::windows::open(app, &window, None) {
            eprintln!("[radinus] Could not open the tobacco tool: {error}");
        }
        return;
    }
    if event.id() == CUSHION_ITEM_ID {
        let window = crate::windows::safety_cushion_window(language);
        if let Err(error) = crate::windows::open(app, &window, None) {
            eprintln!("[radinus] Could not open the safety cushion: {error}");
        }
        return;
    }
    if event.id() == GOAL_ITEM_ID {
        let window = crate::windows::savings_goal_window(language);
        if let Err(error) = crate::windows::open(app, &window, None) {
            eprintln!("[radinus] Could not open the savings goal: {error}");
        }
        return;
    }
    if event.id() == REGULAR_ITEM_ID {
        let window = crate::windows::regular_window(language);
        if let Err(error) = crate::windows::open(app, &window, None) {
            eprintln!("[radinus] Could not open the regular expenses: {error}");
        }
        return;
    }
    if event.id() == CUT_ITEM_ID {
        let window = crate::windows::spending_cut_window(language);
        if let Err(error) = crate::windows::open(app, &window, None) {
            eprintln!("[radinus] Could not open the spending cut: {error}");
        }
        return;
    }
    if event.id() == HOLIDAY_ITEM_ID {
        let window = crate::windows::holiday_window(language);
        if let Err(error) = crate::windows::open(app, &window, None) {
            eprintln!("[radinus] Could not open the holiday planner: {error}");
        }
        return;
    }
    if event.id() == CAR_ITEM_ID {
        let window = crate::windows::car_logbook_window(language);
        if let Err(error) = crate::windows::open(app, &window, None) {
            eprintln!("[radinus] Could not open the car logbook: {error}");
        }
        return;
    }
    if event.id() == SHARING_ITEM_ID {
        let window = crate::windows::sharing_window(language);
        if let Err(error) = crate::windows::open(app, &window, None) {
            eprintln!("[radinus] Could not open the expense sharing: {error}");
        }
        return;
    }
    if event.id() == WEBSITE_ITEM_ID {
        if let Err(error) = crate::system::open_link(WEBSITE) {
            eprintln!("[radinus] Could not open {WEBSITE}: {error}");
        }
        return;
    }
    if event.id() == UPDATES_ITEM_ID {
        let window = crate::windows::updates_window(language);
        if let Err(error) = crate::windows::open(app, &window, None) {
            eprintln!("[radinus] Could not open the updates window: {error}");
        }
        return;
    }
    if event.id() == APPLICATION_FOLDER_ITEM_ID {
        // **The folder the application sits in — what the label says.**
        //
        // It used to be the same as the data root, and this line read
        // `data_root` for that reason. The installed mode split the two on
        // 05/08/2026, and this entry silently started opening the data folder
        // instead. Reported by Fabrice the same day.
        //
        // **No warning here**, unlike its neighbour: nothing of the user's is
        // in this folder. Warning about everything is warning about nothing.
        let folder = app.state::<crate::state::AppState>().application_root.clone();
        if let Err(error) = crate::system::open_with_desktop(&folder) {
            eprintln!("[radinus] Could not open {}: {error}", folder.display());
        }
        return;
    }

    if event.id() == ATTACHMENTS_MANAGER_ITEM_ID {
        let window = crate::windows::attachments_manager_window(language);
        if let Err(error) = crate::windows::open(app, &window, None) {
            eprintln!("[radinus] Could not open the attachments manager: {error}");
        }
        return;
    }

    // **Le dossier des pièces jointes, et son propre avertissement** (Fabrice,
    // 08/08/2026).
    //
    // Le danger n'y est pas celui du dossier de la base, et la phrase le dit :
    // on n'y perd pas des comptes, **on y casse un lien**. Radinus range chaque
    // pièce sous un nom qu'il a choisi lui-même ; la renommer ou la jeter ne la
    // détache pas de l'opération, qui continuera de l'annoncer sans pouvoir
    // l'ouvrir. Avertir de la vraie conséquence vaut mieux que recommander la
    // prudence en général.
    //
    // **Grisée tant qu'aucune base n'est ouverte** : le dossier des pièces
    // appartient à la base, et il n'y en a aucun à montrer avant.
    if event.id() == ATTACHMENTS_FOLDER_ITEM_ID {
        let folder = app
            .state::<crate::state::AppState>()
            .attachments_dir();
        // Le dossier ne naît qu'à la première pièce jointe : sans lui, on ne
        // montre rien plutôt que de montrer autre chose.
        if !folder.is_dir() {
            return;
        }
        app.dialog()
            .message(i18n::text(language, "attachments-folder-warning"))
            .title(i18n::text(language, "attachments-folder-warning-title"))
            .kind(MessageDialogKind::Warning)
            .buttons(MessageDialogButtons::OkCancelCustom(
                i18n::text(language, "ui-yes"),
                i18n::text(language, "ui-no"),
            ))
            .show(move |accepted| {
                if !accepted {
                    return;
                }
                if let Err(error) = crate::system::open_with_desktop(&folder) {
                    eprintln!("[radinus] Could not open {}: {error}", folder.display());
                }
            });
        return;
    }

    // **Le dossier des données ne s'ouvre plus sans un avertissement**
    // (Fabrice, 08/08/2026 : « un utilisateur ignorant peut faire des
    // bêtises »). Ce qu'il y a derrière cette porte n'est pas réparable par
    // le logiciel : un fichier renommé, déplacé ou jeté, et les comptes sont
    // perdus ou la base illisible. La question est donc posée **avant**
    // l'ouverture, à chaque fois, et le défaut n'est pas d'ouvrir.
    //
    // La boîte est celle du système et non celle de Radinus : c'est le menu
    // natif qui l'appelle, et une fenêtre web n'a rien à voir dans ce
    // chemin-là. Elle est demandée sans bloquer — `show` et non
    // `blocking_show` — parce que ce code tourne sur le fil principal, celui
    // qui dessine, et l'y arrêter fige le logiciel entier le temps de la
    // question.
    if event.id() == DATABASE_FOLDER_ITEM_ID {
        // **Le dossier autonome de la base ouverte** (choix de Fabrice) : il
        // porte le `.sqlite` et son `attachments/`, si bien que le copier
        // emporte la base sans la séparer de ses pièces jointes.
        //
        // `attachments_dir` vaut `…/Radinus_NNNNN/attachments`, son père est
        // le dossier cherché. Sans base ouverte il est vide, et l'on montre
        // alors `databases/`, qui existe toujours — plutôt que de ne rien
        // faire sans rien dire.
        let state = app.state::<crate::state::AppState>();
        let attachments = state.attachments_dir();
        let folder = attachments
            .parent()
            .map(std::path::Path::to_path_buf)
            .filter(|slot| slot.is_dir())
            .unwrap_or_else(|| state.data_root.join("databases"));

        app.dialog()
            .message(i18n::text(language, "database-folder-warning"))
            .title(i18n::text(language, "database-folder-warning-title"))
            .kind(MessageDialogKind::Warning)
            .buttons(MessageDialogButtons::OkCancelCustom(
                i18n::text(language, "ui-yes"),
                i18n::text(language, "ui-no"),
            ))
            .show(move |accepted| {
                if !accepted {
                    return;
                }
                if let Err(error) = crate::system::open_with_desktop(&folder) {
                    eprintln!("[radinus] Could not open {}: {error}", folder.display());
                }
            });
        return;
    }

    // **Se déconnecter : on referme, on ne quitte pas.**
    //
    // Les fenêtres sont **cachées et non détruites**, comme partout dans
    // Radinus : fermer pour de bon voudrait dire les rebâtir à la prochaine
    // ouverture, et sur deux systèmes sur trois la dernière fenêtre fermée
    // arrête le logiciel. Cacher fait tout ce qu'on veut ici.
    //
    // Le sélecteur est remontré **après** le détachement, et le menu refait
    // après lui : il se grise tout seul en constatant qu'aucune base n'est
    // ouverte, et la fenêtre des bases relit sa liste en reprenant le focus.
    if event.id() == DISCONNECT_ITEM_ID {
        for (label, window) in app.webview_windows() {
            if label != "database-selector" {
                let _ = crate::windows::hide(&window);
            }
        }
        if let Some(state) = app.try_state::<crate::state::AppState>()
            && let Err(error) = state.detach()
        {
            eprintln!("[radinus] Could not detach the database: {error}");
        }
        let selector = crate::windows::database_selector_window(language);
        if let Err(error) = crate::windows::open(app, &selector, None) {
            eprintln!("[radinus] Could not reopen the database selector: {error}");
        }
        refresh(app);
        return;
    }

    if event.id() == SHOW_MAIN_ITEM_ID {
        if let Some(window) = app.get_webview_window("main") {
            let _ = window.unminimize();
            crate::windows::keep_shown("main");
            let _ = window.show();
            let _ = window.set_focus();
        }
        return;
    }
    if event.id() == ABOUT_RADINUS_ITEM_ID {
        let window = crate::windows::about_radinus_window(language);
        if let Err(error) = crate::windows::open(app, &window, None) {
            eprintln!("[radinus] Could not open the about-radinus window: {error}");
        }
        return;
    }
    if event.id() == LICENCE_ITEM_ID {
        let window = crate::windows::licence_window(language);
        if let Err(error) = crate::windows::open(app, &window, None) {
            eprintln!("[radinus] Could not open the licence window: {error}");
        }
        return;
    }
    if event.id() == ABOUT_AUTHOR_ITEM_ID {
        let window = crate::windows::about_author_window(language);
        if let Err(error) = crate::windows::open(app, &window, None) {
            eprintln!("[radinus] Could not open the about-author window: {error}");
        }
        return;
    }
    if event.id() == PREFERENCES_ITEM_ID {
        let window = crate::windows::preferences_window(language);
        if let Err(error) = crate::windows::open(app, &window, None) {
            eprintln!("[radinus] Could not open the preferences window: {error}");
        }
        return;
    }
    if event.id() == BALANCES_ITEM_ID {
        let window = crate::windows::balances_window(language);
        if let Err(error) = crate::windows::open(app, &window, None) {
            eprintln!("[radinus] Could not open the balances window: {error}");
        }
        return;
    }

    for kind in ALL {
        if event.id() == item_id(kind) {
            let list = crate::windows::list_window(kind, language);
            if let Err(error) = crate::windows::open(app, &list, None) {
                eprintln!("[radinus] Could not open the {} window: {error}", list.label);
            }
            return;
        }
    }
}

#[cfg(test)]
mod tests {
    use super::*;

    /// **Les raccourcis suivent l'ordre du menu, et aucun n'est porté deux
    /// fois** (Fabrice, 03/10/2026). Les sept statistiques prennent ⌘⇧1 à ⌘⇧7
    /// dans l'ordre où le menu les montre, la vérification en dernier, et le
    /// bilan croisé vient après elles sur ⌘⇧8. C'est ce qui a failli se croiser
    /// le jour où la septième est arrivée : son rang lui donnait le raccourci
    /// que le bilan croisé portait déjà.
    #[test]
    fn les_raccourcis_des_statistiques_suivent_le_menu_sans_se_croiser() {
        let last = AXES.len() - 1;
        assert_eq!(AXES[last], Axis::Verification);
        assert_eq!(statistics_shortcut(last), "CmdOrCtrl+Shift+7");
        assert_eq!(accelerator(CROSSED_BALANCE_ITEM_ID), Some("CmdOrCtrl+Shift+8"));

        let mut all: Vec<String> = ACCELERATORS.iter().map(|(_, keys)| keys.to_string()).collect();
        all.extend((0..AXES.len()).map(statistics_shortcut));
        let count = all.len();
        all.sort();
        all.dedup();
        assert_eq!(all.len(), count, "deux entrées du menu portent le même raccourci");
    }

    /// **L'analyse de l'évolution du solde a son entrée, sans raccourci**
    /// (Fabrice, 05/10/2026) : elle n'en prend à personne, et elle ne
    /// s'appelle pas comme le graphique, dont elle est la voisine du dessous.
    #[test]
    fn l_analyse_du_solde_a_son_entree_sans_raccourci() {
        assert_eq!(accelerator(ANALYSIS_ITEM_ID), None);
        assert_ne!(ANALYSIS_ITEM_ID, CURVES_ITEM_ID);
        for language in radinus_core::i18n::Language::all() {
            let chart = radinus_core::i18n::text(language, "menu-statistics-balance-chart");
            let analysis = radinus_core::i18n::text(language, "menu-statistics-balance-analysis");
            assert!(!analysis.is_empty() && analysis != "menu-statistics-balance-analysis");
            assert_ne!(chart, analysis, "{language:?} : deux entrées du menu portent le même nom");
        }
    }

    /// La septième statistique a son entrée, et elle ne s'appelle pas comme
    /// une autre.
    #[test]
    fn chaque_statistique_a_son_entree_de_menu() {
        let mut keys: Vec<&str> = AXES.iter().map(|axis| statistics_menu_key(*axis)).collect();
        assert!(keys.contains(&"menu-statistics-by-verification"));
        let count = keys.len();
        keys.sort();
        keys.dedup();
        assert_eq!(keys.len(), count);
        for language in [Language::French, Language::English] {
            for key in &keys {
                let said = radinus_core::i18n::text(language, key);
                assert!(!said.is_empty() && said != *key, "{key} n'est pas traduite en {language:?}");
            }
        }
    }
}
