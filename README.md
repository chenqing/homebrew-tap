# Pagie for macOS

Install [Pagie](https://pagie.app/) on an Apple silicon Mac running macOS 14 or later with [Homebrew](https://brew.sh/).

```sh
brew install --cask chenqing/tap/pagie
```

Open Pagie from Applications. The cask installs the same signed and notarized app as the [direct download](https://pagie.app/en/#get) and verifies the DMG against the SHA-256 in [the cask](Casks/pagie.rb).

If Pagie is already in Applications, you can keep using its built-in updater. To let Homebrew manage an existing copy of the same official release, quit Pagie and run `brew install --cask --adopt chenqing/tap/pagie`.

## Update or uninstall

Check for updates in Pagie, or quit the app and run the following commands to update with Homebrew.

```sh
brew update
brew upgrade --cask --greedy pagie
```

To remove the app and keep your library, quit Pagie and run `brew uninstall --cask pagie`.
