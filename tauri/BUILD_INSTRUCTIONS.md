# Build Instructions — Zener Cards ESP Test (Tauri 2)

The canonical, up-to-date instructions live in [`README.md`](README.md). This file is a short overview.

## Prerequisites

- **Node.js** and **Rust** (stable, via <https://rustup.rs/>)
- **Windows:** Visual Studio C++ Build Tools (x64); for the ARM64 build the Visual Studio “C++ ARM64 build tools” component or the `cargo-xwin` fallback described in `README.md`
- **macOS:** Xcode Command Line Tools
- **Linux (Ubuntu 24.04):** `build-essential`, `curl`, `wget`, `file`, `ca-certificates`, `libssl-dev`, `libwebkit2gtk-4.1-dev`, `libgtk-3-dev`, `libxdo-dev`, `libayatana-appindicator3-dev`, `librsvg2-dev`, `rpm`, `nodejs`, `npm`, `git`, `pkg-config` (Tauri 2 uses WebKitGTK **4.1**, not 4.0)
- **Linux ARM64 cross-build:** `gcc-aarch64-linux-gnu`, `g++-aarch64-linux-gnu` and the isolated `/opt/arm64-sysroot` described in `README.md`

## Quick build

```bash
cd tauri
npm install
```

| Platform | Command | Output (under `src-tauri/target/`) | Copy to parent folder as |
| --- | --- | --- | --- |
| Windows x86-64 | `npm run build:windows` | `release/zener.exe` | `zener.exe` |
| Windows ARM64 | `npm run build:windows:arm64` | `aarch64-pc-windows-msvc/release/zener.exe` | `zener-arm64.exe` |
| Linux x86-64 | `npm run build:linux` | `release/zener`, `release/bundle/deb/Zener_<ver>_amd64.deb`, `release/bundle/rpm/Zener-<ver>-1.x86_64.rpm` | `zener`, `zener.deb`, `zener.rpm` |
| Linux ARM64 | `npm run build:linux:arm64` | `aarch64-unknown-linux-gnu/release/zener`, `.../bundle/deb/Zener_<ver>_arm64.deb`, `.../bundle/rpm/Zener-<ver>-1.aarch64.rpm` | `zener-arm64`, `zener-arm64.deb`, `zener-arm64.rpm` |
| macOS Intel | `npm run build:macos:x64` | `x86_64-apple-darwin/release/bundle/dmg/Zener_<ver>_x64.dmg` | `zener.dmg` |
| macOS Apple Silicon | `npm run build:macos:arm64` | `aarch64-apple-darwin/release/bundle/dmg/Zener_<ver>_aarch64.dmg` | `zener-arm64.dmg` |

`quick-build.bat` (Windows) and `quick-build.sh` (macOS/Linux, detects `uname -m`) wrap the matching command. `npm run build` without a suffix builds the current machine's default targets (`targets: "all"`).

## Sync rule

The web files are embedded into the binary from `src/`. On every app update bump `../VERSION`, run `./scripts/sync-web.sh` to refresh `src/` and all Tauri version fields, then rebuild the Windows and Linux builds (x86-64 and ARM64). macOS builds are made on a Mac; no placeholder files are created.

## Version

The version is synced from `../VERSION` (currently 1.1.0) into `package.json`, `package-lock.json`, `src-tauri/Cargo.toml`, `src-tauri/Cargo.lock` and `src-tauri/tauri.conf.json`.
