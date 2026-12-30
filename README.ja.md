<div align="center">

<h1>homebrew-tap</h1>

<strong>kodougu のコマンドラインツール、私が保守しているその他のツール、そして Homebrew が配布していないアプリをまとめた Homebrew の tap です。</strong>

[English](README.md) | 日本語 | [简体中文](README.zh-Hans.md) | [繁體中文 (香港)](README.zh-HK.md)

[![ci](https://img.shields.io/github/actions/workflow/status/gufranco/homebrew-tap/ci.yml?branch=main&style=flat-square&label=ci)](https://github.com/gufranco/homebrew-tap/actions/workflows/ci.yml)
[![upstream](https://img.shields.io/github/actions/workflow/status/gufranco/homebrew-tap/upstream.yml?branch=main&style=flat-square&label=upstream)](https://github.com/gufranco/homebrew-tap/actions/workflows/upstream.yml)
[![license](https://img.shields.io/github/license/gufranco/homebrew-tap?style=flat-square&label=license)](LICENSE)

<p align="center">
  <a href="#quick-start"><strong>クイックスタート</strong></a> |
  <a href="#how-it-stays-current">最新に保つ仕組み</a> |
  <a href="#development">開発</a>
</p>

</div>

22 個の formula、22 個の cask、そしてそれらを最新に保つ Ruby のコードです。tap は小さな clone で、formula と cask の定義だけを持ち、プロジェクトのソースは含みません。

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

## クイックスタート

### 前提条件

macOS 上の [Homebrew](https://brew.sh)。cask と `aseprite` は macOS 専用です。

### インストール

```bash
brew tap gufranco/tap
brew install gufranco/tap/kakikomi
brew install --cask gufranco/tap/pixelorama
```

### 確認

```bash
brew test gufranco/tap/kakikomi
kakikomi doctor
```

`brew test` は formula 自身のテストを実行します。kodougu の各ツールには、見つかった依存関係を一覧表示する `doctor` コマンドもあります。

## 使い方

すべてのパッケージを用途別にまとめています。formula も cask も、`brew install gufranco/tap/<name>` でインストールできます。

### エミュレータ

| 名前 | 種類 | エミュレートする機種 |
|:-----|:-----|:-----|
| [azahar](https://azahar-emu.org/) | cask | ニンテンドー 3DS。Citra と Lime3DS の後継です |
| [flycast](https://github.com/flyinghead/flycast) | cask | ドリームキャスト、NAOMI、Atomiswave |
| [melonds](https://melonds.kuribo64.net/) | cask | ニンテンドー DS と DSi |
| [mesen](https://github.com/nesdev-org/MesenCE) | cask | ファミコン、スーパーファミコン、ゲームボーイ、ゲームボーイアドバンス、PC エンジン、マスターシステム、ゲームギア、ワンダースワン。macOS 15 が必要で、SDL2 もインストールします |
| [rpcs3](https://rpcs3.net/) | cask | PlayStation 3。macOS 15 が必要です |
| [shadps4](https://shadps4.net/) | cask | PlayStation 4。コマンド名は `shadps4` で、macOS 26 が必要です。Rosetta 2 で動作します |
| [vita3k](https://vita3k.org/) | cask | PlayStation Vita |
| [zsnes](https://github.com/xyproto/zsnes) | formula | スーパーファミコン。x86 アセンブリを C に移植したフォークからビルドします |

### ゲームメディアとパッチ

| 名前 | 種類 | 内容 |
|:-----|:-----|:-----|
| [anypatch](https://github.com/gufranco/anypatch) | formula | 文書化されたあらゆる形式のバイナリパッチを読み書き、統合、変換します |
| [fdstoolkit](https://github.com/gufranco/fdstoolkit) | formula | ファミリーコンピュータ ディスクシステムのメディアを読み取り、評価、再構築、書き込みします |
| [henkan](https://github.com/gufranco/henkan) | formula | ゲームのディスクイメージとゲームパッケージを変換、検証、保管します |
| [kirisute](https://github.com/gufranco/kirisute) | formula | ゲームボーイアドバンス、DS、DSi、3DS の ROM と PSP の ISO を実際のサイズまで切り詰め、ヘッダーに従って名前を付け、PSP の ISO を ARK 向けに圧縮します |
| [maeyomi](https://github.com/gufranco/maeyomi) | formula | バーコードバトラーやバーコードゲーム用の遊べるカードを印刷します |
| [maxcso](https://github.com/unknownbrackets/maxcso) | formula | PSP と PS2 のディスクイメージをマルチスレッドで CSO、ZSO、DAX に圧縮します |
| [redumper](https://github.com/superg/redumper) | formula | CD、DVD、HD DVD、Blu-ray ディスクを保存用にドライブからセクタ単位で吸い出します。ビルドには数分かかります |

### ソフトウェアとゲームの開発

| 名前 | 種類 | 内容 |
|:-----|:-----|:-----|
| [kiban](https://github.com/gufranco/kiban) | formula | Docker とプロジェクトに必要なローカルデータベースを、Mac ではネイティブな VM で、Linux では VM なしで動かします |
| [ldtk](https://ldtk.io/) | cask | 2D レベルエディタ |
| [marsdev](https://github.com/andwn/marsdev) | formula | メガドライブ向け自作ソフトのための Marsdev ツールチェーンとして、68000 向けの GCC と SGDK をビルドします。`source $(brew --prefix marsdev)/libexec/mars/mars.sh` で `MARSDEV` と `GDK` を設定します。ビルドには時間がかかります |

### ドット絵と画像

| 名前 | 種類 | 内容 |
|:-----|:-----|:-----|
| [aseprite](https://www.aseprite.org/) | formula | 公開されているソースと対応するビルド済み Skia から Aseprite スプライトエディタをビルドします。個人利用ではこのビルドが許諾されています。ビルドには時間がかかります |
| [lazpaint](https://bgrabitmap.github.io/lazpaint/) | cask | レイヤー、フィルター、スクリプトに対応した画像エディタ。Rosetta 2 で動作します |
| [libresprite](https://libresprite.github.io/) | cask | Aseprite スプライトエディタのフリーなフォーク |
| [pikopixel](https://twilightedge.com/mac/pikopixel/) | cask | インデックスカラー画像用のドット絵エディタ。Rosetta 2 で動作します |
| [pixelorama](https://orama-interactive.itch.io/pixelorama) | cask | スプライトエディタ兼ドット絵ツール |

### 音楽とオーディオ

| 名前 | 種類 | 内容 |
|:-----|:-----|:-----|
| [famistudio](https://famistudio.org/) | cask | ファミコンとその拡張音源のための音楽エディタ。必要な .NET 8 ランタイムもインストールします |
| [furnace](https://tildearrow.org/furnace/) | cask | 多機種対応のチップチューン・トラッカー |
| [lmms](https://lmms.io/) | cask | デジタル・オーディオ・ワークステーション。Rosetta 2 で動作します |
| [m-vave-cubesuite](https://www.m-vave.com/download.html) | cask | M-VAVE のルーパー、Cube Baby アンプ、H8、Chocolate、Cube Sugar、IR Box 用のエディタ。Rosetta 2 で動作します |
| [m-vave-m-upgrade](https://www.m-vave.com/download.html) | cask | M-VAVE のエフェクターと SMK-37 キーボード用のファームウェア更新ツール。macOS 12 が必要です |
| [m-vave-midi-suite](https://www.m-vave.com/download.html) | cask | M-VAVE の SMK キーボードと SMC-PAD、SMC-Mixer コントローラ用のエディタ |
| [socalabs-sn76489](https://socalabs.com/synths/sn76489/) | cask | セガ・マスターシステムの音源チップ SN76489 を再現するシンセサイザー。AU、VST、VST3、CLAP 形式 |
| [sunvox](https://www.warmplace.ru/soft/sunvox/) | cask | モジュラー・シンセサイザー兼トラッカー |

### 動画と字幕

| 名前 | 種類 | 内容 |
|:-----|:-----|:-----|
| [jimaku](https://github.com/gufranco/jimaku) | formula | 動画の字幕をダウンロードし、UTF-8 で保存します |
| [yakitsuke](https://github.com/gufranco/yakitsuke) | formula | あらゆる動画を、読みやすい字幕付きの Video CD イメージに変換し、複数のディスクに分割します |

### ディスクと光学メディア

| 名前 | 種類 | 内容 |
|:-----|:-----|:-----|
| [enban](https://github.com/gufranco/enban) | formula | CD、DVD、Blu-ray ディスクの書き込み、読み取り、イメージ作成、検証を行うフルスクリーンのターミナルアプリで、各機能はリリースごとに追加されます |
| [kakikomi](https://github.com/gufranco/kakikomi) | formula | ディスクイメージをリムーバブルメディアに書き込み、チャンクごとに検証し、マウントさせません |
| [katazuke](https://github.com/gufranco/katazuke) | formula | ほかのシステムが FAT や exFAT のディスクに残すゴミを片付け、フォルダを並べ替えます |
| [kiyome](https://github.com/gufranco/kiyome) | formula | 5 つの検証済みパターンでディスクを上書きし、故障したビット線を特定します |
| [nisemono](https://github.com/gufranco/nisemono) | formula | SD カードや USB メモリ全体にタグ付きブロックを書き込んで読み戻し、偽物のカードの本当の容量を突き止めます |

### ファイルとアーカイブ

| 名前 | 種類 | 内容 |
|:-----|:-----|:-----|
| [nazuke](https://github.com/gufranco/nazuke) | formula | 長いファイル名を、短く読みやすい一意の 8.3 形式の名前に変え、FAT12 や FAT16 の機器でも読めるようにします |
| [shiwake](https://github.com/gufranco/shiwake) | formula | フォルダ内のファイルを先頭の文字で A から Z のサブフォルダに振り分けます |
| [torrentzip](https://github.com/0-wiz-0/trrntzip) | formula | アーカイブを正規化された再現可能な TorrentZip 形式に再圧縮します。コマンド名は `trrntzip` です |

### システムとセキュリティ

| 名前 | 種類 | 内容 |
|:-----|:-----|:-----|
| [fusho](https://github.com/gufranco/fusho) | formula | 受信者が公開している SSH 鍵を使い、任意のチャットで暗号化したメッセージを送ります |
| [huion-tablet](https://www.huion.com/download) | cask | Inspiroy H320M などの Huion ペンタブレットと液晶ペンタブレット用のドライバーと設定アプリ |
| [opencore-patcher@beta](https://dortania.github.io/OpenCore-Legacy-Patcher/) | cask | 非対応の Mac で新しい macOS を動かす OpenCore Legacy Patcher。リリース候補はシステムのクラッシュやデータ消失を起こしうると上流が警告しています |

### パッケージについての補足

- **kodougu。** `enban`、`fusho`、`jimaku`、`kakikomi`、`katazuke`、`kiban`、`kirisute`、`kiyome`、`nazuke`、`nisemono`、`shiwake`、`yakitsuke` は共通のインターフェースを持ちます。詳しくは各ツールの `FAMILY.md` にあります。
- **私のその他のツール。** `anypatch`、`fdstoolkit`、`henkan`、`maeyomi` です。それ以外のパッケージはすべてサードパーティ製です。
- **Homebrew から外れたアプリ。** `furnace`、`lazpaint`、`ldtk`、`libresprite`、`lmms`、`pikopixel`、`pixelorama`、`sunvox` は、アプリが公証を通らなくなった時点で homebrew-cask から削除されました。署名のない `famistudio` の cask は、もともと homebrew-cask にありません。どれも上流のビルドをそのままインストールし、Gatekeeper の判断に従います。
- **エミュレータ。** homebrew-cask は Gatekeeper を通るアプリしか受け付けず、cask で提供するエミュレータの macOS 版は通りません。各 cask は上流のビルドをそのままインストールします。
- **初回起動時のブロック。** macOS がアプリをブロックした場合は、`xattr -dr com.apple.quarantine /Applications/<App>.app` で隔離フラグを外すか、`--no-quarantine` を付けてインストールしてください。
- **リリース候補。** homebrew-cask は OpenCore Legacy Patcher を安定版でしか提供していません。`opencore-patcher@beta` は上流の最新リリースを、リリース候補でも正式版でもインストールします。同じアプリの Homebrew の安定版 cask とは共存できないため、先にそちらをアンインストールしてください。
- **オーディオプラグイン。** homebrew-cask には `socalabs-sn76489` の cask がありません。この cask は開発者が署名し公証を受けたパッケージをインストールし、すべてのプラグイン形式を `/Library/Audio/Plug-Ins` に置きます。
- **デバイス用ソフトウェア。** homebrew-cask には `huion-tablet` と 3 つの `m-vave` アプリの cask がありません。Huion のペンタブレットと、M-VAVE の楽器やエフェクターの設定と更新に使います。各 cask はメーカーが署名し公証を受けたビルドをインストールします。

<a id="how-it-stays-current"></a>

## 最新に保つ仕組み

- **私のツールのリリース。** ツールのリポジトリが新しいタグを付けて `formula-bump` の dispatch を送ります。tap はそのタグのアーカイブ、または dispatch が指定した場合はリリースに添付されたソースアーカイブをダウンロードし、中のバージョンがタグと一致することを確かめ、formula の `url` と `sha256` を書き換え、ソースからビルドしてテストを実行し、そのあとで初めて `main` にコミットします。現在のタグより古いタグの dispatch では何も変わりません。
- **サードパーティのアプリ。** 1 日 3 回、各 cask、`aseprite`、`marsdev`、`maxcso`、`redumper`、`torrentzip`、`zsnes` を上流と比較し、新しいバージョンがあればプルリクエストを開きます。formula を変更するプルリクエストでは、その formula をソースからビルドしてテストを実行します。プルリクエストのチェックがすべて通ると、自動でマージされます。ランナーが確保できなかったなどで GitHub がチェックをキャンセルした場合は最大であと 2 回再実行し、1 日 3 回の巡回でチェックがすべて通ったプルリクエストをマージします。
- **tap 自体。** CI はプッシュのたびに実行されます。Ubuntu と macOS でのテスト、ワークフローの lint、そして Homebrew の style チェックです。これとは別の upstream チェックが、1 日 3 回と formula や cask を変更するプッシュのたびに、すべての formula と cask に対して Homebrew の厳格なオンライン監査を実行します。ダウンロードが消えたり変わったりしても数時間以内に専用のバッジに表示され、CI のバッジは赤くなりません。ランナーが確保できなかった `main` の実行は、最大であと 2 回再実行します。プルリクエストでは、そのプルリクエストが変更した formula と cask だけを監査するため、壊れたダウンロードが 1 つあっても他の更新が止まることはありません。Dependabot は GitHub Actions と gem を平日に毎日確認し、そのプルリクエストも同じようにマージされます。Renovate はランナーのイメージと Ruby、Go のバージョンを 1 日 3 回確認し、そのプルリクエストは人がマージします。

<a id="development"></a>

## 開発

```bash
bundle install
bundle exec rake hooks
```

| コマンド | 内容 |
|:---------|:-----|
| `bundle exec rake test` | Minitest のテスト。すべてのファイルで行カバレッジと分岐カバレッジ 100% を必須とします |
| `bundle exec rake lint` | ワークフローに actionlint、すべての YAML ファイルに yamllint |
| `bundle exec rake style` | すべての formula、cask、Ruby ファイルに Homebrew の tap 用 style ルール |
| `bundle exec rake audit` | すべての formula と cask に対する Homebrew の厳格なオンライン監査。`AUDIT_BASE` にコミットを指定すると、それ以降に変更されたものだけを監査 |
| `bundle exec rake check` | lint、test、style |
| `bundle exec rake hooks` | lint と test を実行する pre-commit フック |
| `bundle exec rake formula:bump NAME=x TAG=vX.Y.Z` | bump ワークフローと同じように `Formula/x.rb` をリリースに向けます |

`rake style` と `rake audit` は Homebrew がインストールした tap を検査するため、まずその clone をこのチェックアウトの `HEAD` まで fast-forward します。テストは実際の `git` と `curl` を、一時的なリポジトリとアーカイブに対して実行します。

## ライセンス

[MIT](LICENSE)
