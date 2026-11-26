# Homebrew tap for Hive

Install the native Hive workspace on an Apple Silicon Mac.

```sh
brew install --cask one-reply/tap/hive-workspace
```

Hive checks for updates through Sparkle. To upgrade with Homebrew, run
`brew upgrade --cask --greedy one-reply/tap/hive-workspace`.

GitHub Actions checks [Hive releases](https://github.com/one-reply/hive/releases)
every 15 minutes. It processes newer stable versions in order and verifies each ZIP
against its published checksum and GitHub asset digest before updating the cask.
Maintainers can also run **Update Hive cask** from the Actions tab.
