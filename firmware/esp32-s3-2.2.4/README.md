# GB-Link Switch LDN 2.2.4 — ESP32-S3

这些文件从 GB-Link/GB-Link-Switch-LDN 的提交 `03a54d191e9a3f390ba65ebc83d2d833fd661608`（`web/firmware/manifest.json`）原样复制：

- `bootloader.bin` → 写入地址 `0x0`
- `partition-table.bin` → 写入地址 `0x8000`
- `ldn_bridge.bin` → 写入地址 `0x10000`
- `manifest.json` → 上游版本清单（`bridge.version = 2.2.4`，其中 ESP32-S3 标为 tested=true；其余芯片不是本轮推荐目标）

用 `../tools/flash-esp32-s3.cmd -CheckOnly` 校验哈希；接上板子后用 `../tools/flash-esp32-s3.cmd` 或加 `-Port COMx` 刷入。
也可在 Windows 的 Chrome/Edge 用官方网页 <https://switch.gblink.io> 安装同一版本固件。

没有包含 `prod.keys` 或任何主机密钥。刷完后请按官方页面在本地把必需的四个 prod.keys 值存到板上；不要上传或把内容发给 AI。

校验值见 `SHA256SUMS.txt`。上游声明 firmware 2.2.4 的 ESP32-S3 是 manifest 中唯一 tested=true 的芯片。
