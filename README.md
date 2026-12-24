# Link Together With All

**mGBA_LDN 的 AYANEO KONKR Pocket ADVANCE（KPA）适配修改版 · 开源资料包 v0.1-zh.3**

> 非官方项目。与 mGBA、Gr3nSkyDragon 或 GB-Link 官方均无隶属或背书关系。
> 打包日期：2026-12-24。**实机进展：KPA 与 Switch 2 已互相识别并进入宝可梦交换的选择界面（训练家 RED / Nafix；见下方照片）。最终交易确认和双方冷启动重读仍待补充记录。** 已验证的功能和未验证项见「01-使用说明.md」。

## 首次实机连接（2026-12-24）

用户提供的照片：Switch 2（上）和 KPA（下）已进入同一个宝可梦交换流程，显示训练家 RED 与 Nafix。照片只能证明到「选择宝可梦」的界面，不能代替最终交易确认与存档重读。

![KPA 与 Switch 2 进入交换选择界面](docs/images/first-exchange-select-2026-12-24.jpg)

![KPA 与 Switch 2 在交换房间](docs/images/first-exchange-room-2026-12-24.jpg)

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
