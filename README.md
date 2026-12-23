# Homebrew tap for Sonorus

[Sonorus](https://github.com/DaffaJatmiko/sonorus) shows synced lyrics for Spotify and Apple Music on your Mac. No login, no account.

## Install

```sh
brew install --cask daffajatmiko/sonorus/sonorus
```

The first time you open it, macOS blocks it because it isn't signed by Apple. Go to **System Settings → Privacy & Security**, scroll down and click **Open Anyway**. You only do this once.

Needs an Apple silicon Mac (M1 or newer) with macOS 26 Tahoe or later.

## Update

```sh
brew upgrade --cask sonorus
```

## Uninstall

```sh
brew uninstall --cask sonorus
```

Add `--zap` to also remove saved lyrics and settings.
