#!/bin/sh
set -eu

# This prepares an isolated clean clone; it never overwrites existing inputs.
ROOT=$(CDPATH= cd -- "$(dirname -- "$0")/.." && pwd)
INPUTS=$(dirname "$ROOT")
PYTHON_REF=670a7b3b0ebee25b76d78d6387be1bcb7ae9e676

for path in "$ROOT/feeds/packages" "$ROOT/feeds.conf" "$ROOT/.config" "$INPUTS/r4s-python-reference" \
    "$INPUTS/r4s-python-original" "$INPUTS/home-assistant-core-2026.9.3" \
    "$INPUTS/ha-xiaomi-miot" "$INPUTS/ha-midea-ac" "$INPUTS/haier" \
    "$INPUTS/home-assistant-frontend-20260826.7" "$INPUTS/home_assistant_frontend-20260826.7-py3-none-any.whl" \
    "$INPUTS/probatio-0.11.4-py3-none-any.whl" "$INPUTS/ha-cloud-wheels" "$INPUTS/ha-bluetooth-inputs" \
    "$INPUTS/homeassistant-2026.9.3-py3-none-any.whl" "$INPUTS/ha-core-translations" "$INPUTS/ha-autoload-wheels"; do
    if [ -e "$path" ]; then
        echo "Existing build input: $path. Use a clean isolated clone." >&2
        exit 1
    fi
done

export PATH=/usr/local/sbin:/usr/local/bin:/usr/sbin:/usr/bin:/sbin:/bin
cd "$ROOT"
cp configs/feeds.r4s.locked.conf feeds.conf
./scripts/feeds update -a

git init -q "$INPUTS/r4s-python-reference"
git -C "$INPUTS/r4s-python-reference" fetch --depth=1 https://github.com/openwrt/packages.git "$PYTHON_REF"
git -C "$INPUTS/r4s-python-reference" switch --detach FETCH_HEAD
mv feeds/packages/lang/python "$INPUTS/r4s-python-original"
cp -a "$INPUTS/r4s-python-reference/lang/python" feeds/packages/lang/python
git -C feeds/packages apply "$ROOT/patches/feeds/0001-python-sqlalchemy-2.0.52.patch"
git -C feeds/packages apply "$ROOT/patches/feeds/0002-python-cryptography-48.0.1.patch"
git -C feeds/packages apply "$ROOT/patches/feeds/0003-python-pyopenssl-26.2.0.patch"
git -C feeds/packages apply "$ROOT/patches/feeds/0004-python-zeroconf-0.151.1.patch"
git -C feeds/packages apply "$ROOT/patches/feeds/0005-libjpeg-turbo-api.patch"
git -C feeds/packages apply "$ROOT/patches/feeds/0006-pybind11-host-wheel.patch"
./scripts/feeds update -i -a
./scripts/feeds install -a
# This unselected package has a recursive Kconfig dependency with this feed set.
./scripts/feeds uninstall luci-app-weechat

clone_revision() {
    target=$1 url=$2 revision=$3
    git init -q "$target"
    git -C "$target" fetch --depth=1 "$url" "$revision"
    git -C "$target" switch --detach FETCH_HEAD
}

clone_revision "$INPUTS/home-assistant-core-2026.9.3" https://github.com/home-assistant/core.git 6de5eb18cd4502f94af44cfff3a02250d88716ed
git -C "$INPUTS/home-assistant-core-2026.9.3" apply "$ROOT/patches/homeassistant/0001-r4s-minimal-onboarding.patch"
clone_revision "$INPUTS/ha-xiaomi-miot" https://github.com/al-one/hass-xiaomi-miot.git 50f9fc31ca760615864336bc0e79eaea789d7324
clone_revision "$INPUTS/ha-midea-ac" https://github.com/Kyuruki/HomeAssistant-MideaAC-Integration.git 2460087e3cd76fa928a10979e42d60d2e8fb63c8
git -C "$INPUTS/ha-midea-ac" apply "$ROOT/patches/midea-ac/0001-use-midea-local-11.patch"
clone_revision "$INPUTS/haier" https://github.com/banto6/haier.git 8ad7cde54b0bd5dc0b18cef4b3bf7c3a5140db4b

get_wheel() {
    destination=$1 url=$2
    if [ -n "${R4S_BUILD_CACHE:-}" ] && [ -f "$R4S_BUILD_CACHE/$(basename "$destination")" ]; then
        cp "$R4S_BUILD_CACHE/$(basename "$destination")" "$destination"
    else
        curl -fL --retry 3 -o "$destination" "$url"
    fi
}

frontend="$INPUTS/home_assistant_frontend-20260826.7-py3-none-any.whl"
get_wheel "$frontend" 'https://files.pythonhosted.org/packages/8c/ea/1a4fd4fb013d4d9fb1eebfb9e3a21146d3b8488a9eb8999dd664180b6719/home_assistant_frontend-20260826.7-py3-none-any.whl'
printf '%s  %s\n' a2714fdc1ba9fac29e380ae3b57a37a1a04cbc6f0f58bff3458c2281b9152a94 "$frontend" | sha256sum -c -
unzip -q "$frontend" -d "$INPUTS/home-assistant-frontend-20260826.7"

core_wheel="$INPUTS/homeassistant-2026.9.3-py3-none-any.whl"
get_wheel "$core_wheel" 'https://files.pythonhosted.org/packages/6f/7d/9a18cb9fe6ea1fcc675ed9957d4a287a9ffbc28dca791804a4d296431f80/homeassistant-2026.9.3-py3-none-any.whl'
printf '%s  %s\n' 2a7a0973115f995ea4ef997f2886ad397409e97cab4b4ddcafe07eeaa12f231e "$core_wheel" | sha256sum -c -
unzip -q "$core_wheel" 'homeassistant/components/*/translations/en.json' 'homeassistant/components/*/translations/zh-Hans.json' -d "$INPUTS/ha-core-translations"

probatio="$INPUTS/probatio-0.11.4-py3-none-any.whl"
get_wheel "$probatio" 'https://files.pythonhosted.org/packages/0c/1c/728ee57e0ae8d7fce6c7afb5b5d2ca43d38098c2b5e756c251c1a79c0574/probatio-0.11.4-py3-none-any.whl'
printf '%s  %s\n' 39edf5370c2ebe4b06bc0d78b53c97fe23c05d5266e599cf40660ce90d88b270 "$probatio" | sha256sum -c -
mkdir -p "$INPUTS/ha-cloud-wheels"
while read -r name expected url; do
    wheel="$INPUTS/ha-cloud-wheels/$name"
    get_wheel "$wheel" "$url"
    printf '%s  %s\n' "$expected" "$wheel" | sha256sum -c -
done < configs/r4s-cloud-wheels.lock
mkdir -p "$INPUTS/ha-bluetooth-inputs"
while read -r name expected url; do
    artifact="$INPUTS/ha-bluetooth-inputs/$name"
    get_wheel "$artifact" "$url"
    printf '%s  %s\n' "$expected" "$artifact" | sha256sum -c -
done < configs/r4s-bluetooth-inputs.lock
mkdir -p "$INPUTS/ha-autoload-wheels"
while read -r name expected url; do
    artifact="$INPUTS/ha-autoload-wheels/$name"
    get_wheel "$artifact" "$url"
    printf '%s  %s\n' "$expected" "$artifact" | sha256sum -c -
done < configs/r4s-autoload-wheels.lock
cp configs/r4s-1g-ha.config .config
make defconfig
if ! grep -qx 'CONFIG_PACKAGE_homeassistant-core=y' .config; then
    echo 'Home Assistant was not selected by defconfig.' >&2
    exit 1
fi
if ! grep -qx '# CONFIG_TARGET_ROOTFS_EXT4FS is not set' .config; then
    echo 'The R4S image must use the SquashFS system partition.' >&2
    exit 1
fi
if grep -Eq '^CONFIG_PACKAGE_(openbox|open-box|dockerd|containerd)=y$' .config; then
    echo 'The resulting configuration unexpectedly includes OpenBox or Docker.' >&2
    exit 1
fi
echo 'Inputs prepared. Inspect .config and run sh scripts/r4s-build-image.sh; this is not yet a verified release build.'
