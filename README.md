# Dishant1804's Homebrew tap

```sh
brew install --cask dishant1804/tap/collate
```

[Collate](https://github.com/Dishant1804/Collate) is a git diff viewer for macOS. The cask
installs `Collate.app` and the `collate` command. Collate updates itself (Settings), so
`brew upgrade` skips it unless you pass `--greedy`. `brew uninstall --cask collate` removes
both; add `--zap` to remove its settings and caches too.

`Casks/collate.rb` is updated by Collate's release workflow when a new version is tagged.
