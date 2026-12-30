<div align="center">

<h1>homebrew-tap</h1>

<strong>One Homebrew tap for the kodougu command-line tools, the other tools I maintain, and the apps Homebrew does not ship.</strong>

English | [日本語](README.ja.md) | [简体中文](README.zh-Hans.md) | [繁體中文 (香港)](README.zh-HK.md)

[![ci](https://img.shields.io/github/actions/workflow/status/gufranco/homebrew-tap/ci.yml?branch=main&style=flat-square&label=ci)](https://github.com/gufranco/homebrew-tap/actions/workflows/ci.yml)
[![upstream](https://img.shields.io/github/actions/workflow/status/gufranco/homebrew-tap/upstream.yml?branch=main&style=flat-square&label=upstream)](https://github.com/gufranco/homebrew-tap/actions/workflows/upstream.yml)
[![license](https://img.shields.io/github/license/gufranco/homebrew-tap?style=flat-square&label=license)](LICENSE)

<p align="center">
  <a href="#quick-start"><strong>Quick start</strong></a> |
  <a href="#how-it-stays-current">How it stays current</a> |
  <a href="#development">Development</a>
</p>

</div>

22 formulae, 22 casks, and the Ruby code that keeps them current. Tapping it is a small clone: it holds formula and cask definitions, never project source.

---

```console
$ brew search gufranco/tap/
gufranco/tap/anypatch
gufranco/tap/aseprite
gufranco/tap/enban
gufranco/tap/fdstoolkit
gufranco/tap/fusho
gufranco/tap/henkan
gufranco/tap/jimaku
gufranco/tap/kakikomi
gufranco/tap/katazuke
gufranco/tap/kiban
gufranco/tap/kirisute
gufranco/tap/kiyome
gufranco/tap/maeyomi
gufranco/tap/marsdev
gufranco/tap/maxcso
gufranco/tap/nazuke
gufranco/tap/nisemono
gufranco/tap/redumper
gufranco/tap/shiwake
gufranco/tap/torrentzip
gufranco/tap/yakitsuke
gufranco/tap/zsnes

gufranco/tap/azahar
gufranco/tap/famistudio
gufranco/tap/flycast
gufranco/tap/furnace
gufranco/tap/huion-tablet
gufranco/tap/lazpaint
gufranco/tap/ldtk
gufranco/tap/libresprite
gufranco/tap/lmms
gufranco/tap/m-vave-cubesuite
gufranco/tap/m-vave-m-upgrade
gufranco/tap/m-vave-midi-suite
gufranco/tap/melonds
gufranco/tap/mesen
gufranco/tap/opencore-patcher@beta
gufranco/tap/pikopixel
gufranco/tap/pixelorama
gufranco/tap/rpcs3
gufranco/tap/shadps4
gufranco/tap/socalabs-sn76489
gufranco/tap/sunvox
gufranco/tap/vita3k
```

<a id="quick-start"></a>

## Quick start

### Prerequisites

[Homebrew](https://brew.sh) on macOS. The casks and `aseprite` are macOS only.

### Install

```bash
brew tap gufranco/tap
brew install gufranco/tap/kakikomi
brew install --cask gufranco/tap/pixelorama
```

### Verify

```bash
brew test gufranco/tap/kakikomi
kakikomi doctor
```

`brew test` runs the formula's own test block. Every kodougu tool also has a `doctor` command that lists each dependency it found.

## Usage

Every package, grouped by what it is for. `brew install gufranco/tap/<name>` installs any of them, formula or cask.

### Emulators

| Name | Type | What it emulates |
|:-----|:-----|:-----|
| [azahar](https://azahar-emu.org/) | cask | Nintendo 3DS; the successor to Citra and Lime3DS |
| [flycast](https://github.com/flyinghead/flycast) | cask | Dreamcast, Naomi and Atomiswave |
| [melonds](https://melonds.kuribo64.net/) | cask | Nintendo DS and DSi |
| [mesen](https://github.com/nesdev-org/MesenCE) | cask | NES, SNES, Game Boy, Game Boy Advance, PC Engine, Master System, Game Gear and WonderSwan; needs macOS 15 and installs SDL2 |
| [rpcs3](https://rpcs3.net/) | cask | PlayStation 3; needs macOS 15 |
| [shadps4](https://shadps4.net/) | cask | PlayStation 4; the command is `shadps4`, needs macOS 26 and runs under Rosetta 2 |
| [vita3k](https://vita3k.org/) | cask | PlayStation Vita |
| [zsnes](https://github.com/xyproto/zsnes) | formula | Super Nintendo; built from the fork that ported its x86 assembly to C |

### Game media and patches

| Name | Type | What it does |
|:-----|:-----|:-----|
| [anypatch](https://github.com/gufranco/anypatch) | formula | Reads, writes, merges and converts binary patches in every documented format |
| [fdstoolkit](https://github.com/gufranco/fdstoolkit) | formula | Reads, judges, reconstructs and writes Famicom Disk System media |
| [henkan](https://github.com/gufranco/henkan) | formula | Converts, verifies and stores game disc images and game packages |
| [kirisute](https://github.com/gufranco/kirisute) | formula | Cuts Game Boy Advance, DS, DSi and 3DS ROMs and PSP ISOs down to their real size, renames them after their headers, and compresses PSP ISOs for ARK |
| [maeyomi](https://github.com/gufranco/maeyomi) | formula | Prints playable cards for Barcode Battler machines and barcode games |
| [maxcso](https://github.com/unknownbrackets/maxcso) | formula | Compresses PSP and PS2 disc images to CSO, ZSO or DAX, multithreaded |
| [redumper](https://github.com/superg/redumper) | formula | Dumps CDs, DVDs, HD DVDs and Blu-ray discs from a drive, sector by sector, for preservation; the build takes a few minutes |

### Software and game development

| Name | Type | What it does |
|:-----|:-----|:-----|
| [kiban](https://github.com/gufranco/kiban) | formula | Runs Docker and the local databases a project needs, in a native VM on a Mac and with no VM on Linux |
| [ldtk](https://ldtk.io/) | cask | 2D level editor |
| [marsdev](https://github.com/andwn/marsdev) | formula | Builds the Marsdev toolchain for Sega Mega Drive homebrew, GCC for the 68000 with SGDK; `source $(brew --prefix marsdev)/libexec/mars/mars.sh` sets `MARSDEV` and `GDK`; the build takes a while |

### Pixel art and images

| Name | Type | What it does |
|:-----|:-----|:-----|
| [aseprite](https://www.aseprite.org/) | formula | Builds the Aseprite sprite editor from its published source and the matching prebuilt Skia, which you are licensed to do for personal use; the build takes a while |
| [lazpaint](https://bgrabitmap.github.io/lazpaint/) | cask | Image editor with layers, filters and scripting; runs under Rosetta 2 |
| [libresprite](https://libresprite.github.io/) | cask | Free fork of the Aseprite sprite editor |
| [pikopixel](https://twilightedge.com/mac/pikopixel/) | cask | Pixel-art editor for indexed-palette images; runs under Rosetta 2 |
| [pixelorama](https://orama-interactive.itch.io/pixelorama) | cask | Sprite editor and pixel art tool |

### Music and audio

| Name | Type | What it does |
|:-----|:-----|:-----|
| [famistudio](https://famistudio.org/) | cask | Music editor for the NES and Famicom and their sound expansions; installs the .NET 8 runtime it needs |
| [furnace](https://tildearrow.org/furnace/) | cask | Multi-system chiptune tracker |
| [lmms](https://lmms.io/) | cask | Digital audio workstation; runs under Rosetta 2 |
| [m-vave-cubesuite](https://www.m-vave.com/download.html) | cask | Editor for the M-VAVE loopers, Cube Baby amplifiers, H8, Chocolate, Cube Sugar and IR Box; runs under Rosetta 2 |
| [m-vave-m-upgrade](https://www.m-vave.com/download.html) | cask | Firmware updater for the M-VAVE effects pedals and SMK-37 keyboards; needs macOS 12 |
| [m-vave-midi-suite](https://www.m-vave.com/download.html) | cask | Editor for the M-VAVE SMK keyboards and the SMC-PAD and SMC-Mixer controllers |
| [socalabs-sn76489](https://socalabs.com/synths/sn76489/) | cask | Synthesizer emulating the SN76489, the sound chip of the Sega Master System, as AU, VST, VST3 and CLAP |
| [sunvox](https://www.warmplace.ru/soft/sunvox/) | cask | Modular synthesizer and tracker |

### Video and subtitles

| Name | Type | What it does |
|:-----|:-----|:-----|
| [jimaku](https://github.com/gufranco/jimaku) | formula | Downloads subtitles for videos and saves them as UTF-8 |
| [yakitsuke](https://github.com/gufranco/yakitsuke) | formula | Turns any video into Video CD images, split across discs, with readable subtitles |

### Disks and optical discs

| Name | Type | What it does |
|:-----|:-----|:-----|
| [enban](https://github.com/gufranco/enban) | formula | Full-screen terminal app for writing, reading, building and verifying CD, DVD and Blu-ray discs, its jobs arriving one release at a time |
| [kakikomi](https://github.com/gufranco/kakikomi) | formula | Writes a disk image to removable media, verified chunk by chunk, never mounted |
| [katazuke](https://github.com/gufranco/katazuke) | formula | Clears the junk other systems leave on a FAT or exFAT disk, then sorts its folders |
| [kiyome](https://github.com/gufranco/kiyome) | formula | Overwrites a disk with five verified patterns and names any failing bit line |
| [nisemono](https://github.com/gufranco/nisemono) | formula | Writes tagged blocks across an SD card or USB drive and reads them back to find a fake card's real capacity |

### Files and archives

| Name | Type | What it does |
|:-----|:-----|:-----|
| [nazuke](https://github.com/gufranco/nazuke) | formula | Gives long file names short, readable and unique 8.3 names, so FAT12 and FAT16 devices read them |
| [shiwake](https://github.com/gufranco/shiwake) | formula | Sorts the files of a folder into A to Z subfolders by their first letter |
| [torrentzip](https://github.com/0-wiz-0/trrntzip) | formula | Rezips archives into the canonical, reproducible TorrentZip form; the command is `trrntzip` |

### System and security

| Name | Type | What it does |
|:-----|:-----|:-----|
| [fusho](https://github.com/gufranco/fusho) | formula | Sends an encrypted message through any chat, using the recipient's published SSH keys |
| [huion-tablet](https://www.huion.com/download) | cask | Huion's driver and settings app for its pen tablets and pen displays, such as the Inspiroy H320M |
| [opencore-patcher@beta](https://dortania.github.io/OpenCore-Legacy-Patcher/) | cask | OpenCore Legacy Patcher, which runs newer macOS on unsupported Macs; upstream warns that its release candidates can crash the system and lose data |

### Notes on the packages

- **kodougu.** `enban`, `fusho`, `jimaku`, `kakikomi`, `katazuke`, `kiban`, `kirisute`, `kiyome`, `nazuke`, `nisemono`, `shiwake` and `yakitsuke` share one interface, described in each tool's `FAMILY.md`.
- **Other tools of mine.** `anypatch`, `fdstoolkit`, `henkan` and `maeyomi`. Every other package is third-party.
- **Apps Homebrew dropped.** homebrew-cask removed `furnace`, `lazpaint`, `ldtk`, `libresprite`, `lmms`, `pikopixel`, `pixelorama` and `sunvox` when the apps stopped passing notarization, and never had a cask for `famistudio`, which is not signed. These casks install the upstream builds unchanged and respect Gatekeeper.
- **Emulators.** homebrew-cask only accepts apps that pass Gatekeeper, and the macOS builds of the emulator casks do not. Each cask installs the upstream build unchanged.
- **Blocked on first launch.** If macOS blocks an app, remove the quarantine flag with `xattr -dr com.apple.quarantine /Applications/<App>.app`, or install it with `--no-quarantine`.
- **Release candidates.** homebrew-cask ships OpenCore Legacy Patcher only as a stable release. `opencore-patcher@beta` installs the newest upstream release, release candidate or final. It conflicts with Homebrew's stable cask of the same app, so uninstall that one first.
- **Audio plugins.** homebrew-cask has no cask for `socalabs-sn76489`. The cask installs the developer's signed and notarized package, which puts every plugin format under `/Library/Audio/Plug-Ins`.
- **Device software.** homebrew-cask has no cask for `huion-tablet` or the three `m-vave` apps, which set up and update Huion pen tablets and M-VAVE instruments and effects. Each cask installs the vendor's signed and notarized build.

<a id="how-it-stays-current"></a>

## How it stays current

- **A release of one of my tools.** The tool's repository sends a `formula-bump` dispatch with the new tag. The tap downloads that tag's archive, or the source archive the release attaches when the dispatch names one, checks that the version inside matches the tag, rewrites the formula's `url` and `sha256`, builds the formula from source, runs its test block, and only then commits to `main`. A dispatch for a tag older than the formula's current one changes nothing.
- **Third-party apps.** Three times a day, a job compares each cask, `aseprite`, `marsdev`, `maxcso`, `redumper`, `torrentzip` and `zsnes` with upstream and opens a pull request when a newer version is out. A pull request that changes a formula builds it from source and runs its test block. Once every check on the pull request passes, it merges itself. A check GitHub cancels, such as one no runner picked up, is rerun up to two more times, and a sweep three times a day merges any pull request left green.
- **The tap itself.** CI runs on every push: the tests on Ubuntu and macOS, the workflow lint, and Homebrew's style rules. A separate upstream check runs Homebrew's strict online audit of every formula and cask three times a day and on every push that changes them, so a download that disappears or changes shows up within hours on its own badge, without turning the CI badge red. A run on `main` that no runner picked up is rerun up to two more times. On a pull request it audits only the formulae and casks that pull request changes, so one broken download never holds up the other updates. Dependabot checks the GitHub Actions and the gems every weekday, and its pull requests merge the same way. Renovate checks the runner images and the Ruby and Go versions three times a day; a person merges its pull requests.

<a id="development"></a>

## Development

```bash
bundle install
bundle exec rake hooks
```

| Command | Description |
|:--------|:------------|
| `bundle exec rake test` | The Minitest suite, with a 100% line and branch coverage gate on every file |
| `bundle exec rake lint` | actionlint on the workflows and yamllint on every YAML file |
| `bundle exec rake style` | Homebrew's tap style rules on every formula, cask and Ruby file |
| `bundle exec rake audit` | Homebrew's strict online audit of every formula and cask, or with `AUDIT_BASE` set to a commit, of those changed since it |
| `bundle exec rake check` | lint, test and style |
| `bundle exec rake hooks` | A pre-commit hook that runs lint and test |
| `bundle exec rake formula:bump NAME=x TAG=vX.Y.Z` | Points `Formula/x.rb` at a release, as the bump workflow does |

`rake style` and `rake audit` check the tap Homebrew has installed, so they first fast-forward that clone to this checkout's `HEAD`. The tests run the real `git` and `curl` against temporary repositories and archives.

## License

[MIT](LICENSE)
