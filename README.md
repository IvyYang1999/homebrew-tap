# Homebrew tap for Transparent

[Transparent](https://transparent.vision/) is a pane of glass for macOS that translates the text of whatever app is under it, in place.

```sh
brew trust ivyyang1999/tap
brew install --cask ivyyang1999/tap/transparent
```

`brew trust` is needed once, from Homebrew 7 on, for any tap outside Homebrew's own; older versions do not have the command and can skip it.

Requires macOS 15 or later (Apple silicon or Intel). The app needs an activation code, which is sold on [transparent.vision](https://transparent.vision/#code).

After installing, open Transparent. Its first-run window asks for two macOS permissions: Accessibility (to read the text under the glass) and, optionally, Screen Recording (for text in pictures). macOS only lets the user grant these in System Settings; an installer or script cannot.

The app updates itself. `brew upgrade --cask transparent` also works.

## Maintaining

On each release, set `version` and `sha256` in `Casks/transparent.rb` to the new DMG's (`shasum -a 256 Transparent-<version>.dmg`). The DMG is served at `https://transparent.vision/downloads/Transparent-<version>.dmg`.
