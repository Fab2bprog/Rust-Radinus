//! Le seul appel réseau de Radinus : « Rechercher des mises à jour ».
//!
//! **Uniquement à la demande de l'utilisateur** — jamais au démarrage — et
//! sans rien envoyer : une requête nue, sans paramètre ni nom de logiciel.
//! Tout ce qui se juge est dans `radinus_core::updates` ; ici, on ne fait que
//! demander, recevoir et ranger le fichier.

use std::io::{Read, Write};
use std::path::{Path, PathBuf};
use std::sync::atomic::{AtomicU64, Ordering};
use std::sync::Mutex;
use std::time::Duration;

use radinus_core::updates::{self, Installation, Os, Packaging, Report, Target};
use tauri::utils::config::BundleType;

/// Ce que la dernière recherche a trouvé. La fenêtre ne reçoit jamais
/// d'adresse : elle demande « télécharge » ou « ouvre la page », et les
/// adresses sont celles retenues ici.
#[derive(Default)]
pub struct Session {
    pub found: Mutex<Found>,
    /// Le numéro du téléchargement en cours : l'annuler, c'est en changer.
    pub attempt: AtomicU64,
}

#[derive(Default)]
pub struct Found {
    pub targets: Vec<Target>,
    pub page: Option<String>,
    pub file: Option<PathBuf>,
}

/// L'adresse du service, et le préfixe hors duquel rien n'est suivi.
///
/// En développement seulement, `RADINUS_UPDATE_URL` permet d'interroger un
/// service d'essai ; un binaire publié ignore la variable.
pub fn service() -> (String, String) {
    #[cfg(debug_assertions)]
    if let Ok(url) = std::env::var("RADINUS_UPDATE_URL") {
        let start = url.find("://").map_or(0, |at| at + 3);
        let end = url[start..].find('/').map_or(url.len(), |at| start + at);
        let prefix = format!("{}/", &url[..end]);
        return (url, prefix);
    }
    (
        updates::SERVICE_URL.to_string(),
        updates::TRUSTED_PREFIX.to_string(),
    )
}

/// Comment ce Radinus-ci a été installé, sans rien deviner.
pub fn installation(portable: bool) -> Installation {
    let os = if cfg!(target_os = "windows") {
        Os::Windows
    } else if cfg!(target_os = "macos") {
        Os::MacOs
    } else if cfg!(target_os = "linux") {
        Os::Linux
    } else {
        Os::Other
    };
    // La marque que l'empaqueteur de Tauri écrit dans le binaire ; absente
    // d'un binaire compilé à la main.
    let mut packaging = match tauri::utils::platform::bundle_type() {
        Some(BundleType::Nsis) => Some(Packaging::Setup),
        Some(BundleType::Msi) => Some(Packaging::Msi),
        Some(BundleType::Deb) => Some(Packaging::Deb),
        Some(BundleType::Rpm) => Some(Packaging::Rpm),
        Some(BundleType::AppImage) => Some(Packaging::AppImage),
        _ => None,
    };
    if os == Os::Linux && std::env::var_os("APPIMAGE").is_some() {
        packaging = Some(Packaging::AppImage);
    }
    Installation {
        os,
        packaging,
        arm: cfg!(target_arch = "aarch64"),
        arm_machine: cfg!(target_arch = "aarch64") || windows_machine_is_arm(),
        portable,
    }
}

/// Le vrai processeur de la machine : une version Intel en émulation sur un PC
/// ARM se croit sur un PC Intel, `IsWow64Process2` dit la vérité. Déclaré ici
/// plutôt que de prendre une dépendance pour deux fonctions.
#[cfg(target_os = "windows")]
fn windows_machine_is_arm() -> bool {
    use std::ffi::c_void;
    /// `IMAGE_FILE_MACHINE_ARM64`.
    const ARM64: u16 = 0xAA64;
    #[link(name = "kernel32")]
    unsafe extern "system" {
        fn GetCurrentProcess() -> *mut c_void;
        fn IsWow64Process2(process: *mut c_void, emulated: *mut u16, native: *mut u16) -> i32;
    }
    let (mut emulated, mut native) = (0u16, 0u16);
    // SAFETY: le pseudo-descripteur du processus courant est toujours valable,
    // et les deux mots sont à nous.
    let answered = unsafe { IsWow64Process2(GetCurrentProcess(), &mut emulated, &mut native) };
    answered != 0 && native == ARM64
}

#[cfg(not(target_os = "windows"))]
fn windows_machine_is_arm() -> bool {
    false
}

fn agent(
    https_only: bool,
    connect: Duration,
    whole: Option<Duration>,
) -> ureq::Agent {
    ureq::Agent::config_builder()
        // La bibliothèque de sécurité et les certificats du système.
        .tls_config(
            ureq::tls::TlsConfig::builder()
                .provider(ureq::tls::TlsProvider::NativeTls)
                .root_certs(ureq::tls::RootCerts::PlatformVerifier)
                .build(),
        )
        .https_only(https_only)
        .timeout_connect(Some(connect))
        .timeout_global(whole)
        // Chaîne vide : aucun en-tête « User-Agent » n'est envoyé.
        .user_agent("")
        .build()
        .into()
}

/// La réponse du service, ou rien : pas de réseau, délai dépassé, code autre
/// que 200.
pub fn fetch(url: &str) -> Option<String> {
    let agent = agent(
        url.starts_with("https://"),
        Duration::from_secs(5),
        Some(Duration::from_secs(10)),
    );
    let mut response = agent.get(url).call().ok()?;
    if response.status().as_u16() != 200 {
        return None;
    }
    response
        .body_mut()
        .with_config()
        .limit(64 * 1024)
        .read_to_string()
        .ok()
}

/// Cherche et juge.
pub fn check(session: &Session, current: &str, portable: bool) -> (Report, Installation) {
    let (url, trusted) = service();
    let installation = installation(portable);
    let response = match fetch(&url) {
        Some(body) => updates::parse(&body, &trusted),
        None => updates::Response::Unavailable,
    };
    let (report, targets) = updates::evaluate(current, &response, &installation);
    if let Ok(mut found) = session.found.lock() {
        found.targets = targets;
        found.page = Some(report.page.clone());
        found.file = None;
    }
    (report, installation)
}

#[derive(Debug, Clone, Copy, PartialEq, Eq)]
pub enum Failure {
    Network,
    /// La taille ou l'empreinte ne correspondent pas.
    Corrupt,
    Cancelled,
    Disk,
}

impl Failure {
    pub fn key(self) -> &'static str {
        match self {
            Self::Network => "network",
            Self::Corrupt => "corrupt",
            Self::Cancelled => "cancelled",
            Self::Disk => "disk",
        }
    }
}

/// Un nom libre dans `folder` : on n'écrase jamais un fichier de
/// l'utilisateur.
fn free_path(folder: &Path, name: &str) -> PathBuf {
    let (stem, extension) = name.rsplit_once('.').unwrap_or((name, ""));
    let mut path = folder.join(name);
    let mut number = 2;
    while path.exists() {
        path = folder.join(format!("{stem}_{number}.{extension}"));
        number += 1;
    }
    path
}

/// Télécharge dans `folder`, vérifie, et rend le chemin du fichier. Rien ne
/// reste sur le disque quand quelque chose ne va pas, et **rien n'est jamais
/// lancé**.
pub fn download(
    session: &Session,
    target: &Target,
    folder: &Path,
    mut progress: impl FnMut(u64),
) -> Result<PathBuf, Failure> {
    let attempt = session.attempt.fetch_add(1, Ordering::SeqCst) + 1;
    let cancelled = || session.attempt.load(Ordering::SeqCst) != attempt;
    let name = target.file_name();

    // Déjà là, et intact : inutile de le reprendre.
    let existing = folder.join(&name);
    if updates::verify(&existing, target.size, &target.sha256).unwrap_or(false) {
        return Ok(existing);
    }

    std::fs::create_dir_all(folder).map_err(|_| Failure::Disk)?;
    let agent = ureq::Agent::config_builder()
        .tls_config(
            ureq::tls::TlsConfig::builder()
                .provider(ureq::tls::TlsProvider::NativeTls)
                .root_certs(ureq::tls::RootCerts::PlatformVerifier)
                .build(),
        )
        .https_only(target.url.starts_with("https://"))
        .timeout_connect(Some(Duration::from_secs(15)))
        .timeout_recv_response(Some(Duration::from_secs(30)))
        .timeout_recv_body(Some(Duration::from_secs(30 * 60)))
        .user_agent("")
        .build();
    let agent: ureq::Agent = agent.into();
    let response = agent.get(&target.url).call().map_err(|_| Failure::Network)?;
    // Les erreurs de `download.php` sont des pages HTML : seul 200 s'écrit.
    if response.status().as_u16() != 200 {
        return Err(Failure::Network);
    }

    let part = folder.join(format!("{name}.{}-{attempt}.part", std::process::id()));
    let received = (|| {
        let mut file = std::fs::File::create(&part).map_err(|_| Failure::Disk)?;
        let mut reader = response.into_body().into_reader();
        let mut buffer = vec![0u8; 64 * 1024];
        let mut total = 0u64;
        loop {
            let read = reader.read(&mut buffer).map_err(|_| Failure::Network)?;
            if cancelled() {
                return Err(Failure::Cancelled);
            }
            if read == 0 {
                break;
            }
            total += read as u64;
            if total > target.size {
                return Err(Failure::Corrupt);
            }
            file.write_all(&buffer[..read]).map_err(|_| Failure::Disk)?;
            progress(total);
        }
        file.sync_all().map_err(|_| Failure::Disk)?;
        drop(file);
        if !updates::verify(&part, target.size, &target.sha256).map_err(|_| Failure::Disk)? {
            return Err(Failure::Corrupt);
        }
        let destination = free_path(folder, &name);
        std::fs::rename(&part, &destination).map_err(|_| Failure::Disk)?;
        Ok(destination)
    })();
    if received.is_err() {
        let _ = std::fs::remove_file(&part);
    }
    received
}

#[cfg(test)]
mod tests {
    use super::*;
    use std::net::TcpListener;

    /// Un service d'essai sur la machine même : il répond une fois.
    fn serve(status: &str, body: &[u8]) -> String {
        let listener = TcpListener::bind("127.0.0.1:0").unwrap();
        let url = format!("http://{}/x", listener.local_addr().unwrap());
        let head = format!(
            "HTTP/1.1 {status}\r\nContent-Length: {}\r\nConnection: close\r\n\r\n",
            body.len()
        );
        let body = body.to_vec();
        std::thread::spawn(move || {
            let (mut stream, _) = listener.accept().unwrap();
            let mut request = [0u8; 2048];
            let _ = stream.read(&mut request);
            let _ = stream.write_all(head.as_bytes());
            let _ = stream.write_all(&body);
        });
        url
    }

    fn folder(name: &str) -> PathBuf {
        let folder = std::env::temp_dir().join(format!("radinus-{name}-{}", std::process::id()));
        let _ = std::fs::remove_dir_all(&folder);
        folder
    }

    fn target(url: String) -> Target {
        Target {
            key: "LIN-DEB".to_string(),
            version: "9.0.0".to_string(),
            url,
            size: 3,
            sha256: "ba7816bf8f01cfea414140de5dae2223b00361a396177a9cb410ff61f20015ad".to_string(),
        }
    }

    #[test]
    fn only_a_200_answer_is_read() {
        assert_eq!(fetch(&serve("200 OK", b"{}")).as_deref(), Some("{}"));
        assert_eq!(fetch(&serve("500 Error", b"{}")), None);
        assert_eq!(fetch("http://127.0.0.1:1/x"), None);
    }

    #[test]
    fn a_good_file_is_kept_and_a_bad_one_deleted() {
        let folder = folder("download");
        let session = Session::default();
        let bad = download(&session, &target(serve("200 OK", b"abd")), &folder, |_| {});
        assert_eq!(bad, Err(Failure::Corrupt));
        let long = download(&session, &target(serve("200 OK", b"abcd")), &folder, |_| {});
        assert_eq!(long, Err(Failure::Corrupt));
        let missing = download(&session, &target(serve("404 Not Found", b"abc")), &folder, |_| {});
        assert_eq!(missing, Err(Failure::Network));
        assert_eq!(std::fs::read_dir(&folder).unwrap().count(), 0);
        let good = download(&session, &target(serve("200 OK", b"abc")), &folder, |_| {}).unwrap();
        assert_eq!(std::fs::read(&good).unwrap(), b"abc");
        // Déjà là et intact : aucun second appel n'est nécessaire.
        let again = download(&session, &target("http://127.0.0.1:1/x".into()), &folder, |_| {});
        assert_eq!(again, Ok(good));
        std::fs::remove_dir_all(&folder).unwrap();
    }

    #[test]
    fn cancelling_leaves_nothing_behind() {
        let folder = folder("cancel");
        let session = Session::default();
        let stopped = download(&session, &target(serve("200 OK", b"abc")), &folder, |_| {
            session.attempt.fetch_add(1, Ordering::SeqCst);
        });
        assert_eq!(stopped, Err(Failure::Cancelled));
        assert_eq!(std::fs::read_dir(&folder).unwrap().count(), 0);
        std::fs::remove_dir_all(&folder).unwrap();
    }
}
