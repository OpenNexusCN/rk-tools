# 烧录与打包指南

仅列常用流程，具体参数以芯片 SDK 文档和工具内说明为准。

## 1. Windows 单机烧录

1. 安装驱动：解压 [DriverAssitant_v5.14.zip](../windows/driver/DriverAssitant_v5.14.zip)，以管理员运行 `DriverInstall.exe` → `Install Driver`。若装过旧版，先 `Uninstall Driver`。
2. 打开 [RKDevTool](../windows/flash/RKDevTool_Release_v3.37.zip)，让设备进入 **Loader** 或 **MaskROM** 模式。
3. 两种烧录方式：
   - **升级固件**：选择整包 `update.img` → `升级`。
   - **下载镜像**：在分区表里分别指定 `parameter.txt`、`boot.img`、`system.img` 等 → `执行`。
4. 新芯片（RK3576 / RK3588 等）请使用 RKDevTool v3.30+；老平台可用 AndroidTool / RKDevelopTool。

> 路径不要包含中文或特殊字符；建议使用 USB 2.0 口和优质数据线。

## 2. Linux 单机烧录

### upgrade_tool

```bash
cd linux/bin
./upgrade_tool LD                 # 列出设备
./upgrade_tool UF update.img      # 升级整包固件
./upgrade_tool UL MiniLoaderAll.bin  # 单独升级 loader
./upgrade_tool DI -p parameter.txt   # 下载单个分区镜像
./upgrade_tool EF                 # 擦除 flash
./upgrade_tool RD                 # 重启设备
```

`config.ini` 放在当前目录或 `~/.config/upgrade_tool/`。新 SDK 可直接使用 [upgrade_tool v2.30 压缩包](../linux/flash/upgrade_tool_v2.30_for_linux.zip)。

> `upgrade_tool` 首次运行若在 `~/.config/upgrade_tool/` 找不到 `config.ini`，会把当前目录的 `config.ini` **移动**过去。`linux/bin/config.ini` 是可丢弃的副本，仓库主文件在 `linux/flash/config.ini`；也可以先手动复制到 `~/.config/upgrade_tool/`。

### rkdeveloptool（开源）

```bash
cd linux/src/rkdeveloptool
sudo apt install libusb-1.0-0-dev libudev-dev cmake build-essential
./autogen.sh && ./configure && make
sudo ./rkdeveloptool ld
sudo ./rkdeveloptool db MiniLoaderAll.bin
sudo ./rkdeveloptool wl 0 update.img
sudo ./rkdeveloptool rd
```

udev 规则：`99-rk-rockusb.rules`，按仓库内说明安装。

## 3. 打包 `update.img`

### 使用 mkupdate 脚本（rockdev 布局）

```text
rockdev/
├── Image/
│   ├── MiniLoaderAll.bin
│   ├── parameter.txt
│   ├── uboot.img / boot.img / system.img / ...
├── package-file
└── mkupdate.sh
```

在 `rockdev/` 目录执行：

```bash
# Linux：工具需与脚本同目录（可直接用 linux/bin）
cp /path/to/rk-tools/linux/bin/* .
./mkupdate.sh
```

脚本先调用 `afptool -pack` 生成 `Image/update.img`，再调用 `rkImageMaker` 合并 loader，输出 `update.img`。

### 手动两步

```bash
afptool -pack ./ Image/update.img
rkImageMaker -RK3566 Image/MiniLoaderAll.bin Image/update.img update.img -os_type:androidos
```

`-RK3566` 为芯片参数，需替换为实际平台（如 `-RK330C`、`-RK33A` 等）。

### 解包

```bash
./unpack.sh
# 等价于：
rkImageMaker -unpack update.img output
afptool -unpack output/firmware.img output
```

## 4. 安全启动 / 签名

### Windows

使用 [SecureBootTool](../windows/security/SecureBootTool_v1.94.zip) 生成密钥并签名 loader / firmware；eFuse 烧写使用 [efuse_v1.37](../windows/security/efuse_v1.37.rar)。

### Linux

1. 修改 [type.xml](../linux/secureboot/type.xml) 中的 `chipType`（如 3328）。
2. 生成密钥：

   ```bash
   cd linux/bin
   ./SecureBootConsole -k  keydir    # 1024-bit
   ./SecureBootConsole -kk keydir    # 2048-bit
   ```

3. 签名：

   ```bash
   ./SecureBootConsole -sl publicKey.bin MiniLoaderAll.bin   # 签 loader
   ./SecureBootConsole -si privateKey.bin boot.img           # 签分区镜像
   ```

4. 参考 [mkupdateLinux.sh](../linux/image/mkupdateLinux.sh) 的完整签名 + 打包流程。

> **eFuse / OTP 写入不可逆。** 操作前确认芯片型号、密钥、供电和回读校验；错误写入可能导致设备无法启动。

## 5. 产线与写号

| 任务 | 工具 | 要点 |
| --- | --- | --- |
| 批量烧录整包 | [FactoryTool](../windows/flash/FactoryTool-1.72.9.7z) | 选固件 → 启动 → 逐台接入，自动升级 |
| 连续批量烧录 | [RK_BatchTool](../windows/production/RK_BatchTool_V1.7.zip) | 适合产线连续写号/烧录 |
| 写 SN / MAC / 型号 | [RKDevInfoWriteTool](../windows/production/RKDevInfoWriteTool_Setup_V1.0.3.rar)、[BatchTool](../windows/production/RK_BatchTool_V1.7.zip) | 设备需在 Loader/MaskROM；MAC 为 12 位十六进制、不带冒号 |
| 只写 MAC | [Write MAC Address tools](../windows/production/Write%20MAC%20Address%20tools.zip) | 按工具说明选择网口 |
| Demo / OEM 镜像 | [OemTool](../windows/production/OemTool_v1.3.rar) | 生成 `OemImage.img`，配合 FactoryTool |
| SD/TF 卡 | [SDDiskTool](../windows/image/SDDiskTool_cn_v1.74.zip) | 新平台；老平台用 [PhoenixCard](../windows/image/PhoenixCard_V4.3.2_20250331_1604_Release.zip) |
| 离线烧录器镜像 | [SpiImageTools](../windows/image/SpiImageTools_v1.41.zip) | eMMC 生成 `data.bin`；NAND 生成 `boot0.bin` + `data.bin` |
| 防抄板 | [BoardProofTool](../windows/security/BoardProofTool_v1.01_20240823_02.zip) | 写 ENC-CPUID / 私有数据 / OEM 密钥到 OTP |

## 6. 版本与芯片匹配

- **新芯片**（RK3576 / RK3588 / RK3562 等）：RKDevTool v3.30+、upgrade_tool v2.26+，loader 必须与芯片匹配。
- **老平台**（RK3066 / RK3188 / RK3288 / RK312x）：AndroidTool、RKDevelopTool、rkflashtool、PhoenixCard。
- **loader 来源**：优先使用 SDK 或 [rkbin](https://github.com/rockchip-linux/rkbin) 中对应芯片的 `MiniLoaderAll.bin`。
- 烧录失败先排查：驱动、线材、USB 口、Loader/MaskROM 模式、工具版本、loader 是否匹配。
