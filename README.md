# lquainta/homebrew-tap

Homebrew casks for [RepoHub](https://github.com/lquainta/RepoHub), a macOS dashboard for your local Git repositories.

## Install

```sh
brew install --cask lquainta/tap/repohub
```

RepoHub needs macOS 15 or later. It isn't notarized, so macOS blocks the first launch. Allow it once in **System Settings → Privacy & Security → Open Anyway**, or run:

```sh
xattr -dr com.apple.quarantine /Applications/RepoHub.app
```

## Update and uninstall

```sh
brew upgrade --cask repohub
brew uninstall --cask repohub          # keeps your folders, groups, and settings
brew uninstall --zap --cask repohub    # also removes them and the GitHub sign-in
```

## How the cask is updated

When RepoHub publishes a release, its Release workflow attaches the DMG and then commits the new `version` and `sha256` to [`Casks/repohub.rb`](Casks/repohub.rb). It pushes with a deploy key that has write access to this repository only. The **Audit** workflow checks every change with `brew audit` and `brew style`.
