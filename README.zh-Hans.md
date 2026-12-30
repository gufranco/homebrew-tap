<div align="center">

<h1>homebrew-tap</h1>

<strong>一个 Homebrew tap，收录 kodougu 命令行工具、我维护的其他工具，以及 Homebrew 不提供的应用。</strong>

[English](README.md) | [日本語](README.ja.md) | 简体中文 | [繁體中文 (香港)](README.zh-HK.md)

[![ci](https://img.shields.io/github/actions/workflow/status/gufranco/homebrew-tap/ci.yml?branch=main&style=flat-square&label=ci)](https://github.com/gufranco/homebrew-tap/actions/workflows/ci.yml)
[![upstream](https://img.shields.io/github/actions/workflow/status/gufranco/homebrew-tap/upstream.yml?branch=main&style=flat-square&label=upstream)](https://github.com/gufranco/homebrew-tap/actions/workflows/upstream.yml)
[![license](https://img.shields.io/github/license/gufranco/homebrew-tap?style=flat-square&label=license)](LICENSE)

<p align="center">
  <a href="#quick-start"><strong>快速开始</strong></a> |
  <a href="#packages">软件包</a> |
  <a href="#how-it-stays-current">如何保持最新</a> |
  <a href="#development">开发</a> |
  <a href="https://github.com/gufranco/homebrew-tap/issues">Issues</a>
</p>

</div>

22 个 formula、22 个 cask，以及让它们保持最新的 Ruby 代码。tap 是一个很小的 clone：只包含 formula 和 cask 的定义，从不包含项目源代码。

---

<a id="quick-start"></a>

## 快速开始

### 前提条件

macOS 上的 [Homebrew](https://brew.sh)。cask、`aseprite` 和 `redumper` 仅支持 macOS。

### 安装

```bash
brew install gufranco/tap/kakikomi
brew install --cask gufranco/tap/pixelorama
```

使用完整名称安装时，会添加该 tap，并且只信任这一个软件包。要使用短名称，请信任整个 tap 一次，这样 Homebrew 就可以加载其中的每个 formula 和 cask：

```bash
brew tap gufranco/tap
brew trust gufranco/tap
```

两者的区别见 Homebrew 的 [Tap Trust](https://docs.brew.sh/Tap-Trust) 页面。

### 验证

```console
$ kakikomi doctor
gum                ok       /opt/homebrew/bin/gum
diskutil           ok       /usr/sbin/diskutil
hdiutil            ok       /usr/bin/hdiutil
zstd               ok       /opt/homebrew/bin/zstd
...
```

每个 kodougu 工具都有 `doctor` 命令，列出它找到的每个依赖。对任何 formula，都可以用 `brew test gufranco/tap/<name>` 运行它自带的测试。

<a id="packages"></a>

## 软件包

按用途分类。“类型”一列说明安装方式：formula 用 `brew install gufranco/tap/<name>`，cask 用 `brew install --cask gufranco/tap/<name>`。

[模拟器](#emulators) | [游戏介质与补丁](#game-media) | [软件与游戏开发](#game-development) | [像素画与图像](#pixel-art) | [音乐与音频](#music) | [视频与字幕](#video) | [磁盘与光盘](#disks) | [文件与压缩包](#files) | [系统与安全](#system)

<a id="emulators"></a>

### 模拟器

| 名称 | 类型 | 模拟的机种 |
|:-----|:-----|:-----|
| [azahar](https://azahar-emu.org/) | cask | 任天堂 3DS；Citra 和 Lime3DS 的后继；需要 macOS 13 |
| [flycast](https://github.com/flyinghead/flycast) | cask | Dreamcast、NAOMI 和 Atomiswave |
| [melonds](https://melonds.kuribo64.net/) | cask | 任天堂 DS 和 DSi |
| [mesen](https://github.com/nesdev-org/MesenCE) | cask | FC、超级任天堂、Game Boy、Game Boy Advance、PC Engine、Master System、Game Gear 和 WonderSwan；需要 macOS 15，并会安装 SDL2 |
| [rpcs3](https://rpcs3.net/) | cask | PlayStation 3；需要 macOS 15 |
| [shadps4](https://shadps4.net/) | cask | PlayStation 4；命令名为 `shadps4`，需要 macOS 26，通过 Rosetta 2 运行 |
| [vita3k](https://vita3k.org/) | cask | PlayStation Vita；需要 macOS 13 |
| [zsnes](https://github.com/xyproto/zsnes) | formula | 超级任天堂；从把 x86 汇编移植到 C 的分支构建 |

<a id="game-media"></a>

### 游戏介质与补丁

| 名称 | 类型 | 用途 |
|:-----|:-----|:-----|
| [anypatch](https://github.com/gufranco/anypatch) | formula | 读取、写入、合并和转换所有已公开格式的二进制补丁 |
| [fdstoolkit](https://github.com/gufranco/fdstoolkit) | formula | 读取、评估、重建和写入 Famicom 磁碟机介质 |
| [henkan](https://github.com/gufranco/henkan) | formula | 转换、校验并保存游戏光盘镜像和游戏包 |
| [kirisute](https://github.com/gufranco/kirisute) | formula | 把 Game Boy Advance、DS、DSi 和 3DS 的 ROM 以及 PSP 的 ISO 裁到实际大小，按头部信息重命名，并为 ARK 压缩 PSP 的 ISO |
| [maeyomi](https://github.com/gufranco/maeyomi) | formula | 为 Barcode Battler 和条形码游戏打印可用的卡片 |
| [maxcso](https://github.com/unknownbrackets/maxcso) | formula | 以多线程将 PSP 和 PS2 光盘镜像压缩为 CSO、ZSO 或 DAX |
| [redumper](https://github.com/superg/redumper) | formula | 从光驱逐扇区转储 CD、DVD、HD DVD 和蓝光光盘，用于保存；构建需要几分钟 |

<a id="game-development"></a>

### 软件与游戏开发

| 名称 | 类型 | 用途 |
|:-----|:-----|:-----|
| [kiban](https://github.com/gufranco/kiban) | formula | 运行 Docker 和项目所需的本地数据库：在 Mac 上用原生虚拟机，在 Linux 上不用虚拟机 |
| [ldtk](https://ldtk.io/) | cask | 2D 关卡编辑器 |
| [marsdev](https://github.com/andwn/marsdev) | formula | 构建用于世嘉 Mega Drive 自制软件的 Marsdev 工具链，即面向 68000 的 GCC 和 SGDK；`source $(brew --prefix marsdev)/libexec/mars/mars.sh` 会设置 `MARSDEV` 和 `GDK`；构建需要一段时间 |

<a id="pixel-art"></a>

### 像素画与图像

| 名称 | 类型 | 用途 |
|:-----|:-----|:-----|
| [aseprite](https://www.aseprite.org/) | formula | 用官方公开的源代码和对应的预编译 Skia 构建 Aseprite 精灵编辑器，个人使用获准这样构建；构建需要一段时间 |
| [lazpaint](https://bgrabitmap.github.io/lazpaint/) | cask | 支持图层、滤镜和脚本的图像编辑器；通过 Rosetta 2 运行 |
| [libresprite](https://libresprite.github.io/) | cask | Aseprite 精灵编辑器的自由分支 |
| [pikopixel](https://twilightedge.com/mac/pikopixel/) | cask | 面向索引调色板图像的像素画编辑器；通过 Rosetta 2 运行 |
| [pixelorama](https://orama-interactive.itch.io/pixelorama) | cask | 精灵编辑器和像素画工具 |

<a id="music"></a>

### 音乐与音频

| 名称 | 类型 | 用途 |
|:-----|:-----|:-----|
| [famistudio](https://famistudio.org/) | cask | 面向 FC 及其扩展音源的音乐编辑器；会安装所需的 .NET 8 运行时 |
| [furnace](https://tildearrow.org/furnace/) | cask | 多机种芯片音乐编曲器 |
| [lmms](https://lmms.io/) | cask | 数字音频工作站；通过 Rosetta 2 运行 |
| [m-vave-cubesuite](https://www.m-vave.com/download.html) | cask | M-VAVE 循环器、Cube Baby 音箱、H8、Chocolate、Cube Sugar 和 IR Box 的编辑器；通过 Rosetta 2 运行 |
| [m-vave-m-upgrade](https://www.m-vave.com/download.html) | cask | M-VAVE 效果器和 SMK-37 键盘的固件更新工具；需要 macOS 12 |
| [m-vave-midi-suite](https://www.m-vave.com/download.html) | cask | M-VAVE SMK 键盘以及 SMC-PAD、SMC-Mixer 控制器的编辑器；需要 macOS 12 |
| [socalabs-sn76489](https://socalabs.com/synths/sn76489/) | cask | 模拟世嘉 Master System 音源芯片 SN76489 的合成器，提供 AU、VST、VST3 和 CLAP 格式 |
| [sunvox](https://www.warmplace.ru/soft/sunvox/) | cask | 模块化合成器和编曲器 |

<a id="video"></a>

### 视频与字幕

| 名称 | 类型 | 用途 |
|:-----|:-----|:-----|
| [jimaku](https://github.com/gufranco/jimaku) | formula | 下载视频字幕并保存为 UTF-8 |
| [yakitsuke](https://github.com/gufranco/yakitsuke) | formula | 把任意视频转换为带清晰字幕的 Video CD 镜像，并分到多张光盘 |

<a id="disks"></a>

### 磁盘与光盘

| 名称 | 类型 | 用途 |
|:-----|:-----|:-----|
| [enban](https://github.com/gufranco/enban) | formula | 用于刻录、读取、制作和校验 CD、DVD 与蓝光光盘的全屏终端应用，各项功能随版本逐步加入 |
| [kakikomi](https://github.com/gufranco/kakikomi) | formula | 将磁盘镜像写入可移动介质，逐块校验，绝不挂载 |
| [katazuke](https://github.com/gufranco/katazuke) | formula | 清除其他系统在 FAT 或 exFAT 磁盘上留下的垃圾文件，然后为文件夹排序 |
| [kiyome](https://github.com/gufranco/kiyome) | formula | 用五种经过校验的图案覆盖磁盘，并指出有故障的位线 |
| [nisemono](https://github.com/gufranco/nisemono) | formula | 在 SD 卡或 U 盘上写入带标记的数据块并读回，找出扩容卡的真实容量 |

<a id="files"></a>

### 文件与压缩包

| 名称 | 类型 | 用途 |
|:-----|:-----|:-----|
| [nazuke](https://github.com/gufranco/nazuke) | formula | 把冗长的文件名改为简短、易读且不重复的 8.3 名称，让 FAT12 和 FAT16 设备也能读取 |
| [shiwake](https://github.com/gufranco/shiwake) | formula | 按首字母把文件夹中的文件分到 A 到 Z 的子文件夹 |
| [torrentzip](https://github.com/0-wiz-0/trrntzip) | formula | 将压缩包重新打包为规范、可复现的 TorrentZip 格式；命令名为 `trrntzip` |

<a id="system"></a>

### 系统与安全

| 名称 | 类型 | 用途 |
|:-----|:-----|:-----|
| [fusho](https://github.com/gufranco/fusho) | formula | 使用收件人公开的 SSH 密钥，通过任意聊天工具发送加密消息 |
| [huion-tablet](https://www.huion.com/download) | cask | Huion 数位板和数位屏（例如 Inspiroy H320M）的驱动程序和设置应用 |
| [opencore-patcher@beta](https://dortania.github.io/OpenCore-Legacy-Patcher/) | cask | OpenCore Legacy Patcher，让不受支持的 Mac 运行较新的 macOS；上游警告其候选版可能导致系统崩溃和数据丢失 |

### 软件包说明

- **kodougu。** `enban`、`fusho`、`jimaku`、`kakikomi`、`katazuke`、`kiban`、`kirisute`、`kiyome`、`nazuke`、`nisemono`、`shiwake` 和 `yakitsuke` 共享同一套接口，详见各工具的 `FAMILY.md`。
- **我的其他工具。** `anypatch`、`fdstoolkit`、`henkan` 和 `maeyomi`。其余软件包均来自第三方。
- **被 Homebrew 移除的应用。** `furnace`、`lazpaint`、`ldtk`、`libresprite`、`lmms`、`pikopixel`、`pixelorama` 和 `sunvox` 在应用无法通过公证后被 homebrew-cask 移除；未签名的 `famistudio` 则从未有过 cask。它们原样安装上游的构建，并遵从 Gatekeeper 的判断。
- **模拟器。** homebrew-cask 只接受能通过 Gatekeeper 的应用，而以 cask 提供的这些模拟器的 macOS 版本无法通过。每个 cask 都原样安装上游的构建。
- **首次启动被阻止。** 如果 macOS 阻止某个应用，可以用 `xattr -dr com.apple.quarantine /Applications/<App>.app` 移除隔离标记。
- **候选版本。** homebrew-cask 只提供 OpenCore Legacy Patcher 的稳定版。`opencore-patcher@beta` 安装上游最新的发布，无论是候选版还是正式版。它与 Homebrew 中同一应用的稳定版 cask 冲突，请先卸载后者。
- **音频插件。** homebrew-cask 没有 `socalabs-sn76489` 的 cask。该 cask 安装开发者签名并经过公证的安装包，把所有插件格式放到 `/Library/Audio/Plug-Ins`。
- **设备软件。** homebrew-cask 没有 `huion-tablet` 和三个 `m-vave` 应用的 cask，它们用于设置和更新 Huion 数位板以及 M-VAVE 的乐器和效果器。每个 cask 安装厂商签名并经过公证的构建。

<a id="how-it-stays-current"></a>

## 如何保持最新

- **我的工具。** 工具的仓库发布新版本后，这里会开始更新：tap 把 formula 指向新标签，确认压缩包中的版本与标签一致，从源代码构建并运行测试，之后才提交到 `main`。
- **第三方软件包。** 每天三次，任务会把每个 cask 以及 `aseprite`、`maxcso`、`redumper`、`torrentzip` 和 `zsnes` 与上游对比，并为每个新版本开一个拉取请求。formula 会先从源代码构建并测试，所有检查通过后，拉取请求会自动合并。上游每周会为多个构建打标签，因此 `redumper` 每周最多更新一次。`marsdev` 的下载是固定的提交，因此由人工更新。
- **失效的下载。** Homebrew 的严格在线审计每天三次、并在每次推送修改 formula 或 cask 时检查所有 formula 和 cask，因此下载文件消失或变化时，`upstream` 徽章会变红。

<a id="development"></a>

## 开发

```bash
bundle install
bundle exec rake hooks
```

| 命令 | 说明 |
|:-----|:-----|
| `bundle exec rake test` | Minitest 测试，每个文件都必须达到 100% 的行覆盖率和分支覆盖率 |
| `bundle exec rake lint` | 对工作流运行 actionlint，对每个 YAML 文件运行 yamllint |
| `bundle exec rake style` | 对每个 formula、cask 和 Ruby 文件运行 Homebrew 的 tap style 规则 |
| `bundle exec rake audit` | 对每个 formula 和 cask 运行 Homebrew 的严格在线审计；将 `AUDIT_BASE` 设为某个提交时，只审计自该提交以来修改过的 |
| `bundle exec rake check` | lint、test 和 style |
| `bundle exec rake hooks` | 安装运行 lint 和 test 的 pre-commit 钩子 |
| `bundle exec rake formula:bump NAME=x TAG=vX.Y.Z` | 像 bump 工作流一样，把 `Formula/x.rb` 指向某个版本 |

`rake style` 和 `rake audit` 检查的是 Homebrew 已安装的 tap，所以会先把那个 clone fast-forward 到本 checkout 的 `HEAD`。测试会针对临时仓库和压缩包运行真实的 `git` 和 `curl`。

添加软件包的规则以及每个工作流的行为见 [AGENTS.md](AGENTS.md)。

## 支持

如果某个软件包无法安装，或一直落后于上游，那是这里的问题：请[提交 issue](https://github.com/gufranco/homebrew-tap/issues)。应用或工具本身的问题属于它自己的项目，链接见上面的表格。

## 许可证

[MIT](LICENSE)
