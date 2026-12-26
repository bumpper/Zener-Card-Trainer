# Cross-Platform Build Instructions — Zener Cards ESP Test

The canonical, up-to-date instructions live in [`README.md`](README.md). Summary for each target:

| Platform | Command | Notes |
| --- | --- | --- |
| Windows x86-64 | `npm run build:windows` | Standalone `zener.exe` (no installer) → `release/zener.exe` → copy to `../zener.exe` |
| Windows ARM64 | `npm run build:windows:arm64` | Standalone `zener.exe` → `aarch64-pc-windows-msvc/release/zener.exe` → copy to `../zener-arm64.exe`; needs VS ARM64 build tools or the `cargo-xwin` fallback in `README.md` |
| Linux x86-64 | `npm run build:linux` | `release/zener`, `release/bundle/deb/Zener_<ver>_amd64.deb`, `release/bundle/rpm/Zener-<ver>-1.x86_64.rpm` → `../zener`, `../zener.deb`, `../zener.rpm` |
| Linux ARM64 | `npm run build:linux:arm64` | `aarch64-unknown-linux-gnu/release/zener`, `.../bundle/deb/Zener_<ver>_arm64.deb`, `.../bundle/rpm/Zener-<ver>-1.aarch64.rpm` → `../zener-arm64`, `../zener-arm64.deb`, `../zener-arm64.rpm` |
| macOS Intel | `npm run build:macos:x64` | `x86_64-apple-darwin/release/bundle/dmg/Zener_<ver>_x64.dmg` → `../zener.dmg` |
| macOS Apple Silicon | `npm run build:macos:arm64` | `aarch64-apple-darwin/release/bundle/dmg/Zener_<ver>_aarch64.dmg` → `../zener-arm64.dmg` |
| macOS native | `npm run build:macos` | Builds `.app` and `.dmg` for the Mac's own architecture |

All paths are relative to `tauri/` and `src-tauri/target/`. Run `npm install` first; run `./scripts/sync-web.sh` after any web-app update so `src/` and the Tauri version fields match `../VERSION`.

- **macOS** builds must be made on a Mac (`rustup target add x86_64-apple-darwin aarch64-apple-darwin`). No placeholder DMG is created in the parent folder until they are built.
- **Linux** builds are produced in the Ubuntu 24.04 build container on the radius VPS (`/work` shared volume, `ubuntu:24.04` with WebKitGTK 4.1, `rpm`, Rust, Node.js). Run long builds detached with a log file and an exit-code file. For ARM64, follow the isolated `/opt/arm64-sysroot` and environment variables in `README.md`.
- **Windows** builds run locally with Visual Studio C++ build tools; the ARM64 target reuses the x64 MSVC linker with ARM64 CRT/SDK libraries from `cargo-xwin` when the VS ARM64 tools are not installed.

Quick helpers: `quick-build.bat` (Windows, x86-64), `quick-build.sh` (macOS/Linux, auto-detects arm64), `quick-dev.bat` / `quick-dev.sh` (dev mode).
