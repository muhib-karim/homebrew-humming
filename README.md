# Homebrew tap for Humming

The Homebrew cask for [Humming](https://muhib-karim.github.io/humming-keyboard/) — offline voice typing for macOS.

```sh
brew tap muhib-karim/humming
brew install --cask humming
```

`Casks/humming.rb` is synced hourly from the latest [Humming release](https://github.com/muhib-karim/humming-keyboard/releases) by `.github/workflows/sync.yml`, so `brew upgrade` always sees the newest version.
