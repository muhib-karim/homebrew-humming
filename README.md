<p align="center">
  <img src="docs/assets/brand/banner.svg" alt="Humming Homebrew tap banner" width="100%">
</p>

<p align="center">
  <img src="docs/assets/brand/logo.svg" alt="Humming Homebrew tap logo" width="64" height="64">
</p>

# Homebrew tap for Humming

The Homebrew cask for [Humming](https://muhib-karim.github.io/humming-keyboard/) — offline voice typing for macOS.

```sh
brew tap muhib-karim/humming
brew install --cask humming
```

`Casks/humming.rb` is synced hourly from the latest [Humming release](https://github.com/muhib-karim/humming-keyboard/releases) by `.github/workflows/sync.yml`, so `brew upgrade` always sees the newest version.
