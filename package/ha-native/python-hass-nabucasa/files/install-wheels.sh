#!/bin/sh
set -eu
destination=$1
shift
for wheel do
    unzip -qo "$wheel" -d "$destination"
done
