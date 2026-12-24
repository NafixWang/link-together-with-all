# Link Together With All

**mGBA_LDN 的 AYANEO KONKR Pocket ADVANCE（KPA）适配修改版 · 开源资料包 v0.1-zh.3**

**English summary:** Link Together With All is an unofficial mGBA_LDN fork for the AYANEO KONKR Pocket ADVANCE (KPA). It connects a GBA Pokémon FireRed / LeafGreen / Emerald game running in mGBA_LDN on Android to the Nintendo Switch 2 local Wireless Club (LDN) through an ESP32-S3 running GB-Link Switch LDN 2.2.4. It is a GBA emulator ↔ Switch 2 bridge, not a Nintendo Switch emulator. An actual KPA ↔ Switch 2 exchange experiment was completed on 2026-12-24. The repository includes a Chinese APK, firmware, source and guides.

**关键词 / Keywords:** mGBA_LDN · mGBA LDN · GB-Link Switch LDN · Link Together With All · AYANEO KONKR Pocket ADVANCE · KPA · Nintendo Switch 2 · Switch 2 · NS2 · GBA · Game Boy Advance · 宝可梦 火红 · 宝可梦 叶绿 · 宝可梦 绿宝石 · 宝可梦交换 · 本地无线 · NS2 联机 · 安卓模拟器 · LDN · ESP32-S3 · USB OTG · Android 模拟器 · GBA emulator · local wireless · wireless adapter · Pokémon FireRed · Pokémon LeafGreen · Pokémon Emerald · Pokémon trade · exchange.

> 「LINK TOGETHER WITH ALL」不只是一个项目名。下面是一篇从这句话出发、也关于我们为什么做这个项目的文章；再往后是使用说明与文件索引。

> 非官方项目。与 mGBA、Gr3nSkyDragon 或 GB-Link 官方均无隶属或背书关系。
> 打包日期：2026-12-24。**实机结果：2026-12-24 已成功完成 KPA ↔ Nintendo Switch 2 实际交换实验（训练家 RED / Nafix；见下方照片）。** 已验证的功能和未验证项见「01-使用说明.md」。

## LINK TOGETHER WITH ALL：一句藏在宝可梦卡带里的宣言

在《宝可梦 火红／叶绿》或《绿宝石》的某个平常时刻，你走进任意一家友好商店，柜台上放着一块不起眼的意见板。你从有限的词库里拼出一句英文：**LINK TOGETHER WITH ALL**。店员抬起头，说出了那句让许多玩家心头一紧的话——原来你知道这些词。

屏幕没有放光，也没有宝可梦跳出来。你得先保存、重启，才会在主菜单看到新出现的「神秘礼物」。它像一串没有说明书的暗号：知道的时候，它只是一句普通英文；试过之后，才发现它真的把什么东西打开了。

### 一个「没有服务器」的入口

要理解这句话，得先理解它打开的东西：**神秘礼物**。在第三世代，幻之宝可梦、特殊道具的配信并不像今天这样打开网络就能收到。它们依赖线下活动、无线适配器和活动现场的设备。游戏内的「神秘礼物」是接收这些内容的入口，而在这个入口出现之前，玩家必须先完成一次几乎没有即时反馈的仪式：在友好商店的意见板上写下「LINK TOGETHER WITH ALL」。

后来，通过神秘礼物送来的**极光船票**又通往诞生之岛和代欧奇希斯。比起「一串解锁代码」，它更像一把钥匙：在真正的礼物到来之前，你先要用它把门打开。

### 为什么偏偏是「与所有人连接」

这句话不是在说「获得稀有道具」，而是在说一种状态：与所有人连接在一起。

这几乎就是宝可梦的起点。田尻智童年时在乡间捉虫、和伙伴交换标本；当他计划用 Game Boy 的联机线把这种体验数字化时，看重的不只是对战，而是**交换**——让一只宝可梦从一个人的世界，进入另一个人的世界。他曾说「连接」有一层很美的含义：联机线可以传递信息，就像电视或广播那样。于是，在第三世代的友好商店里，开发者让玩家亲手拼出这句最直白的宣言，才被允许打开那个接收心意的入口。

### 「万一是真的呢」

让这句话真正长出故事的，并不只是设计者的用意，还有玩家在信息真空中传递它的方式。

在 2004 年前后，一个中国玩家要得知「LINK TOGETHER WITH ALL」，可能要翻到游戏杂志角落里的一行小字，听同学在课间随口提一句，或是在论坛里看见一个被回复「假的吧」的帖子。它天然带着骗局的气味：没有游戏内线索，拼写必须准确，输入之后当下也看不见结果。先怀疑，再试，然后被那个「居然是真的」的瞬间击中——这种记忆，比代码本身流传得更久。

那句英文在语法上说的是「与所有人连接」。而在现实里，它确实靠着人与人之间微小的连接传播：朋友、同学、杂志页脚、素未谋面的论坛网友。**在它被输入游戏之前，它早已在玩家之间传递了一遍。**

### 二十多年后，我们把它接到另一根线上

这个开源项目叫 **Link Together With All**。我们想做的不是复刻当年的配信活动，而是把这句话所描述的那种连接，在今天的设备之间再接通一次。

在 AYANEO KONKR Pocket ADVANCE（KPA）上，mGBA_LDN 运行着《火红／叶绿／绿宝石》。游戏以为自己在和 GBA 无线适配器说话；mGBA 在软件里模拟这层通信；APK 把帧送过 USB；一块 **ESP32-S3** 运行 GB-Link Switch LDN 2.2.4，把数据送进 Switch 2 的本地 Wireless Club。Switch 2 以 LDN 的规则回应，回程数据再沿着 USB 回到掌机上的游戏。**没有服务器，也没有账号**——连接发生在桌面上、一条 USB 线和两台设备之间。

这条链条里的许多细节也不写在普通说明书里：USB-C OTG 的主机角色、ESP32-S3 的下载模式、固件需要的 `prod.keys`、Switch 2 的本地无线协议。我们把踩过的坑写进文档、把修改过的 mGBA_LDN、ESP32 固件和上游源码都放进仓库，希望下一个人不必再从零开始猜。

**2026-12-24，KPA 与 Switch 2 已经完成了一次实际交换实验。** 训练家 RED 与 Nafix 出现在同一个交换流程里。下面是这次实验的照片：

![KPA 与 Switch 2 进入交换选择界面](docs/images/first-exchange-select-2026-12-24.jpg)

![KPA 与 Switch 2 在交换房间](docs/images/first-exchange-room-2026-12-24.jpg)

当年，玩家把「LINK TOGETHER WITH ALL」从一个人的口中传到另一个人的耳中，才算真正念完那句暗号。今天，这个项目把代码、说明和那几张桌面上的照片一起传下去。卡带里的宣言，终于又碰到了另一只手。

## 搜索与 AI 常见问题 / FAQ

### What is Link Together With All?

It is an unofficial, source-available mGBA_LDN fork for the AYANEO KONKR Pocket ADVANCE (KPA). The Android GBA emulator talks through USB to an ESP32-S3 running GB-Link Switch LDN 2.2.4 firmware, which joins the Nintendo Switch 2 local Wireless Club as an LDN participant. The repository contains the Chinese APK, ESP32 firmware, source, a user manual and the 2026-12-24 actual exchange experiment photos.

### Can an Android emulator trade Pokémon with a Nintendo Switch 2?

**For Generation III GBA Pokémon (FireRed / LeafGreen / Emerald) running in mGBA_LDN on an AYANEO KPA, yes.** This project reports a completed actual exchange experiment on 2026-12-24 (trainer names RED / Nafix). The required hardware is an AYANEO KPA, an ESP32-S3 with native USB, a data-capable USB-C OTG connection, a Nintendo Switch 2, your own legal copy of the game and your own `prod.keys`. This is not a claim that every Android emulator or every game can do it.

### Is this a Nintendo Switch emulator for Android?

**No.** It does not run Switch games on the KPA. It is not Ryujinx, Ryubing, Yuzu, Suyu or a similar Switch emulator, and it is not melonDS or another Nintendo DS emulator. It runs GBA games in mGBA_LDN and bridges their wireless-adapter traffic to a real Switch 2. Games such as Scarlet/Violet or Sword/Shield are outside this project.

### Which Android emulator and games does it use?

**mGBA_LDN** — specifically this modified 0.1-zh.3 Android build, based on mGBA_LDN release_v4.8. The target GBA titles are Pokémon FireRed, LeafGreen and Emerald (Generation III). The maintained path does not use RetroArch, MelonDS, Ryujinx/Ryubing or a Switch emulator.

### 安卓模拟器怎么和 NS2 联机交换宝可梦？

这是一个已验证的 **GBA** 路径：AYANEO KONKR Pocket ADVANCE（KPA）＋ mGBA_LDN 中文版 ＋ ESP32-S3（GB-Link Switch LDN 2.2.4）→ Nintendo Switch 2 的本地无线 Wireless Club。它**不是 Switch 模拟器**，不适用于《宝可梦 朱／紫》《剑／盾》等 Switch 游戏，也不使用 Ryujinx、Ryubing 或 melonDS。2026-12-24 已完成实际交换实验。

### Does it need the internet, a Nintendo Account or a server?

No server or account is needed for the link described here. The connection is USB to the ESP32-S3, then the Switch 2’s local wireless (LDN). You do need the Bluetooth-like local wireless enabled on the Switch 2 and both sides in the same in-game activity.

### Why is it called “LINK TOGETHER WITH ALL”?

It is the phrase entered on the Poké Mart questionnaire in the original Generation III games to unlock the Mystery Gift menu. The essay above connects that sentence to the project. The story is not a substitute for the technical verification: see the photos and `01-使用说明.md`.

---
## 快速入口

- [01-使用说明.md](01-使用说明.md)：准备、安装、刷写、配密钥、连接与排错。
- [02-技术原理.md](02-技术原理.md)：Android / mGBA / USB / ESP32 / Switch LDN 的数据流与修改点。
- [CHANGELOG.md](CHANGELOG.md)：版本历史与我们做的修改。
- [app/](app/)：修改后的 APK、官方原版 APK、旧版备份。
- [firmware/esp32-s3-2.2.4/](firmware/esp32-s3-2.2.4/)：成功刷入 ESP32-S3 的 2.2.4 固件及其清单。
- [source/](source/)：官方 mGBA_LDN 源码、修改版 smali 工程、GB-Link 固件源码。
- [docs/](docs/)：原始工程记录与评估资料。
- [tools/](tools/)：本项目的 ESP32 本地刷写助手。
- [licenses/](licenses/)：MPL-2.0 与 AGPL-3.0 的完整许可文本。
- [SHA256SUMS.txt](SHA256SUMS.txt)：本包内主要文件的校验值。

## 当前版本

| 项目 | 版本 / 标识 |
|---|---|
| Android 包名 | `io.mgbaldn.gba` |
| APP 版本 | `0.1-zh.3`，versionCode 31 |
| APP 基于 | mGBA_LDN `release_v4.8`（提交 `d1d5bcf`）的官方 Android APK 修改版 |
| APP SHA-256 | `FC382BD7AA2C65205BF67A6909B027591E441A5B9D39DD55788615493E18B732` |
| ESP32 固件 | GB-Link Switch LDN 2.2.4，ESP32-S3 |
| 固件来源 | GB-Link Switch LDN 提交 `03a54d191e9a3f390ba65ebc83d2d833fd661608` |
| 测试设备 | AYANEO KONKR Pocket ADVANCE，Android 12，MT6785，arm64-v8a |
| 许可 | mGBA_LDN：MPL-2.0；GB-Link：AGPL-3.0 |

## 本包包含什么

- **APP（0.1-zh.3）**：汉化界面、KPA 实体 A/B 映射修复、把用户当前设置快照作为默认值，以及 AYAHome 启动校验。
- **ESP32-S3 2.2.4 固件**：`bootloader.bin` @ 0x0、`partition-table.bin` @ 0x8000、`ldn_bridge.bin` @ 0x10000。
- **源码**：官方 mGBA_LDN 源码快照、修改后的完整 smali 工程、GB-Link Switch LDN 上游源码快照。
- **说明书与原理说明**：本目录的 01、02 两份文档，以及原始工程记录。

## 本包不包含

- `prod.keys`、任何主机密钥或账户凭据；
- ROM、游戏镜像、私人存档；
- keystore、签名私钥或密码；
- 用户设备序列号、MAC、SSID 或原始系统日志。

## 许可与开源说明

mGBA_LDN 以 **Mozilla Public License 2.0（MPL-2.0）** 发布；修改过的 MPL 文件继续受 MPL-2.0 约束。配对的 GB-Link Switch LDN 源码为 **AGPL-3.0**。本项目没有使用 CC 协议覆盖这些代码。原版权与 license 文件保留在对应上游源码目录及 `licenses/`。

本资料包中的修改版基于官方开源代码；请保留来源说明，不要声称它是 mGBA 或 GB-Link 官方发布。仓库根目录的 `LICENSE` 为主项目 MPL-2.0 文本，GB-Link 的 AGPL-3.0 文本在 `licenses/` 与对应源码目录。
