# Getting Started — Zener Cards ESP Test

Welcome to the Zener Cards ESP Test desktop project (Tauri 2).

## Quick start

### Development

1. Install Node.js and Rust (<https://rustup.rs/>).
2. In this folder run `npm install`.
3. Run `npm run dev` (or double-click `quick-dev.bat`, or `./quick-dev.sh` on macOS/Linux). A window titled “Zener Cards ESP Test” opens.

### Production build

- **Windows x86-64:** double-click `quick-build.bat` or run `npm run build:windows` → `src-tauri/target/release/zener.exe`; copy to `..\zener.exe`.
- **Windows ARM64:** `npm run build:windows:arm64` → `src-tauri/target/aarch64-pc-windows-msvc/release/zener.exe`; copy to `..\zener-arm64.exe`.
- **Linux / macOS:** run `./quick-build.sh` (auto-detects arm64) or the matching `npm run build:linux`, `build:linux:arm64`, `build:macos`, `build:macos:x64`, `build:macos:arm64`.

All final files are saved in the parent folder, next to `index.html`: `zener.exe`, `zener-arm64.exe`, `zener`, `zener.deb`, `zener.rpm`, `zener-arm64`, `zener-arm64.deb`, `zener-arm64.rpm` (and `zener.dmg` / `zener-arm64.dmg` once built on a Mac — no placeholder files).

## How it works

The parent folder's web app (`index.html`, `zener.html`, `help.html`, card PNGs, icons, `manifest.json`, `VERSION`, `LICENSE`) is copied into `src/` and embedded into the binary by Tauri — the desktop app runs offline and works the same as the web page.

## Keeping builds in sync

After any web-app change: bump `../VERSION`, run `./scripts/sync-web.sh` (refreshes `src/` and updates all Tauri version fields), then rebuild the Windows and Linux builds (x86-64 and ARM64).

## What you need

- Node.js (with npm)
- Rust stable + a C/C++ linker for your OS:
  - **Windows:** Visual Studio C++ Build Tools (x64); ARM64 build needs VS “C++ ARM64 build tools” or the `cargo-xwin` fallback
  - **macOS:** Xcode Command Line Tools
  - **Linux:** `libwebkit2gtk-4.1-dev`, `libgtk-3-dev`, `libayatana-appindicator3-dev`, `librsvg2-dev`, `libxdo-dev`, `libssl-dev`, `build-essential`, `rpm`

Full instructions: [`README.md`](README.md). Web app help: `../help.html`.
