# Homebrew tap for Sakina

Installs [Sakina](https://github.com/obadasemary/Sakina), a free macOS app that puts prayer times, the adhan, adhkar and music controls in the MacBook notch. It needs macOS 14 or later.

```bash
brew install --cask obadasemary/sakina/sakina
```

Sakina updates itself, so `brew upgrade` skips it unless you name it or add `--greedy`.

To remove it:

```bash
brew uninstall --cask obadasemary/sakina/sakina
```

Add `--zap` to also move its data to the Trash, including your settings, prayer marks and your own adhkar.
