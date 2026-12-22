#!/bin/sh
set -eu

# Exercise the exact partition-table operation on a disposable sparse image.
work=$(mktemp -d)
trap 'rm -rf "$work"' EXIT HUP INT TERM
disk="$work/card.img"
truncate -s 12G "$disk"

sfdisk "$disk" >/dev/null <<'EOF'
label: dos
unit: sectors

start=65536, size=131072, type=83, bootable
start=262144, size=1048576, type=83
start=1312768, size=4194304, type=83
EOF

before=$(sfdisk -d "$disk")
printf 'size=16777216\n' | sfdisk --no-act --no-reread -N 3 "$disk" >/dev/null
[ "$(sfdisk -d "$disk")" = "$before" ]
printf 'size=16777216\n' | sfdisk --no-reread -N 3 "$disk" >/dev/null
after=$(sfdisk -d "$disk")
printf '%s\n' "$after" | grep -Eq 'start=[[:space:]]*1312768, size=[[:space:]]*16777216, type=83'
printf '%s\n' "$after" | grep -Eq 'start=[[:space:]]*65536, size=[[:space:]]*131072, type=83, bootable'
printf '%s\n' "$after" | grep -Eq 'start=[[:space:]]*262144, size=[[:space:]]*1048576, type=83'
echo 'Disposable R4S partition-layout test passed.'
