# Homebrew tap for Mission Colors

[Mission Colors](https://github.com/IsItGreg/mission-colors) adds colored borders and app icons to window previews in macOS Mission Control.

## Install and open

On macOS 14 or later, install [Homebrew](https://brew.sh/) and Apple's Command Line Tools. If you need the tools, run `xcode-select --install` and finish the installer. The full Xcode app is optional.

```sh
brew install isitgreg/tap/mission-colors
mission-colors
```

Homebrew checks the source archive's SHA-256 and builds the app locally. Run `mission-colors --reveal` to find it in Finder.

Turn on **Show border** or **Show app icon** for an open app, click **Done**, then press **Control–↑**. Click the overlapping rectangles in the menu bar to change your settings.

## Update or remove

Quit Mission Colors from its settings before upgrading or uninstalling.

```sh
brew upgrade isitgreg/tap/mission-colors
```

```sh
brew uninstall mission-colors
```

Your preferences stay in `~/Library/Application Support/Mission Colors/settings.json`.
