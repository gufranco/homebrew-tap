<div align="center">

<h1>homebrew-tap</h1>

<strong>一個 Homebrew tap，收錄 kodougu 命令行工具、我維護的其他工具，以及 Homebrew 不提供的應用程式。</strong>

[English](README.md) | [日本語](README.ja.md) | [简体中文](README.zh-Hans.md) | 繁體中文 (香港)

[![ci](https://img.shields.io/github/actions/workflow/status/gufranco/homebrew-tap/ci.yml?branch=main&style=flat-square&label=ci)](https://github.com/gufranco/homebrew-tap/actions/workflows/ci.yml)
[![upstream](https://img.shields.io/github/actions/workflow/status/gufranco/homebrew-tap/upstream.yml?branch=main&style=flat-square&label=upstream)](https://github.com/gufranco/homebrew-tap/actions/workflows/upstream.yml)
[![license](https://img.shields.io/github/license/gufranco/homebrew-tap?style=flat-square&label=license)](LICENSE)

<p align="center">
  <a href="#quick-start"><strong>快速開始</strong></a> |
  <a href="#how-it-stays-current">如何保持最新</a> |
  <a href="#development">開發</a>
</p>

</div>

22 個 formula、22 個 cask，以及令它們保持最新的 Ruby 程式碼。tap 是一個很小的 clone：只包含 formula 和 cask 的定義，從不包含項目原始碼。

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

## 快速開始

### 前提條件

macOS 上的 [Homebrew](https://brew.sh)。cask 和 `aseprite` 只支援 macOS。

### 安裝

```bash
brew tap gufranco/tap
brew install gufranco/tap/kakikomi
brew install --cask gufranco/tap/pixelorama
```

### 驗證

```bash
brew test gufranco/tap/kakikomi
kakikomi doctor
```

`brew test` 執行 formula 本身的測試。每個 kodougu 工具亦設有 `doctor` 指令，列出它找到的每項依賴。

## 用法

所有套件按用途分類。無論是 formula 還是 cask，都可以用 `brew install gufranco/tap/<name>` 安裝。

### 模擬器

| 名稱 | 類型 | 模擬的機種 |
|:-----|:-----|:-----|
| [azahar](https://azahar-emu.org/) | cask | 任天堂 3DS；Citra 及 Lime3DS 的後繼 |
| [flycast](https://github.com/flyinghead/flycast) | cask | Dreamcast、NAOMI 及 Atomiswave |
| [melonds](https://melonds.kuribo64.net/) | cask | 任天堂 DS 及 DSi |
| [mesen](https://github.com/nesdev-org/MesenCE) | cask | FC、超級任天堂、Game Boy、Game Boy Advance、PC Engine、Master System、Game Gear 及 WonderSwan；需要 macOS 15，並會安裝 SDL2 |
| [rpcs3](https://rpcs3.net/) | cask | PlayStation 3；需要 macOS 15 |
| [shadps4](https://shadps4.net/) | cask | PlayStation 4；指令名稱是 `shadps4`，需要 macOS 26，經 Rosetta 2 執行 |
| [vita3k](https://vita3k.org/) | cask | PlayStation Vita |
| [zsnes](https://github.com/xyproto/zsnes) | formula | 超級任天堂；從把 x86 組合語言移植到 C 的分支建置 |

### 遊戲媒體與修補檔

| 名稱 | 類型 | 用途 |
|:-----|:-----|:-----|
| [anypatch](https://github.com/gufranco/anypatch) | formula | 讀取、寫入、合併及轉換所有已公開格式的二進制修補檔 |
| [fdstoolkit](https://github.com/gufranco/fdstoolkit) | formula | 讀取、評估、重建及寫入 Famicom 磁碟機媒體 |
| [henkan](https://github.com/gufranco/henkan) | formula | 轉換、校驗及保存遊戲光碟映像檔和遊戲套件 |
| [kirisute](https://github.com/gufranco/kirisute) | formula | 把 Game Boy Advance、DS、DSi 和 3DS 的 ROM 以及 PSP 的 ISO 剪裁至實際大小，按標頭資料重新命名，並為 ARK 壓縮 PSP 的 ISO |
| [maeyomi](https://github.com/gufranco/maeyomi) | formula | 為 Barcode Battler 及條碼遊戲列印可用的卡片 |
| [maxcso](https://github.com/unknownbrackets/maxcso) | formula | 以多線程把 PSP 及 PS2 光碟映像壓縮為 CSO、ZSO 或 DAX |
| [redumper](https://github.com/superg/redumper) | formula | 從光碟機逐磁區轉儲 CD、DVD、HD DVD 及藍光光碟，用於保存；建置需要幾分鐘 |

### 軟件與遊戲開發

| 名稱 | 類型 | 用途 |
|:-----|:-----|:-----|
| [kiban](https://github.com/gufranco/kiban) | formula | 運行 Docker 及項目所需的本機數據庫：在 Mac 上用原生虛擬機，在 Linux 上不用虛擬機 |
| [ldtk](https://ldtk.io/) | cask | 2D 關卡編輯器 |
| [marsdev](https://github.com/andwn/marsdev) | formula | 建置用於 SEGA Mega Drive 自製軟件的 Marsdev 工具鏈，即針對 68000 的 GCC 及 SGDK；`source $(brew --prefix marsdev)/libexec/mars/mars.sh` 會設定 `MARSDEV` 及 `GDK`；建置需時 |

### 像素畫與圖像

| 名稱 | 類型 | 用途 |
|:-----|:-----|:-----|
| [aseprite](https://www.aseprite.org/) | formula | 以官方公開的原始碼及對應的預先編譯 Skia 建置 Aseprite 精靈編輯器，個人使用獲准如此建置；建置需時 |
| [lazpaint](https://bgrabitmap.github.io/lazpaint/) | cask | 支援圖層、濾鏡及指令碼的圖像編輯器；經 Rosetta 2 執行 |
| [libresprite](https://libresprite.github.io/) | cask | Aseprite 精靈編輯器的自由分支 |
| [pikopixel](https://twilightedge.com/mac/pikopixel/) | cask | 針對索引調色盤圖像的像素畫編輯器；經 Rosetta 2 執行 |
| [pixelorama](https://orama-interactive.itch.io/pixelorama) | cask | 精靈編輯器及像素畫工具 |

### 音樂與音訊

| 名稱 | 類型 | 用途 |
|:-----|:-----|:-----|
| [famistudio](https://famistudio.org/) | cask | 面向 FC 及其擴充音源的音樂編輯器；會安裝所需的 .NET 8 執行環境 |
| [furnace](https://tildearrow.org/furnace/) | cask | 多機種晶片音樂編曲器 |
| [lmms](https://lmms.io/) | cask | 數碼音訊工作站；經 Rosetta 2 執行 |
| [m-vave-cubesuite](https://www.m-vave.com/download.html) | cask | M-VAVE 循環器、Cube Baby 音箱、H8、Chocolate、Cube Sugar 及 IR Box 的編輯器；經 Rosetta 2 執行 |
| [m-vave-m-upgrade](https://www.m-vave.com/download.html) | cask | M-VAVE 效果器及 SMK-37 鍵盤的韌體更新工具；需要 macOS 12 |
| [m-vave-midi-suite](https://www.m-vave.com/download.html) | cask | M-VAVE SMK 鍵盤以及 SMC-PAD、SMC-Mixer 控制器的編輯器 |
| [socalabs-sn76489](https://socalabs.com/synths/sn76489/) | cask | 模擬 Sega Master System 音源晶片 SN76489 的合成器，提供 AU、VST、VST3 及 CLAP 格式 |
| [sunvox](https://www.warmplace.ru/soft/sunvox/) | cask | 模組化合成器及編曲器 |

### 影片與字幕

| 名稱 | 類型 | 用途 |
|:-----|:-----|:-----|
| [jimaku](https://github.com/gufranco/jimaku) | formula | 下載影片字幕並儲存為 UTF-8 |
| [yakitsuke](https://github.com/gufranco/yakitsuke) | formula | 把任何影片轉換為附清晰字幕的 Video CD 映像，並分拆到多張光碟 |

### 磁碟與光碟

| 名稱 | 類型 | 用途 |
|:-----|:-----|:-----|
| [enban](https://github.com/gufranco/enban) | formula | 用於燒錄、讀取、製作和校驗 CD、DVD 與藍光光碟的全螢幕終端機應用程式，各項功能隨版本逐步加入 |
| [kakikomi](https://github.com/gufranco/kakikomi) | formula | 將磁碟映像寫入可移除媒體，逐塊校驗，絕不掛載 |
| [katazuke](https://github.com/gufranco/katazuke) | formula | 清除其他系統在 FAT 或 exFAT 磁碟上留下的垃圾檔案，然後為資料夾排序 |
| [kiyome](https://github.com/gufranco/kiyome) | formula | 以五種經校驗的圖案覆寫磁碟，並指出有故障的位元線 |
| [nisemono](https://github.com/gufranco/nisemono) | formula | 在 SD 卡或 USB 手指上寫入帶標記的資料區塊並讀回，找出翻新擴容卡的真實容量 |

### 檔案與壓縮檔

| 名稱 | 類型 | 用途 |
|:-----|:-----|:-----|
| [nazuke](https://github.com/gufranco/nazuke) | formula | 把冗長的檔案名稱改為簡短、易讀且不重複的 8.3 名稱，讓 FAT12 和 FAT16 裝置也能讀取 |
| [shiwake](https://github.com/gufranco/shiwake) | formula | 按首字母把資料夾內的檔案分到 A 至 Z 的子資料夾 |
| [torrentzip](https://github.com/0-wiz-0/trrntzip) | formula | 把壓縮檔重新封裝為標準、可重現的 TorrentZip 格式；指令名稱是 `trrntzip` |

### 系統與安全

| 名稱 | 類型 | 用途 |
|:-----|:-----|:-----|
| [fusho](https://github.com/gufranco/fusho) | formula | 使用收件人公開的 SSH 密鑰，經任何聊天工具傳送加密訊息 |
| [huion-tablet](https://www.huion.com/download) | cask | Huion 繪圖板及繪圖顯示器（例如 Inspiroy H320M）的驅動程式及設定應用程式 |
| [opencore-patcher@beta](https://dortania.github.io/OpenCore-Legacy-Patcher/) | cask | OpenCore Legacy Patcher，讓不受支援的 Mac 執行較新的 macOS；上游警告其候選版可能導致系統當機及資料遺失 |

### 套件說明

- **kodougu。** `enban`、`fusho`、`jimaku`、`kakikomi`、`katazuke`、`kiban`、`kirisute`、`kiyome`、`nazuke`、`nisemono`、`shiwake` 及 `yakitsuke` 共用同一套介面，詳見各工具的 `FAMILY.md`。
- **我的其他工具。** `anypatch`、`fdstoolkit`、`henkan` 及 `maeyomi`。其餘套件均來自第三方。
- **被 Homebrew 移除的應用程式。** `furnace`、`lazpaint`、`ldtk`、`libresprite`、`lmms`、`pikopixel`、`pixelorama` 及 `sunvox` 在應用程式無法通過公證後被 homebrew-cask 移除；未簽署的 `famistudio` 則從未有過 cask。它們原封不動安裝上游的建置，並遵從 Gatekeeper 的判斷。
- **模擬器。** homebrew-cask 只接受能通過 Gatekeeper 的應用程式，而以 cask 提供的這些模擬器的 macOS 版本無法通過。每個 cask 都原封不動安裝上游的建置。
- **首次啟動被封鎖。** 如果 macOS 封鎖某個應用程式，可以用 `xattr -dr com.apple.quarantine /Applications/<App>.app` 移除隔離標記，或在安裝時加上 `--no-quarantine`。
- **候選版本。** homebrew-cask 只提供 OpenCore Legacy Patcher 的穩定版。`opencore-patcher@beta` 安裝上游最新的發佈，無論是候選版還是正式版。它與 Homebrew 中同一應用程式的穩定版 cask 衝突，請先解除安裝後者。
- **音訊插件。** homebrew-cask 沒有 `socalabs-sn76489` 的 cask。該 cask 安裝開發者簽署並經過公證的安裝套件，把所有插件格式放到 `/Library/Audio/Plug-Ins`。
- **裝置軟件。** homebrew-cask 沒有 `huion-tablet` 及三個 `m-vave` 應用程式的 cask，它們用於設定及更新 Huion 繪圖板以及 M-VAVE 的樂器和效果器。每個 cask 安裝廠商簽署並經過公證的建置。

<a id="how-it-stays-current"></a>

## 如何保持最新

- **我的工具發佈新版本。** 工具的儲存庫附上新標籤傳送 `formula-bump` dispatch。tap 下載該標籤的壓縮檔，或在 dispatch 指定時下載發佈附帶的原始碼壓縮檔，確認其中的版本與標籤一致，改寫 formula 的 `url` 和 `sha256`，從原始碼建置並執行測試，之後才提交到 `main`。比 formula 現有標籤更舊的 dispatch 不會改變任何內容。
- **第三方應用程式。** 每日三次，工作會把每個 cask、`aseprite`、`marsdev`、`maxcso`、`redumper`、`torrentzip` 及 `zsnes` 與上游比較，有新版本時開啟一個合併請求。修改 formula 的合併請求會從原始碼建置該 formula 並執行它的測試。合併請求的所有檢查都通過後，會自動合併。如果 GitHub 取消了某項檢查，例如沒有可用的執行器，它會再重新執行最多兩次；每日三次的巡查會合併所有檢查都已通過的合併請求。
- **tap 本身。** CI 在每次推送時執行：在 Ubuntu 和 macOS 上執行測試、檢查工作流程，並執行 Homebrew 的 style 檢查。另一個 upstream 檢查每日三次、並在每次推送修改 formula 或 cask 時，對每個 formula 和 cask 執行 Homebrew 的嚴格線上審核，所以下載檔案消失或改變會在數小時內顯示在它自己的徽章上，而不會令 CI 徽章變紅。`main` 上沒有可用執行器的執行會再重新執行最多兩次。在合併請求中，它只審核該合併請求修改的 formula 和 cask，所以一個損壞的下載不會拖住其他更新。Dependabot 每個工作日檢查 GitHub Actions 和 gem，它的合併請求亦會以同樣方式自動合併。Renovate 每日三次檢查執行器映像以及 Ruby 和 Go 的版本，它的合併請求由人手合併。

<a id="development"></a>

## 開發

```bash
bundle install
bundle exec rake hooks
```

| 指令 | 說明 |
|:-----|:-----|
| `bundle exec rake test` | Minitest 測試，每個檔案都必須達到 100% 的行覆蓋率及分支覆蓋率 |
| `bundle exec rake lint` | 對工作流程執行 actionlint，對每個 YAML 檔案執行 yamllint |
| `bundle exec rake style` | 對每個 formula、cask 及 Ruby 檔案執行 Homebrew 的 tap style 規則 |
| `bundle exec rake audit` | 對每個 formula 和 cask 執行 Homebrew 的嚴格線上審核；將 `AUDIT_BASE` 設為某個提交時，只審核自該提交以來修改過的 |
| `bundle exec rake check` | lint、test 及 style |
| `bundle exec rake hooks` | 安裝執行 lint 和 test 的 pre-commit 掛鈎 |
| `bundle exec rake formula:bump NAME=x TAG=vX.Y.Z` | 如 bump 工作流程一樣，把 `Formula/x.rb` 指向某個版本 |

`rake style` 和 `rake audit` 檢查的是 Homebrew 已安裝的 tap，所以會先把該 clone fast-forward 到本 checkout 的 `HEAD`。測試會針對臨時儲存庫及壓縮檔執行真正的 `git` 和 `curl`。

## 授權

[MIT](LICENSE)
