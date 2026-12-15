# Concentrate for Homebrew

Install Concentrate, the focus timer and day planner for Mac (https://heyconcentrate.com):

```
brew install --cask lindenandbay/concentrate/concentrate
```

It needs an Apple Silicon Mac with macOS 15 or later. Concentrate updates itself, so `brew upgrade` leaves it alone.
`brew uninstall --zap concentrate` also removes its settings and data.

## Maintaining it

Each release updates `Casks/concentrate.rb`: `scripts/publish-update.sh` in the Concentrate repo writes the new
version and checksum here. Push it only after the website is deployed, so the download it points at exists.
Check a change with `brew style lindenandbay/concentrate` and `brew audit --cask --online lindenandbay/concentrate/concentrate`.
