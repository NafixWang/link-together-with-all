# 源码目录

这里有三个目录：

| 目录 | 内容 |
|---|---|
| `mGBA_LDN-upstream-d1d5bcf/` | 官方 mGBA_LDN `release_v4.8` / 提交 `d1d5bcf` 的源码快照（Java + C/JNI + Android 工程）。为减小体积未复制 `cinema/` 测试数据。 |
| `mGBA_LDN-modified-0.1-zh.3-smali/` | 当前 0.1-zh.3 APK 的完整 apktool 反编译工作树（`smali/`、`res/`、`AndroidManifest.xml`、`apktool.yml` 等）。我们的改动在这里。 |
| `GB-Link-Switch-LDN-03a54d1/` | 成功刷入的 GB-Link Switch LDN 2.2.4 所对应的上游源码快照，含 `firmware/`、`web/`、licenses 等。 |

**注意：** 我们的改动目前没有合并回官方 Java 源工程，而保留在 smali 树中；官方源码目录是未修改的原始快照。官方源码目录与修改版 smali 一起足以核对所有改动。后续如需规范化发布，可以把这些 smali 改动重写成 Java patch。

构建 smali 树的示意（需自备 apktool 与自己的签名密钥，私钥不在本包中）：

```text
apktool b mGBA_LDN-modified-0.1-zh.3-smali -o out.apk
# 使用自己的 keystore 签名；本包不包含私钥。
```

修改点概览：（1）汉化 119 条字符串；（2）`MainActivity.keyBit` 的 BUTTON_A/B 映射；（3）`seedDefaults` 与 `onCreate` 调用；（4）`hasAyaHome` 与 `onCreate` 启动校验、manifest `<queries>`；（5）版本号/标签。详见 `docs/route-a-preparation.md` 与 `CHANGELOG.md`。

上游许可证：mGBA_LDN 为 MPL-2.0；GB-Link Switch LDN 为 AGPL-3.0。见 `licenses/`。
