# Quick Reference — Zener Cards ESP Test (Tauri 2)

All commands run from the `tauri/` folder unless noted. Full details: [`README.md`](README.md).

## Sync web files + version (after every app update)

```bash
cd tauri
./scripts/sync-web.sh          # refreshes src/ and writes ../VERSION into all Tauri fields
```

## Development

```bash
npm install
npm run dev                    # or quick-dev.bat / quick-dev.sh
```

## Production builds

| Target | Command | Artifact (under `src-tauri/target/`) | Published as (in parent folder) |
| --- | --- | --- | --- |
| Windows x86-64 | `npm run build:windows` | `release/zener.exe` | `zener.exe` |
| Windows ARM64 | `npm run build:windows:arm64` | `aarch64-pc-windows-msvc/release/zener.exe` | `zener-arm64.exe` |
| Linux x86-64 | `npm run build:linux` | `release/zener`, `release/bundle/deb/Zener_<ver>_amd64.deb`, `release/bundle/rpm/Zener-<ver>-1.x86_64.rpm` | `zener`, `zener.deb`, `zener.rpm` |
| Linux ARM64 | `npm run build:linux:arm64` | `aarch64-unknown-linux-gnu/release/zener`, `.../bundle/deb/Zener_<ver>_arm64.deb`, `.../bundle/rpm/Zener-<ver>-1.aarch64.rpm` | `zener-arm64`, `zener-arm64.deb`, `zener-arm64.rpm` |
| macOS Intel | `npm run build:macos:x64` | `x86_64-apple-darwin/release/bundle/dmg/Zener_<ver>_x64.dmg` | `zener.dmg` |
| macOS ARM64 | `npm run build:macos:arm64` | `aarch64-apple-darwin/release/bundle/dmg/Zener_<ver>_aarch64.dmg` | `zener-arm64.dmg` |
| macOS native | `npm run build:macos` | `release/bundle/dmg/Zener_<ver>_<arch>.dmg` | copy/rename as above |

Helpers: `quick-build.bat` (Windows x86-64), `quick-build.sh` (macOS/Linux, detects arm64 → `:arm64` script).

## Linux (VPS build container)

```bash
# inside dominos-tauri-build container, project at /work/zener/tauri
npm install
CARGO_BUILD_JOBS=2 npx tauri build --bundles deb,rpm
```

ARM64 cross-build on the x86-64 container: export the sysroot env vars from `README.md` (`CC_aarch64_unknown_linux_gnu`, `CXX_aarch64_unknown_linux_gnu`, `AR_aarch64_unknown_linux_gnu`, `CARGO_TARGET_AARCH64_UNKNOWN_LINUX_GNU_LINKER`, `PKG_CONFIG_ALLOW_CROSS=1`, `PKG_CONFIG_SYSROOT_DIR=/opt/arm64-sysroot`, `PKG_CONFIG_LIBDIR`, `CARGO_TARGET_AARCH64_UNKNOWN_LINUX_GNU_RUSTFLAGS`) and run `npx tauri build --target aarch64-unknown-linux-gnu --bundles deb,rpm`. Run detached with logs and `$?` written to files; shared cargo cache may print `Blocking waiting for file lock on build directory` while sibling builds finish.

## Windows ARM64 without VS ARM64 tools

Set `LIB` to `%LOCALAPPDATA%\cargo-xwin\xwin\{crt\lib\aarch64;sdk\lib\um\aarch64;sdk\lib\ucrt\aarch64}` and `CARGO_TARGET_AARCH64_PC_WINDOWS_MSVC_LINKER` to `...\VC\Tools\MSVC\<version>\bin\Hostx64\x64\link.exe`, then `npm run build:windows:arm64`.

## Version fields synced by `sync-web.sh`

`package.json` · `package-lock.json` · `src-tauri/Cargo.toml` · `src-tauri/Cargo.lock` · `src-tauri/tauri.conf.json` (source: `../VERSION`, currently 1.1.0).

## Requirements

Node.js, Rust (stable), and per-OS prerequisites from `PLATFORM_SETUP.md`: Windows VS C++ Build Tools, macOS Xcode Command Line Tools, Linux `libwebkit2gtk-4.1-dev` + `libgtk-3-dev` + `libayatana-appindicator3-dev` + `librsvg2-dev` + `libxdo-dev` + `libssl-dev` + `build-essential` + `rpm`.
