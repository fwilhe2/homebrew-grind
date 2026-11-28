# homebrew-grind

[Homebrew](https://brew.sh) tap for [grind](https://github.com/fwilhe2/grind), an ODF-native
office suite.

```sh
brew tap fwilhe2/grind
brew install grind              # the grind command and grind-tui, on macOS and Linux
brew install --cask grind-app   # Grind.app, the spreadsheet and the word processor (macOS 15+)
```

`brew upgrade` follows grind's releases. Grind.app is not notarized, so macOS refuses to open it
the first time: open System Settings ▸ Privacy & Security and choose *Open Anyway*.

## Maintenance

`update.sh [X.Y.Z]` writes `Formula/grind.rb` and `Casks/grind-app.rb` for a release, the latest
by default. The *Update* workflow runs it every day, by hand, or on a `grind-release` repository
dispatch, tests the result on macOS (Apple silicon and Intel) and Linux (x86_64 and Arm), and
commits it to `main` only when all of them installed it.
