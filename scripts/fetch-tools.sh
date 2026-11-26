#!/usr/bin/env bash
# 重新获取本仓库补充的工具（来源：dl.radxa.com 与 GitHub）。
# 只下载并校验，不会执行任何下载的文件。
#
# 用法：
#   ./scripts/fetch-tools.sh           # 缺失或校验失败的文件才下载
#   ./scripts/fetch-tools.sh --force   # 全部重新下载
set -euo pipefail

ROOT="$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)"
TMP="$(mktemp -d)"
trap 'rm -rf "$TMP"' EXIT

FORCE="${1:-}"
RADXA="https://dl.radxa.com/tools"

download() { # <相对路径> <URL> <sha256>
    local rel="$1" url="$2" sha="$3"
    local dest="$ROOT/$rel" tmp="$TMP/$(basename "$rel")"

    if [[ "$FORCE" != "--force" && -f "$dest" ]] \
        && printf '%s  %s\n' "$sha" "$dest" | sha256sum -c --status -; then
        printf 'skip  %s\n' "$rel"
        return 0
    fi

    printf 'get   %s\n' "$url"
    curl -fL --retry 5 --retry-all-errors --connect-timeout 20 -o "$tmp" "$url"
    if ! printf '%s  %s\n' "$sha" "$tmp" | sha256sum -c --status -; then
        printf '校验失败（上游文件可能已更新）：%s\n' "$rel" >&2
        printf '  expected: %s\n' "$sha" >&2
        printf '  actual  : %s\n' "$(sha256sum "$tmp" | awk '{print $1}')" >&2
        return 1
    fi
    mkdir -p "$(dirname "$dest")"
    mv -f "$tmp" "$dest"
    printf 'ok    %s\n' "$rel"
}

fetch_source() { # <名称> <tarball URL> <sha256>
    local name="$1" url="$2" sha="$3"
    local dir="$ROOT/linux/src/$name" tmp="$TMP/$name.tar.gz"
    local marker="$dir/.upstream-sha256"

    if [[ "$FORCE" != "--force" && -f "$marker" && "$(cat "$marker")" == "$sha" ]]; then
        printf 'skip  linux/src/%s\n' "$name"
        return 0
    fi

    printf 'get   %s\n' "$url"
    curl -fL --retry 5 --retry-all-errors --connect-timeout 20 -o "$tmp" "$url"
    if ! printf '%s  %s\n' "$sha" "$tmp" | sha256sum -c --status -; then
        printf '校验失败（上游 master 可能已更新）：%s\n' "$name" >&2
        return 1
    fi
    mkdir -p "$dir"
    tar xzf "$tmp" -C "$dir" --strip-components=1
    printf '%s\n' "$sha" > "$marker"
    printf 'ok    linux/src/%s\n' "$name"
}

# ---- Windows 工具 ---------------------------------------------------------
download "windows/flash/RKDevTool_Release_v3.37.zip" \
    "$RADXA/windows/RKDevTool_Release_v3.37.zip" \
    "ef2f2a8839602a0a7654f69dbf5a3af82c471e51c0d4fa0697e422992e04403d"

download "windows/flash/FactoryTool-1.72.9.7z" \
    "$RADXA/windows/FactoryTool-1.72.9.7z" \
    "0a4dc5b4c9d3b7385e7dce817e71d79f6edb598e79722b81f1b6bd8b7a05c33b"

download "windows/flash/RKDevelopTool_v1.37.zip" \
    "$RADXA/windows/RKDevelopTool_v1.37.zip" \
    "5231a1dedad56ee1a86d1224de0a80589265b1ef1cf3baf6f42a1d2fe9b7c027"

download "windows/driver/DriverAssitant_v5.14.zip" \
    "$RADXA/windows/DriverAssitant_v5.14.zip" \
    "ffc71ccf8aa40afe74b485393dc5572e431b6ecc84b13eee5360907c7ec84276"

download "windows/image/SDDiskTool_cn_v1.74.zip" \
    "$RADXA/windows/SDDiskTool_cn_v1.74.zip" \
    "48c543792d051ea1c7ff3cd73c032aa6b73ab99e85d9a85a04c729348a193e3c"

download "windows/image/PhoenixCard_V4.3.2_20250331_1604_Release.zip" \
    "$RADXA/windows/PhoenixCard_V4.3.2_20250331_1604_Release.zip" \
    "6bb06c5b68fa87afc6c04214b8ec3dc9ed9cab7e194a4f114f94ebbc2605bfee"

download "windows/production/RK_BatchTool_V1.7.zip" \
    "$RADXA/windows/RK_BatchTool_V1.7.zip" \
    "5deb3e7fada0076e2d49629326bc05ae31e84c4fa16590111d744d9d4281da07"

download "windows/production/Write MAC Address tools.zip" \
    "$RADXA/windows/Write%20MAC%20Address%20%20tools.zip" \
    "ffc2f01e80b49fdfc726d6f8e458c3d618131e4b84583e1c33be7775f0506c9d"

download "windows/security/ProofDll.zip" \
    "$RADXA/windows/ProofDll.zip" \
    "81c58027d787a89ed973c3881d38a74b1d0310863543dc4cf7bf7d547e8e5d9b"

download "windows/security/BoardProofTool_v1.01_20240823_02.zip" \
    "$RADXA/windows/BoardProofTool_v1.01_20240823_02.zip" \
    "72c732d7c91ba7742c4c36d2a549171f9289d820c3d50aad468e38cdd7806029"

# ---- Linux 工具 -----------------------------------------------------------
download "linux/flash/upgrade_tool_v2.30_for_linux.zip" \
    "$RADXA/linux/upgrade_tool_v2.30_for_linux.zip" \
    "43d0e67e5971088a85211282b105d97faa8d6e9a5f24acee510368fc24046605"

download "linux/image/update_img_unpack.tar.gz" \
    "$RADXA/linux/update_img_unpack.tar.gz" \
    "ea662102bca9279d40c3e73a7df5262737e654a6908bf5a73d28bb1751a18d99"

download "linux/image/mkbootimg" \
    "$RADXA/linux/mkbootimg" \
    "af8c24d9e14d895e80a001a133ebf8ed29533c7339e332c63119026d8b7f5db1"

# ---- 开源工具源码（快照） --------------------------------------------------
fetch_source "rkdeveloptool" \
    "https://codeload.github.com/rockchip-linux/rkdeveloptool/tar.gz/refs/heads/master" \
    "fdaefe7840b28bcc0c835858936643f3d95a0520feda1809a3f022ec48edcedc"

fetch_source "rkflashtool" \
    "https://codeload.github.com/linux-rockchip/rkflashtool/tar.gz/refs/heads/master" \
    "0fd45510db2fc4be09f09486220484e40adac04f12a001a5e1074abe82828e07"

printf '\n完成。校验全部工具：./scripts/verify-tools.sh\n'
