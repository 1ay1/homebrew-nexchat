# homebrew-nexchat

[Homebrew](https://brew.sh) cask for [nexchat](https://github.com/1ay1/nexchat), the IRC client (HexChat, continued).

```sh
brew install --cask 1ay1/nexchat/nexchat
```

That puts `nexchat.app` in Applications and a `nexchat` command in your PATH (`nexchat --tui` for the terminal client). Update with `brew upgrade --cask nexchat`; remove with `brew uninstall --cask nexchat` (add `--zap` to delete your settings too).

Apple Silicon, macOS 11 or later. The cask follows nexchat's releases by itself: a workflow here checks for a new one every few hours.
