<div align="center">

<h1>homebrew-tap</h1>

<strong>kodouguのコマンドラインツール、私が保守しているその他のツール、そしてHomebrewが配布していないアプリをまとめたHomebrewのtapです。</strong>

[English](README.md) | 日本語 | [简体中文](README.zh-Hans.md) | [繁體中文 (香港)](README.zh-HK.md)

[![ci](https://img.shields.io/github/actions/workflow/status/gufranco/homebrew-tap/ci.yml?branch=main&style=flat-square&label=ci)](https://github.com/gufranco/homebrew-tap/actions/workflows/ci.yml)
[![upstream](https://img.shields.io/github/actions/workflow/status/gufranco/homebrew-tap/upstream.yml?branch=main&style=flat-square&label=upstream)](https://github.com/gufranco/homebrew-tap/actions/workflows/upstream.yml)
[![license](https://img.shields.io/github/license/gufranco/homebrew-tap?style=flat-square&label=license)](LICENSE)

<p align="center">
  <a href="#quick-start"><strong>クイックスタート</strong></a> |
  <a href="#packages">パッケージ</a> |
  <a href="#how-it-stays-current">最新に保つ仕組み</a> |
  <a href="#development">開発</a> |
  <a href="https://github.com/gufranco/homebrew-tap/issues">Issues</a>
</p>

</div>

22個のformula、22個のcask、そしてそれらを最新に保つRubyのコードです。tapは小さなcloneで、formulaとcaskの定義だけを持ち、プロジェクトのソースは含みません。

---

<a id="quick-start"></a>

## クイックスタート

### 前提条件

macOS上の[Homebrew](https://brew.sh)。caskと`aseprite`、`redumper`はmacOS専用です。

### インストール

```bash
brew install gufranco/tap/kakikomi
brew install --cask gufranco/tap/pixelorama
```

完全な名前を指定すると、tapが追加され、そのパッケージだけが信頼されます。短い名前を使うには、一度だけtap全体を信頼します。これにより、Homebrewはtap内のすべてのformulaとcaskを読み込めるようになります。

```bash
brew tap gufranco/tap
brew trust gufranco/tap
```

違いについてはHomebrewの[Tap Trust](https://docs.brew.sh/Tap-Trust)のページで説明されています。

### 確認

```console
$ kakikomi doctor
gum                ok       /opt/homebrew/bin/gum
diskutil           ok       /usr/sbin/diskutil
hdiutil            ok       /usr/bin/hdiutil
zstd               ok       /opt/homebrew/bin/zstd
...
```

kodouguの各ツールには、見つかった依存関係を一覧表示する`doctor`コマンドがあります。どのformulaでも、`brew test gufranco/tap/<name>`でそのformula自身のテストを実行できます。

<a id="packages"></a>

## パッケージ

用途別にまとめています。種類の列がインストール方法を示します。formulaは`brew install gufranco/tap/<name>`、caskは`brew install --cask gufranco/tap/<name>`でインストールします。

[エミュレータ](#emulators) | [ゲームメディアとパッチ](#game-media) | [ソフトウェアとゲームの開発](#game-development) | [ドット絵と画像](#pixel-art) | [音楽とオーディオ](#music) | [動画と字幕](#video) | [ディスクと光学メディア](#disks) | [ファイルとアーカイブ](#files) | [システムとセキュリティ](#system)

<a id="emulators"></a>

### エミュレータ

| 名前 | 種類 | エミュレートする機種 |
|:-----|:-----|:-----|
| [azahar](https://azahar-emu.org/) | cask | ニンテンドー3DS。CitraとLime3DSの後継で、macOS 13が必要です |
| [flycast](https://github.com/flyinghead/flycast) | cask | ドリームキャスト、NAOMI、Atomiswave |
| [melonds](https://melonds.kuribo64.net/) | cask | ニンテンドーDSとDSi |
| [mesen](https://github.com/nesdev-org/MesenCE) | cask | ファミコン、スーパーファミコン、ゲームボーイ、ゲームボーイアドバンス、PCエンジン、マスターシステム、ゲームギア、ワンダースワン。macOS 15が必要で、SDL2もインストールします |
| [rpcs3](https://rpcs3.net/) | cask | PlayStation 3。macOS 15が必要です |
| [shadps4](https://shadps4.net/) | cask | PlayStation 4。コマンド名は`shadps4`で、macOS 26が必要です。Rosetta 2で動作します |
| [vita3k](https://vita3k.org/) | cask | PlayStation Vita。macOS 13が必要です |
| [zsnes](https://github.com/xyproto/zsnes) | formula | スーパーファミコン。x86アセンブリをCに移植したフォークからビルドします |

<a id="game-media"></a>

### ゲームメディアとパッチ

| 名前 | 種類 | 内容 |
|:-----|:-----|:-----|
| [anypatch](https://github.com/gufranco/anypatch) | formula | 文書化されたあらゆる形式のバイナリパッチを読み書き、統合、変換します |
| [fdstoolkit](https://github.com/gufranco/fdstoolkit) | formula | ファミリーコンピュータ ディスクシステムのメディアを読み取り、評価、再構築、書き込みします |
| [henkan](https://github.com/gufranco/henkan) | formula | ゲームのディスクイメージとゲームパッケージを変換、検証、保管します |
| [kirisute](https://github.com/gufranco/kirisute) | formula | ゲームボーイアドバンス、DS、DSi、3DSのROMとPSPのISOを実際のサイズまで切り詰め、ヘッダーに従って名前を付け、PSPのISOをARK向けに圧縮します |
| [maeyomi](https://github.com/gufranco/maeyomi) | formula | バーコードバトラーやバーコードゲーム用の遊べるカードを印刷します |
| [maxcso](https://github.com/unknownbrackets/maxcso) | formula | PSPとPS2のディスクイメージをマルチスレッドでCSO、ZSO、DAXに圧縮します |
| [redumper](https://github.com/superg/redumper) | formula | CD、DVD、HD DVD、Blu-rayディスクを保存用にドライブからセクタ単位で吸い出します。ビルドには数分かかります |

<a id="game-development"></a>

### ソフトウェアとゲームの開発

| 名前 | 種類 | 内容 |
|:-----|:-----|:-----|
| [kiban](https://github.com/gufranco/kiban) | formula | Dockerとプロジェクトに必要なローカルデータベースを、MacではネイティブなVMで、LinuxではVMなしで動かします |
| [ldtk](https://ldtk.io/) | cask | 2Dレベルエディタ |
| [marsdev](https://github.com/andwn/marsdev) | formula | メガドライブ向け自作ソフトのためのMarsdevツールチェーンとして、68000向けのGCCとSGDKをビルドします。`source $(brew --prefix marsdev)/libexec/mars/mars.sh`で`MARSDEV`と`GDK`を設定します。ビルドには時間がかかります |

<a id="pixel-art"></a>

### ドット絵と画像

| 名前 | 種類 | 内容 |
|:-----|:-----|:-----|
| [aseprite](https://www.aseprite.org/) | formula | 公開されているソースと対応するビルド済みSkiaからAsepriteスプライトエディタをビルドします。個人利用ではこのビルドが許諾されています。ビルドには時間がかかります |
| [lazpaint](https://bgrabitmap.github.io/lazpaint/) | cask | レイヤー、フィルター、スクリプトに対応した画像エディタ。Rosetta 2で動作します |
| [libresprite](https://libresprite.github.io/) | cask | Asepriteスプライトエディタのフリーなフォーク |
| [pikopixel](https://twilightedge.com/mac/pikopixel/) | cask | インデックスカラー画像用のドット絵エディタ。Rosetta 2で動作します |
| [pixelorama](https://orama-interactive.itch.io/pixelorama) | cask | スプライトエディタ兼ドット絵ツール |

<a id="music"></a>

### 音楽とオーディオ

| 名前 | 種類 | 内容 |
|:-----|:-----|:-----|
| [famistudio](https://famistudio.org/) | cask | ファミコンとその拡張音源のための音楽エディタ。必要な .NET 8ランタイムもインストールします |
| [furnace](https://tildearrow.org/furnace/) | cask | 多機種対応のチップチューン・トラッカー |
| [lmms](https://lmms.io/) | cask | デジタル・オーディオ・ワークステーション。Rosetta 2で動作します |
| [m-vave-cubesuite](https://www.m-vave.com/download.html) | cask | M-VAVEのルーパー、Cube Babyアンプ、H8、Chocolate、Cube Sugar、IR Box用のエディタ。Rosetta 2で動作します |
| [m-vave-m-upgrade](https://www.m-vave.com/download.html) | cask | M-VAVEのエフェクターとSMK-37キーボード用のファームウェア更新ツール。macOS 12が必要です |
| [m-vave-midi-suite](https://www.m-vave.com/download.html) | cask | M-VAVEのSMKキーボードとSMC-PAD、SMC-Mixerコントローラ用のエディタ。macOS 12が必要です |
| [socalabs-sn76489](https://socalabs.com/synths/sn76489/) | cask | セガ・マスターシステムの音源チップSN76489を再現するシンセサイザー。AU、VST、VST3、CLAP形式 |
| [sunvox](https://www.warmplace.ru/soft/sunvox/) | cask | モジュラー・シンセサイザー兼トラッカー |

<a id="video"></a>

### 動画と字幕

| 名前 | 種類 | 内容 |
|:-----|:-----|:-----|
| [jimaku](https://github.com/gufranco/jimaku) | formula | 動画の字幕をダウンロードし、UTF-8で保存します |
| [yakitsuke](https://github.com/gufranco/yakitsuke) | formula | あらゆる動画を、読みやすい字幕付きのVideo CDイメージに変換し、複数のディスクに分割します |

<a id="disks"></a>

### ディスクと光学メディア

| 名前 | 種類 | 内容 |
|:-----|:-----|:-----|
| [enban](https://github.com/gufranco/enban) | formula | CD、DVD、Blu-rayディスクの書き込み、読み取り、イメージ作成、検証を行うフルスクリーンのターミナルアプリで、各機能はリリースごとに追加されます |
| [kakikomi](https://github.com/gufranco/kakikomi) | formula | ディスクイメージをリムーバブルメディアに書き込み、チャンクごとに検証し、マウントさせません |
| [katazuke](https://github.com/gufranco/katazuke) | formula | ほかのシステムがFATやexFATのディスクに残すゴミを片付け、フォルダを並べ替えます |
| [kiyome](https://github.com/gufranco/kiyome) | formula | 5つの検証済みパターンでディスクを上書きし、故障したビット線を特定します |
| [nisemono](https://github.com/gufranco/nisemono) | formula | SDカードやUSBメモリ全体にタグ付きブロックを書き込んで読み戻し、偽物のカードの本当の容量を突き止めます |

<a id="files"></a>

### ファイルとアーカイブ

| 名前 | 種類 | 内容 |
|:-----|:-----|:-----|
| [nazuke](https://github.com/gufranco/nazuke) | formula | 長いファイル名を、短く読みやすい一意の8.3形式の名前に変え、FAT12やFAT16の機器でも読めるようにします |
| [shiwake](https://github.com/gufranco/shiwake) | formula | フォルダ内のファイルを先頭の文字でAからZのサブフォルダに振り分けます |
| [torrentzip](https://github.com/0-wiz-0/trrntzip) | formula | アーカイブを正規化された再現可能なTorrentZip形式に再圧縮します。コマンド名は`trrntzip`です |

<a id="system"></a>

### システムとセキュリティ

| 名前 | 種類 | 内容 |
|:-----|:-----|:-----|
| [fusho](https://github.com/gufranco/fusho) | formula | 受信者が公開しているSSH鍵を使い、任意のチャットで暗号化したメッセージを送ります |
| [huion-tablet](https://www.huion.com/download) | cask | Inspiroy H320MなどのHuionペンタブレットと液晶ペンタブレット用のドライバーと設定アプリ |
| [opencore-patcher@beta](https://dortania.github.io/OpenCore-Legacy-Patcher/) | cask | 非対応のMacで新しいmacOSを動かすOpenCore Legacy Patcher。リリース候補はシステムのクラッシュやデータ消失を起こしうると上流が警告しています |

### パッケージについての補足

- **kodougu。** `enban`、`fusho`、`jimaku`、`kakikomi`、`katazuke`、`kiban`、`kirisute`、`kiyome`、`nazuke`、`nisemono`、`shiwake`、`yakitsuke`は共通のインターフェースを持ちます。詳しくは各ツールの`FAMILY.md`にあります。
- **私のその他のツール。** `anypatch`、`fdstoolkit`、`henkan`、`maeyomi`です。それ以外のパッケージはすべてサードパーティ製です。
- **Homebrewから外れたアプリ。** `furnace`、`lazpaint`、`ldtk`、`libresprite`、`lmms`、`pikopixel`、`pixelorama`、`sunvox`は、アプリが公証を通らなくなった時点でhomebrew-caskから削除されました。署名のない`famistudio`のcaskは、もともとhomebrew-caskにありません。どれも上流のビルドをそのままインストールし、Gatekeeperの判断に従います。
- **エミュレータ。** homebrew-caskはGatekeeperを通るアプリしか受け付けず、caskで提供するエミュレータのmacOS版は通りません。各caskは上流のビルドをそのままインストールします。
- **初回起動時のブロック。** macOSがアプリをブロックした場合は、`xattr -dr com.apple.quarantine /Applications/<App>.app`で隔離フラグを外してください。
- **リリース候補。** homebrew-caskはOpenCore Legacy Patcherを安定版でしか提供していません。`opencore-patcher@beta`は上流の最新リリースを、リリース候補でも正式版でもインストールします。同じアプリのHomebrewの安定版caskとは共存できないため、先にそちらをアンインストールしてください。
- **オーディオプラグイン。** homebrew-caskには`socalabs-sn76489`のcaskがありません。このcaskは開発者が署名し公証を受けたパッケージをインストールし、すべてのプラグイン形式を`/Library/Audio/Plug-Ins`に置きます。
- **デバイス用ソフトウェア。** homebrew-caskには`huion-tablet`と3つの`m-vave`アプリのcaskがありません。Huionのペンタブレットと、M-VAVEの楽器やエフェクターの設定と更新に使います。各caskはメーカーが署名し公証を受けたビルドをインストールします。

<a id="how-it-stays-current"></a>

## 最新に保つ仕組み

- **私のツール。** ツールのリポジトリでリリースすると、このtapで更新が始まります。formulaを新しいタグに向け、アーカイブ内のバージョンがタグと一致することを確かめ、ソースからビルドしてテストを実行し、そのあとで初めて`main`にコミットします。
- **サードパーティのパッケージ。** 1日3回、すべてのcaskと`aseprite`、`maxcso`、`redumper`、`torrentzip`、`zsnes`を上流と比較し、新しいバージョンごとにプルリクエストを開きます。formulaは先にソースからビルドしてテストし、すべてのチェックが通るとプルリクエストは自動でマージされます。`redumper`は上流が週に何度もビルドにタグを付けるため、更新は多くても週1回です。`marsdev`はダウンロードが固定されたコミットなので、手作業で更新します。
- **壊れたダウンロード。** Homebrewの厳格なオンライン監査が、1日3回とformulaやcaskを変更するプッシュのたびに、すべてのformulaとcaskを確認します。ダウンロードが消えたり変わったりすると、`upstream`バッジが赤くなります。

<a id="development"></a>

## 開発

```bash
bundle install
bundle exec rake hooks
```

| コマンド | 内容 |
|:---------|:-----|
| `bundle exec rake test` | Minitestのテスト。すべてのファイルで行カバレッジと分岐カバレッジ100%を必須とします |
| `bundle exec rake lint` | ワークフローにactionlint、すべてのYAMLファイルにyamllint |
| `bundle exec rake style` | すべてのformula、cask、RubyファイルにHomebrewのtap用styleルール |
| `bundle exec rake audit` | すべてのformulaとcaskに対するHomebrewの厳格なオンライン監査。`AUDIT_BASE`にコミットを指定すると、それ以降に変更されたものだけを監査 |
| `bundle exec rake check` | lint、test、style |
| `bundle exec rake hooks` | lintとtestを実行するpre-commitフック |
| `bundle exec rake formula:bump NAME=x TAG=vX.Y.Z` | bumpワークフローと同じように`Formula/x.rb`をリリースに向けます |

`rake style`と`rake audit`はHomebrewがインストールしたtapを検査するため、まずそのcloneをこのチェックアウトの`HEAD`までfast-forwardします。テストは実際の`git`と`curl`を、一時的なリポジトリとアーカイブに対して実行します。

パッケージを追加するときの規則と各ワークフローの動作は[AGENTS.md](AGENTS.md)にあります。

## サポート

パッケージがインストールできない場合や、上流より古いままの場合は、このtapの不具合です。[issueを作成してください](https://github.com/gufranco/homebrew-tap/issues)。アプリやツール自体の不具合は、表からリンクしている各プロジェクトに報告してください。

## ライセンス

[MIT](LICENSE)
