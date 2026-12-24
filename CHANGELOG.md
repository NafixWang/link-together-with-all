# 变更记录 / CHANGELOG

## 实机里程碑 — 2026-12-24

- 用户提供的照片显示：KPA 与 Switch 2 已成功互相识别并进入 Pokémon 交换的“选择一只宝可梦”界面（训练家 RED / Nafix）。这证明无线链路从设备到交换房间已打通；最终交易确认与双方冷启动重读仍待补充记录。
- 照片：`docs/images/first-exchange-select-2026-12-24.jpg`、`docs/images/first-exchange-room-2026-12-24.jpg`。

## v0.1-zh.3 — 2026-12-24

- 版本名 `0.1-zh.3`、versionCode 31（保持与 0.1-zh.2 相同签名，可覆盖安装）。
- 把用户设置快照中的 8 个可见项设为缺省：`adapter=1`、`showFps=false`、`showEspStatus=false`、`controls=false`、`scanlines=true`、`scanlineStrength=20`、`vScanlines=true`、`vScanlineStrength=20`；只在缺键时写入。
- 启动入口加 `hasAyaHome()` 校验：需要包 `com.ayaneo.home`；manifest 增加 `<queries>`。缺失时 Toast → 系统卸载确认 `Intent.ACTION_DELETE` → `finishAndRemoveTask`。
- SHA-256：`FC382BD7AA2C65205BF67A6909B027591E441A5B9D39DD55788615493E18B732`。
- 未进行 R8/ProGuard 混淆；该工作被取消。

## v0.1-zh.2 — 2026-12-24

- 版本名 `0.1-zh.2`、versionCode 3。
- 修复 KPA 实体 A/B 映射：`KEYCODE_BUTTON_A` → GBA A，`KEYCODE_BUTTON_B` → GBA B；键盘 X/Z、L1/R1、Start/Select 不变。
- SHA-256：`FD053A22E433ECF5DBE484B61C1E9AD4CFE167E6F305FDD12B9A279312DCD1BA`（本包 `app/` 中有备份）。

## v0.1-zh.1 — 2026-12-21

- 以官方 mGBA_LDN Android `release_v4.8`（`d1d5bcf`）为基础汉化 119 条 UI 字符串（142 处 const-string），显示名改「mGBA LDN 中文版」，versionCode 2。
- 未对 `libmgbaldn.so` 做修改。

## 官方基线

- mGBA_LDN `release_v4.8` / `d1d5bcf`，官方 Android APK SHA-256 `81A40E6417D79A58DCC11F076E79F2F835FC1217ADB44BBC790C862212AC007B`。
- GB-Link Switch LDN 2.2.4，提交 `03a54d191e9a3f390ba65ebc83d2d833fd661608`。
