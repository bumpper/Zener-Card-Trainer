# Zener Cards — ESP Trainer

A free, in-browser practice tool built on the classic **Zener card** deck — the five symbols used in the early ESP experiments at Duke University. Predict the next card before you see it, and the app scores every call so you can track your accuracy.

**Live app:** [radius.center/zener/zener.html](https://radius.center/zener/zener.html) · **Help & history:** [radius.center/zener/help.html](https://radius.center/zener/help.html)

Current version: **1.0.1** — see [Version history](#version-history) and the [version badge on the help page](https://radius.center/zener/help.html).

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

## Android app

`zener.apk` is the Zener Cards web app wrapped as an Android Trusted Web Activity, pointing at `https://radius.center/zener/zener.html`. It opens full-screen without browser controls and always shows the live site, so web updates appear in the installed app automatically. The APK's `versionName` mirrors the web app's version (`VERSION`) and its `versionCode` is `major*10000 + minor*100 + patch`.

- Download or sideload: `https://radius.center/zener/zener.apk` — copy it to the phone and tap it, or `adb install zener.apk`.
- Package: `center.radius.zener`; signing certificate SHA-256 is verified through `https://radius.center/.well-known/assetlinks.json`.
- Rebuilt on every release: bump `VERSION`, update the version badge and README, then run the Android build (`zener-android/build-apk.sh`, inside this folder and gitignored), which regenerates the APK as `zener.apk` and copies it into this folder.

## iOS app

`zener.ipa` is the Zener Cards web app wrapped in a `WKWebView` and built from the `zener-ios/` Xcode project (inside this folder, gitignored; `center.radius.zener`, iOS 16+). Apple tooling only runs on macOS, so the IPA is not rebuilt on Windows: run `zener-ios/build-ipa.sh` on a Mac, which reads `VERSION`, builds an unsigned IPA and copies it into this folder as `zener.ipa`. The IPA must then be signed with an Apple developer certificate (Xcode or a sideloading tool) before it can be installed on a device.

## Version history

Versioning is semantic (`MAJOR.MINOR.PATCH`): new features bump the minor version, fixes and housekeeping bump the patch version. `VERSION` is the source of truth. On every update, the same number must be updated in all of these places:

1. `VERSION`
2. The **Current version** line at the top of this README (`Current version: **X.Y.Z**`) and a new row in the [Version history](#version-history) table
3. The version badge at the top of `help.html` and the `app-version` meta tags in `zener.html` and `help.html`
4. The Android `versionName` (via `zener-android/build-apk.sh`, which reads `VERSION`)
5. The iOS `MARKETING_VERSION` / `CURRENT_PROJECT_VERSION` (via `zener-ios/build-ipa.sh`, which reads `VERSION` — run on macOS)

| Version | Date | Changes |
| --- | --- | --- |
| 1.0.0 | 2026-12-23 | First versioned release: help page rewritten (instructions, scoring, history, odds, tips, FAQ) and SEO added to both pages; version tracking (`VERSION`, badge, `app-version` meta); README; PWA manifest and icons; Android APK (`zener.apk`); iOS project and build script (`zener-ios/`); self-host installers (`INSTALL.sh`, `INSTALL.ps1`) |
| 1.0.1 | 2026-12-23 | Housekeeping: `zener-android/` and `zener-ios/` moved inside the app folder and added to `.gitignore`; build scripts and docs updated for the new paths; APK rebuilt |

Version 1.0.0 is the baseline — it accounts for all work done before version tracking was introduced, so there is no earlier numbered release.

## Project files

| File | Purpose |
| --- | --- |
| `zener.html` | The app: cards, controls, scoring |
| `index.html` | Redirect to `zener.html` (served as the folder's index page) |
| `help.html` | Instructions, scoring, background, FAQ, and the version badge at the top |
| `VERSION` | Current app version (semantic `MAJOR.MINOR.PATCH`), read by the release process and mobile builds |
| `manifest.json`, `icons/` | Web app manifest and Android/PWA icons (192, 512, maskable 512) |
| `zener.apk` | Android Trusted Web Activity package of the live app |
| `zener.ipa` | iOS WKWebView package (built from `zener-ios/` on macOS) |
| `zener-android/` | Android build project (local only, gitignored): TWA manifest, keystore, `build-apk.sh` |
| `zener-ios/` | iOS build project (local only, gitignored): `Zener.xcodeproj`, `build-ipa.sh` |
| `INSTALL.sh` | Installer for macOS and Linux |
| `INSTALL.ps1` | Installer for Windows |
| `1-*.png` … `5-*.png` | Card images (shape prefix 1–5, one per color) |
| `favicon.png`, `favicon.ico` | Site icons |

## Deployment

The app is deployed at [radius.center](https://radius.center/zener/zener.html) as static files; pushing to `main` and syncing the folder to the web root is all it takes.

## License

MIT — see [LICENSE](LICENSE).
