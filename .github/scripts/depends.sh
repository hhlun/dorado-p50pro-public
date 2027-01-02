#!/bin/bash
# 编译机上要装的软件
set -euo pipefail
export DEBIAN_FRONTEND=noninteractive
sudo apt-get -y update
sudo -E apt-get -y install --no-install-recommends \
	autoconf automake autopoint bc binutils bison build-essential bzip2 clang cmake cpio curl \
	device-tree-compiler dwarves file flex g++ gawk gettext git gperf help2man intltool jq kmod \
	libdeflate-tools libelf-dev libffi-dev libfuse-dev libglib2.0-dev libgmp3-dev libjson-c-dev \
	liblz4-dev libmnl-dev libmpc-dev libmpfr-dev libncurses-dev libpython3-dev libreadline-dev \
	libssl-dev libtool llvm m4 ninja-build patch pkgconf python3 python3-cryptography python3-dev \
	python3-pyelftools python3-setuptools quilt rsync scons squashfs-tools swig texinfo time \
	unzip wget xsltproc xxd xz-utils zlib1g-dev zstd
