# Homebrew Tap for GravityBox

Official Homebrew Cask tap for **[GravityBox](https://github.com/Enzoo404/gravitybox)** (macOS 14+ · Apple Silicon `arm64`).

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
