# Hashmark Homebrew tap

```sh
brew install --cask shipyard-media/tap/hashmark
```

Installs [Hashmark](https://hashmarkmd.com), the free, open source Markdown editor for Mac, together with
the `hashmark` command. The cask uses the signed and notarized download from
[GitHub Releases](https://github.com/shipyard-media/hashmark/releases).

Update with `brew upgrade --cask hashmark`. Uninstall with `brew uninstall --cask hashmark`.

The cask is updated automatically when a new version of Hashmark is released.

## musterbook

```sh
brew install shipyard-media/tap/musterbook
```

Builds [musterbook](https://github.com/shipyard-media/musterbook), Markdown memory, skills and routines
for agents with an MCP server, from source with Rust.

## exeat

```sh
brew install shipyard-media/tap/exeat          # the exeat command
brew install --cask shipyard-media/tap/exeat   # the menu bar app
```

Installs [exeat](https://exeat.dev), the free, open source sandbox for AI coding agents. The formula installs
the `exeat` command from the [v0.1.0 GitHub release](https://github.com/shipyard-media/exeat/releases/tag/v0.1.0)
for macOS and Linux. The cask installs the signed and notarized Exeat app (macOS 14 or later). Checksums come
from the release's `SHA256SUMS`.

## planloop

```sh
brew install shipyard-media/tap/planloop
```

Builds [planloop](https://github.com/shipyard-media/planloop), the agent loop and local daemon, from its
tagged source release and installs the `planloop` and `planloopd` commands. Works on macOS and Linux.

Update with `brew upgrade planloop`. Uninstall with `brew uninstall planloop`.
