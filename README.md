# Zener Cards — ESP Trainer

A free, in-browser practice tool built on the classic **Zener card** deck — the five symbols used in the early ESP experiments at Duke University. Predict the next card before you see it, and the app scores every call so you can track your accuracy.

**Live app:** [radius.center/zener/zener.html](https://radius.center/zener/zener.html) · **Help & history:** [radius.center/zener/help.html](https://radius.center/zener/help.html)

Current version: **1.2.0** — see [Version history](#version-history) and the [version badge on the help page](https://radius.center/zener/help.html).

| Circle | Plus | Waves | Square | Star |
|:---:|:---:|:---:|:---:|:---:|
| ◯ | ✚ | 〰 | ▢ | ☆ |

## Features

- **35 possible cards** — the five classic shapes in seven pen colors (black, purple, blue, green, yellow, orange, red)
- **Instant scoring** — 2 points when shape and color both match, 1 point for one match, 0 for none
- **Running accuracy** — a live *Correct / Total (percentage)* counter
- **Light & dark mode** — remembered between visits, shared with the help page
- **Touch-friendly** — enlarged controls and full-width card images on phones and tablets
- **No build step** — plain HTML, CSS, and JavaScript; runs from `file://` or any static host
- **No account, no tracking** — everything runs locally in the browser; nothing is sent to a server
- **Android app** — `zener.apk` packages the live site as a Trusted Web Activity (see [Android app](#android-app))
- **iOS app** — `zener-ios/` holds a WKWebView Xcode project that builds `zener.ipa` on a Mac (see [iOS app](#ios-app))
- **Desktop app** — the `tauri/` folder builds a Tauri 2 native app for Windows (standalone `zener.exe` / `zener-arm64.exe`), Linux (`zener`, `zener.deb`, `zener.rpm` and ARM64 equivalents) and macOS, with the web files embedded so it runs offline (see [Desktop app](#desktop-app))
- **Self-host installer** — `INSTALL.sh` (macOS/Linux) and `INSTALL.ps1` (Windows) fetch the latest version from GitHub into a local web server

## How to use it

1. **Choose the shape** you expect: Circle, Plus, Waves, Square, or Star.
2. **Choose the color** you expect: Black, Purple, Blue, Green, Yellow, Orange, or Red.
3. **Press Reveal.** A card is drawn at random, shown on screen, and your guess is scored immediately.
4. **Press New** to clear the card and selections, then make your next call. The button alternates between *Reveal* and *New* after every draw.

> Decide before you look — the score is recorded the instant you press *Reveal*, and an empty guess counts as a miss.

## Scoring

| Your guess | Points |
|---|---|
| Shape **and** color both match | 2 |
| Only one of them matches | 1 |
| Neither matches | 0 |

Because one round can earn up to 2 points while the total counts rounds, the percentage can pass 100% — a 100% score simply means one point per card on average. Counters reset when the page reloads; only your light/dark preference is saved.

## The odds

| If you are only guessing… | Chance per card |
|---|---|
| Shape is correct | 1 in 5 (20%) |
| Color is correct | 1 in 7 (≈14.3%) |
| Shape **and** color are correct | 1 in 35 (≈2.9%) |
| Expected score | ≈0.34 points per card (≈34 points per 100 cards) |

Short streaks above or below that are statistical noise, not a change in ability.

## Background

Zener cards were designed in the early 1930s by psychologist **Karl Zener** for parapsychologist **J. B. Rhine** at Duke University. The original deck has **25 cards** built from five symbols — circle, cross (plus), three wavy lines, square, and star — each appearing five times, replacing hand-drawn cards so ESP tests could be repeated with a standardized deck. In the classic experiment a "sender" looks at one card at a time while a "receiver" names the symbol; consistently beating chance was read as evidence of telepathy. The same test opens the 1984 film *Ghostbusters*.

This app keeps the five shapes but adds seven colors (35 cards). The optional **Straight / Curved** pattern choices are cosmetic and do not affect scoring.

## A word of honesty

Careful laboratory work over nearly a century has not produced reliable evidence that Zener cards measure psychic ability. Randomness, selective memory, and streaks are expected — enjoy the app as a mindfulness or intuition game, not as proof of anything.

## Run it locally

No build step or server is required — it is plain HTML, CSS, and JavaScript.

```text
open zener.html
```

If you prefer to serve it locally:

```sh
python -m http.server 8000
# then visit http://localhost:8000/zener.html
```

## Install it on your own web server

Zener Cards is static HTML and JavaScript: it needs **no Node.js, PHP, or database** — only **Git** (to fetch the app from GitHub) and a **web server** (Apache, Nginx, or IIS on Windows).

Two installers are included because Windows and Unix systems do not share a built-in scripting runtime — there is no single script that runs out of the box on all three:

| OS | Script | Run it with |
| --- | --- | --- |
| Windows | `INSTALL.ps1` | PowerShell (as Administrator, so IIS and `C:\inetpub` can be written): `powershell -ExecutionPolicy Bypass -File .\INSTALL.ps1` |
| macOS | `INSTALL.sh` | Terminal: `./INSTALL.sh` (or `bash INSTALL.sh`) |
| Linux | `INSTALL.sh` | Terminal: `./INSTALL.sh` (or `sudo bash INSTALL.sh`) |

Each script:

1. Detects the operating system and package manager (apt, dnf, yum, pacman, zypper, Homebrew, winget/Chocolatey, IIS on Windows).
2. Checks the pre-requirements — Git and a web server (Apache or Nginx on macOS/Linux, IIS on Windows).
3. If something is missing, explains that it is needed and asks before installing the latest stable version. If it is already installed, checks whether a newer stable version is available and asks whether you would like to upgrade — the upgrade is optional.
4. Clones the latest version of the app from `https://github.com/bumpper/Zener-Card-Trainer.git` and copies it into the web server's document root in a folder named `zener`, e.g. `/var/www/html/zener`, `/Library/WebServer/Documents/zener`, or `C:\inetpub\wwwroot\zener`.
5. Prints the installed version, folder, URL (`http://localhost/zener/`), help page and Android APK link when finished.

Options: `--yes` / `-Yes` accept the prompts non-interactively, `--dry-run` / `-DryRun` show what would happen without changing anything, and `--webroot DIR` / `-WebRoot DIR` override the detected document root. `INSTALL.sh` also accepts `--server apache|nginx`.

## Domain portability, frames and CORS

The app has no hard-coded domain. At load, each page works out the folder it was served from (`new URL('./', window.location.href)`), publishes it as `window.ZENER_BASE_URL` (with the page's own address as `window.ZENER_PAGE_URL`), and uses it to absolutise its canonical link, `hreflang` alternate, Open Graph / Twitter card URLs and JSON-LD structured data. Everything else — images, the manifest, the `DEMO.html` iframe wrapper, links between pages — is already relative, so the same folder works at `https://any-domain.example/zener/`, at the root of a domain, or on `http://localhost`.

To host it under another domain, upload the folder next to `zener.html` (keeping `index.html`, `zener.html`, `help.html`, `manifest.json`, `favicon.*`, `icons/`, `1-*.png` … `5-*.png`, `zener.apk`, `.htaccess` and — if wanted — the desktop builds). Do **not** upload `zener-android/`, `zener-ios/`, `tauri/node_modules/`, `tauri/src-tauri/target/`, `tauri/src-tauri/gen/`, `.git/`, `.vs/` or `help_files/`; if the whole working directory is uploaded anyway, `.htaccess` returns 403 for those paths.

**Allowed embedding domains.** On Apache (with `AllowOverride All`), the folder's `.htaccess`:

- replaces the site-wide `X-Frame-Options` and sets `Content-Security-Policy: frame-ancestors` to `'self'` plus these domains (each scheme and `www.` variant where the domain has a single dot):

  `allacesllc.com`, `bumpper.com`, `bumpper.net`, `dneiderhiser.biz`, `dneiderhiser.com`, `dneiderhiser.me`, `hiddenministries.com`, `radius.center`, `statesmeninvestments.com`, `statesmenrealty.com`, `store.hiddenministries.com`

- echoes `Access-Control-Allow-Origin` for requests whose `Origin` is one of those domains, with `Access-Control-Allow-Methods: GET, HEAD, OPTIONS`, `Access-Control-Allow-Headers: Range, If-None-Match, If-Modified-Since`, `Access-Control-Expose-Headers: Content-Length, Content-Range, ETag`, `Access-Control-Max-Age: 86400` and `Vary: Origin`; preflight `OPTIONS` requests from an allowed origin get `204`. Requests from other origins, or with no `Origin`, receive no CORS headers.
- sets `Cross-Origin-Resource-Policy: cross-origin` so the files can be used by any embedding page.

All of this is relative to the folder, so `.htaccess` keeps working on any Apache domain and any subfolder; on Nginx or IIS it is ignored (configure `frame-ancestors` and `Access-Control-Allow-Origin` in the server config there instead).

**Embedding on another domain.** Put an iframe on any page of an allowed domain:

```html
<iframe src="https://radius.center/zener/zener.html"
        title="Zener Cards"
        style="display:block;width:100%;height:100vh;border:0"
        allowfullscreen></iframe>
```

The framed app loads all of its own assets from its own origin, while the domain in the browser's address bar is the embedding page's. To instead host the app itself on another domain, point the iframe at that domain's copy (e.g. `https://bumpper.com/zener/zener.html`). `DEMO.html` is the same full-screen iframe wrapper using a relative `src`, so it works at whichever domain or folder it is uploaded to.

**Native wrappers are the exception.** The Android TWA (`zener.apk`) and the iOS project both target `https://radius.center/zener/` as their start URL — a TWA cannot follow a domain change without changing its Digital Asset Links host. The web app itself, and the desktop builds, are not tied to any domain.

## Android app

`zener.apk` is the Zener Cards web app wrapped as an Android Trusted Web Activity, pointing at `https://radius.center/zener/zener.html`. It opens full-screen without browser controls and always shows the live site, so web updates appear in the installed app automatically. The APK's `versionName` mirrors the web app's version (`VERSION`) and its `versionCode` is `major*10000 + minor*100 + patch`.

- Download or sideload: `https://radius.center/zener/zener.apk` — copy it to the phone and tap it, or `adb install zener.apk`.
- Package: `center.radius.zener`; signing certificate SHA-256 is verified through `https://radius.center/.well-known/assetlinks.json`.
- Rebuilt on every release: bump `VERSION`, update the version badge and README, then run the Android build (`zener-android/build-apk.sh`, inside this folder and gitignored), which regenerates the APK as `zener.apk` and copies it into this folder.

## iOS app

`zener.ipa` is the Zener Cards web app wrapped in a `WKWebView` and built from the `zener-ios/` Xcode project (inside this folder, gitignored; `center.radius.zener`, iOS 16+). Apple tooling only runs on macOS, so the IPA is not rebuilt on Windows: run `zener-ios/build-ipa.sh` on a Mac, which reads `VERSION`, builds an unsigned IPA and copies it into this folder as `zener.ipa`. The IPA must then be signed with an Apple developer certificate (Xcode or a sideloading tool) before it can be installed on a device.

## Desktop app

The `tauri/` folder contains a [Tauri 2](https://tauri.app/) desktop wrapper (Tauri CLI 2.13.1, the latest stable) for Zener Cards. The web app is plain HTML, CSS and JavaScript with no server dependency, so the current web files are embedded into the binary (`tauri/src/` is a refreshed copy of this folder's runtime files, synced with `tauri/scripts/sync-web.sh`). The desktop app runs offline and works the same as the web page. Its version fields stay in sync with `VERSION` (currently 1.2.0).

Builds are saved in this folder, the same directory as `index.html`, and are versioned with the app:

| File | Platform | Use |
| --- | --- | --- |
| `zener.exe` | Windows x86-64 | Standalone executable — double-click to run (no installer or extra DLLs needed; uses the WebView2 runtime built into Windows 10/11) |
| `zener-arm64.exe` | Windows ARM64 | Standalone executable for Windows on Arm — same app, no installer needed |
| `zener.deb` | Debian / Ubuntu x86-64 | `sudo apt install ./zener.deb` |
| `zener.rpm` | Fedora / RHEL x86-64 | `sudo dnf install ./zener.rpm` |
| `zener` | Linux x86-64 | Standalone executable: `chmod +x zener && ./zener` (expects `libwebkit2gtk-4.1` installed) |
| `zener-arm64.deb` | Debian / Ubuntu ARM64 | `sudo apt install ./zener-arm64.deb` |
| `zener-arm64.rpm` | Fedora / RHEL ARM64 | `sudo dnf install ./zener-arm64.rpm` |
| `zener-arm64` | Linux ARM64 (aarch64) | Standalone executable: `chmod +x zener-arm64 && ./zener-arm64` (expects `libwebkit2gtk-4.1` installed) |

The `.deb` and `.rpm` packages pull in the WebKitGTK 4.1 web view they need.

macOS builds are not published yet — they are made on a Mac and saved directly as `zener.dmg` (Intel) and `zener-arm64.dmg` (Apple Silicon). No placeholder file is created in this folder while they are pending.

Tauri compiles for one OS and architecture at a time, so each build needs its own run (the same `tauri/` project builds for all platforms):

- **Windows (x86-64):** `cd tauri && npm install && npm run build:windows` — produces the standalone `zener.exe` in `tauri/src-tauri/target/release/`; copy it to this folder.
- **Windows (ARM64):** install the “C++ ARM64 build tools” component in Visual Studio Installer, then `rustup target add aarch64-pc-windows-msvc`, `cd tauri && npm install && npm run build:windows:arm64` — produces `zener.exe` in `tauri/src-tauri/target/aarch64-pc-windows-msvc/release/`; copy it here as `zener-arm64.exe`. If the Visual Studio ARM64 tools are unavailable, [`tauri/README.md`](tauri/README.md) documents building with the x64 MSVC linker plus ARM64 CRT/SDK libraries from `cargo-xwin`.
- **Linux (x86-64):** install the Tauri prerequisites (`libwebkit2gtk-4.1-dev`, `libgtk-3-dev`, `libayatana-appindicator3-dev`, `librsvg2-dev`, `libxdo-dev`, `libssl-dev`, `build-essential`, `rpm`) plus Rust and Node.js, then run `cd tauri && npm install && npm run build:linux` — produces `.deb`, `.rpm` and the raw binary.
- **Linux (ARM64):** on a native ARM64 Linux host, install the same prerequisites as x86-64, run `rustup target add aarch64-unknown-linux-gnu`, then `cd tauri && npm install && npm run build:linux:arm64`. To cross-compile from Ubuntu 24.04 x86-64, install `gcc-aarch64-linux-gnu` and `g++-aarch64-linux-gnu`, prepare an isolated ARM64 sysroot under `/opt/arm64-sysroot` (ARM64 libraries downloaded and extracted there; never `apt-get install ...:arm64` system-wide, as that replaces amd64 development packages and can break the host), then run `npm run build:linux:arm64` with the sysroot compiler wrappers and pkg-config environment documented in [`tauri/README.md`](tauri/README.md). Outputs under `tauri/src-tauri/target/aarch64-unknown-linux-gnu/release/`: `zener`, `bundle/deb/Zener_<version>_arm64.deb`, `bundle/rpm/Zener-<version>-1.aarch64.rpm`; copy them here as `zener-arm64`, `zener-arm64.deb`, `zener-arm64.rpm`.
- **macOS:** on a Mac, `cd tauri && rustup target add x86_64-apple-darwin aarch64-apple-darwin && npm install`, then `npm run build:macos:x64` (Intel → save as `zener.dmg`), `npm run build:macos:arm64` (Apple Silicon → save as `zener-arm64.dmg`), or `npm run build:macos` for the Mac's native architecture. Each produces `.app` and `.dmg` under `tauri/src-tauri/target/<target>/release/bundle/` (or `target/release/bundle/` for the native `build:macos` script).

Build output goes to `tauri/src-tauri/target/<target>/release/bundle/` and the raw binary to `tauri/src-tauri/target/<target>/release/` (without `--target`, `target/release/`). Tauri names the raw binary after the Cargo package (`zener` / `zener.exe`) and its packages `Zener_…`; the copies published here are named after this folder with the platform extension, with `-arm64` appended for ARM64 builds — `zener.exe` / `zener-arm64.exe` (Windows), `zener`, `zener.deb`, `zener.rpm` (Linux x86-64), `zener-arm64`, `zener-arm64.deb`, `zener-arm64.rpm` (Linux ARM64), and `zener.dmg` / `zener-arm64.dmg` (macOS, once built). The Linux builds are produced on the Ubuntu 24.04 build container on the VPS via `tauri/scripts/build-linux-vps.sh`, which copies the rebuilt binaries and packages back into this folder on future updates.

**Keeping desktop builds in sync:** on every web-app update, bump `VERSION`, run `tauri/scripts/sync-web.sh` to refresh `tauri/src/` and sync all Tauri version fields (`package.json`, `package-lock.json`, `src-tauri/Cargo.toml`, `src-tauri/Cargo.lock`, `src-tauri/tauri.conf.json`), then rebuild the Windows and Linux desktop builds (x86-64 and ARM64) so they stay in sync with the web app and replace the files in this folder. macOS builds remain pending until built on a Mac; do not create a placeholder file for them. See [`tauri/README.md`](tauri/README.md) for details.

## Version history

Versioning is semantic (`MAJOR.MINOR.PATCH`): new features bump the minor version, fixes and housekeeping bump the patch version. `VERSION` is the source of truth. On every update, the same number must be updated in all of these places:

1. `VERSION`
2. The **Current version** line at the top of this README (`Current version: **X.Y.Z**`) and a new row in the [Version history](#version-history) table
3. The version badge at the top of `help.html` and the `app-version` meta tags in `zener.html` and `help.html`
4. The Android `versionName` (via `zener-android/build-apk.sh`, which reads `VERSION`)
5. The iOS `MARKETING_VERSION` / `CURRENT_PROJECT_VERSION` (via `zener-ios/build-ipa.sh`, which reads `VERSION` — run on macOS)
6. The desktop app: run `tauri/scripts/sync-web.sh` (refreshes `tauri/src/` and syncs `package.json`, `package-lock.json`, `src-tauri/Cargo.toml`, `src-tauri/Cargo.lock`, `src-tauri/tauri.conf.json`), then rebuild the Windows and Linux builds (x86-64 and ARM64) and replace `zener.exe`, `zener-arm64.exe`, `zener`, `zener.deb`, `zener.rpm`, `zener-arm64`, `zener-arm64.deb`, `zener-arm64.rpm` in this folder (macOS builds are made on a Mac)

| Version | Date | Changes |
| --- | --- | --- |
| 1.0.0 | 2026-12-23 | First versioned release: help page rewritten (instructions, scoring, history, odds, tips, FAQ) and SEO added to both pages; version tracking (`VERSION`, badge, `app-version` meta); README; PWA manifest and icons; Android APK (`zener.apk`); iOS project and build script (`zener-ios/`); self-host installers (`INSTALL.sh`, `INSTALL.ps1`) |
| 1.0.1 | 2026-12-23 | Housekeeping: `zener-android/` and `zener-ios/` moved inside the app folder and added to `.gitignore`; build scripts and docs updated for the new paths; APK rebuilt |
| 1.1.0 | 2026-12-25 | Desktop app: `tauri/` refreshed with the current web files and Tauri 2.13.1 (CLI, `tauri`, `tauri-build` 2.8.1); Tauri version fields synced to `VERSION` via `tauri/scripts/sync-web.sh`; standalone Windows `zener.exe` and `zener-arm64.exe`; Linux `zener`, `zener.deb`, `zener.rpm`, `zener-arm64`, `zener-arm64.deb`, `zener-arm64.rpm` saved in this folder; ARM64 instructions for Windows, Linux and macOS; desktop builds refreshed on every app update |
| 1.2.0 | 2026-12-31 | Domain-portable: runtime base URL derived from the hosting domain and every link, social card and structured-data URL relative; `.htaccess` with `frame-ancestors` and CORS allowlist for the 11 embedding domains (with `www.` variants), preflight, and blocks for local-only folders and files; rebuilt the Android APK and Windows and Linux desktop builds |

Version 1.0.0 is the baseline — it accounts for all work done before version tracking was introduced, so there is no earlier numbered release.

## Project files

| File | Purpose |
| --- | --- |
| `zener.html` | The app: cards, controls, scoring |
| `index.html` | Redirect to `zener.html` (served as the folder's index page) |
| `help.html` | Instructions, scoring, background, FAQ, and the version badge at the top |
| `VERSION` | Current app version (semantic `MAJOR.MINOR.PATCH`), read by the release process and mobile builds |
| `manifest.json`, `icons/` | Web app manifest and Android/PWA icons (192, 512, maskable 512) |
| `.htaccess` | Apache rules that travel with the folder: `frame-ancestors` and CORS allowlist for the embedding domains, preflight handling, and blocks for local-only folders and files. Ignored by other web servers |
| `zener.apk` | Android Trusted Web Activity package of the live app |
| `zener.ipa` | iOS WKWebView package (built from `zener-ios/` on macOS) |
| `zener-android/` | Android build project (local only, gitignored): TWA manifest, keystore, `build-apk.sh` |
| `zener-ios/` | iOS build project (local only, gitignored): `Zener.xcodeproj`, `build-ipa.sh` |
| `zener.exe`, `zener-arm64.exe` | Desktop apps for Windows x86-64 and Windows ARM64 (standalone executables) |
| `zener`, `zener.deb`, `zener.rpm` | Desktop app for Linux x86-64 (standalone executable, Debian/Ubuntu and Fedora/RHEL packages) |
| `zener-arm64`, `zener-arm64.deb`, `zener-arm64.rpm` | Desktop app for Linux ARM64 (standalone executable, Debian/Ubuntu and Fedora/RHEL packages) |
| `zener.dmg`, `zener-arm64.dmg` | Desktop apps for macOS Intel / Apple Silicon — built on a Mac and added when ready |
| `tauri/` | Tauri 2 desktop project: `src/` (refreshed web files), `src-tauri/`, `scripts/sync-web.sh`, build config |
| `INSTALL.sh` | Installer for macOS and Linux |
| `INSTALL.ps1` | Installer for Windows |
| `1-*.png` … `5-*.png` | Card images (shape prefix 1–5, one per color) |
| `favicon.png`, `favicon.ico` | Site icons |

## Deployment

The app is deployed at [radius.center](https://radius.center/zener/zener.html) as static files; pushing to `main` and syncing the folder to the web root is all it takes. The folder's `.htaccess` carries the frame-ancestors and CORS rules, so an Apache server with `AllowOverride All` picks them up as soon as it is uploaded; the same folder works at any other domain or subfolder.

## License

MIT — see [LICENSE](LICENSE).
