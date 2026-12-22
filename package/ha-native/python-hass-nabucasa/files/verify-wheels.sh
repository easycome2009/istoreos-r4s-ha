#!/bin/sh
set -eu
lock=$1
directory=$2
while read -r name expected url; do
    printf '%s  %s\n' "$expected" "$directory/$name" | sha256sum -c -
done < "$lock"
