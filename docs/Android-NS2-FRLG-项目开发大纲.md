# 安卓 GBA 模拟器与 Nintendo Switch 2《宝可梦 火红／叶绿》通讯交换

**项目开发大纲 · 可行性评估版 v1.0**　｜　2026-12-21　｜　仅调研与设计

> **建议立项，先复现已有交换流程。** 如果目标是“一部安卓手机、一块 ESP32-S3、一台 NS2”，优先验证现成的 **mGBA_LDN 安卓版**。如果还要保留 RetroArch 的操作习惯和 gpSP 核心，优先复用 **GBLink Netplay Bridge**，先用电脑承担桥接，再验证同机双应用。截图里的 **GBR3 Link Mini** 最值得借鉴的是交换后恢复和连续交换测试。

本轮核对了官方说明、仓库源码、发布标签与 GitHub 资产清单。未编译、安装 APK、刷写开发板或进行实机交换。下文把上游作者报告、源码可见能力和本项目拟测目标分开记录。所有测试数量均为建议验收标准。

## 1. 先选路线

| 路线 | 游玩时需要什么 | 已有证据 | 判断与用途 |
|---|---|---|---|
| **A · 单手机，mGBA_LDN** | 安卓手机运行专用模拟器，USB 接 S3，S3 无线连 NS2 | 作者说明支持 Android、第三世代交换和零售版 Switch 2，v4.8 有 APK 和对应安卓工程 [3][4] | **优先，复现把握较高。** 先证明手机、板子、游戏进度和 NS2 可以配合 |
| **B · 安卓 gpSP，电脑桥接** | 手机运行 RetroArch，电脑运行 Bridge 并通过 USB 接 S3，手机与电脑在同一局域网 | Bridge 发布说明明确点名 Switch 2，源码有完整的 gpSP 无线桥接链路 [5][6][7] | **保留 gpSP 时首选。** 安卓只运行一个前台应用，容易定位故障 |
| **C · 单手机，gpSP 加桥接应用** | 同一部手机运行 RetroArch 和 Bridge，通过本机网络互连，手机 USB 接 S3 | 两端分别具备必要接口。上游要求 Bridge 保持可见，未找到同一手机双应用连续交换的可复核记录 [5][8] | **有条件可行。** 关键是失焦、系统调度和 USB 稳定性。分屏可用与全屏可用分别验收 |
| **D · 自制单应用，内置 gpSP** | 自有安卓前端加载 gpSP，在进程内对接 USB 桥 | gpSP 已公开 Netpacket 接口，Bridge 已实现房间映射和发送节奏控制 [7][9] | **后备研发。** 只有必须用 gpSP、必须单手机且 C 达不到要求时再评审 |

如果希望像截图那样让 S3 只接电源，手机也不接数据线，仍需额外解决手机到开发板的传输。Mini 监听的是 DS 专用无线帧，标准 gpSP 通过 RA 发送网络消息。不能假定两者能直接对接。建议把全无线放到 USB 方案验证之后。

若只为个人完成交换，A 通过后就可以结束。若要发布面向群友的工具，优先做中文引导、兼容性检查、断连提示和存档保护。若必须保持原版 RetroArch，D 会改变前端，届时保留 B 或继续优化 C。

## 2. 开工前先确认三件事

1. **开发板是否已满足上游配置条件。** 现有两条主路线都依赖 GB-Link-Switch-LDN。上游明确要求使用本人有权使用的 Switch 私有配置（文档称 `prod.keys`）预置开发板。正版游戏和一块空白板本身不能证明条件齐备。没有已配置板或合规配置条件时，只能验证模拟器与桥接软件，NS2 实机交换待验证。项目只读取配置是否就绪，禁止让 AI、日志或仓库接收密钥、整板镜像、ROM 或私人存档。[2][3][5]
2. **硬件要接在正确一侧。** 建议用原生 USB 的 ESP32-S3、能传数据的 USB-C 线，以及支持 USB Host／OTG 的手机。S3 插手机或桥接电脑，**与 NS2 之间走本地无线**。无需实体 GBA、NDSL、GBA 联机线或另购 GB-Link USB 实体适配器。首次配置可能仍需电脑。若还想单独复现 Mini，再选有 BOOT／复位键、至少 8 MB Flash、支持 DIO 80 MHz 的 S3。这一组规格来自 Mini 的安装指南。[2][4][10]
3. **游戏能否正常进入双人交换。** NS2 端使用独立发售的 Switch 版《火红／叶绿》。任天堂确认该版本支持本地无线交换，第三方模拟器桥接由社区实现。首测使用本人有权使用的未改版 GBA 游戏、同语言和独立测试队伍，确认双方已解锁相应设施。先排除汉化补丁、改版、跨语言和特殊进度条件。[1]

## 3. 截图项目能复用什么

**原型验证范围。** `chr5122/GBR3-Link-Mini` 的 v0.4.0 标签记录了 GBARunner3 v1.5.4 clean 与 Mini 在实机上连续交换 3 次。NDSL 当游戏组长，Switch 加入。文档仅写 Switch，无法据此认定测试机是 NS2。该结果也不覆盖 Switch 当组长、对战、联盟房间或公网。[10]

| 组件 | 实际作用 | 本项目的处理 |
|---|---|---|
| GB-Link-Switch-LDN | S3 负责 Switch 本地无线、游戏房间和交换时序适配 | A、B、C 共用上游固件。优先固定同一块板和版本 |
| Mini 的 `native_port.c`、`rfu_reliable.*` | 处理 GBARunner3 在 DS 侧的本地无线传输与 REL1 可靠性机制 | 安卓 gpSP 提供 Netpacket 数据，传输入口不同。保留 Mini 作参考，不移植 DS 无线层 |
| Mini 的 `patches/` 与 `tests/` | 处理进房、空闲应答、交换后的恢复和重复交换 | 提取复现条件与测试用例。出现同一故障并定位到同一层后再考虑代码变更 |
| GBLink Netplay Bridge | 作为一个联机对端，把 gpSP 的无线消息转给 S3 | B、C 的直接基础，已含桌面及安卓实现 |

Mini 的构建说明固定了 GB-Link-Switch-LDN 提交 `03a54d1`。两者共享上游。Mini 的首次安装文档还说明 v0.4.0 的 USB 输入不接收配置命令，不能假设它提供 Bridge 所需的 USB 主机接口。**A、B、C 都从上游 LDN 桥接固件开始，已有 Mini 板不要盲目覆盖。** [2][10]

## 4. 安卓端实际如何连上 NS2

### A · 专用模拟器直接连接

安卓端使用 **Gr3nSkyDragon/mGBA_LDN** 的 `mgba-ldn` 分支。它把 GBA 无线适配器模拟和 ESP32 后端放进同一应用。普通 mGBA 或 RetroArch 的 mGBA 核心不能直接按这个分支的说明验收。[3][4]

- 应用内选择 `Wireless Adapter → ESP32`。USB 由 `UsbLink.java` 管理，`core_jni.c` 连接 Java 和原生核心，`src/gba/sio/esp32/rfu-esp32.c` 管理与板子的会话。
- 上游另有 `esp32-link-test` 小工程。它能单独验证 USB 握手、加入主机房间和收到广播。若手机识别不了板，先用这一层定位，无需改模拟器。
- v4.8 安卓工程默认 `arm64-v8a`、最低 API 26。USB 过滤器匹配原生 USB Serial/JTAG 的 `303A:1001`。双 USB 口开发板优先检查是否插在原生口。应用失焦进入 `onPause()` 时会暂停模拟，交换时保持前台。

### B、C · RetroArch 和 gpSP 保持原样

RetroArch（RA）负责联网，gpSP 模拟 GBA 无线适配器（RFU）。Bridge 把 Netplay 客户端与游戏房间对应起来，控制收发节奏，再通过 USB 把数据交给 ESP32。S3 负责与 NS2 的本地无线（LDN）通信。**不能只把开发板插到手机上就期待标准 gpSP 直接识别。**

| 设置 | 首轮固定值 | 理由 |
|---|---|---|
| Bridge 的主机和游戏模式 | `Nintendo Switch` 和 `Pokémon Gen 3 · Wireless Adapter`，内部为 `switch` 和 `rfu` | v0.3.0 默认值为 `gba` 和 `gen3`，其中 `gen3` 指有线模式 |
| gpSP 核心选项 | `Link Cable Connectivity → GBA Wireless Adapter`，对应 `gpsp_serial = rfu` | 修改后关闭游戏内容再加载，仅按 Restart 不够。无线模式识别 `RFU1`，有线模式识别 `MPK1` |
| Netplay 会话 | Bridge 开房，RA 直接加入。B 连接电脑的局域网地址，C 尝试 `127.0.0.1`。默认 TCP 端口 `55435`，以实际设置为准 | 关闭公共大厅发布、Relay 和不需要的局域网发现。无线模式不支持 Relay |
| 游戏内组长 | 先让 NS2 在 Direct Corner 的 Trade Center 当组长，安卓加入。反向单独测 | 网络会话的主机和游戏里的组长是两种角色。首轮固定角色以便对照 A |
| 游戏选项 | 两端正常速度，禁用加速、回卷、自动读即时存档，保持 `National Dex bypass` 关闭 | 先验证原版火红／叶绿双人交换，减少额外变量 |

**同机模式有两个独立问题。** 首先，客户端连到 `127.0.0.1`，并不保证服务只在本机监听。v0.3.0 的 `SocketsPlugin.java` 按端口绑定，产品化时要单独限制为回环地址并验证。其次，Bridge 的引擎在 WebView 中运行。分屏时应记录失焦后的收发间隔和计时器停顿，不能只根据前台通知或屏幕常亮判断引擎仍在工作。[5][7][8][11]

## 5. 建议锁定的版本

下表是可追溯的调研快照，属于候选组合。正式测试要记录实际下载包、核心构建号、手机型号及 NS2 游戏更新版本。

| 部件 | 候选版本与核查结果 |
|---|---|
| S3 桥接固件 | GB-Link-Switch-LDN `03a54d1` 的网页固件清单标明 **2.2.4**，S3 标为已测。Bridge 要求至少 **2.1.5**。建议三条路线先共用 2.2.4，不要把实体 GBA 适配器固件 3.0 的版本号套到 S3 上 [2][5] |
| mGBA_LDN | `release_v4.8`，提交 `d1d5bcf`，发布资产包含 `mGBA-LDN-android.apk`。同页的 UDS 固件用于另一条通信路线，火红／叶绿走 GB-Link Switch LDN。安卓工程的 release 配置采用调试签名，若自行发行须另做签名与更新测试 [3][4] |
| GBLink Netplay Bridge | **v0.3.0**（`80d7387`）有安卓工程和构建脚本，发布清单只有 5 个桌面包。**v0.2.0**（`c554c69`）附有安卓 APK，但该标签源树未含对应安卓目录。B 用 v0.3.0 桌面版，C 建议从 v0.3.0 固定源码构建。旧 APK 只作独立对照，不能混记版本 [5][6][8] |
| gpSP | `6d362f6` 中核心版本 `v1.1.0`，Netpacket 协议标识 `gpSP v1.0`，与 Bridge 的 `types.ts` 一致。手机实际加载的核心也要核对，不能用显示版本代替协议标识 [7][9] |
| RetroArch | 优先选择可追溯的安卓正式构建。Bridge 按 RA 1.22.2 的行为实现，协议范围 5–7。RA 源码快照 `d427572` 支持 5–8。两者有交集，实际协商值和能否持续收发仍须实测 [9][12] |

**源码和发布物要分别核实。** 本轮核对的是 GitHub 发布元数据，未下载或运行二进制包。Bridge v0.3.0 的 README 提到了 Vitest，公开标签目录树中未见所述顶层 `test/`。安排开发前先清点实际测试，避免把类型检查当成联机互通测试。[6][7]

## 6. 分阶段验证与停止条件

### P0 · 核对条件

- [ ] 记录两端游戏、语言、进度和版本。安卓使用独立存档副本，NS2 优先用独立测试用户和普通、可替代的宝可梦。任何一端缺少可承受损失的测试进度，先停在房间发现。
- [ ] 核对板型、原生 USB、桥接固件和配置就绪状态。确保只有一个应用占用串口，关闭配置网页或其他串口工具。
- [ ] 取得配置就绪、设备识别和游戏可交换三项结果后，再安排真实交换。未满足的条件逐项标记“待验证”。

### P1 · 一次真实交换和双方重读

建议先跑 A。若必须保留 RA 或手头只有桌面桥接条件，可从 B 开始。

1. 双方在宝可梦中心二楼进入无线直接通讯的双人交换入口。使用 B 或 C 时，先确认 RA 与 Bridge 已连通。首轮固定 NS2 建组，安卓加入。核对训练家和队伍，避免进入其他人的房间。
2. 各选一只容易辨认、无携带物且不会因交换进化的普通宝可梦。测试者本地记录双方交换前后的种类、等级、原训练家和队伍位置。
3. 等双方完成游戏内保存，正常退出交换房间。安卓正常关闭游戏内容，NS2 正常结束软件。分别重新启动，用游戏内“继续”读取，复核双方所得宝可梦。
4. **判定规则**　两端都收到预期个体、能够正常读档，且可以再次进入交换房间，才记作一次完整通过。看到房间、播放动画、只确认一端保存都属于部分通过。RA 在 Netpacket 模式下不按传统联机方式同步存档，尤其要单独验证安卓端的游戏存档是否已写入。[12]

### P2 · 验证连续性并隔离差异

| 用例 | 具体操作 | 通过条件 |
|---|---|---|
| T1 进房与退出 | 不确认交换，按游戏菜单离房后重新组队，共 3 次 | 每次能重见正确队伍，无残留房间占位 |
| T2 连续交换 | 同一房间连续交换 3 笔，每笔等双方保存完成 | 无卡死或异常重复，最后双方冷启动重读正确 |
| T3 角色对照 | 重新建房，只把游戏组长换为安卓，网络角色维持不变 | 单独记录反向支持，失败不抹去原方向结果 |
| T4 版本对照 | 先测手头同语言组合，再按需测火红与叶绿互换或汉化版本 | 每次只改变一个条件，兼容性仅列实际测过的组合 |
| T5 同机调度 | C 先分屏，两应用都可见。再在未交换时测试全屏切换、授权弹窗和失焦 | 记录能否维持联机或清楚提示断开。全屏失败时只声明支持分屏 |
| T6 异常恢复 | 仅在模拟会话或尚未确认交换、双方都未保存时，测试拒绝 USB 授权、重连、取消入房 | 不自动发起交易，重开会话后没有旧队伍、旧数据或重复监听 |
| T7 对外试用 | 候选路线在每个拟支持的组合上累计 10 笔，覆盖至少 3 次独立建房和 2 次冷启动 | 报告成功数／尝试数、重试数、异常及读档结果。未达到目标的组合保留为实验性 |

**立即停止的情况**　双方队伍异常、存档不一致、无法判断交换是否完成。保留本地记录，等待游戏自身结束保存或报错。禁止保存时断电、拔线、强退、加载即时存档、自动重放上一笔或只恢复一方旧档。任何恢复措施都先核对双方状态。

### P3 · 根据首个失败位置决定改哪一层

| 观察到的现象 | 优先检查 | 下一步 |
|---|---|---|
| A 和 B 都识别不到同一块板 | 线材、USB 端口、供电、串口占用、板上固件 | 先确认能读到板型和固件，暂不修改 gpSP |
| 板子就绪但 A、B 都看不到 NS2 房间 | 设备配置状态、NS2 游戏入口、角色、附近测试房和天线 | 先用最小探测工具确认收到房间广播 |
| A 成功，B 的 Netplay 连接失败 | 电脑地址、端口、局域网隔离、RA 和核心协议版本 | 用第二个 RA＋gpSP 实例做纯模拟器对照，确认会话和独立存档 |
| B 会话已连，游戏搜不到房或进房卡住 | `RFU1`／`MPK1` 模式、核心是否重载、房间与客户端 ID 映射、收发节奏 | 先检查 `rfuLinkBridge.ts` 和 `rfuPacer.ts`。记录握手、最大静默时间和队列峰值 |
| B 稳定，C 失焦后掉线 | 安卓 WebView 定时器、应用暂停、USB 所有权、后台调度 | 改为第二部安卓手机运行同版 Bridge。若分机通过，集中处理同机生命周期 |
| 首笔成功、第二笔卡住 | 交换后等待、旧房间占位、会话释放、板子重启 | 对照 Mini 的 `post-trade.patch` 和上游的 `trade_shim.c`，先补回归测试，不叠加两套恢复逻辑 |
| 交换后重启单端回退 | 是否打开了另一个存档、即时存档覆盖、模拟器退出时是否写盘 | 暂停真实交换，离线复核存档路径和正常退出流程，不自动补发 |

**定位卡顿的参考值**　Bridge v0.3.0 的 `rfuLinkBridge.ts` 将成员静默超时设为 4 秒，等待加入应答为 10 秒。`rfuPacer.ts` 按约 59.73 帧／秒安排发送，处理开发板成批交付的数据。先比较故障前后的最大静默时间、队列峰值和应用可见性。以上是这版软件的实现参数，不代表 NS2 的官方时限。[7]

## 7. 可直接交给 AI 的开发任务

以下为后续任务模板。每次只给 AI 派一项，并附上第 5 节版本表、上一阶段结果和下方公共要求。

> **公共要求**　按指定阶段工作。默认只使用脱敏记录、模拟设备和合成测试数据。不要索取或输出密钥、ROM、存档、原始交换载荷或整板备份。未经本轮单独授权，不碰真实存档、不刷板、不发布。所有结论标明“已读源码／已跑模拟测试／实机通过／待验证”，缺少硬件时给出可复现实验和未测项。任何修改都要列出变更文件、测试结果、已知限制与回退方法。

### 任务 1 · 只读审计和复现清单　｜　建议第一轮

> 只读核对 mGBA_LDN release_v4.8、GBLink Netplay Bridge v0.3.0、gpSP 和 GB-Link-Switch-LDN 的版本、安卓入口、固件要求和发布资产。画出 A、B 两条数据路径，区分 USB 主机、Netplay 主机和游戏组长。交付兼容性表、缺失条件和逐项可勾选的实机复现单。不要改代码。验收时，每个关键结论都能追溯到具体文件与版本。

### 任务 2 · 专用安卓版的中文诊断与存档保护　｜　路线 A

> 从 mGBA_LDN 的 src/platform/android-ldn 开始。先复核 esp32-link-test、UsbLink.java、MainActivity.java、core_jni.c 和 rfu-esp32.c，再做最小改动。为 USB 授权、板子就绪、等待房间、加入、退出和异常断开提供中文状态。联机前显示当前存档的本地标识，避免覆盖原档。只记录状态变化，不上传诊断。授予、拒绝、拔插和重新打开内容均要有测试。无法直接观测 NS2 写盘时，明确提示人工复核，禁止显示“双端已保存”。

### 任务 3 · 用原版 gpSP 复现并定位联机失败　｜　路线 B

> 保持 RetroArch、gpSP 和板上固件原样。以 Bridge 的 src/engine/index.ts、netplay/host.ts、rfu/rfuLinkBridge.ts、rfu/rfuPacer.ts 和 rfu/espRfuDevice.ts 为入口，先验证 switch + rfu 的配置，补齐能复现真实失败的最小测试。输出分段时间线、协议标识、连接阶段、收发计数、队列峰值和首个异常点。以能区分模式错误、未发现房间、入房超时和交换后失联为验收标准。没有复现依据时不要改重传参数。

### 任务 4 · 单部安卓手机同时运行 RA 和 Bridge　｜　路线 C

> 先验证 Bridge v0.3.0 安卓工程可重复构建，检查 src/android/main.ts、SerialLinkPlugin.java、SocketsPlugin.java 和 AppShellPlugin.java。以分屏和 127.0.0.1 直连为首测，增加仅回环监听模式并关闭自动发布。分别测分屏、失焦、前后台切换和 USB 再授权。用单调时钟比较各状态的最大收发间隔与断线点。只有证据指向 WebView 停顿时才评估将会话处理迁入原生前台服务，并实测引擎仍在推进。交付机型矩阵和可回退到 B 的方法。

### 任务 5 · 单应用 gpSP 方案预研　｜　路线 D，满足条件后再做

> 先交设计评审，不写完整模拟器。对照 gpSP 的 libretro/libretro.c、rfu.c 与 Bridge 的 INetplayEndpoint、IRfuDevice，评估由自有 libretro 前端承接 Netpacket 回调的最小实现。说明连接、断开、发送、接收轮询、客户端 ID、广播、线程归属及队列上限。用合成消息测试拆包、突发帧、离房和重连。与维护 mGBA_LDN 分支比较工作量、许可证和回归面。若不能证明必须改核心，保持核心不变。

## 8. 测试记录与发布检查

每轮复制下面的表格。真实姓名、训练家信息和个体明细只在本地核对，分享时用甲、乙和样本编号代替。

| 记录项 | 填写内容 |
|---|---|
| 编号与组合 | 日期、路线、手机型号／安卓版本、板型、固件、配置是否就绪、NS2 系统及游戏版本 |
| 软件 | 模拟器／前端版本、核心构建号、Bridge 版本与来源，未使用项填“无” |
| 控制变量 | 两端游戏和语言、游戏组长、Netplay 主机、全屏／分屏、相对上一轮只改了什么 |
| 阶段证据 | USB 就绪、Netplay 连通、房间可见、入房、交换序号、双方保存提示、正常离房、双方重读 |
| 最终判断 | 通过／部分通过／失败／未测，成功数与尝试数、首个异常阶段、复现步骤、下一轮唯一改动 |

对外发布前应逐文件核对许可证。mGBA_LDN 根目录为 MPL-2.0，Bridge 为 GPL-3.0，Mini 和 GB-Link-Switch-LDN 根目录为 AGPL-3.0，gpSP 的 `rfu.c` 标有 GPL-2.0-or-later。Bridge 还包含单独授权的第三方文件。保留来源、版权与变更记录，逐项核对源码交付要求。只分发自有或获准分发的内容。测试报告不承诺任天堂官方支持、存档无风险或后续平台服务兼容性。

## 9. 核查来源

编号对应上文。优先看指定标签或提交，项目首页可能在之后更新。

1. **任天堂**　[《火红／叶绿》官方 FAQ](https://en-americas-support.nintendo.com/app/answers/detail/a_id/71365/p/989/c/120) · [《叶绿》NS2 兼容性](https://www.nintendo.com/us/store/products/english-pokemon-leafgreen-version-switch/)
2. **GB-Link-Switch-LDN**　[项目说明](https://github.com/GB-Link/GB-Link-Switch-LDN) · [板型与固件说明](https://github.com/GB-Link/GB-Link-Switch-LDN/blob/03a54d191e9a3f390ba65ebc83d2d833fd661608/firmware/README.md) · [网页固件版本清单](https://github.com/GB-Link/GB-Link-Switch-LDN/blob/03a54d191e9a3f390ba65ebc83d2d833fd661608/web/firmware/manifest.json)
3. **mGBA_LDN 社区分支**　[版本使用说明](https://github.com/Gr3nSkyDragon/mGBA_LDN/blob/release_v4.8/README.md) · [v4.8 发布页](https://github.com/Gr3nSkyDragon/mGBA_LDN/releases/tag/release_v4.8) · [发布资产元数据](https://api.github.com/repos/Gr3nSkyDragon/mGBA_LDN/releases/tags/release_v4.8)
4. **mGBA_LDN 安卓实现**　[安卓工程说明与最小探测工具](https://github.com/Gr3nSkyDragon/mGBA_LDN/tree/release_v4.8/src/platform/android-ldn) · [USB 与界面源码](https://github.com/Gr3nSkyDragon/mGBA_LDN/tree/release_v4.8/src/platform/android-ldn/app/src/main/java/io/mgbaldn/gba) · [ESP32 后端](https://github.com/Gr3nSkyDragon/mGBA_LDN/blob/release_v4.8/src/gba/sio/esp32/rfu-esp32.c)
5. **GBLink Netplay Bridge**　[v0.3.0 说明](https://github.com/GB-Link/gblink-netplay-bridge/blob/v0.3.0/README.md) · [明确写有 Switch 2 的 v0.2.0 说明](https://github.com/GB-Link/gblink-netplay-bridge/releases/tag/v0.2.0)
6. **Bridge 版本差异**　[发布页](https://github.com/GB-Link/gblink-netplay-bridge/releases) · [v0.2.0 资产](https://api.github.com/repos/GB-Link/gblink-netplay-bridge/releases/tags/v0.2.0) · [v0.3.0 资产](https://api.github.com/repos/GB-Link/gblink-netplay-bridge/releases/tags/v0.3.0) · [v0.2.0 源树](https://github.com/GB-Link/gblink-netplay-bridge/tree/v0.2.0) · [v0.3.0 源树](https://github.com/GB-Link/gblink-netplay-bridge/tree/v0.3.0)
7. **Bridge 通信实现**　[引擎、类型与协议](https://github.com/GB-Link/gblink-netplay-bridge/tree/v0.3.0/src/engine) · [RFU 房间与节奏控制](https://github.com/GB-Link/gblink-netplay-bridge/tree/v0.3.0/src/engine/rfu) · [默认选项](https://github.com/GB-Link/gblink-netplay-bridge/blob/v0.3.0/src/main/settings.ts)
8. **Bridge 安卓实现**　[应用入口](https://github.com/GB-Link/gblink-netplay-bridge/blob/v0.3.0/src/android/main.ts) · [USB、网络及应用状态插件](https://github.com/GB-Link/gblink-netplay-bridge/tree/v0.3.0/android/app/src/main/java/com/gblink/bridge) · [构建脚本](https://github.com/GB-Link/gblink-netplay-bridge/blob/v0.3.0/scripts/build-android.mjs)
9. **gpSP 与 Libretro**　[无线联机说明](https://www.libretro.com/index.php/retroarch-1-17-new-netplay-features/) · [核心版本定义](https://github.com/libretro/gpsp/blob/6d362f608b1ea758062c8a0720f921946229ecf6/gpsp_config.h) · [RFU 实现](https://github.com/libretro/gpsp/blob/6d362f608b1ea758062c8a0720f921946229ecf6/rfu.c) · [Netpacket 和核心选项](https://github.com/libretro/gpsp/tree/6d362f608b1ea758062c8a0720f921946229ecf6/libretro)
10. **截图项目 GBR3 Link Mini**　[v0.4.0 实测范围](https://github.com/chr5122/GBR3-Link-Mini/blob/v0.4.0/README.md) · [上游依赖和测试](https://github.com/chr5122/GBR3-Link-Mini/blob/v0.4.0/BUILD.md) · [截图对应安装说明](https://github.com/chr5122/GBR3-Link-Mini/blob/ba21f008844fbf8eb0635709c415cf19917e20f1/INSTALL.md) · [固件源码](https://github.com/chr5122/GBR3-Link-Mini/tree/v0.4.0/firmware)
11. **Android Developers**　[USB Host 授权与设备断开](https://developer.android.com/develop/connectivity/usb/host) · [多窗口生命周期](https://developer.android.com/develop/ui/views/layout/support-multi-window-mode)
12. **RetroArch**　[安卓发行渠道](https://www.retroarch.com/platforms.html) · [协议范围](https://github.com/libretro/RetroArch/blob/d427572501d8e4d2b023ee63ae3498d7a517b4a3/network/netplay/netplay_protocol.h) · [握手及 Netpacket 处理](https://github.com/libretro/RetroArch/blob/d427572501d8e4d2b023ee63ae3498d7a517b4a3/network/netplay/netplay_frontend.c)
