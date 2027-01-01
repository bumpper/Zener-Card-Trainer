#!/usr/bin/env bash
# Syncs the web app into tauri/src, builds Linux x64 and ARM64 binaries,
# debs and rpms in the VPS Docker container, and copies them next to zener.html.
# The project is staged inside the container's own filesystem so the build does
# not depend on a host bind mount being present.
set -euo pipefail

TAURI_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)"
APP_DIR="$(cd "$TAURI_DIR/.." && pwd)"
VERSION="$(tr -d '\r\n[:space:]' < "$APP_DIR/VERSION")"
CONTAINER="dominos-tauri-build"
CWORK="/root/zener-build"                                    # work dir inside the container
CACHE="/root/scalpel-build/tauri/src-tauri/target"           # shared cargo target dir inside the container

if [[ -z "$VERSION" ]]; then
  echo "VERSION is empty: $APP_DIR/VERSION" >&2
  exit 1
fi

# --gather-only: skip sync/upload/launch (a detached build is already running or
# finished on the VPS) and just wait for the exit files and download the artifacts.
GATHER_ONLY=0
if [[ "${1:-}" == "--gather-only" ]]; then GATHER_ONLY=1; fi

if [[ "$GATHER_ONLY" -eq 0 ]]; then
"$TAURI_DIR/scripts/sync-web.sh"

echo "Copying tauri/ into the container..."
ssh radius "docker exec $CONTAINER rm -rf $CWORK/tauri && docker exec $CONTAINER mkdir -p $CWORK/tauri"
tar -czf - -C "$TAURI_DIR" \
  --exclude='./node_modules' --exclude='./src-tauri/target' --exclude='./src-tauri/gen' . \
  | ssh radius "docker exec -i $CONTAINER tar -xzf - -C $CWORK/tauri"

echo "Installing node modules in the container..."
ssh radius "docker exec $CONTAINER sh -c 'cd $CWORK/tauri && npm install --no-audit --no-fund > $CWORK/npm.log 2>&1'"

ssh radius "docker exec -i $CONTAINER sh -c 'cat > $CWORK/build-x64.sh'" <<'EOF'
#!/bin/bash
export PATH=/root/.cargo/bin:/usr/local/sbin:/usr/local/bin:/usr/sbin:/usr/bin:/sbin:/bin
W=/root/zener-build
rm -f $W/x64-build.exit
cd $W/tauri
if [ -d /root/scalpel-build/tauri/src-tauri/target ]; then export CARGO_TARGET_DIR=/root/scalpel-build/tauri/src-tauri/target; fi
CARGO_BUILD_JOBS=1 npx tauri build --bundles deb,rpm > $W/x64-build.log 2>&1
rc=$?
echo $rc > $W/x64-build.exit
exit $rc
EOF
ssh radius "docker exec -i $CONTAINER sh -c 'cat > $CWORK/build-arm64.sh'" <<'EOF'
#!/bin/bash
export PATH=/root/.cargo/bin:/usr/local/sbin:/usr/local/bin:/usr/sbin:/usr/bin:/sbin:/bin
W=/root/zener-build
rm -f $W/arm64-build.exit
cd $W/tauri
export CC_aarch64_unknown_linux_gnu=/usr/local/bin/aarch64-sysroot-gcc
export CXX_aarch64_unknown_linux_gnu=/usr/local/bin/aarch64-sysroot-g++
export AR_aarch64_unknown_linux_gnu=/usr/bin/aarch64-linux-gnu-ar
export CARGO_TARGET_AARCH64_UNKNOWN_LINUX_GNU_LINKER=/usr/local/bin/aarch64-sysroot-gcc
export PKG_CONFIG_ALLOW_CROSS=1
export PKG_CONFIG_SYSROOT_DIR=/opt/arm64-sysroot
export PKG_CONFIG_LIBDIR=/opt/arm64-sysroot/usr/lib/aarch64-linux-gnu/pkgconfig:/opt/arm64-sysroot/usr/share/pkgconfig:/usr/share/pkgconfig
export CARGO_TARGET_AARCH64_UNKNOWN_LINUX_GNU_RUSTFLAGS='-C link-arg=-Wl,-rpath-link,/opt/arm64-sysroot/usr/lib/aarch64-linux-gnu -C link-arg=-Wl,-rpath-link,/opt/arm64-sysroot/lib/aarch64-linux-gnu'
if [ -d /root/scalpel-build/tauri/src-tauri/target ]; then export CARGO_TARGET_DIR=/root/scalpel-build/tauri/src-tauri/target; fi
export CARGO_BUILD_JOBS=1
npx tauri build --target aarch64-unknown-linux-gnu --bundles deb,rpm > $W/arm64-build.log 2>&1
rc=$?
echo $rc > $W/arm64-build.exit
exit $rc
EOF
ssh radius "docker exec $CONTAINER chmod +x $CWORK/build-x64.sh $CWORK/build-arm64.sh"

wait_for_build() {
  local arch="$1"
  while ! ssh radius "docker exec $CONTAINER test -f $CWORK/$arch-build.exit"; do sleep 10; done
  local rc
  rc="$(ssh radius "docker exec $CONTAINER cat $CWORK/$arch-build.exit" | tr -d '\r\n')"
  if [[ "$rc" != "0" ]]; then
    echo "Linux $arch build failed (exit $rc):" >&2
    ssh radius "docker exec $CONTAINER tail -40 $CWORK/$arch-build.log $CWORK/npm.log 2>/dev/null" >&2
    exit 1
  fi
}

# Launch both builds detached so each takes its place in the shared cargo lock
# queue immediately; cargo serialises them, and each runs with 1 job to keep
# memory low while other apps build in the same container.
echo "Building Linux x64 and ARM64 in container..."
ssh radius "docker exec -d $CONTAINER bash $CWORK/build-x64.sh"
sleep 2
ssh radius "docker exec -d $CONTAINER bash $CWORK/build-arm64.sh"
wait_for_build x64
echo "Linux x64 done; waiting for ARM64..."
wait_for_build arm64
fi

TARGET="$(ssh radius "docker exec $CONTAINER sh -c 'if [ -d $CACHE ]; then echo $CACHE; else echo $CWORK/tauri/src-tauri/target; fi'" | tr -d '\r\n')"
OUT="/tmp/zener-linux-$VERSION-out"
TAR="/tmp/zener-linux-$VERSION.tar.gz"
# Exact artifact names, no globs: the shared cache also holds every other app's bundles.
ssh radius "rm -rf '$OUT' && mkdir -p '$OUT/release/bundle/deb' '$OUT/release/bundle/rpm' '$OUT/aarch64-unknown-linux-gnu/release/bundle/deb' '$OUT/aarch64-unknown-linux-gnu/release/bundle/rpm' \
  && docker cp '$CONTAINER:$TARGET/release/zener' '$OUT/release/zener' \
  && docker cp '$CONTAINER:$TARGET/release/bundle/deb/Zener_${VERSION}_amd64.deb' '$OUT/release/bundle/deb/Zener_${VERSION}_amd64.deb' \
  && docker cp '$CONTAINER:$TARGET/release/bundle/rpm/Zener-${VERSION}-1.x86_64.rpm' '$OUT/release/bundle/rpm/Zener-${VERSION}-1.x86_64.rpm' \
  && docker cp '$CONTAINER:$TARGET/aarch64-unknown-linux-gnu/release/zener' '$OUT/aarch64-unknown-linux-gnu/release/zener' \
  && docker cp '$CONTAINER:$TARGET/aarch64-unknown-linux-gnu/release/bundle/deb/Zener_${VERSION}_arm64.deb' '$OUT/aarch64-unknown-linux-gnu/release/bundle/deb/Zener_${VERSION}_arm64.deb' \
  && docker cp '$CONTAINER:$TARGET/aarch64-unknown-linux-gnu/release/bundle/rpm/Zener-${VERSION}-1.aarch64.rpm' '$OUT/aarch64-unknown-linux-gnu/release/bundle/rpm/Zener-${VERSION}-1.aarch64.rpm' \
  && tar -czf '$TAR' -C '$OUT' release aarch64-unknown-linux-gnu \
  && rm -rf '$OUT'"
scp -q "radius:$TAR" "$APP_DIR/.zener-linux-$VERSION.tar.gz"
ssh radius "rm -f $TAR"

STAGE="$(mktemp -d)"
tar -xzf "$APP_DIR/.zener-linux-$VERSION.tar.gz" -C "$STAGE"
rm -f "$APP_DIR/.zener-linux-$VERSION.tar.gz"

# Copy via Node with literal paths: Git Bash `cp` redirects an extensionless destination
# to `*.exe` when that file exists, and PowerShell Copy-Item -Destination also writes the
# same-named `.exe` (it would overwrite zener.exe / zener-arm64.exe).
copy_to_app() {
  node -e "require('fs').copyFileSync(process.argv[1], process.argv[2])" "$1" "$2"
}

copy_to_app "$STAGE/release/zener" "$APP_DIR/zener"
copy_to_app "$STAGE/release/bundle/deb/Zener_${VERSION}_amd64.deb" "$APP_DIR/zener.deb"
copy_to_app "$STAGE/release/bundle/rpm/Zener-${VERSION}-1.x86_64.rpm" "$APP_DIR/zener.rpm"
copy_to_app "$STAGE/aarch64-unknown-linux-gnu/release/zener" "$APP_DIR/zener-arm64"
copy_to_app "$STAGE/aarch64-unknown-linux-gnu/release/bundle/deb/Zener_${VERSION}_arm64.deb" "$APP_DIR/zener-arm64.deb"
copy_to_app "$STAGE/aarch64-unknown-linux-gnu/release/bundle/rpm/Zener-${VERSION}-1.aarch64.rpm" "$APP_DIR/zener-arm64.rpm"
rm -rf "$STAGE"

chmod +x "$APP_DIR/zener" "$APP_DIR/zener-arm64"
echo "Linux builds $VERSION placed in $APP_DIR: zener, zener.deb, zener.rpm, zener-arm64, zener-arm64.deb, zener-arm64.rpm"
