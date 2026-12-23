//! « Rechercher des mises à jour » : la lecture de la réponse du service de
//! radinus.fr, et tout ce qui se décide à partir d'elle.
//!
//! **Rien ne part d'ici vers le site.** Ni version, ni système, ni
//! identifiant : le service rend la même réponse à tout le monde, et toute la
//! comparaison se fait dans le logiciel. L'appel réseau lui-même est dans le
//! contrôleur (`src-tauri/src/updates.rs`) ; ce module ne fait que juger, ce
//! qui permet d'en éprouver chaque règle sans connexion.
//!
//! Spécification : `Service-mise-a-jour-Radinus.md` (décision P-83).

use std::collections::{BTreeMap, BTreeSet};
use std::io::Read;
use std::path::Path;

use serde::Serialize;
use serde_json::Value;
use sha2::{Digest, Sha256};

/// L'adresse du service.
pub const SERVICE_URL: &str = "https://www.radinus.fr/xphpcode/miseajour.php";
/// La page de téléchargement, quand le service n'en donne pas d'autre.
pub const DOWNLOAD_PAGE: &str = "https://www.radinus.fr/telechargement/";
/// Aucune adresse venue du service n'est suivie hors de ce préfixe.
pub const TRUSTED_PREFIX: &str = "https://www.radinus.fr/";
/// La longueur que le service annonce pour son message.
const INFORMATION_LIMIT: usize = 300;

/// Les clefs de fichiers connues, dans l'ordre où on les montre.
pub const KEYS: [&str; 13] = [
    "WIN-SETUP",
    "WIN-MSI",
    "WIN-ARM-SETUP",
    "WIN-ARM-MSI",
    "MAC-UNIV",
    "MAC-ARM",
    "MAC-INTEL",
    "LIN-DEB",
    "LIN-RPM",
    "LIN-APPIMAGE",
    "LIN-ARM-DEB",
    "LIN-ARM-RPM",
    "LIN-ARM-APPIMAGE",
];

/// Un numéro de version, comparé nombre à nombre : 3.10.0 vient après 3.9.0.
pub fn version_numbers(text: &str) -> Option<Vec<u64>> {
    let parts: Vec<&str> = text.trim().split('.').collect();
    if parts.is_empty() || parts.len() > 4 {
        return None;
    }
    parts
        .iter()
        .map(|part| {
            (!part.is_empty() && part.len() <= 9 && part.bytes().all(|b| b.is_ascii_digit()))
                .then(|| part.parse::<u64>().ok())
                .flatten()
        })
        .collect()
}

/// L'ordre de deux versions ; les nombres absents valent zéro.
fn compare(a: &str, b: &str) -> std::cmp::Ordering {
    let (mut a, mut b) = (
        version_numbers(a).unwrap_or_default(),
        version_numbers(b).unwrap_or_default(),
    );
    let length = a.len().max(b.len());
    a.resize(length, 0);
    b.resize(length, 0);
    a.cmp(&b)
}

fn same(a: &str, b: &str) -> bool {
    compare(a, b).is_eq()
}

/// Un fichier annoncé par le service.
#[derive(Debug, Clone, PartialEq, Eq)]
pub struct Announced {
    pub version: String,
    pub size: u64,
    /// `AAAA-MM-JJ`.
    pub date: String,
    /// 64 caractères hexadécimaux en minuscules.
    pub sha256: String,
}

#[derive(Debug, Clone, PartialEq, Eq)]
pub struct Avoided {
    pub version: String,
    /// Le service peut n'en conseiller aucune.
    pub recommended: Option<String>,
}

#[derive(Debug, Clone, PartialEq, Eq, Default)]
pub struct Catalog {
    pub information: Option<String>,
    pub page: String,
    pub versions: BTreeMap<String, Announced>,
    pub links: BTreeMap<String, String>,
    pub avoid: Vec<Avoided>,
}

/// Ce que dit la réponse.
#[derive(Debug, Clone, PartialEq, Eq)]
pub enum Response {
    /// `disponible: false`, ou une réponse illisible.
    Unavailable,
    /// Un numéro de service que ce logiciel ne connaît pas.
    UnknownService,
    Available(Catalog),
}

fn announced(value: &Value) -> Option<Announced> {
    let version = value.get("version")?.as_str()?.trim().to_string();
    version_numbers(&version)?;
    let size = value.get("taille")?.as_u64().filter(|size| *size > 0)?;
    let date = value.get("date")?.as_str()?.to_string();
    let sha256 = value.get("sha256")?.as_str()?.to_ascii_lowercase();
    (sha256.len() == 64 && sha256.bytes().all(|b| b.is_ascii_hexdigit())).then_some(Announced {
        version,
        size,
        date,
        sha256,
    })
}

/// Lit la réponse. `trusted` est le préfixe hors duquel aucune adresse n'est
/// retenue. Les champs inconnus sont ignorés, les absents ne font rien tomber.
pub fn parse(body: &str, trusted: &str) -> Response {
    let Ok(Value::Object(root)) = serde_json::from_str::<Value>(body) else {
        return Response::Unavailable;
    };
    let (Some(service), Some(available)) = (
        root.get("service").and_then(Value::as_i64),
        root.get("disponible").and_then(Value::as_bool),
    ) else {
        return Response::Unavailable;
    };
    if service != 1 {
        return Response::UnknownService;
    }
    if !available {
        return Response::Unavailable;
    }

    // Le message : une seule ligne, sans caractère de commande, bornée.
    let information = root
        .get("information")
        .and_then(Value::as_str)
        .map(|text| {
            text.chars()
                .map(|c| if c.is_control() { ' ' } else { c })
                .take(INFORMATION_LIMIT)
                .collect::<String>()
                .trim()
                .to_string()
        })
        .filter(|text| !text.is_empty());

    let page = root
        .get("page")
        .and_then(Value::as_str)
        .filter(|url| url.starts_with(trusted))
        .unwrap_or(DOWNLOAD_PAGE)
        .to_string();

    let versions = root
        .get("versions")
        .and_then(Value::as_object)
        .map(|entries| {
            entries
                .iter()
                .filter(|(key, _)| KEYS.contains(&key.as_str()))
                .filter_map(|(key, value)| Some((key.clone(), announced(value)?)))
                .collect()
        })
        .unwrap_or_default();

    let links = root
        .get("liens")
        .and_then(Value::as_object)
        .map(|entries| {
            entries
                .iter()
                .filter_map(|(key, value)| {
                    let url = value.as_str()?;
                    url.starts_with(trusted)
                        .then(|| (key.clone(), url.to_string()))
                })
                .collect()
        })
        .unwrap_or_default();

    let avoid = root
        .get("eviter")
        .and_then(Value::as_array)
        .map(|entries| {
            entries
                .iter()
                .filter_map(|entry| {
                    let version = entry.get("version")?.as_str()?.to_string();
                    version_numbers(&version)?;
                    let recommended = entry
                        .get("conseillee")
                        .and_then(Value::as_str)
                        .filter(|text| version_numbers(text).is_some())
                        .map(str::to_string);
                    Some(Avoided {
                        version,
                        recommended,
                    })
                })
                .collect()
        })
        .unwrap_or_default();

    Response::Available(Catalog {
        information,
        page,
        versions,
        links,
        avoid,
    })
}

#[derive(Debug, Clone, Copy, PartialEq, Eq)]
pub enum Os {
    Windows,
    MacOs,
    Linux,
    Other,
}

/// Le mode sous lequel Radinus a été installé, quand on le sait avec
/// certitude.
#[derive(Debug, Clone, Copy, PartialEq, Eq)]
pub enum Packaging {
    Setup,
    Msi,
    Deb,
    Rpm,
    AppImage,
}

#[derive(Debug, Clone, Copy, PartialEq, Eq)]
pub struct Installation {
    pub os: Os,
    pub packaging: Option<Packaging>,
    /// Ce Radinus-ci est compilé pour un processeur ARM.
    pub arm: bool,
    /// La machine a un processeur ARM, même quand ce Radinus est une version
    /// Intel qui tourne en émulation.
    pub arm_machine: bool,
    /// Mode portable : on ne sait pas remplacer les fichiers à sa place.
    pub portable: bool,
}

impl Installation {
    /// Faut-il regarder les fichiers ARM ? Toujours pour une version ARM ;
    /// sous Windows aussi pour une version Intel en émulation, dès qu'un
    /// fichier ARM est annoncé.
    fn wants_arm(&self, catalog: &Catalog) -> bool {
        self.arm
            || (self.os == Os::Windows
                && self.arm_machine
                && catalog.versions.keys().any(|k| k.starts_with("WIN-ARM-")))
    }

    /// Les fichiers de ce système et de ce processeur.
    fn belongs(&self, catalog: &Catalog, key: &str) -> bool {
        let arm_key = key.contains("-ARM");
        match self.os {
            Os::Windows => key.starts_with("WIN-") && arm_key == self.wants_arm(catalog),
            Os::MacOs => key.starts_with("MAC-"),
            Os::Linux => key.starts_with("LIN-") && arm_key == self.arm,
            Os::Other => false,
        }
    }

    /// La clef du fichier qui correspond à cette installation. `None` quand on
    /// n'en est pas certain : on ne devine pas.
    pub fn key(&self, catalog: &Catalog) -> Option<&'static str> {
        match self.os {
            Os::Windows => {
                let (x64, arm) = match self.packaging? {
                    Packaging::Setup => ("WIN-SETUP", "WIN-ARM-SETUP"),
                    Packaging::Msi => ("WIN-MSI", "WIN-ARM-MSI"),
                    _ => return None,
                };
                // Une version ARM ne reçoit jamais le fichier Intel ; une
                // version Intel sur un PC ARM reçoit le fichier ARM s'il est
                // annoncé.
                let take_arm = self.arm || (self.arm_machine && catalog.versions.contains_key(arm));
                Some(if take_arm { arm } else { x64 })
            }
            Os::MacOs => {
                let own = if self.arm { "MAC-ARM" } else { "MAC-INTEL" };
                Some(if catalog.versions.contains_key(own) {
                    own
                } else {
                    "MAC-UNIV"
                })
            }
            Os::Linux => Some(match (self.packaging?, self.arm) {
                (Packaging::Deb, false) => "LIN-DEB",
                (Packaging::Rpm, false) => "LIN-RPM",
                (Packaging::AppImage, false) => "LIN-APPIMAGE",
                (Packaging::Deb, true) => "LIN-ARM-DEB",
                (Packaging::Rpm, true) => "LIN-ARM-RPM",
                (Packaging::AppImage, true) => "LIN-ARM-APPIMAGE",
                _ => return None,
            }),
            Os::Other => None,
        }
    }
}

#[derive(Debug, Clone, Copy, PartialEq, Eq, Serialize)]
#[serde(rename_all = "kebab-case")]
pub enum Status {
    Ready,
    Unavailable,
    UnknownService,
}

#[derive(Debug, Clone, Copy, PartialEq, Eq, Serialize)]
#[serde(rename_all = "kebab-case")]
pub enum Verdict {
    /// Une version plus récente que la nôtre est proposée.
    Newer,
    /// Égale ou plus ancienne : Radinus est à jour.
    Current,
    /// Rien pour notre système.
    NoBuild,
    /// On ne sait pas quel fichier nous concerne.
    UnknownInstall,
}

/// Une ligne du tableau « ce qui est sur le site ».
#[derive(Debug, Clone, PartialEq, Eq, Serialize)]
#[serde(rename_all = "camelCase")]
pub struct Row {
    pub key: String,
    pub version: String,
    pub size: u64,
    pub date: String,
    pub mine: bool,
    /// Ce fichier peut être téléchargé d'ici : lien sûr, version non évitée.
    pub downloadable: bool,
}

#[derive(Debug, Clone, PartialEq, Eq, Serialize)]
#[serde(rename_all = "camelCase")]
pub struct Offer {
    pub key: String,
    pub version: String,
    pub size: u64,
}

/// Ce qu'il faut pour aller chercher le fichier. **Il ne quitte pas le
/// contrôleur** : la fenêtre ne reçoit que l'[`Offer`], jamais une adresse.
#[derive(Debug, Clone, PartialEq, Eq)]
pub struct Target {
    pub key: String,
    pub version: String,
    pub url: String,
    pub size: u64,
    pub sha256: String,
}

impl Target {
    /// Le nom sous lequel le fichier est enregistré : composé ici, avec une
    /// version déjà vérifiée faite de chiffres et de points.
    pub fn file_name(&self) -> String {
        let suffix = match self.key.as_str() {
            "WIN-SETUP" => "Windows-x64-setup.exe",
            "WIN-MSI" => "Windows-x64.msi",
            "WIN-ARM-SETUP" => "Windows-arm64-setup.exe",
            "WIN-ARM-MSI" => "Windows-arm64.msi",
            "MAC-UNIV" => "macOS-universal.dmg",
            "MAC-ARM" => "macOS-arm64.dmg",
            "MAC-INTEL" => "macOS-intel.dmg",
            "LIN-DEB" => "Linux-amd64.deb",
            "LIN-RPM" => "Linux-x86_64.rpm",
            "LIN-ARM-DEB" => "Linux-arm64.deb",
            "LIN-ARM-RPM" => "Linux-aarch64.rpm",
            "LIN-ARM-APPIMAGE" => "Linux-arm64.AppImage",
            _ => "Linux.AppImage",
        };
        format!("Radinus_{}_{suffix}", self.version)
    }
}

#[derive(Debug, Clone, PartialEq, Eq, Serialize)]
#[serde(rename_all = "camelCase")]
pub struct Report {
    pub status: Status,
    /// La version qui tourne.
    pub current: String,
    pub verdict: Option<Verdict>,
    /// La version annoncée pour notre système.
    pub latest: Option<String>,
    /// La version installée est à éviter.
    pub avoided: bool,
    /// Et voici la version conseillée, quand le service en donne une.
    pub recommended: Option<String>,
    pub download: Option<Offer>,
    pub portable: bool,
    pub information: Option<String>,
    pub page: String,
    pub rows: Vec<Row>,
}

/// Juge la réponse pour cette installation.
pub fn evaluate(
    current: &str,
    response: &Response,
    installation: &Installation,
) -> (Report, Vec<Target>) {
    let mut report = Report {
        status: Status::Ready,
        current: current.to_string(),
        verdict: None,
        latest: None,
        avoided: false,
        recommended: None,
        download: None,
        portable: installation.portable,
        information: None,
        page: DOWNLOAD_PAGE.to_string(),
        rows: Vec::new(),
    };
    let catalog = match response {
        Response::Unavailable => {
            report.status = Status::Unavailable;
            return (report, Vec::new());
        }
        Response::UnknownService => {
            report.status = Status::UnknownService;
            return (report, Vec::new());
        }
        Response::Available(catalog) => catalog,
    };
    report.information = catalog.information.clone();
    report.page = catalog.page.clone();
    let listed = catalog
        .avoid
        .iter()
        .find(|entry| same(&entry.version, current));
    report.avoided = listed.is_some();
    report.recommended = listed.and_then(|entry| entry.recommended.clone());

    let avoided = |version: &str| catalog.avoid.iter().any(|a| same(&a.version, version));

    // Tout fichier publié peut être pris, pour ce système ou pour un autre —
    // sauf une version à éviter, ou sans adresse sûre.
    let targets: Vec<Target> = KEYS
        .iter()
        .filter_map(|name| {
            let entry = catalog.versions.get(*name)?;
            let url = catalog.links.get(*name)?;
            (!avoided(&entry.version)).then(|| Target {
                key: (*name).to_string(),
                version: entry.version.clone(),
                url: url.clone(),
                size: entry.size,
                sha256: entry.sha256.clone(),
            })
        })
        .collect();

    let key = installation.key(catalog);
    report.rows = KEYS
        .iter()
        .filter_map(|name| {
            let entry = catalog.versions.get(*name)?;
            Some(Row {
                key: (*name).to_string(),
                version: entry.version.clone(),
                size: entry.size,
                date: entry.date.clone(),
                mine: key == Some(*name),
                downloadable: targets.iter().any(|target| target.key == *name),
            })
        })
        .collect();

    // La version annoncée pour nous : celle de notre clef ; faute de clef,
    // celle que tous les fichiers de notre système ont en commun.
    let latest: Option<String> = match key {
        Some(key) => catalog.versions.get(key).map(|entry| entry.version.clone()),
        None => {
            let found: BTreeSet<&str> = catalog
                .versions
                .iter()
                .filter(|(name, _)| installation.belongs(catalog, name))
                .map(|(_, entry)| entry.version.as_str())
                .collect();
            match found.len() {
                0 => None,
                1 => found.first().map(|version| (*version).to_string()),
                _ => {
                    report.verdict = Some(Verdict::UnknownInstall);
                    return (report, targets);
                }
            }
        }
    };
    let Some(latest) = latest else {
        report.verdict = Some(Verdict::NoBuild);
        return (report, targets);
    };
    // Une version à éviter n'est jamais proposée.
    let newer = compare(&latest, current).is_gt() && !avoided(&latest);
    report.verdict = Some(if newer {
        Verdict::Newer
    } else {
        Verdict::Current
    });
    report.latest = Some(latest);

    // Le fichier mis en avant : celui de notre installation, quand il y a
    // lieu de le prendre.
    report.download = key
        .filter(|_| !installation.portable)
        .and_then(|key| targets.iter().find(|target| target.key == key))
        .filter(|target| match &report.recommended {
            Some(recommended) => same(&target.version, recommended),
            None => newer,
        })
        .map(|target| Offer {
            key: target.key.clone(),
            version: target.version.clone(),
            size: target.size,
        });
    (report, targets)
}

/// Le fichier reçu est-il bien celui qui était annoncé : la taille, puis
/// l'empreinte.
pub fn verify(path: &Path, size: u64, sha256: &str) -> std::io::Result<bool> {
    if std::fs::metadata(path)?.len() != size {
        return Ok(false);
    }
    let mut file = std::fs::File::open(path)?;
    let mut hasher = Sha256::new();
    let mut buffer = vec![0u8; 64 * 1024];
    loop {
        let read = file.read(&mut buffer)?;
        if read == 0 {
            break;
        }
        hasher.update(&buffer[..read]);
    }
    let found: String = hasher
        .finalize()
        .iter()
        .map(|byte| format!("{byte:02x}"))
        .collect();
    Ok(found.eq_ignore_ascii_case(sha256))
}

#[cfg(test)]
mod tests {
    use super::*;

    const HASH: &str = "ba7816bf8f01cfea414140de5dae2223b00361a396177a9cb410ff61f20015ad";

    fn entry(version: &str) -> String {
        format!(r#"{{"version":"{version}","taille":8452096,"date":"2026-12-22","sha256":"{HASH}"}}"#)
    }

    fn body(versions: &[(&str, &str)], extra: &str) -> String {
        let listed: Vec<String> = versions
            .iter()
            .map(|(key, version)| format!(r#""{key}":{}"#, entry(version)))
            .collect();
        let links: Vec<String> = versions
            .iter()
            .map(|(key, _)| {
                format!(r#""{key}":"https://www.radinus.fr/xphpcode/download.php?f={key}""#)
            })
            .collect();
        format!(
            r#"{{"service":1,"disponible":true,"versions":{{{}}},"liens":{{{}}}{extra}}}"#,
            listed.join(","),
            links.join(",")
        )
    }

    const WINDOWS: Installation = Installation {
        os: Os::Windows,
        packaging: Some(Packaging::Setup),
        arm: false,
        arm_machine: false,
        portable: false,
    };

    /// Le jugement, et le fichier mis en avant.
    fn run(current: &str, body: &str, installation: Installation) -> (Report, Option<Target>) {
        let (report, targets) = evaluate(current, &parse(body, TRUSTED_PREFIX), &installation);
        let offered = report
            .download
            .as_ref()
            .and_then(|offer| targets.into_iter().find(|target| target.key == offer.key));
        (report, offered)
    }

    #[test]
    fn every_published_file_can_be_taken() {
        let listed = body(&[("WIN-SETUP", "3.4.0"), ("LIN-DEB", "3.4.0")], "");
        let (report, targets) = evaluate("3.4.0", &parse(&listed, TRUSTED_PREFIX), &WINDOWS);
        assert_eq!(targets.len(), 2);
        assert!(report.rows.iter().all(|row| row.downloadable));
        assert!(report.download.is_none());
        // Une version à éviter ne se prend pas, même à la ligne.
        let avoid = r#","eviter":[{"version":"3.4.0","conseillee":"3.3.0"}]"#;
        let listed = body(&[("LIN-DEB", "3.4.0")], avoid);
        let (report, targets) = evaluate("3.3.0", &parse(&listed, TRUSTED_PREFIX), &WINDOWS);
        assert!(targets.is_empty() && !report.rows[0].downloadable);
    }

    #[test]
    fn a_newer_version_is_offered_for_download() {
        let (report, target) = run("3.3.0", &body(&[("WIN-SETUP", "3.3.1")], ""), WINDOWS);
        assert_eq!(report.verdict, Some(Verdict::Newer));
        assert_eq!(report.latest.as_deref(), Some("3.3.1"));
        let target = target.unwrap();
        assert_eq!(target.file_name(), "Radinus_3.3.1_Windows-x64-setup.exe");
        assert!(report.rows[0].mine);
    }

    #[test]
    fn equal_or_older_means_up_to_date() {
        for announced in ["3.3.1", "3.3.0", "3.0"] {
            let (report, target) = run("3.3.1", &body(&[("WIN-SETUP", announced)], ""), WINDOWS);
            assert_eq!(report.verdict, Some(Verdict::Current), "{announced}");
            assert!(target.is_none());
        }
    }

    #[test]
    fn versions_compare_number_by_number() {
        let (report, _) = run("3.9.0", &body(&[("WIN-SETUP", "3.10.0")], ""), WINDOWS);
        assert_eq!(report.verdict, Some(Verdict::Newer));
    }

    #[test]
    fn unavailable_and_unreadable_answers() {
        for text in [
            r#"{"service":1,"disponible":false,"versions":{}}"#,
            "<html>oups</html>",
            "{}",
            r#"{"service":1}"#,
            "",
        ] {
            let (report, _) = run("3.3.1", text, WINDOWS);
            assert_eq!(report.status, Status::Unavailable, "{text}");
        }
        let (report, _) = run("3.3.1", r#"{"service":2,"disponible":true}"#, WINDOWS);
        assert_eq!(report.status, Status::UnknownService);
        assert_eq!(report.page, DOWNLOAD_PAGE);
    }

    #[test]
    fn empty_versions_and_missing_key_give_no_build() {
        let (report, target) = run("3.3.1", &body(&[], ""), WINDOWS);
        assert_eq!(report.verdict, Some(Verdict::NoBuild));
        assert!(target.is_none());
        let (report, _) = run("3.3.1", &body(&[("LIN-DEB", "3.4.0")], ""), WINDOWS);
        assert_eq!(report.verdict, Some(Verdict::NoBuild));
        assert_eq!(report.rows.len(), 1);
    }

    #[test]
    fn without_links_the_page_is_the_way() {
        let text = format!(
            r#"{{"service":1,"disponible":true,"versions":{{"WIN-SETUP":{}}}}}"#,
            entry("3.4.0")
        );
        let (report, target) = run("3.3.1", &text, WINDOWS);
        assert_eq!(report.verdict, Some(Verdict::Newer));
        assert!(target.is_none() && report.download.is_none());
    }

    #[test]
    fn a_link_outside_radinus_fr_is_never_followed() {
        let text = body(&[("WIN-SETUP", "3.4.0")], "")
            .replace("https://www.radinus.fr/", "https://ailleurs.example/");
        let (_, target) = run("3.3.1", &text, WINDOWS);
        assert!(target.is_none());
    }

    #[test]
    fn a_broken_entry_does_not_spoil_the_others() {
        let text = format!(
            r#"{{"service":1,"disponible":true,"nouveau":1,"versions":{{"WIN-SETUP":{{"version":"x"}},"LIN-DEB":{}}}}}"#,
            entry("3.4.0")
        );
        let (report, _) = run("3.3.1", &text, WINDOWS);
        assert_eq!(report.rows.len(), 1);
        assert_eq!(report.rows[0].key, "LIN-DEB");
    }

    #[test]
    fn an_avoided_version_is_warned_about() {
        let avoid = r#","eviter":[{"version":"3.2.0","conseillee":"3.1.0"}]"#;
        // La version conseillée, même plus ancienne, se télécharge quand le
        // lien la porte.
        let (report, target) = run("3.2.0", &body(&[("WIN-SETUP", "3.1.0")], avoid), WINDOWS);
        assert_eq!(report.recommended.as_deref(), Some("3.1.0"));
        assert_eq!(target.unwrap().version, "3.1.0");
        // Sinon, la page.
        let (_, target) = run("3.2.0", &body(&[("WIN-SETUP", "3.4.0")], avoid), WINDOWS);
        assert!(target.is_none());
        // Et une version à éviter n'est jamais proposée.
        let (report, target) = run("3.1.0", &body(&[("WIN-SETUP", "3.2.0")], avoid), WINDOWS);
        assert_eq!(report.verdict, Some(Verdict::Current));
        assert!(target.is_none());
        // Même quand les téléchargements sont suspendus.
        let (report, _) = run("3.2.0", &body(&[], avoid), WINDOWS);
        assert_eq!(report.recommended.as_deref(), Some("3.1.0"));
    }

    #[test]
    fn the_key_follows_the_installation() {
        let catalog = |keys: &[&str]| {
            let pairs: Vec<(&str, &str)> = keys.iter().map(|k| (*k, "3.4.0")).collect();
            match parse(&body(&pairs, ""), TRUSTED_PREFIX) {
                Response::Available(catalog) => catalog,
                _ => unreachable!(),
            }
        };
        let mac = |arm| Installation {
            os: Os::MacOs,
            packaging: None,
            arm,
            arm_machine: arm,
            portable: false,
        };
        let all = catalog(&["MAC-UNIV", "MAC-ARM", "MAC-INTEL"]);
        assert_eq!(mac(true).key(&all), Some("MAC-ARM"));
        assert_eq!(mac(false).key(&all), Some("MAC-INTEL"));
        assert_eq!(mac(true).key(&catalog(&["MAC-UNIV"])), Some("MAC-UNIV"));
        let linux = |packaging| Installation {
            os: Os::Linux,
            packaging,
            arm: false,
            arm_machine: false,
            portable: false,
        };
        assert_eq!(linux(Some(Packaging::AppImage)).key(&all), Some("LIN-APPIMAGE"));
        assert_eq!(linux(None).key(&all), None);
    }

    #[test]
    fn an_unknown_installation_is_never_guessed() {
        let unknown = Installation {
            packaging: None,
            ..WINDOWS
        };
        let (report, target) = run(
            "3.3.1",
            &body(&[("WIN-SETUP", "3.4.0"), ("WIN-MSI", "3.4.0")], ""),
            unknown,
        );
        assert_eq!(report.verdict, Some(Verdict::Newer));
        assert!(target.is_none());
        let (report, _) = run(
            "3.3.1",
            &body(&[("WIN-SETUP", "3.4.0"), ("WIN-MSI", "3.3.1")], ""),
            unknown,
        );
        assert_eq!(report.verdict, Some(Verdict::UnknownInstall));
    }

    #[test]
    fn a_portable_copy_is_sent_to_the_page() {
        let portable = Installation {
            portable: true,
            ..WINDOWS
        };
        let (report, target) = run("3.3.0", &body(&[("WIN-SETUP", "3.3.1")], ""), portable);
        assert_eq!(report.verdict, Some(Verdict::Newer));
        assert!(target.is_none());
    }

    #[test]
    fn an_arm_build_never_receives_an_intel_file() {
        for (os, packaging, key) in [
            (Os::Windows, Packaging::Setup, "WIN-ARM-SETUP"),
            (Os::Windows, Packaging::Msi, "WIN-ARM-MSI"),
            (Os::Linux, Packaging::Deb, "LIN-ARM-DEB"),
            (Os::Linux, Packaging::Rpm, "LIN-ARM-RPM"),
            (Os::Linux, Packaging::AppImage, "LIN-ARM-APPIMAGE"),
        ] {
            let arm = Installation {
                os,
                packaging: Some(packaging),
                arm: true,
                arm_machine: true,
                portable: false,
            };
            let intel = [
                ("WIN-SETUP", "3.4.0"),
                ("WIN-MSI", "3.4.0"),
                ("LIN-DEB", "3.4.0"),
                ("LIN-RPM", "3.4.0"),
                ("LIN-APPIMAGE", "3.4.0"),
            ];
            let (report, target) = run("3.3.1", &body(&intel, ""), arm);
            assert_eq!(report.verdict, Some(Verdict::NoBuild), "{key}");
            assert!(target.is_none());
            let (_, target) = run("3.3.1", &body(&[(key, "3.4.0")], ""), arm);
            assert_eq!(target.unwrap().key, key);
            // Type d'installation inconnu : seuls les fichiers ARM comptent.
            let unknown = Installation {
                packaging: None,
                ..arm
            };
            let (report, _) = run("3.3.1", &body(&intel, ""), unknown);
            assert_eq!(report.verdict, Some(Verdict::NoBuild));
        }
    }

    #[test]
    fn an_emulated_copy_on_an_arm_pc_is_offered_the_arm_file() {
        let emulated = Installation {
            arm_machine: true,
            ..WINDOWS
        };
        let both = [("WIN-SETUP", "3.4.0"), ("WIN-ARM-SETUP", "3.4.0")];
        let (_, target) = run("3.3.1", &body(&both, ""), emulated);
        assert_eq!(target.unwrap().key, "WIN-ARM-SETUP");
        let (_, target) = run("3.3.1", &body(&both[..1], ""), emulated);
        assert_eq!(target.unwrap().key, "WIN-SETUP");
    }

    #[test]
    fn a_version_can_be_avoided_without_a_recommendation() {
        let avoid = r#","eviter":[{"version":"3.2.0"}]"#;
        let (report, target) = run("3.2.0", &body(&[("WIN-SETUP", "3.4.0")], avoid), WINDOWS);
        assert!(report.avoided && report.recommended.is_none());
        assert_eq!(target.unwrap().version, "3.4.0");
    }

    #[test]
    fn the_message_stays_one_bounded_line() {
        let extra = format!(r#","information":"a\nb{}""#, "x".repeat(400));
        let (report, _) = run("3.3.1", &body(&[], &extra), WINDOWS);
        let message = report.information.unwrap();
        assert!(message.starts_with("a b") && message.chars().count() <= 300);
    }

    #[test]
    fn a_file_is_verified_by_size_then_fingerprint() {
        let path = std::env::temp_dir().join(format!("radinus-verify-{}", std::process::id()));
        std::fs::write(&path, b"abc").unwrap();
        assert!(verify(&path, 3, HASH).unwrap());
        assert!(!verify(&path, 4, HASH).unwrap());
        std::fs::write(&path, b"abd").unwrap();
        assert!(!verify(&path, 3, HASH).unwrap());
        std::fs::remove_file(&path).unwrap();
    }
}
