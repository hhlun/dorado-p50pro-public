#!/bin/bash
# 装软件源并生成 .config：config.sh <config 目录里的文件名>
set -euo pipefail
cd "$GITHUB_WORKSPACE/openwrt"
./scripts/feeds update -a
./scripts/feeds install -a -f
cp "$GITHUB_WORKSPACE"/scripts/sy108/patches/lpac/*.patch feeds/packages/utils/lpac/patches/
# 编译结果缓存只影响编译快慢，不改变固件，所以不写进 config/
{ grep -v 'CONFIG_CCACHE\b' "$GITHUB_WORKSPACE/config/$1"; echo CONFIG_CCACHE=y; } > .config
make defconfig
grep -qx CONFIG_CCACHE=y .config
