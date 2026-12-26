# Cross-Platform Summary — Zener Cards ESP Test

Zener Cards is a Tauri 2 desktop app (CLI `@tauri-apps/cli` 2.13.1, crates `tauri` 2.13.1 / `tauri-build` 2.8.1 / `tauri-plugin-shell` 2.6.0). The current web files are embedded from `src/` (`frontendDist: "../src"`), so the app runs offline.

## Version

`../VERSION` (currently 1.1.0) is the source of truth. `scripts/sync-web.sh` copies the runtime web files into `src/` and writes the version into `package.json`, `package-lock.json`, `src-tauri/Cargo.toml`, `src-tauri/Cargo.lock` and `src-tauri/tauri.conf.json`.

## Build scripts (package.json)

| Script | Command | Output |
| --- | --- | --- |
| `build:windows` | `tauri build --no-bundle` | standalone `zener.exe` in `target/release/` |
| `build:windows:arm64` | `tauri build --no-bundle --target aarch64-pc-windows-msvc` | standalone `zener.exe` in `target/aarch64-pc-windows-msvc/release/` |
| `build:linux` | `tauri build --bundles deb,rpm` | `zener` binary + `Zener_<ver>_amd64.deb` + `Zener-<ver>-1.x86_64.rpm` |
| `build:linux:arm64` | `tauri build --target aarch64-unknown-linux-gnu --bundles deb,rpm` | `zener` binary + `Zener_<ver>_arm64.deb` + `Zener-<ver>-1.aarch64.rpm` under `target/aarch64-unknown-linux-gnu/release/` |
| `build:macos` | `tauri build --bundles app,dmg` | `.app` + `.dmg` for the Mac's architecture |
| `build:macos:x64` | `tauri build --target x86_64-apple-darwin --bundles app,dmg` | Intel `.app` + `.dmg` |
| `build:macos:arm64` | `tauri build --target aarch64-apple-darwin --bundles app,dmg` | Apple Silicon `.app` + `.dmg` |

## Published file names (parent folder, next to index.html)

x86-64 builds have no OS/arch suffix; ARM64 builds add `-arm64`:

- Windows: `zener.exe`, `zener-arm64.exe`
- Linux x86-64: `zener`, `zener.deb`, `zener.rpm`
- Linux ARM64: `zener-arm64`, `zener-arm64.deb`, `zener-arm64.rpm`
- macOS (built on a Mac): `zener.dmg` (Intel), `zener-arm64.dmg` (Apple Silicon) — no placeholder files while pending

## Helpers

- `quick-build.bat` — Windows x86-64 standalone exe (`npm run build:windows`)
- `quick-build.sh` — macOS/Linux; detects arm64 vs x86_64 and runs the matching script
- `quick-dev.bat` / `quick-dev.sh` — `npm run dev`
- `scripts/sync-web.sh` — refresh `src/` and sync all version fields from `../VERSION`

Full details, prerequisites and the Linux ARM64 cross-compile environment: [`README.md`](README.md).
