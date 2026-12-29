# The snap version of Radinus

Radinus is published on the Snap Store under the name `radinus`. The snap is
built **from this same folder**, on Linux, and changes nothing for anyone else:
`npm run tauri build` keeps producing the macOS, Windows and Linux packages of
the website, which behave as before (decision P-95). All they carry of the snap
is two sentences in the language files, which they never show.

## Building it

Once, on an Ubuntu machine:

```bash
sudo snap install snapcraft --classic
sudo snap install lxd
sudo lxd init --auto
sudo usermod -aG lxd "$USER"   # then log out and in again
```

Then, in the folder of Radinus:

```bash
npm run snap
```

Neither Rust nor Node.js needs to be up to date on that machine: `snapcraft`
builds inside a clean Ubuntu of its own. The first build downloads several
gigabytes. The result is `radinus_<version>_amd64.snap`; the version is the one
of `src-tauri/tauri.conf.json`.

## Trying it

```bash
sudo snap install --dangerous ./radinus_<version>_amd64.snap
sudo snap connect radinus:cups-control      # to print
sudo snap connect radinus:removable-media   # USB drives
```

**Save a backup of your databases outside `~/snap` first** if a Radinus of the
store already holds real data. `sudo snap remove radinus` deletes them.

Look at:

- windows open quickly, as in the version of the store;
- the texts read well, Chinese, Arabic, Hebrew, Greek and Russian included;
- « Rechercher des mises à jour » is greyed;
- deleting a test database announces a permanent deletion, and the database goes;
- an attachment taken off is in the trash **of the desktop**, not lost;
- a PDF report opens;
- the lists of the Préférences keep what is chosen.

To return to the version of the store:
`sudo snap refresh radinus --amend --stable`.

## Publishing it

```bash
snapcraft login
snapcraft upload --release=edge radinus_<version>_amd64.snap
```

Install the store's `stable` version, create a test database, then
`sudo snap refresh radinus --edge`: **the database must still be there**. If it
is, release that revision to everyone, who will receive it automatically:

```bash
snapcraft release radinus <revision> stable
```

## What is different, and where

| In the snap | Why | Where |
|---|---|---|
| « Rechercher des mises à jour » is greyed | The store updates Radinus | `src-tauri/src/menu.rs` |
| A deleted database is erased for good, and the question says so | As in the first versions published there | `commands.rs`, `system.rs` |
| An attachment goes through the desktop's trash portal | A snap's own trash is hidden from the user | `system.rs` |
| Data in `~/snap/radinus/common/radinus` | Shared by every revision. **Never change it** | `snap/local/bin/radinus-env` |
| PDFs written in `~/snap/radinus/common/tmp`, erased after a day | The viewer cannot see a snap's `/tmp` | `snap/local/bin/radinus-env` |
| « Devise système » reads GNOME's locales | The snap's base has no currency: an American would see euros | `snap/local/bin/radinus-env` |
| Its own short font rules | The 114 files of the GNOME base are read again for every window: 5.2 s instead of 0.74 | `snap/local/etc/radinus-fonts.conf` |

The first three are Rust, behind the Cargo feature `snap`, off by default and
refused by the compiler outside Linux. Only `snap/snapcraft.yaml` turns it on,
and the build stops if the program it made is not the snap one.

To check that version without building a package:

```bash
cargo clippy --workspace --all-targets --features radinus/snap -- -D warnings
cargo test --workspace --features radinus/snap
```
