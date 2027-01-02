#!/bin/bash
# 取 ImmortalWrt 源码、套用本仓库改动，并算出工具链缓存的名字（写进 GITHUB_OUTPUT 的 key）。
set -euo pipefail
cd "$GITHUB_WORKSPACE"
git init -q openwrt
cd openwrt
git fetch -q --depth 1 "$IMM_REPO" "$IMM_COMMIT"
git checkout -q FETCH_HEAD
git log --oneline -1
bash "$GITHUB_WORKSPACE/diy-sy108.sh"
cp "$GITHUB_WORKSPACE/config/feeds.conf" feeds.conf

# 编译系统靠文件时间判断工具要不要重编。每次取源码时间都会变，统一成固定值，缓存才认得出来；
# 内容变没变由下面的 key 负责。
find include rules.mk target toolchain tools -exec touch -h -d @1767225600 {} +

# 会影响编译工具和工具链的东西：它们自己的源码、与之有关的配置、内核版本、内核对外接口的改动。
# 普通软件包和网页的改动不在内，不会让缓存失效。
key=$({
	echo "$ImageOS $(uname -m) $PWD"
	find include rules.mk toolchain tools target/linux/generic/kernel-7.3 -type f -print0 | sort -z | xargs -0 sha256sum
	{ grep -rlZ 'include/uapi' target/linux/generic/*-7.3 target/linux/sprd || true; } | sort -z | xargs -0r sha256sum
	grep -E '^(# )?CONFIG_(TARGET_[a-z]|ARCH|BINUTILS|CPU_TYPE|EXTRA_|GCC|LIBC(_|=)|MUSL|TARGET_(OPT|SUFFIX|ARCH)|TOOLCHAIN|USE_|BPF_|HAS_)' \
		"$GITHUB_WORKSPACE/config/sy108.config"
} | sha256sum | cut -c1-16)
echo "key=toolchain-v1-$key" | tee -a "$GITHUB_OUTPUT"
