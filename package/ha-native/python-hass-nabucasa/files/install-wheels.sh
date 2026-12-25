#!/bin/sh
set -eu
destination=$1
patchelf=$2
shift 2
for wheel do
    unzip -qo "$wheel" -d "$destination"
done
# musllinux wheels use the generic musl SONAME; OpenWrt provides libc.so.
find "$destination" -type f -name '*.so' | while IFS= read -r library; do
    "$patchelf" --replace-needed libc.musl-aarch64.so.1 libc.so "$library"
done
