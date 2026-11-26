# Linux 工具

| 目录 | 内容 |
| --- | --- |
| [bin/](bin/) | 便捷入口：指向各分类工具/脚本的符号链接，脚本依赖工具同目录时在此执行 |
| [flash/](flash/) | upgrade_tool v1.43、v2.30 压缩包、config.ini、手册 |
| [image/](image/) | afptool、rkImageMaker、rkpacker、mkupdate/unpack 脚本、package-file、update_img_unpack、mkbootimg |
| [secureboot/](secureboot/) | SecureBootConsole v1.89、change_puk、type.xml 及文档 |
| [src/](src/) | rkdeveloptool、rkflashtool 源码快照 |

## 使用 `linux/bin/`

打包/签名脚本使用 `./afptool`、`./SecureBootConsole` 等相对当前目录的路径。`bin/` 里已建好符号链接：

```bash
cd linux/bin
./upgrade_tool LD
./mkupdate.sh        # 在包含 Image/ 和 package-file 的 rockdev 目录中执行
```

`SecureBootConsole` 会读取 `type.xml`（芯片类型），`bin/type.xml` 已链接到 `secureboot/type.xml`。

> `bin/config.ini` 是 `flash/config.ini` 的副本。`upgrade_tool` 首次运行会把当前目录的 `config.ini` 移动到 `~/.config/upgrade_tool/`，这是工具的正常行为；仓库主文件不会被影响。

> **32 位兼容性**：`afptool`、`rkImageMaker`、`SecureBootConsole`、`mkbootimg` 是 32 位 ELF，需要 32 位运行库：
> ```bash
> sudo dpkg --add-architecture i386
> sudo apt update && sudo apt install libc6:i386
> ```
> 或者改用芯片 SDK 内对应的 64 位版本。`upgrade_tool`、`rkpacker`、`change_puk` 为 64 位。

## 构建开源工具

### rkdeveloptool

依赖：`libusb-1.0`、`libudev`、`cmake`/autotools。

```bash
sudo apt install libusb-1.0-0-dev libudev-dev cmake build-essential autoconf automake libtool pkg-config
cd linux/src/rkdeveloptool
./autogen.sh && ./configure && make
sudo make install   # 可选
```

设备访问权限参见仓库内 `99-rk-rockusb.rules`。

### rkflashtool

```bash
sudo apt install libusb-1.0-0-dev build-essential
cd linux/src/rkflashtool
make
```

详细命令与打包流程见 [../docs/flash-guide.md](../docs/flash-guide.md)，版本索引见 [../docs/INDEX.md](../docs/INDEX.md)。
