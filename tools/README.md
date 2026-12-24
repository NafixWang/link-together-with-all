# ESP32 本地刷写助手

`flash-esp32-s3.cmd` / `.ps1` 是 Windows 上刷入 2.2.4 三个镜像的辅助脚本。它按脚本同级的 `../firmware/esp32-s3-2.2.4` 查找固件（与本压缩包的目录结构一致），先校验 SHA-256，再调用 `python -m esptool` 在 `0x0`、`0x8000`、`0x10000` 写入。

运行前需要本机 Python 3 和 esptool（`pip install esptool`）。脚本原本还会在父目录的 `.pa-local-tools\esptool` 查找一个本地 esptool；本包不提供它。若没有全局 esptool，用 `-EsptoolDir` 指向包含 esptool 包的目录。

示例：

```powershell
.\tools\flash-esp32-s3.cmd -CheckOnly
.\tools\flash-esp32-s3.cmd -Port COM4
```

注意：`-CheckOnly` 只校验文件哈希，不开串口。进入下载模式、`prod.keys` 的网页配置见 `01-使用说明.md`。
