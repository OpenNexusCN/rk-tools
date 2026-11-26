#!/usr/bin/env bash
# 校验仓库内工具归档与可执行文件的 SHA-256。
set -euo pipefail

ROOT="$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)"
cd "$ROOT"

if sha256sum -c --quiet scripts/checksums.sha256; then
    printf '全部工具校验通过。\n'
else
    printf '校验失败：请检查缺失或被修改的文件，必要时运行 ./scripts/fetch-tools.sh。\n' >&2
    exit 1
fi
