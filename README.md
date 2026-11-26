# rk-tools

瑞芯微（Rockchip）开发工具集。按 **平台 → 用途** 分类整理烧录、镜像打包、安全启动、产线写号与测试工具，并记录版本、下载来源和 SHA-256 校验值。

> 目标：目录清晰、拿来即用。
> 先看 [工具索引](docs/INDEX.md)，常见操作见 [烧录与打包指南](docs/flash-guide.md)。

## 目录结构

```text
rk-tools/
├── windows/                  Windows 工具
│   ├── flash/                烧录 / 升级（RKDevTool、FactoryTool、FWFactoryTool…）
│   ├── driver/               USB 驱动安装助手
│   ├── image/                镜像打包、SD/TF 卡制作
│   ├── security/             安全启动、eFuse/OTP、防抄板
│   ├── production/           产线批量烧录、写号（SN/MAC）、Demo 镜像
│   └── test/                 DDR / 工厂 / PCBA / 电池测试
├── linux/
│   ├── bin/                  便捷入口（符号链接，脚本依赖同目录工具）
│   ├── flash/                upgrade_tool 及手册
│   ├── image/                afptool、rkImageMaker、打包/解包脚本
│   ├── secureboot/           SecureBootConsole、change_puk
│   └── src/                  rkdeveloptool、rkflashtool 源码快照
├── docs/                     工具索引、流程指南、下载来源
└── scripts/                  工具下载与校验脚本
```

## 快速开始

| 场景 | 推荐工具 |
| --- | --- |
| Windows 单机烧录 / 升级固件 | [DriverAssitant v5.14](windows/driver/DriverAssitant_v5.14.zip) + [RKDevTool v3.37](windows/flash/RKDevTool_Release_v3.37.zip) |
| Linux 单机烧录 | [upgrade_tool v1.43](linux/flash/upgrade_tool)，或 [upgrade_tool v2.30](linux/flash/upgrade_tool_v2.30_for_linux.zip)、[rkdeveloptool 源码](linux/src/rkdeveloptool) |
| 打包 `update.img` | [mkupdate.sh](linux/image/mkupdate.sh)（[afptool](linux/image/afptool) + [rkImageMaker](linux/image/rkImageMaker)） |
| 解包 `update.img` | [unpack.sh](linux/image/unpack.sh) 或 [update_img_unpack](linux/image/update_img_unpack.tar.gz) |
| 制作 SD/TF 启动卡 | [SDDiskTool v1.74](windows/image/SDDiskTool_cn_v1.74.zip)（新平台）、[PhoenixCard](windows/image/PhoenixCard_V4.3.2_20250331_1604_Release.zip)（老平台） |
| 安全启动 / 签名 | [SecureBootTool](windows/security/SecureBootTool_v1.94.zip)（Windows）、[SecureBootConsole](linux/secureboot/SecureBootConsole)（Linux） |
| 产线批量升级 | [FactoryTool 1.72](windows/flash/FactoryTool-1.72.9.7z)、[RK_BatchTool](windows/production/RK_BatchTool_V1.7.zip) |
| 写 SN / MAC / 型号 | [RKDevInfoWriteTool](windows/production/RKDevInfoWriteTool_Setup_V1.0.3.rar)、[Write MAC Address tools](windows/production/Write%20MAC%20Address%20tools.zip) |
| 防抄板 | [BoardProofTool](windows/security/BoardProofTool_v1.01_20240823_02.zip) + [ProofDll](windows/security/ProofDll.zip) |
| DDR / 工厂测试 | [DDR Test Tool](windows/test/Rockchip_Platform_DDR_Test_Tool_V1.38_Release_Annoucement_CN.7z)、[Box FactoryTestTool](windows/test/Rockchip_Box_FactoryTestTool_V2.0-M-20170327.zip) |

## 本次新增（2026-11-26）

从 Radxa 官方镜像补充了较新版本和缺失工具：

- **Windows**：RKDevTool v3.37、DriverAssitant v5.14、FactoryTool 1.72.9、SDDiskTool 1.74、PhoenixCard 4.3.2、RK_BatchTool 1.7、MAC 写号工具、BoardProofTool 1.01 + ProofDll、RKDevelopTool 1.37（旧平台）
- **Linux**：upgrade_tool v2.30、update_img_unpack、mkbootimg
- **源码**：rkdeveloptool（Rockchip 开源烧录工具）、rkflashtool（社区开源烧录工具）

完整版本、用途和来源见 [docs/INDEX.md](docs/INDEX.md)。

## 下载与校验

仓库中的归档文件可重新获取并校验：

```bash
./scripts/fetch-tools.sh      # 缺失或校验失败时才下载
./scripts/verify-tools.sh     # 校验 scripts/checksums.sha256
```

下载源与各工具对应关系见 [docs/sources.md](docs/sources.md)。脚本只下载和校验，不执行任何二进制文件。

## 发布 / Release

推送 `v*` 标签会触发 [Release 工作流](.github/workflows/release.yml)，自动完成：

1. 校验 `scripts/checksums.sha256`
2. 打包 `windows/` → `rk-tools-windows-<tag>.zip`
3. 打包 `linux/` → `rk-tools-linux-<tag>.tar.gz`
4. 打包 README / docs / scripts → `rk-tools-docs-<tag>.tar.gz`
5. 生成 `checksums-<tag>.sha256` 和 `SHA256SUMS.txt`
6. 创建 GitHub Release 并上传全部资产

```bash
git add .
git commit -m "chore: release v1.0.0"
git push origin main
git tag v1.0.0
git push origin v1.0.0
```

标签名即 Release 版本号（例如 `v1.0.0`）。重复运行同一标签时，工作流会用 `--clobber` 覆盖同名资产。

## 注意事项

- **芯片与版本要匹配**：RK3576 / RK3588 等新芯片建议使用 RKDevTool v3.30+、upgrade_tool v2.26+；老平台（RK3188/RK3288）可用 AndroidTool / RKDevelopTool。
- **eFuse / OTP 写入不可逆**，操作前确认密钥、芯片型号和供电。
- **Linux 工具**：`linux/bin/` 是符号链接入口，打包/签名脚本依赖工具同目录，建议在该目录下执行。
- **工具版权**归瑞芯微及各厂商所有，本仓库仅做整理归档；第三方下载文件请以 [checksums.sha256](scripts/checksums.sha256) 校验后再使用。
- 仓库包含较大的二进制归档（如 FactoryTool 套件），克隆时请留意体积。
