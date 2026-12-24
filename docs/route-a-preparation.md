# 路线 A 准备记录：mGBA_LDN 中文版与 ESP32-S3 固件

**日期**：2026-12-21（Asia/Shanghai；2026-12-24 更新） · **阶段**：路线 A 已实际刷写 ESP32-S3，掌机端为 0.1-zh.3 · **状态**：mGBA_LDN 0.1-zh.3 已安装（A/B 修复、默认设置固化、AYAHome 启动校验）；ESP32-S3 2.2.4 已刷入并回读校验；`prod.keys` 已本地配置（只读标记均为 1）；2026-12-24 用户照片显示已与 Switch 2 互相识别并进入交换选择界面（训练家 RED / Nafix），最终确认与冷启动重读待记录。

> 本轮是用户指定的路线 A（ESP32）。汉化 APK 是基于 mGBA_LDN `release_v4.8` 官方 APK 的非官方界面修改版；核心 `.so` 与官方一致。

## 1. 掌机端：已完成什么

- 安装包：`io.mgbaldn.gba`，版本名 `0.1-zh.3`，版本号 31；应用名显示为 **mGBA LDN 中文版**。
- `0.1-zh.2`（2026-12-24）修复 KPA 的实体 A/B 映射。`getevent` 实测 KPA 的“AYANEO Controller”实体 A（右侧）报 `BTN_GAMEPAD`（Linux 304 → Android `KEYCODE_BUTTON_A`）、实体 B（下方）报 `BTN_EAST`（Linux 305 → `KEYCODE_BUTTON_B`）；原 mGBA_LDN 把 `BUTTON_A` 映射为 GBA B、`BUTTON_B` 映射为 GBA A，所以在这台按标签上报的 KPA 上反了。现已交换这两个分支，实体 A 对应 GBA A、实体 B 对应 GBA B；键盘 X/Z、L1/R1、Start/Select 的映射未动。
- 安装前设备上没有 `io.mgbaldn.gba`；本轮用普通 ADB 执行 `adb install -r`，返回 `Success`。未使用 Root 脚本。
- 首次启动显示中文的“存储访问权限”对话框；经界面点击“授予权限”并在系统“所有文件访问权限”中打开开关。`appops` 返回 `Uid mode: MANAGE_EXTERNAL_STORAGE: allow`。
- 授权后应用创建了 `/sdcard/mGBA/ROMs` 与 `/sdcard/mGBA/Saves`，两份目录均为空（`total 0`）。没有导入 ROM，也没有加载游戏。
- 在“无线适配器”中选择了 **ESP32**；重新打开对话框确认 `checked=true`，选择已持久化。当前没有板子时点击会返回中文提示“未找到 ESP32……”，属预期。
- 中文界面冒烟：启动页、主菜单、显示设置、无线适配器对话框、关于对话框均正常渲染中文。截图见下：

![mGBA LDN 中文版主菜单](images/mgba-ldn-zh-CN-menu.png)

### 汉化范围和制作方式

- 官方基线：`release_v4.8` 的 `mGBA-LDN-android.apk`（2,179,117 字节，SHA-256 `81A40E64…C007B`）。官方原包保存在 `artifacts/mgba-ldn/`，以备回退。
- 成品：`artifacts/mgba-ldn/mGBA-LDN-android-v4.8-zh-CN.apk`（2,184,819 字节，SHA-256 `FC382BD7…B732`，版本 `0.1-zh.3`）。旧 `0.1-zh.2` 备份为 `artifacts/mgba-ldn/mGBA-LDN-android-v4.8-zh-CN-v0.1-zh.2-backup.apk`。
- 制作方法：用 apktool 3.0.3 解出官方 APK，改 `classes.dex` 中对应 UI 字符串的 `const-string`，并改应用显示名（`mGBA LDN 中文版`）和 `versionName`／`versionCode`；0.1-zh.2 另外交换 `MainActivity.keyBit` 中 BUTTON_A／BUTTON_B 两个映射分支；0.1-zh.3 再加默认设置和 AYAHome 启动校验（见下）；最后用本地 RSA-3072 keystore 重新签名。
- 共 119 条中文 UI 字符串、142 处 smali 字面量替换，涉及 5 个 smali 文件。翻译对照见 `mgba-ldn-zh-CN-strings.json`。未翻译的英文是产品名、文件路径、缩写（mGBA、GB-Link、ESP32、ROM、FPS、GBA／GBC、DMG 等）。
- `lib/arm64-v8a/libmgbaldn.so` 在官方包和中文版中 SHA-256 完全相同（`5119CDD3…83BD29`）；模拟器核心与 native 代码未改。`classes.dex`、`resources.arsc` 因字符串／标签及手柄映射修改而变化。
- 自建签名证书主体 `CN=Pocket Advance Link`，证书 SHA-256 `BE6514DC…D8A00`。私钥只在本机临时工具目录，未放入资料包。
- Android 12 上 v2、v3 签名及 zipalign 验证通过。

### 2026-12-24 重打包：0.1-zh.3（默认设置、AYAHome 启动校验）

- 用户要求把其当前 mGBA_LDN 设置做成默认，并从当前 App 备份重新打包。为读取私有 `shared_prefs/mgba-ldn.xml`，临时装过同签名 debuggable 读取版（versionCode 30），通过 `run-as` 取得快照；随后用正式非 debuggable 的 0.1-zh.3（versionCode 31）覆盖，KPA 原数据和权限保留。
- 固化为默认的 8 个可见设置：`adapter=1`（ESP32）、`showFps=false`、`showEspStatus=false`、`controls=false`、`scanlines=true`、`scanlineStrength=20`、`vScanlines=true`、`vScanlineStrength=20`。新增 `seedDefaults()` 在 `onCreate` 中调用，用 `SharedPreferences.contains` 只补缺失键、不覆盖以后用户修改。`folderBase`、`askedFolderAccess`、`rom`、`save:__.gba` 属运行时状态，没有硬编码。快照摘要见 `mgba-ldn-default-settings-2026-12-24.json`。
- 启动入口加壳：`onCreate` 调 `hasAyaHome()` 用 `PackageManager.getPackageInfo("com.ayaneo.home",0)` 检查；manifest 增加 `<queries><package android:name="com.ayaneo.home"/></queries>`。若缺失：Toast 提示，`Intent.ACTION_DELETE` 打开系统卸载确认，随后 `finishAndRemoveTask` 停止进入游戏。普通 Android 应用不能无提示卸载自己，所以这里会经过系统确认；未实现静默清除数据。KPA 已安装 AYAHome，升级后正常启动。
- 验证：版本 `0.1-zh.3` / versionCode 31，SHA-256 `FC382BD7AA2C65205BF67A6909B027591E441A5B9D39DD55788615493E18B732`；用一个另改包名的临时调试克隆确认无数据的首次启动会写入这 8 个默认项；KPA 原安装升级后设置保留、已载入游戏可继续显示。未发布或上传新源码。
**回退**：若想回退 0.1-zh.2，可用 `artifacts/mgba-ldn/mGBA-LDN-android-v4.8-zh-CN-v0.1-zh.2-backup.apk` 同签名覆盖（它会暂时没有 AYAHome 校验和默认设置）；若回退官方包，签名不同，必须先卸载，会清掉应用设置。用户后来已自行载入过游戏；本轮没有读取或修改 ROM 或存档。

## 2. ESP32-S3 2.2.4 固件包（2026-12-24 已刷入）

**买板建议：ESP32-S3，带原生 USB（USB Serial/JTAG）。** 上游 2.2.4 的 manifest 只有 ESP32-S3 标为 `tested: true`；mGBA_LDN 的 README 也推荐 ESP32-S3。买带原生 USB-C 口的 ESP32-S3 开发板（例如 ESP32-S3-DevKitC 类或 XIAO ESP32-S3，若用 XIAO 记得接天线）；优先用标着 USB / OTG 的端口，不是只负责串口烧录的 UART 端口。掌机需通过 USB-C OTG 连接；系统特性里有 `android.hardware.usb.host`，实际供电尚未测。

已复制到 `firmware/esp32-s3-2.2.4/` 的上游文件（原样，来源提交 `03a54d191e9a3f390ba65ebc83d2d833fd661608`）：

| 文件 | 写入地址 | SHA-256（短） |
|---|---|---|
| `bootloader.bin` | `0x0` | `5585328C…EA78` |
| `partition-table.bin` | `0x8000` | `5295E8C4…815A` |
| `ldn_bridge.bin` | `0x10000` | `A91FC3D1…EEBA` |

完整值在 `firmware/esp32-s3-2.2.4/SHA256SUMS.txt`。本目录没有 `prod.keys`，报告也不包含密钥。

### 板子到货后的两条刷入路径

1. **官方网页（推荐，先试这个）**：在 Windows 的桌面 Chrome/Edge 打开 <https://switch.gblink.io>，选择给 ESP32 安装固件。它会显示 USB 串口选择器。之后按页面把**你自己的** `prod.keys` 放进去（页面只把所需的四个值发给板子，不上传）；不要把这个文件发到对话里，也不由本助手读取。
2. **本地 esptool 助手**：在项目根目录运行 `tools\flash-esp32-s3.cmd -CheckOnly`（只验证哈希，不开串口）；接上板后运行 `tools\flash-esp32-s3.cmd`（只在系统恰好有一个 COM 口时自动使用），或 `tools\flash-esp32-s3.cmd -Port COMx`。脚本使用本机已安装的 esptool 5.7.0、bundled Python，以及上面的三个地址。若自动进下载模式失败，按常见 ESP32-S3 办法按住 BOOT 再点 RESET／松开 BOOT。

**准备阶段验证**：`-CheckOnly` 已通过三个镜像的 SHA-256 校验；给一个不存在的 `COM254` 时脚本确实调用到了 esptool，并因端口不存在而失败，未打开任何真实端口。

### 2026-12-24 实际刷写结果

- 板子为 ESP32-S3 revision v0.2，16MB Flash、8MB PSRAM。最初 COM3 枚举为 `303A:4001`（板子自带 TinyUSB 固件），自动复位无法进入下载模式；按“拔线 → 按住 BOOT → 插线 → 约 2 秒后松开 BOOT”进入下载模式，PORT 变为 COM4、PID 变为 `303A:1001`。
- `tools\flash-esp32-s3.cmd -Port COM4` 用 esptool 5.7.0 写入三个区域，均输出 `Hash of data verified`：bootloader@0x0、partition-table@0x8000、ldn_bridge@0x10000。
- 随后 `verify-flash` 对三个区域回读比对，全部 `Verification successful (digest matched)`。断电重新上电后，串口 `LDN_INFO` 返回 `LDN_INFO frlg-ldn-bridge 2.2.4 chip=esp32s3 transport=USB Serial/JTAG`，`LDN_BOOT reset=power-on`。
- 刷写后初次 `LDN_KEYS` 显示所有密钥槽为 0。随后用户通过桌面 Chrome/Edge 的官方 GB-Link 网页本地配置 `prod.keys`。配置时浏览器占用 COM4；关闭页面后，用与 GB-Link 网页相同的 RTS 复位序列让板子回到文本控制台，再次只读 `LDN_KEYS` 得到 `kek=1 gen=1 master00=1 master12=1 protocol1=1 protocol3=1`，确认全部载入。没有读取或记录密钥值。
- 下一步：把板子从电脑拔下，用 USB-C OTG 接到 KPA，做首次连接与交换验证。

esptool `image-info` 的检查确认：bootloader 和 app 都被识别为 **ESP32-S3**，校验和与 validation hash 有效，Flash 8MB／80m／DIO。应用镜像内嵌的版本字符串为 `v2.0.0-48-g60ff8cb5-dirty`，而上游 `manifest.json` 把它列为 `bridge.version=2.2.4`；这是上游该快照的原始状态，记录在此以免之后混淆。

### 固件配置与掌机连接

- 刷完固件后，先用桌面网页在本地把所需 `prod.keys` 写入板子（见上游 `web/README.md` 的 “Modes” 段与 `firmware/README.md` 的 “Keys” 段）。本助手不读取／不请求密钥。
- 板子接到掌机的**原生 USB** 口时，Android 会弹出 USB 权限请求；允许后，掌机应用里已选好的 `ESP32` 适配器会识别 `303A:1001`（Espressif USB Serial/JTAG）。
- 打开游戏时，从掌机应用菜单“打开 ROM”导入你自有、允许使用的未改版 FireRed／LeafGreen；首次先在 mGBA 标准存档上操作，不要碰真实存档。实际交换按原始大纲 P1 的流程执行，并以双方重读结果为准。
- 如果原生 USB 口在掌机上枚举不到，先排查线材是否支持数据、OTG 方向和板子的供电；不要先改无线设置或反复重刷。

## 3. 交付文件与校验

| 文件 | 说明 |
|---|---|
| `artifacts/mgba-ldn/mGBA-LDN-android-v4.8-zh-CN.apk` | 已安装的简体中文修改版 |
| `artifacts/mgba-ldn/mGBA-LDN-android-v4.8-official.apk` | 官方 v4.8 原包，用于对照／回退 |
| `artifacts/SHA256SUMS.txt` | 两个 APK 的 SHA-256 |
| `firmware/esp32-s3-2.2.4/*.bin` | 上游 2.2.4 ESP32-S3 镜像 |
| `firmware/esp32-s3-2.2.4/SHA256SUMS.txt` | 镜像哈希 |
| `tools/flash-esp32-s3.cmd`、`tools/flash-esp32-s3.ps1` | 本地刷写助手；`-CheckOnly` 只校验，也可用 `-Port` 指定串口 |
| `docs/mgba-ldn-zh-CN-strings.json` | 119 条原始→中文翻译对照 |

下一步：把板子接到 KPA 做首次识别 → 按大纲做一次真实交换及双方重读。

参考：[原大纲](Android-NS2-FRLG-项目开发大纲.md)、[上一轮设备评估](device-assessment.md)、[上游 mGBA_LDN release_v4.8](https://github.com/Gr3nSkyDragon/mGBA_LDN/releases/tag/release_v4.8)、[上游 GB-Link 2.2.4 页面](https://switch.gblink.io)、[GB-Link Switch LDN 源树 03a54d1](https://github.com/GB-Link/GB-Link-Switch-LDN/tree/03a54d191e9a3f390ba65ebc83d2d833fd661608)。
