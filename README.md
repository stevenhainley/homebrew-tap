# sh. industries Homebrew Tap

Official [Homebrew](https://brew.sh) tap for macOS endpoint and network security tools built by [Steven Hainley](https://github.com/stevenhainley) (`sh. industries`).

## Quick Install

```bash
brew tap stevenhainley/tap
brew trust stevenhainley/tap   # Homebrew 7+ third-party cask trust
```

### DuckyGuard 2.2.0 (macOS Menu-Bar App)

Blocks BadUSB and keystroke-injection attacks (Flipper Zero, USB Rubber Ducky, Pico, O.MG) inside a macOS `CGEvent` tap, holds newly connected keyboards before they can type, pins SHA-256 USB descriptor fingerprints, and maintains a tamper-evident SHA-256 hash-chained `audit.jsonl` log.

```bash
brew install --cask stevenhainley/tap/duckyguard
```

### DuckyGuard Headless CLI (`duckyguard-cli`)

Zero-dependency CLI (`duckyguard status`, `devices --export/--import`, `lockdown on|off`, `audit --verify`, `incidents --json`, `export <id> --format ocsf`, `selftest`) using macOS system Python and IOKit:

```bash
brew install stevenhainley/tap/duckyguard-cli
```

### FrameEagle (C++20 Network & Dock Trust Verifier)

Computes a live `0-100` Wi-Fi Trust Score on macOS and Linux using `libpcap` and BSD routing sockets to detect `TunnelVision` (`CVE-2024-3661`, DHCP Option 121 VPN bypass), `mitm6` rogue IPv6 `RDNSS` takeovers, Split-Truth DNS/TLS swaps against pinned DoH, and rogue USB-C Ethernet docks, with OCSF + Wazuh/Sigma output.

```bash
# Formula lands alongside FrameEagle v0.1.0 release at stevenhainley/frameeagle:
# brew install stevenhainley/tap/frameeagle
```

---

## Available Packages

| Package | Type | Version | Arch / OS | Source / Artifact |
| :--- | :--- | :--- | :--- | :--- |
| `duckyguard` | Cask | `2.2.0` | Apple silicon, macOS 26+ | [`stevenhainley/duckyguard`](https://github.com/stevenhainley/duckyguard/releases/tag/v2.2.0) (`DuckyGuard-2.2.0.dmg`) |
| `duckyguard-cli` | Formula | `2.2.0` | macOS (`arm64` / `x86_64`) | [`stevenhainley/duckyguard`](https://github.com/stevenhainley/duckyguard/releases/tag/v2.2.0) (`v2.2.0.tar.gz`) |
| `frameeagle` | Formula *(slot ready)* | `0.1.0` | macOS & Linux (`C++20`) | `stevenhainley/frameeagle` *(pending `v0.1.0` tag)* |

---

## Transparency & First-Run Notes (`DuckyGuard.app`)

`DuckyGuard-2.2.0.dmg` is reproducibly built from [`packaging/build.sh`](https://github.com/stevenhainley/duckyguard/blob/main/packaging/build.sh) and **ad-hoc signed** (not Apple-notarized yet).

1. **SHA-256 Verification:** Homebrew verifies the release DMG against `eecdc382443261e197033eb3d0129f5d3f8698adb3e1d357a0e1a64cf339ff51` before staging.
2. **Gatekeeper First Launch:** The cask clears the browser quarantine attribute on install. If macOS still asks to verify the bundle on first launch, open **System Settings -> Privacy & Security -> Security** and click **Open Anyway**.
3. **Permissions:** Grant **Input Monitoring** (keystroke timing observation; raw text is retained only for blocked bursts) and **Accessibility** (`CGEvent` tap blocking and new-keyboard holds).
4. **Self-Verification:** Click the menu-bar icon and choose **Run safe test** to confirm live blocking in under 5 seconds without pressing Return or running commands.

## License

MIT License. Copyright (c) 2026 Steven Hainley (`sh. industries`).
