# isoboard Homebrew tap

Install [isoboard](https://isoboard.app/) with Homebrew:

```bash
brew install --cask carlesonielfa/tap/isoboard
```

isoboard needs a Mac with Apple silicon running macOS 14 Sonoma or later. It
updates itself from inside the app, so `brew upgrade` only touches it when run
with `--greedy`.

To remove the app and its settings and caches:

```bash
brew uninstall --zap --cask isoboard
```

## Maintenance

After publishing an isoboard release, start the
[Bump cask](.github/workflows/bump.yml) workflow from the Actions tab. It also
runs once a day as a fallback. When a newer release is published, it updates
the version and checksum in `Casks/isoboard.rb`, checks the cask and commits
the change.
