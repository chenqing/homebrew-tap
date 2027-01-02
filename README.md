# Homebrew casks for macOS

## DUNE

[DUNE](https://github.com/chenqing/DUNE) shows coding agent quotas and tasks in the menu bar. It runs on Apple silicon and Intel Macs with macOS 14 or later.

```sh
brew install --cask chenqing/tap/dune
```

Open DUNE from Applications. The [cask](Casks/dune.rb) verifies the SHA-256 of the signed universal DMG from [GitHub Releases](https://github.com/chenqing/DUNE/releases/latest).

Quit DUNE before running `brew upgrade --cask chenqing/tap/dune` or `brew uninstall --cask chenqing/tap/dune`.

### Release sync

[Sync DUNE cask](https://github.com/chenqing/homebrew-tap/actions/workflows/sync-dune.yml) checks the latest stable DUNE release every 30 minutes and on request. The DUNE release script requests a sync immediately after publishing. The workflow verifies the universal DMG against GitHub’s asset digests and the published checksum before changing `Casks/dune.rb`.

To recheck the current download or retry a failed update, run `gh workflow run sync-dune.yml -R chenqing/homebrew-tap`. A repeated version with a different DMG requires a new release.

## Pagie

Install [Pagie](https://pagie.app/) on an Apple silicon Mac running macOS 14 or later with [Homebrew](https://brew.sh/).

```sh
brew install --cask chenqing/tap/pagie
```

Open Pagie from Applications. The cask installs the same signed and notarized app as the [direct download](https://pagie.app/en/#get) and verifies the DMG against the SHA-256 in [the cask](Casks/pagie.rb).

If Pagie is already in Applications, you can keep using its built-in updater. To let Homebrew manage an existing copy of the same official release, quit Pagie and run `brew install --cask --adopt chenqing/tap/pagie`.

### Update or uninstall

Check for updates in Pagie, or quit the app and run the following commands to update with Homebrew.

```sh
brew update
brew upgrade --cask --greedy pagie
```

To remove the app and keep your library, quit Pagie and run `brew uninstall --cask pagie`.

### Standalone CLI

To connect Chrome or the web reader to a local assistant without the Mac app, install [Pagie Bridge](https://pagie.app/en/guide/#cli) on an Apple silicon Mac running macOS 14 or later.

```sh
brew install --cask chenqing/tap/pagie-bridge
```

Run `pagie-bridge status` to list local assistants. Run `pagie-bridge start` to start the bridge in Terminal, follow the pairing prompt, and keep the window open. Type `quit` to stop. If Pagie or another bridge is already listening on port 19647, use that instance or stop it first.

Homebrew installs the command without registering a login item. If you also used the standalone installer, `command -v pagie-bridge` shows which copy your shell runs. The Homebrew copy is at `$(brew --prefix)/bin/pagie-bridge`.

Use `brew upgrade --cask pagie-bridge` to update or `brew uninstall --cask pagie-bridge` to remove the Homebrew copy. These commands leave any separately installed login service alone.
