# 工具索引

按平台和用途分类。状态说明：**现行** = 推荐使用；**旧版** = 仅供老平台/兼容；**新增** = 2026-11-26 从 Radxa 镜像补充。

## Windows

### 烧录 / 升级（`windows/flash/`）

| 工具 | 版本 | 用途 | 状态 | 来源 |
| --- | --- | --- | --- | --- |
| [RKDevTool_Release_v3.37.zip](../windows/flash/RKDevTool_Release_v3.37.zip) | 3.37 | 新版 USB 烧录/升级工具（AndroidTool 后继），支持新芯片 | 现行 / 新增 | Radxa |
| [AndroidTool/](../windows/flash/AndroidTool/) | 2.65 | 旧版烧录工具，附 `rockdev` 打包模板（RKImageMaker/AFPTool/package-file） | 旧版 | 原仓库 |
| [FactoryTool-1.72.9.7z](../windows/flash/FactoryTool-1.72.9.7z) | 1.72.9 | 产线批量升级整包固件 | 现行 / 新增 | Radxa |
| [FactoryTool_1.66.zip](../windows/flash/FactoryTool_1.66.zip) | 1.66 | 产线批量升级（旧版） | 旧版 | 原仓库 |
| [FWFactoryTool_V5.52.rar](../windows/flash/FWFactoryTool_V5.52.rar) | 5.52 | 固件工厂/定制：开机画面、按键、预置 APK、固件解包等 | 现行 | 原仓库 |
| [RKDevelopTool_v1.37.zip](../windows/flash/RKDevelopTool_v1.37.zip) | 1.37 | 早期 RKAndroidTool，老平台（RK3188/RK3288 时代） | 旧版 / 新增 | Radxa |

### USB 驱动（`windows/driver/`）

| 工具 | 版本 | 用途 | 状态 | 来源 |
| --- | --- | --- | --- | --- |
| [DriverAssitant_v5.14.zip](../windows/driver/DriverAssitant_v5.14.zip) | 5.14 | Rockusb / ADB 驱动安装助手 | 现行 / 新增 | Radxa |
| [DriverAssitant_v4.5.zip](../windows/driver/DriverAssitant_v4.5.zip) | 4.5 | 驱动安装助手（旧版） | 旧版 | 原仓库 |

### 镜像打包 / SD 卡（`windows/image/`）

| 工具 | 版本 | 用途 | 状态 | 来源 |
| --- | --- | --- | --- | --- |
| [SDDiskTool_cn_v1.74.zip](../windows/image/SDDiskTool_cn_v1.74.zip) | 1.74 | 制作 SD/TF 启动卡或升级卡（中文） | 现行 / 新增 | Radxa |
| [SDDiskTool_v1.59.zip](../windows/image/SDDiskTool_v1.59.zip) | 1.59 | SD/TF 卡制作（旧版） | 旧版 | 原仓库 |
| [RKImageMaker_v1.62.zip](../windows/image/RKImageMaker_v1.62.zip) | 1.62 | 合并 loader + `firmware.img` 为 `update.img`，也支持解包 | 现行 | 原仓库 |
| [SpiImageTools_v1.41.zip](../windows/image/SpiImageTools_v1.41.zip) | 1.41 | 制作离线烧录器镜像（eMMC/NAND） | 现行 | 原仓库 |
| [PhoenixCard_V4.3.2...zip](../windows/image/PhoenixCard_V4.3.2_20250331_1604_Release.zip) | 4.3.2 | 老平台启动 SD 卡制作 | 旧版 / 新增 | Radxa |
| [parameter_adjustment_tool.xlsx](../windows/image/parameter_adjustment_tool.xlsx) | — | `parameter.txt` 分区/容量调整计算表 | 现行 | 原仓库 |

### 安全启动 / 密钥 / 防抄板（`windows/security/`）

| 工具 | 版本 | 用途 | 状态 | 来源 |
| --- | --- | --- | --- | --- |
| [SecureBootTool_v1.94.zip](../windows/security/SecureBootTool_v1.94.zip) | 1.94 | 安全启动签名（loader / firmware），配合 eFuse | 现行 | 原仓库 |
| [efuse_v1.37.rar](../windows/security/efuse_v1.37.rar) | 1.37 | eFuse / OTP 烧写（**不可逆**） | 现行 | 原仓库 |
| [KeyBoxWrite_v1.53.rar](../windows/security/KeyBoxWrite_v1.53.rar) | 1.53 | KeyBox / 密钥写入 | 现行 | 原仓库 |
| [Windows_TA_Sign_Tool.rar](../windows/security/Windows_TA_Sign_Tool.rar) | — | TA（Trusted Application）签名 | 现行 | 原仓库 |
| [BoardProofTool_v1.01...zip](../windows/security/BoardProofTool_v1.01_20240823_02.zip) | 1.01 | 防抄板：写 ENC-CPUID、私有数据、OEM 密钥到 OTP | 新增 | Radxa |
| [ProofDll.zip](../windows/security/ProofDll.zip) | — | BoardProofTool 依赖的防抄板 DLL | 新增 | Radxa |

### 产线 / 写号（`windows/production/`）

| 工具 | 版本 | 用途 | 状态 | 来源 |
| --- | --- | --- | --- | --- |
| [RKDevInfoWriteTool_Setup_V1.0.3.rar](../windows/production/RKDevInfoWriteTool_Setup_V1.0.3.rar) | 1.0.3 | 写 SN、WIFI/LAN/BT MAC、型号到 vendor storage | 现行 | 原仓库 |
| [UpgradeDllTool_v1.35.zip](../windows/production/UpgradeDllTool_v1.35.zip) | 1.35 | 产线写号（SN/MAC）DLL 工具 | 现行 | 原仓库 |
| [Write MAC Address tools.zip](../windows/production/Write%20MAC%20Address%20tools.zip) | — | MAC 地址写入 | 新增 | Radxa |
| [RK_BatchTool_V1.7.zip](../windows/production/RK_BatchTool_V1.7.zip) | 1.7 | 批量烧录 / 连续写号 | 新增 | Radxa |
| [OemTool_v1.3.rar](../windows/production/OemTool_v1.3.rar) | 1.3 | 制作 Demo/OEM 镜像（`OemImage.img`），配合 FactoryTool | 现行 | 原仓库 |
| [Demo_Image_DownloadTools.zip](../windows/production/Demo_Image_DownloadTools.zip) | — | Demo 镜像下载/下发 | 现行 | 原仓库 |

### 测试（`windows/test/`）

| 工具 | 版本 | 用途 | 状态 | 来源 |
| --- | --- | --- | --- | --- |
| [Rockchip_Platform_DDR_Test_Tool_V1.38（CN）](../windows/test/Rockchip_Platform_DDR_Test_Tool_V1.38_Release_Annoucement_CN.7z) | 1.38 | DDR 压力/稳定性测试 | 现行 | 原仓库 |
| [Rockchip_Platform_DDR_Test_Tool_V1.38（EN）](../windows/test/Rockchip_Platform_DDR_Test_Tool_V1.38_Release_Annoucement_EN.7z) | 1.38 | 同上（英文版） | 现行 | 原仓库 |
| [Rockchip_Box_FactoryTestTool_V2.0...zip](../windows/test/Rockchip_Box_FactoryTestTool_V2.0-M-20170327.zip) | 2.0 | 盒子工厂测试 | 旧版 | 原仓库 |
| [BatteryArrayTestTool/](../windows/test/BatteryArrayTestTool/) | 2.4 | 电池阵列测试 APK + 说明 | 现行 | 原仓库 |
| [rk312x-pcba-tools.rar](../windows/test/rk312x-pcba-tools.rar) | — | RK312x PCBA 测试工具 | 旧版 | 原仓库 |

## Linux

### 烧录 / 升级（`linux/flash/`）

| 工具 | 版本 | 用途 | 状态 | 来源 |
| --- | --- | --- | --- | --- |
| [upgrade_tool](../linux/flash/upgrade_tool) | 1.43 | 官方 USB 烧录/升级 CLI（`LD`/`UF`/`UL`/`DI`/`EF` 等） | 现行 | 原仓库 |
| [upgrade_tool_v2.30_for_linux.zip](../linux/flash/upgrade_tool_v2.30_for_linux.zip) | 2.30 | 新版 upgrade_tool | 现行 / 新增 | Radxa |
| [config.ini](../linux/flash/config.ini) | — | upgrade_tool 配置（如 `rb_check_off`） | 现行 | 原仓库 |
| [upgrade_tool.pdf](../linux/flash/upgrade_tool.pdf) | 1.32 | 使用手册 | 现行 | 原仓库 |
| [Readme.txt](../linux/flash/Readme.txt) | — | 版本变更记录 | 现行 | 原仓库 |

### 镜像打包 / 解包（`linux/image/`）

| 工具 | 版本 | 用途 | 状态 | 来源 |
| --- | --- | --- | --- | --- |
| [afptool](../linux/image/afptool) | SDK 版 | 按 `package-file` 打包/解包分区镜像 | 现行 | 原仓库 |
| [rkImageMaker](../linux/image/rkImageMaker) | SDK 版 | `loader + firmware.img → update.img`；支持 `-unpack` | 现行 | 原仓库 |
| [rkpacker](../linux/image/rkpacker) | 1.1 | 旧版打包工具（按 `type.xml` 的 `chipType`） | 旧版 | 原仓库 |
| [mkupdate.sh](../linux/image/mkupdate.sh) / [mkupdateLinux.sh](../linux/image/mkupdateLinux.sh) | — | 生成 `update.img`（后者含安全签名流程） | 现行 | 原仓库 |
| [unpack.sh](../linux/image/unpack.sh) | — | 解包 `update.img` 到 `output/` | 现行 | 原仓库 |
| [package-file](../linux/image/package-file) | — | 打包清单模板 | 现行 | 原仓库 |
| [update_img_unpack.tar.gz](../linux/image/update_img_unpack.tar.gz) | — | 解包工具合集（afptool + rkImageMaker + 脚本） | 新增 | Radxa |
| [mkbootimg](../linux/image/mkbootimg) | — | 生成 Android `boot.img` | 新增 | Radxa |

### 安全启动（`linux/secureboot/`）

| 工具 | 版本 | 用途 | 状态 | 来源 |
| --- | --- | --- | --- | --- |
| [SecureBootConsole](../linux/secureboot/SecureBootConsole) | 1.89 | Linux 签名 CLI：生成密钥、签名 loader / image | 现行 | 原仓库 |
| [change_puk](../linux/secureboot/change_puk) | — | 更换公钥（PUK） | 现行 | 原仓库 |
| [type.xml](../linux/secureboot/type.xml) | — | 芯片类型配置（`chipType`），签名前修改 | 现行 | 原仓库 |
| [SecureBootConsole 说明文档.docx](../linux/secureboot/SecureBootConsole%20说明文档.docx) | 1.0 | 使用说明 | 现行 | 原仓库 |
| [Release Note.docx](../linux/secureboot/Release%20Note.docx) | 1.89 | 变更记录 | 现行 | 原仓库 |

### 开源工具源码（`linux/src/`）

| 工具 | 说明 | 来源 |
| --- | --- | --- |
| [rkdeveloptool](https://github.com/rockchip-linux/rkdeveloptool) | Rockchip 官方开源烧录工具（upgrade_tool 的开源实现） | GitHub 快照 |
| [rkflashtool](https://github.com/linux-rockchip/rkflashtool) | 社区维护的开源烧录工具（RK3066/RK3188/RK3288 等老平台） | GitHub 快照 |

构建方法见 [linux/README.md](../linux/README.md)。

### 便捷入口（`linux/bin/`）

`linux/bin/` 内是上述工具和脚本的符号链接，便于在同一个目录运行依赖同目录工具的 `mkupdate.sh`、`unpack.sh`：
`afptool`、`rkImageMaker`、`rkpacker`、`mkupdate*.sh`、`unpack.sh`、`package-file`、`upgrade_tool`、`SecureBootConsole`、`type.xml`、`change_puk`。
其中 `config.ini` 是副本而非符号链接（`upgrade_tool` 首次运行会把它移动到 `~/.config/upgrade_tool/`）。

## 未随仓库下载的推荐工具

以下工具体积较大或属于其他领域，保留官方入口，按需获取：

| 工具 | 用途 | 来源 |
| --- | --- | --- |
| rkbin | 各芯片的 loader / MiniLoaderAll.bin 固件集合 | <https://github.com/rockchip-linux/rkbin> |
| RKNN Toolkit2 | RK NPU 模型转换与推理工具链 | <https://github.com/airockchip/rknn-toolkit2> |
| RKNN Model Zoo | NPU 示例模型与部署代码 | <https://github.com/airockchip/rknn_model_zoo> |
| programmer_image_tool | 新 SDK 的离线烧录器镜像 CLI（替代部分 SpiImageTools 场景） | Rockchip Linux SDK `<SDK>/tools/` |
| xrock / xboot | MaskROM / Loader 底层工具 | <https://github.com/xboot/xrock> |
| Rockchip SDK tools | 官方 SDK 内的 windows/linux/mac 工具全集 | Rockchip Linux SDK `<SDK>/tools/` |

## 相关文档

- [烧录与打包指南](flash-guide.md)
- [下载来源与校验](sources.md)
- [Rockchip 防抄板开发指南（Linux SDK BSP docs）](https://gitlab.com/rockchip_linux_sdk_6.1/linux/bsp/docs/-/raw/cn/Common/SECURITY/Rockchip_Developer_Guide_Anti_Copy_Board_CN.pdf)
- [Rockchip 开源工具 wiki](https://opensource.rock-chips.com/index.php?title=Tools)
