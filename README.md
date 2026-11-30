# Homebrew Tap for GravityBox

Official Homebrew Cask tap for **[GravityBox](https://github.com/Enzoo404/gravitybox)** (macOS 14+ · Apple Silicon `arm64`) — zero-patch local companion for Google Antigravity featuring an In-IDE Telemetry HUD, bilingual English/Chinese UI, 5h/weekly quotas, API cost analytics, safe account switching, and no-TUN proxy forwarding.

## Install

```bash
brew install --cask enzoo404/tap/gravitybox
xattr -cr /Applications/GravityBox.app
```

> Open-source builds are currently ad-hoc signed (not Apple-notarized). Running `xattr -cr /Applications/GravityBox.app` once clears macOS Gatekeeper quarantine after installation or upgrade.

## Upgrade & Uninstall

```bash
# Upgrade (preserves accounts and usage ledger)
brew upgrade --cask gravitybox

# Uninstall (keeps local data in ~/Library/Application Support/GravityBox)
brew uninstall --cask gravitybox

# Uninstall and remove all local data
brew uninstall --cask --zap gravitybox
```

Intel (`x86_64`) Macs are not covered by prebuilt releases; build from source in the [main repository](https://github.com/Enzoo404/gravitybox#architecture--build).

## Links

- Project Homepage & Screenshots: https://github.com/Enzoo404/gravitybox
- Chinese Docs (简体中文): https://github.com/Enzoo404/gravitybox/blob/main/README_ZH.md
- Releases & SHA-256 Checksums: https://github.com/Enzoo404/gravitybox/releases
- Bug Reports & Feature Requests: https://github.com/Enzoo404/gravitybox/issues
