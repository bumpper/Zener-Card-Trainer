# Platform Setup Guide — Zener Cards ESP Test

How to prepare each OS to build the Tauri 2 desktop app. Full commands and notes: [`README.md`](README.md).

## Windows

- Install **Node.js**, **Rust** (`rustup`, stable `x86_64-pc-windows-msvc`) and **Visual Studio C++ Build Tools** (x64).
- x86-64 build: `npm run build:windows` → standalone `zener.exe`.
- ARM64 build: `rustup target add aarch64-pc-windows-msvc`, install the Visual Studio “C++ ARM64 build tools” component (or use the `cargo-xwin` x64-linker fallback described in `README.md`), then `npm run build:windows:arm64`.

## macOS

- Install **Xcode Command Line Tools**, **Node.js** and **Rust**.
- `rustup target add x86_64-apple-darwin aarch64-apple-darwin`
- `npm run build:macos:x64` (Intel → `zener.dmg`), `npm run build:macos:arm64` (Apple Silicon → `zener-arm64.dmg`), or `npm run build:macos` for the Mac's native architecture.
- macOS builds must be made on a Mac; the DMGs are added to the parent folder once built (no placeholder files).

## Linux (Ubuntu 24.04)

Install the Tauri 2 prerequisites (native x86-64 packages):

```bash
sudo apt-get update
sudo apt-get install -y build-essential curl wget file ca-certificates \
  libssl-dev libwebkit2gtk-4.1-dev libgtk-3-dev libxdo-dev \
  libayatana-appindicator3-dev librsvg2-dev rpm pkg-config
```

Install Node.js and Rust (stable), then `npm install` and `npm run build:linux` → `zener`, `Zener_<ver>_amd64.deb`, `Zener-<ver>-1.x86_64.rpm`.

The published Linux builds are produced inside the persistent Ubuntu 24.04 Docker container `dominos-tauri-build` on the radius VPS (`/root/dominos-tauri-build/work` ↔ `/work`, shared with the other apps' Tauri builds). Run long builds detached with logs and exit-code files.

### Linux ARM64

- Native ARM64 host: same prerequisites as x86-64, `rustup target add aarch64-unknown-linux-gnu`, `npm run build:linux:arm64`.
- Cross-compiling from x86-64 Ubuntu 24.04: install `gcc-aarch64-linux-gnu` and `g++-aarch64-linux-gnu`, extract the ARM64 library closure into `/opt/arm64-sysroot` (never install `:arm64` packages system-wide), create the `aarch64-sysroot-gcc` / `-g++` wrappers and set the pkg-config/linker environment from `README.md`. On the VPS container this sysroot and the wrappers already exist under `/opt/arm64-sysroot` and `/usr/local/bin/`.

## Verify the toolchain

```bash
node --version
npm --version
rustc --version
cargo --version
rustup target list --installed
```
