# KONKR Pocket Advance：路线 E 只读设备评估

**日期**：2026-12-21（Asia/Shanghai） · **范围**：路线 E（不接 ESP32，先看内置 Wi-Fi） · **阶段**：第一轮只读评估

> **证据标签**：本机实测／已读源码／推断／待验证。本报告没有交换成功结论，也没有把上游作者的结果写成本机实测。

## 1. 结论

1. **掌机已连上，核心配置已核实（本机实测）**：唯一授权 ADB 目标自报 `GT78-VN` / `ARBOR`，Android 12（SDK 31），`mt6785` / `MT6785V/CD`，内核 4.14.186，`arm64-v8a`，Wi-Fi 已开启。完整读数见第 2 节。
2. **路线 E 的内置 Wi-Fi 直连目前没有可直接执行的上游路径（本机实测＋已读源码）**：mGBA_LDN Android 版只接 ESP32；其非 ESP32 的 `ldnd` 后备是 Windows 专用的 USB Wi-Fi 适配器方案，并要求 monitor 接口。掌机的 Wi-Fi 驱动族为 `wlan_drv_gen4m`；同平台第三方的 gen4m 公开驱动源码把 wiphy 接口模式声明为 STA／ADHOC／AP／P2P，**没有** `NL80211_IFTYPE_MONITOR`。本机 `STA+STA`、`STA+AP` 并发为 true，只能说明 Android 框架的并发声明，不等于支持 monitor 或 802.11 帧注入。
3. **原厂有真正的 uid 0 脚本入口，但不是普通 ADB 的 su（本机实测）**：`掌机设置 → 设备 → Root 脚本` 以 `uid=0(root)` 执行了经用户单独许可的只读脚本；然而 SELinux 仍为 `Enforcing`，上下文仍是 `u:r:shell:s0`，对该脚本同样拒绝读取部分 sysfs、`/vendor/bin/wpa_cli` 和 WPA socket。它**不能**当作完整 root 或已经能改驱动的证据。
4. **建议**：先不要把内置 Wi-Fi 直连当主开发路线。如果坚持不接 ESP32，下一步应评估 **E2：兼容的 USB Wi-Fi 适配器＋把 `ldnd` 思路接到 Android**（现有 `ldnd` 是 Windows 桌面程序，不是 Android 现成后端）；如果目标是尽快完成交换，主线仍是已验证的 ESP32 路线 A。若坚持 E1，先取得本机实际 wiphy 能力（monitor／管理帧）的只读证据或原厂内核源码，再谈设计。
5. **未验证**：实际连接 NS2、进入交换房间、交换、保存或重读；USB OTG 的供电、USB Wi-Fi 适配器兼容性、本机驱动是否允许任何等价 raw frame 路径。报告未记录序列号、MAC、SSID，也未读取密钥、ROM 或存档。

## 2. 已核实的设备事实（普通 ADB 只读＋经许可的 Root 脚本只读）

### 2.1 连接与系统

| 项目 | 读数 |
|---|---|
| ADB 状态 | 1 台；初始 `unauthorized`，掌机确认后为 `device`；`model:GT78_VN`。未输出或记录序列号。 |
| 操作系统 | `ro.build.version.release=12`；SDK 31；安全补丁 2022-11-01；构建 `BW03_20261103`；槽位 `_a`。 |
| 型号字段 | `ro.product.model=GT78-VN`；`ro.product.name=GT78-VN`；厂商／品牌 `ARBOR`。这是设备自报值，不是宣传名。 |
| SoC／平台 | `ro.board.platform=mt6785`；`ro.soc.model=MT6785V/CD`；`ro.boot.hardware=mt6785`；`ro.hardware=mt6785`。 |
| 内核／ABI | `uname -r=4.14.186`；`ro.product.cpu.abi=arm64-v8a`。 |
| 内存／显示 | `MemTotal=6046664 kB`（约 6 GB）；`wm size=960x640`；`wm density=240`。 |
| 构建设置 | `ro.build.type=user`；`ro.build.tags=release-keys`；`ro.debuggable=0`；`ro.secure=1`；`ro.crypto.state=encrypted`。 |
| 启动状态 | `ro.boot.verifiedbootstate=green`；`ro.boot.vbmeta.device_state=locked`；`ro.boot.flash.locked=1`。 |
| SELinux | `getenforce=Enforcing`。 |
| 普通 ADB 身份 | `uid=2000(shell) gid=2000(shell) ... context=u:r:shell:s0`。PATH 与常见路径中未找到 `su`；`/system/bin/su`、`/system/xbin/su`、`/vendor/bin/su` 等均不存在，`pm list packages` 的过滤结果中也没有发现 Magisk／KernelSU 等相关包名。 |
| 主机工具 | 主机原先没有 PATH 内的 `adb.exe`；本轮从 Google 官方地址下载 platform-tools 到工作区临时工具目录（未入资料包）。`adb version`：Android Debug Bridge 1.0.41，Version 37.0.3-16887417；Windows ZIP SHA-256 `89D108360A3BF2924D3BEA837239EDACCC22FD6FF5BEFD3787C4348A9FE4F09D`。 |

### 2.2 Wi-Fi 开关、接口和驱动

| 项目 | 读数或观察 |
|---|---|
| Wi-Fi 总开关 | `settings get global wifi_on=1`；`dumpsys wifi` 显示 `Wi-Fi is enabled`、`Current wifi mode: EnabledState`。报告未记录 SSID／BSSID。 |
| 网络接口 | `/sys/class/net` 共 12 项，无线相关：`wlan0`、`wlan1`、`p2p0`、`ap0`。 |
| 驱动／设备路径 | `wlan0` 与 `wlan1` 的 `device/driver` 解析为 `/sys/bus/platform/drivers/wlan`；`device` 为 `/sys/devices/platform/18000000.wifi`；有 `/sys/class/ieee80211/phy0`。`p2p0`、`ap0` 的 device 链接位于 `/sys/devices/virtual/net/`。 |
| 已加载的无线相关模块 | `wlan_drv_gen4m`、`wmt_drv`、`wmt_chrdev_wifi`、`connfem`、`cfg80211`、`bt_drv_connac1x`。`/vendor/lib/modules` 的文件名列表也含 `wlan_drv_gen4m.ko`、`wmt_drv.ko`、`wmt_chrdev_wifi.ko`、`connfem.ko`、`bt_drv_connac1x.ko`。 |
| 版本属性 | `vendor.wlan.driver.version=1_0_1`；`vendor.wlan.firmware.version=t-neptune-mp-soc1_0e1-2015-KRUG_SOC1_0_E1_ASIC-20220915120502`；`persist.vendor.connsys.wifi_fw_ver=220915120502000`。 |
| 无线固件文件名 | `/vendor/firmware` 列表中匹配到 `WIFI_RAM_CODE_soc1_0_2a_1.bin`、`soc1_0_ram_wifi_2a_1_hdr.bin`、`WMT_SOC.cfg`。 |
| Android 特性声明 | `android.hardware.wifi`、`android.hardware.wifi.direct`、`android.hardware.wifi.passpoint`、`android.hardware.usb.host` 均存在。特性声明不等于实际 OTG 供电或 host 模式已测。 |
| 框架并发声明 | `dumpsys wifi` 摘录：`STA + STA Concurrency Supported: true`、`STA + AP Concurrency Supported: true`、`Supported Feature set: -1`。 |
| 无线工具 | `iw`、`iwconfig` 未找到；`/vendor/bin/wpa_cli`、`hostapd_cli` 的文件名存在，但普通 ADB shell 执行 `wpa_cli` 得 `Permission denied`；`cmd wifi help` 列出的命令中没有查询接口模式／驱动能力的功能。 |
| 受保护读数 | `/sys/class/net/*/type`、`operstate`、`flags`、`uevent`、平台的 `of_node/compatible`、`modalias`、`/vendor/bin/wpa_cli` 的 `ls -l`、WPA socket 目录读取均为 `Permission denied`（普通 shell 和 Root 脚本均如此）。 |

所以本轮**没有**拿到实际 `wiphy->interface_modes` 位图或 `iw list` 输出，也没有切换任何接口模式。`/proc/net/wireless` 能看到 `wlan0`、`wlan1`、`p2p0`、`ap0`，但其 status 均为 `0000`，不足以据此判断联通性。

### 2.3 原厂 Root 脚本的实际权限边界

- 经用户确认，掌机界面存在 `掌机设置 → 设备 → Root 脚本`。点 `＋` 会进入系统文件选择器，选定脚本后点“运行”。它运行的是文件选择器选中的脚本，不是当前 ADB shell 的 `su`。
- 经用户在会话中再次单独许可，把一个只读探测脚本放到 `/sdcard/Download/kpa_net_readonly.sh` 并通过该入口运行。结果为 `uid=0(root) gid=0(root) groups=0(root) context=u:r:shell:s0`；脚本阶段还在 `/data/local/tmp` 创建过 root 所有的 0600 文件。**这证明原厂 Root 脚本入口确实能以 uid 0 执行命令。**
- 但它是 **uid 0 的 shell 域**，不是 `su` 域：SELinux 仍是 `Enforcing`，读取上面的 sysfs、设备树、vendor 可执行文件与 WPA socket 仍得到 `Permission denied`。没有运行 `setenforce`、加载模块或改系统。普通 ADB shell 仍是 `uid=2000(shell)`，且无 `su`。所以“系统提供 Root 脚本”属实，但“ADB shell 能用 su／可任意读驱动数据”没有得到支持。
- **工具备注**：该 Root 脚本运行器逐行调用命令（logcat 中每行一次 `runShellScriptWithRootPermissionForResult`）。首次多行脚本在第 4 行 `exec > "$OUT" 2>&1` 处把界面卡在加载态；已回桌面、force-stop 并重新打开 AYASpace 恢复，无持久设置被改。之后只运行了单行只读脚本，成功返回。未来若再用它，建议单行脚本，并保留恢复步骤。
- 临时脚本、输出和探测产生的 UI 转储均已清理，未修改无线设置、未读取存档／密钥。

## 3. 已读源码的事实（不是本机实测）

### 3.1 mGBA_LDN Android 只有 ESP32 后端

- `mGBA_LDN` 的 README 说明 Android 是同一核心加 **ESP32 backend** 的外壳，需要 ESP32 板通过 USB OTG 接入（[Android README L3–L10](https://github.com/Gr3nSkyDragon/mGBA_LDN/blob/release_v4.8/src/platform/android-ldn/README.md#L3-L10)）。
- `CMakeLists.txt` 仅对 `WIN32` 开 `USE_LDND`，其他平台强制 OFF（[CMakeLists.txt L70–L74](https://github.com/Gr3nSkyDragon/mGBA_LDN/blob/release_v4.8/CMakeLists.txt#L70-L74)）；非 Windows 的 `ldnd` backend 是 stub（[rfu-backends.c L17–L25、L64–L70](https://github.com/Gr3nSkyDragon/mGBA_LDN/blob/release_v4.8/src/gba/sio/rfu-backends.c#L17-L70)）。
- Android JNI 在无线适配器模式下调用 `_attachAdapter(mode == 1 ? "esp32" : NULL)`，即只接 ESP32（[core_jni.c L408–L422](https://github.com/Gr3nSkyDragon/mGBA_LDN/blob/release_v4.8/src/platform/android-ldn/app/src/main/cpp/core_jni.c#L408-L422)）。**没有内置 Wi-Fi backend，也没有 Android 的 `ldnd` backend。**
- 桌面版 README 还点出另一条路线：使用 USB Wi-Fi 适配器时，要单独运行 `ldnd.exe`（`unlimitedcoder2/ldnrs`，protocol 7），它目前是 **Windows-only**（[README L13–L15](https://github.com/Gr3nSkyDragon/mGBA_LDN/blob/release_v4.8/README.md#L13-L15)）。这条路线仍然需要 `prod.keys`，不是免配置方案；本报告没有读取密钥。

### 3.2 `ldnd`：现有非 ESP32 方案的内容和门槛

- 本轮读取 `unlimitedcoder2/ldnrs` 的 master 快照（commit `67e358d775d21696a66707bec502f8717e529a56`，2026-12-21 取得）。其 `docs/daemon-protocol.md` 标 protocol version **7**；默认按 Windows named pipe `\\.\pipe\ldnd` 通信。
- `ldnd` 的 bring-up 流程先取 WinUSB 设备、初始化 LKL（Linux 内核库）、挂接 USB 适配器，然后必须用 `MonitorSource::create(ctx, "phy0", "ldn-mon")` 建出 monitor 接口，失败则 `adapter bring-up failed`（[main.rs L220–L279](https://github.com/unlimitedcoder2/ldnrs/blob/67e358d775d21696a66707bec502f8717e529a56/crates/ldnd/src/main.rs#L220-L279)）。
- `MonitorSource::create` 显式创建 `NL80211_IFTYPE_MONITOR`，通过 packet socket 收 802.11 帧，并用 radiotap 封装向 monitor 接口发送广播 action 帧（[monitor.rs L65–L74、L130–L143](https://github.com/unlimitedcoder2/ldnrs/blob/67e358d775d21696a66707bec502f8717e529a56/crates/ldn/src/monitor.rs#L65-L74)）。源码注释明确说 hosting 需要 AP＋monitor，且 AP 接口不能代发这种“还没人加入的网络”的广播 action frame（[network.rs L811–L817](https://github.com/unlimitedcoder2/ldnrs/blob/67e358d775d21696a66707bec502f8717e529a56/crates/ldn/src/network.rs#L811-L817)）。
- 构建配置有 Windows/WinUSB 依赖；LKL 默认内核参数里含有 `rtw88_usb.switch_usb_mode=0`（[lib.rs L128](https://github.com/unlimitedcoder2/ldnrs/blob/67e358d775d21696a66707bec502f8717e529a56/crates/ldn/src/lib.rs#L128)）。mGBA_LDN README 的作者口径是“便宜的通用 AC1300”，未给出固定支持清单；本轮没有适配器可实测。
- **结论**：`ldnd` 已经把“用 USB Wi-Fi 适配器替代 ESP32”做成了 Windows 桌面路径，但它不是 Android APK 的开关。要在 KPA 上复用它，需要 Android/ARM64 的移植、USB 适配器和驱动配合，属于 E2 的独立工程，不能写成已有 Android 功能。

### 3.3 GB-Link 固件承担的远不止普通 Wi-Fi 连接

- GB-Link Switch LDN 的说明明确写：“Switch 的本地无线是 Wi-Fi 网络；ESP32 板像第二台 Switch 一样加入”（[README L35–L49](https://github.com/GB-Link/GB-Link-Switch-LDN/blob/03a54d191e9a3f390ba65ebc83d2d833fd661608/README.md#L35-L49)）。
- 其接口文档列出的设备端最低能力包括：在指定信道监听 Nintendo LDN vendor action 广播；关联房间并处理 RSN/CCMP；安装 pairwise/group 会话密钥；收发 EtherType 0x88B7 的 LDN 认证帧；配置 169.254.x.x/24 和 UDP 12345（最多 1472 字节），以及 CCMP 重放与重关联／清理（[SERIAL_PROTOCOL.md L10–L30](https://github.com/GB-Link/GB-Link-Switch-LDN/blob/03a54d191e9a3f390ba65ebc83d2d833fd661608/docs/SERIAL_PROTOCOL.md#L10-L30)）。它还包含 LDN 主持／加入、Pia 和 trade shim。
- 源码里能读到 ESP32 的底层 Wi-Fi 用法：`ldn_host.c` 的 `esp_wifi_80211_tx(WIFI_IF_AP, ...)`（[L364](https://github.com/GB-Link/GB-Link-Switch-LDN/blob/03a54d191e9a3f390ba65ebc83d2d833fd661608/firmware/common/ldn_host.c#L364)），以及 `ldn_probe.c` 的 `esp_wifi_set_promiscuous(true)` 与 management sniffer 配置（[L215–L269](https://github.com/GB-Link/GB-Link-Switch-LDN/blob/03a54d191e9a3f390ba65ebc83d2d833fd661608/firmware/common/ldn_probe.c#L215-L269)）。其 README 还说明固件固定到 ESP-IDF v6.1，因为使用了 Wi-Fi 驱动的 private 接口（[firmware/README.md L85–L95](https://github.com/GB-Link/GB-Link-Switch-LDN/blob/03a54d191e9a3f390ba65ebc83d2d833fd661608/firmware/README.md#L85-L95)）。
- 这说明“没有 ESP32，就只把模拟器的 socket 从 USB 改成 Wi-Fi”的想法不成立：至少要有同等的 802.11 扫描、原始管理帧收发、关联与密钥处理能力。

### 3.4 MT6785 gen4m 公开驱动里的接口模式

- **来源限定**：本轮读了第三方 crDroid 的 `android_kernel_realme_mt6785`，分支 15.0，commit `68e74c3ef09be0f756a8a35f47ae50c36503ef9e` 的 gen4m WLAN 驱动。它与目标机加载的 `wlan_drv_gen4m`／`wmt_drv` 模块同名同代，但**不是 AYANEO 的原厂内核源码，也不是从本机读出的驱动二进制**。
- 该树 `os/linux/gl_init.c` 先把 `wiphy->interface_modes` 设为 `BIT(NL80211_IFTYPE_STATION) | BIT(NL80211_IFTYPE_ADHOC)`（[L2416–L2417](https://github.com/crdroidandroid/android_kernel_realme_mt6785/blob/68e74c3ef09be0f756a8a35f47ae50c36503ef9e/drivers/misc/mediatek/connectivity/wlan/core/gen4m/os/linux/gl_init.c#L2416-L2417)）；开启 unified wiphy 时再或上 `AP | P2P_CLIENT | P2P_GO | STATION`（[L2501–L2510](https://github.com/crdroidandroid/android_kernel_realme_mt6785/blob/68e74c3ef09be0f756a8a35f47ae50c36503ef9e/drivers/misc/mediatek/connectivity/wlan/core/gen4m/os/linux/gl_init.c#L2501-L2510)）。已下载的 gen4m 文件中没有 `NL80211_IFTYPE_MONITOR`，interface limit 也只列 STATION 和 P2P 类型（[gl_p2p.c L399–L410](https://github.com/crdroidandroid/android_kernel_realme_mt6785/blob/68e74c3ef09be0f756a8a35f47ae50c36503ef9e/drivers/misc/mediatek/connectivity/wlan/core/gen4m/os/linux/gl_p2p.c#L399-L410)）。
- 对本机实际 `wiphy` 的直接查询没有成功（见 2.2 的工具与权限限制）。所以这是“不支持 monitor 的实质源码证据”，不是对这个 KPA 固件的直接二进制结论；需要原厂源码或一个成功的只读 `nl80211` 查询才能定性确认。

## 4. 推断（需要实验）

- 很可能 WLAN 是 MediaTek 的集成连通芯片系列；但本机没有可读的芯片料号。不能把别款 G90T 设备的拆机结果（例如 MT6631N）写成这台 KPA 的已确认型号；报告只按驱动／固件族称 gen4m。
- `STA+STA` 与 `STA+AP` 并发 true 可能给“第二 STA 虚拟接口做动作帧捕获”等新设计留出研究空间；它不证明支持 monitor，也不证明能收到或发送 LDN 管理帧。现有 `ldnd` 使用 monitor；没有任何已读代码实现“仅 STA 接口完成 LDN”。因此这只能是一个待评审的假设，不能当作路线 E 可行证据。
- `android.hardware.usb.host` 的软件声明说明系统声明支持 USB host；本轮没有接 USB Wi-Fi 适配器，OTG 角色切换、供电、内核实驱是否支持 monitor、以及 `ldnd` 能否在 Android 的 LKL/WinUSB 抽象下工作都未测试。
- 原厂 Root 脚本的 uid 0 不能越过 SELinux policy。除非厂商提供额外的只读能力或内核支持，否则不应预期它可以直接拿来改 Wi-Fi 驱动行为。

## 5. 缺口（本轮未验证）

- 实际 `wiphy->interface_modes`、`iw list`、是否支持 monitor／frame injection／管理帧接收。
- KPA 原厂内核源码、WLAN 驱动／固件二进制签名与编译配置；目前只有同平台第三方源码对照。
- 具体 Wi-Fi 芯片料号；本机只拿到驱动族、固件版本和设备树路径。
- NS2 系统版本、游戏版本／语言、房间和交换流程；本轮没有连 NS2 或玩游戏。
- USB host/OTG 的实际供电与数据能力，任何 USB Wi-Fi 适配器的 VID/PID、monitor 支持与 `ldnd` 兼容性。
- Windows 上 `ldnd` 的实际运行结果没有本轮实测；本报告只读了它的代码和 README。

## 6. 最小下一步（按用户选择）

1. **如果仍坚持不接 ESP32，先走 E2 的立项前检查**：确认用户是否接受额外一个 USB Wi-Fi 适配器；先在 Windows 上用 mGBA_LDN 桌面版＋`ldnd.exe` 和兼容适配器做最小复现，再评估把 ldnrs 的 LKL/USB 层移植到 Android ARM64 的工作量。不要直接改 mGBA_LDN Android 的 ESP32 JNI 假装已有通用 backend。
2. **如果只想验证内置 Wi-Fi E1 的最后一个能力问题**：在不切换模式的前提下，用获准的只读 `nl80211` 查询或原厂内核配置确认是否有 monitor／等价的 raw action frame 路径。若没有得到正面证据，停止 E1，不要靠 Root 或 Wi-Fi 5 的规格推断它可行。
3. **如果目标是尽快完成一次真实交换**：保持原大纲的首选——按路线 A 的版本组合复现 ESP32；它不依赖本次 E1 的未知驱动能力。
4. 任何下一步仍先做离线/合成验证，未获单独授权不安装、不刷写、不改无线设置、不碰存档，不向对话或仓库输出设备标识。

## 7. 本轮变更、基线与回退

- 新增：`docs/device-assessment.md`（本文件）。
- 更新：`STATUS.md`（加入本轮记录）。未改 `AGENTS.md`、`README.md`、`docs/Android-NS2-FRLG-项目开发大纲.md`。
- 修改前（从原始 ZIP 解压后、写文档前）的 SHA-256：
  - `AGENTS.md`：`05DDEC8F3BB1BBDD9EFC5A19BC2BC9D1CE606D742E3B05E658ECD03E6798FD01`
  - `README.md`：`884FD5D35CD37AB9412D3CB38ECCE52677D58E1610049301FC281412F7F6FCA1`
  - `STATUS.md`：`52AC7BF62718E20F711411096B8819EF36F6F7C9D8EB642B8A361C2BA52E3F2D`
  - `docs/Android-NS2-FRLG-项目开发大纲.md`：`699FD66AF0C4ECA9ACC4A412FA9868702B6BF70E9D0C066ED86E13387C7FB180`
- 回退：从原始 ZIP 恢复 `STATUS.md`，删除新增的 `docs/device-assessment.md` 即可；本轮未改任何代码、APK、固件或掌机设置。
- 本轮没有编译或运行测试；验证是只读 ADB 查询、一次经许可的单行 Root 脚本只读探测，以及源码／文档交叉核对。ADB 工具、截图、临时脚本和源码快照均未放进资料包。

## 8. 来源（2026-12-21 读取）

1. mGBA_LDN `release_v4.8`（提交 `d1d5bcf`）：[根 README](https://github.com/Gr3nSkyDragon/mGBA_LDN/blob/release_v4.8/README.md#L13-L15)、[Android README](https://github.com/Gr3nSkyDragon/mGBA_LDN/blob/release_v4.8/src/platform/android-ldn/README.md#L3-L10)、[CMakeLists.txt](https://github.com/Gr3nSkyDragon/mGBA_LDN/blob/release_v4.8/CMakeLists.txt#L70-L74)、[core_jni.c](https://github.com/Gr3nSkyDragon/mGBA_LDN/blob/release_v4.8/src/platform/android-ldn/app/src/main/cpp/core_jni.c#L408-L422)、[rfu-backends.c](https://github.com/Gr3nSkyDragon/mGBA_LDN/blob/release_v4.8/src/gba/sio/rfu-backends.c#L17-L25)。
2. `unlimitedcoder2/ldnrs` master，commit `67e358d775d21696a66707bec502f8717e529a56`：[ldnd bring-up](https://github.com/unlimitedcoder2/ldnrs/blob/67e358d775d21696a66707bec502f8717e529a56/crates/ldnd/src/main.rs#L220-L279)、[monitor 接口](https://github.com/unlimitedcoder2/ldnrs/blob/67e358d775d21696a66707bec502f8717e529a56/crates/ldn/src/monitor.rs#L65-L74)、[host 的 monitor 说明](https://github.com/unlimitedcoder2/ldnrs/blob/67e358d775d21696a66707bec502f8717e529a56/crates/ldn/src/network.rs#L811-L817)、[daemon protocol](https://github.com/unlimitedcoder2/ldnrs/blob/67e358d775d21696a66707bec502f8717e529a56/docs/daemon-protocol.md#L1-L10)。
3. GB-Link Switch LDN，commit `03a54d191e9a3f390ba65ebc83d2d833fd661608`：[README 如何工作](https://github.com/GB-Link/GB-Link-Switch-LDN/blob/03a54d191e9a3f390ba65ebc83d2d833fd661608/README.md#L35-L49)、[SERIAL_PROTOCOL.md](https://github.com/GB-Link/GB-Link-Switch-LDN/blob/03a54d191e9a3f390ba65ebc83d2d833fd661608/docs/SERIAL_PROTOCOL.md#L10-L30)、[firmware/README.md](https://github.com/GB-Link/GB-Link-Switch-LDN/blob/03a54d191e9a3f390ba65ebc83d2d833fd661608/firmware/README.md#L85-L95)、[ldn_host.c](https://github.com/GB-Link/GB-Link-Switch-LDN/blob/03a54d191e9a3f390ba65ebc83d2d833fd661608/firmware/common/ldn_host.c#L364)、[ldn_probe.c](https://github.com/GB-Link/GB-Link-Switch-LDN/blob/03a54d191e9a3f390ba65ebc83d2d833fd661608/firmware/common/ldn_probe.c#L215-L269)。
4. crDroid `android_kernel_realme_mt6785`，分支 15.0，commit `68e74c3ef09be0f756a8a35f47ae50c36503ef9e`（同平台第三方源码，不是 KPA 固件）：[gl_init.c 接口模式](https://github.com/crdroidandroid/android_kernel_realme_mt6785/blob/68e74c3ef09be0f756a8a35f47ae50c36503ef9e/drivers/misc/mediatek/connectivity/wlan/core/gen4m/os/linux/gl_init.c#L2416-L2417)、[gl_init.c unified wiphy](https://github.com/crdroidandroid/android_kernel_realme_mt6785/blob/68e74c3ef09be0f756a8a35f47ae50c36503ef9e/drivers/misc/mediatek/connectivity/wlan/core/gen4m/os/linux/gl_init.c#L2501-L2510)、[gl_p2p.c interface limit](https://github.com/crdroidandroid/android_kernel_realme_mt6785/blob/68e74c3ef09be0f756a8a35f47ae50c36503ef9e/drivers/misc/mediatek/connectivity/wlan/core/gen4m/os/linux/gl_p2p.c#L399-L410)。
5. 项目内原有资料：[大纲](Android-NS2-FRLG-项目开发大纲.md)（v1.0，2026-12-21）和 [AGENTS.md](../AGENTS.md)。
