# 下载来源与校验

## 本次新增工具（2026-11-26）

新增的 Windows / Linux 工具均来自 **Radxa 官方工具镜像**（`dl.radxa.com`），该目录同时归档了大量 Rockchip 官方工具：

- Windows：<https://dl.radxa.com/tools/windows/>
- Linux：<https://dl.radxa.com/tools/linux/>
- macOS：<https://dl.radxa.com/tools/mac/>

对应关系：

| 本地文件 | 下载地址 |
| --- | --- |
| `windows/flash/RKDevTool_Release_v3.37.zip` | <https://dl.radxa.com/tools/windows/RKDevTool_Release_v3.37.zip> |
| `windows/flash/FactoryTool-1.72.9.7z` | <https://dl.radxa.com/tools/windows/FactoryTool-1.72.9.7z> |
| `windows/flash/RKDevelopTool_v1.37.zip` | <https://dl.radxa.com/tools/windows/RKDevelopTool_v1.37.zip> |
| `windows/driver/DriverAssitant_v5.14.zip` | <https://dl.radxa.com/tools/windows/DriverAssitant_v5.14.zip> |
| `windows/image/SDDiskTool_cn_v1.74.zip` | <https://dl.radxa.com/tools/windows/SDDiskTool_cn_v1.74.zip> |
| `windows/image/PhoenixCard_V4.3.2_20250331_1604_Release.zip` | <https://dl.radxa.com/tools/windows/PhoenixCard_V4.3.2_20250331_1604_Release.zip> |
| `windows/production/RK_BatchTool_V1.7.zip` | <https://dl.radxa.com/tools/windows/RK_BatchTool_V1.7.zip> |
| `windows/production/Write MAC Address tools.zip` | <https://dl.radxa.com/tools/windows/Write%20MAC%20Address%20%20tools.zip> |
| `windows/security/ProofDll.zip` | <https://dl.radxa.com/tools/windows/ProofDll.zip> |
| `windows/security/BoardProofTool_v1.01_20240823_02.zip` | <https://dl.radxa.com/tools/windows/BoardProofTool_v1.01_20240823_02.zip> |
| `linux/flash/upgrade_tool_v2.30_for_linux.zip` | <https://dl.radxa.com/tools/linux/upgrade_tool_v2.30_for_linux.zip> |
| `linux/image/update_img_unpack.tar.gz` | <https://dl.radxa.com/tools/linux/update_img_unpack.tar.gz> |
| `linux/image/mkbootimg` | <https://dl.radxa.com/tools/linux/mkbootimg> |

## 开源工具源码

`linux/src/` 为 2026-11-26 的 `master` 快照：

| 目录 | 仓库 |
| --- | --- |
| `linux/src/rkdeveloptool` | <https://github.com/rockchip-linux/rkdeveloptool> |
| `linux/src/rkflashtool` | <https://github.com/linux-rockchip/rkflashtool> |

`scripts/fetch-tools.sh` 使用 codeload tarball 下载，并做 SHA-256 校验。上游 `master` 更新后校验会失败（这是预期行为），此时可先人工审查新版本，再更新脚本中的哈希。

## 官方 / 参考文档

- Rockchip 开源工具对比（Upgrade_tool / rkdeveloptool / rkflashtool / AndroidTool）：
  <https://opensource.rock-chips.com/index.php?title=Tools>
- Linux SDK 开发工具说明（中文）：
  <https://docs.xniupi.cn/7_More_SDK_Development/1_LinuxSDK_Development_Guide/4_%E5%BC%80%E5%8F%91%E5%B7%A5%E5%85%B7%E8%AF%B4%E6%98%8E.html>
- Rockchip 防抄板开发指南（BoardProofTool）：
  <https://gitlab.com/rockchip_linux_sdk_6.1/linux/bsp/docs/-/raw/cn/Common/SECURITY/Rockchip_Developer_Guide_Anti_Copy_Board_CN.pdf>
- Rockchip 量产烧录指南：
  <https://docs.xniupi.cn/_static/docs/cn/Common/TOOL/Rockchip_User_Guide_Production_For_Firmware_Download_CN.pdf>
- loader / MiniLoaderAll.bin 固件集合：
  <https://github.com/rockchip-linux/rkbin>

## 校验与更新

```bash
./scripts/verify-tools.sh        # 校验 checksums.sha256
./scripts/fetch-tools.sh         # 补齐缺失/损坏文件
./scripts/fetch-tools.sh --force # 全部重新下载
```

`scripts/checksums.sha256` 覆盖仓库内的归档文件、Windows 可执行文件和 Linux 二进制。若你替换了某个工具的版本，请重新生成校验文件：

```bash
cd rk-tools
{
  find windows linux -type f \( -name '*.zip' -o -name '*.rar' -o -name '*.7z' \
    -o -name '*.tar.gz' -o -name '*.apk' -o -name '*.deb' -o -name '*.exe' \) -print0 \
    | xargs -0 sha256sum
  sha256sum linux/flash/upgrade_tool linux/image/afptool linux/image/rkImageMaker \
    linux/image/rkpacker linux/image/mkbootimg \
    linux/secureboot/SecureBootConsole linux/secureboot/change_puk
} | sort -k2 > scripts/checksums.sha256
```

## 安全提示

- 仓库只归档第三方工具，**不保证其行为**；请优先从 Rockchip 官方 SDK 或芯片厂商获取，并用校验值确认文件未被篡改。
- 不要在不可信环境中直接运行下载的可执行文件。
- `eFuse/OTP`、防抄板、安全启动相关操作可能永久改变芯片状态，务必先在小批量设备上验证。
