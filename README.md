# Homebrew tap for Mission Colors

[Mission Colors](https://github.com/IsItGreg/mission-colors) adds colored borders and app icons to window previews in macOS Mission Control.

## Install and open

On macOS 14 or later with [Homebrew](https://brew.sh/) installed, run these commands in Terminal.

```sh
brew install isitgreg/tap/mission-colors
mission-colors
```

Turn on **Show border** or **Show app icon** for an open app, click **Done**, then press **Control–↑**. Click the overlapping rectangles in the menu bar to change your settings.

Run `mission-colors --reveal` to find the app in Finder.

## Do I need Xcode?

You can skip the full Xcode app. Homebrew checks the SHA-256 of a prebuilt universal package. On Apple silicon, you can install it without a compiler. On Intel, [Homebrew requires Apple's Command Line Tools](https://docs.brew.sh/Installation#macos-requirements). Install them with `xcode-select --install` if needed.

The app is ad hoc signed and hasn't been notarized by Apple. To compile it yourself with current Command Line Tools, run `brew install --build-from-source isitgreg/tap/mission-colors`.

## Update or remove

Quit Mission Colors from its settings before upgrading or uninstalling.

```sh
brew upgrade isitgreg/tap/mission-colors
```

```sh
brew uninstall mission-colors
```

Your preferences stay in `~/Library/Application Support/Mission Colors/settings.json`.
