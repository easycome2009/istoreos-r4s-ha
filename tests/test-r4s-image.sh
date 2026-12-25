#!/bin/bash
# Inspect an image using temporary files only; never write to a physical disk.
set -euo pipefail

if [ "$#" -ne 1 ]; then
    echo "Usage: $0 path/to/r4s-squashfs-sysupgrade.img.gz" >&2
    exit 2
fi
root=$(CDPATH= cd -- "$(dirname -- "$0")/.." && pwd)
image=$(realpath "$1")
fwtool=${FWTOOL:-$root/staging_dir/host/bin/fwtool}
tmp=$(mktemp -d)
trap 'rm -rf -- "$tmp"' EXIT

"$fwtool" -i "$tmp/metadata.json" -T "$image" > "$tmp/image.gz"
gzip -t "$tmp/image.gz"
gzip -dc "$tmp/image.gz" | dd of="$tmp/image.img" bs=4M conv=sparse status=none
sfdisk --json "$tmp/image.img" > "$tmp/partitions.json"
python3 - "$tmp/partitions.json" <<'PY'
import json, sys
parts = json.load(open(sys.argv[1]))['partitiontable']['partitions']
assert [(p['start'], p['size']) for p in parts] == [
    (65536, 131072), (262144, 1048576), (1312768, 4194304)
], parts
PY
dd if="$tmp/image.img" of="$tmp/boot.ext4" bs=1M skip=32 count=64 status=none
debugfs -R 'cat /boot.scr' "$tmp/boot.ext4" 2>/dev/null | strings > "$tmp/bootscript.txt"
grep -q 'fstools_overlay_fstype=ext4' "$tmp/bootscript.txt"
unsquashfs -ll -offset 134217728 "$tmp/image.img" > "$tmp/files.txt"
for name in S95done S96resize-r4s-userdata S97ha-swapfile S99homeassistant; do
    grep -q "etc/rc.d/$name " "$tmp/files.txt"
done
grep -q 'homeassistant/components/midea/translations/zh-Hans.json' "$tmp/files.txt"
if grep -Ei 'squashfs-root/[^ ]*open[-_]?box' "$tmp/files.txt"; then
    echo 'Unexpected OpenBox file in root filesystem' >&2
    exit 1
fi
# Model flashing onto an SD card with an existing ext4 data partition.
truncate -s 64M "$tmp/old-data.img"
mkfs.ext4 -q -F "$tmp/old-data.img"
blkid -p "$tmp/old-data.img" | grep -q 'TYPE="ext4"'
dd if="$tmp/image.img" of="$tmp/old-data.img" bs=512 skip=1312768 count=8192 conv=notrunc status=none
if blkid -p "$tmp/old-data.img" >/dev/null 2>&1; then
    echo 'An old filesystem signature survived flashing' >&2
    exit 1
fi
echo 'R4S image static checks passed; physical boot remains untested.'
