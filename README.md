# Hashmark Homebrew tap

```sh
brew install --cask shipyard-media/tap/hashmark
```

Installs [Hashmark](https://hashmarkmd.com), the free, open source Markdown editor for Mac, together with
the `hashmark` command. The cask uses the signed and notarized download from
[GitHub Releases](https://github.com/shipyard-media/hashmark/releases).

Update with `brew upgrade --cask hashmark`. Uninstall with `brew uninstall --cask hashmark`.

The cask is updated automatically when a new version of Hashmark is released.

## exeat

```sh
brew install shipyard-media/tap/exeat          # the exeat command
brew install --cask shipyard-media/tap/exeat   # the menu bar app
```

Installs [exeat](https://github.com/shipyard-media/exeat), the free, open source sandbox for AI coding agents.
The formula and cask point at the v0.1.0 GitHub release, which isn't published yet. Their sha256 values are
placeholders until `packaging/homebrew/fill-checksums.sh` in the exeat repo fills them in from the release's `SHA256SUMS`.
