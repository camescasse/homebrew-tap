# homebrew-tap

Official Homebrew tap for [aws-vpn-cli](https://github.com/camescasse/aws-vpn-cli) — a standalone, zero-dependency AWS Client VPN CLI, root daemon, and native macOS SwiftUI Menu Bar app.

## Install

### CLI & Daemon (macOS and Linux)

```bash
brew install camescasse/tap/aws-vpn-cli

# Start the privileged background daemon (macOS)
sudo brew services start aws-vpn-cli
# or install the LaunchDaemon directly:
sudo aws-vpn-cli service install --group staff
```

### macOS Menu Bar App (signed & notarized)

```bash
brew install --cask camescasse/tap/aws-vpn-menubar
```

## Upgrade

```bash
brew update
brew upgrade camescasse/tap/aws-vpn-cli
brew upgrade --cask camescasse/tap/aws-vpn-menubar
```
