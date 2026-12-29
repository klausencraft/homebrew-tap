# Klausen Craft's Homebrew tap

Mac apps of ours, to install with [Homebrew](https://brew.sh).

| App | Install |
| --- | --- |
| FlakTrak: plays the music of a Jellyfin server or a NAS | `brew install --cask klausencraft/tap/flaktrak` |
| MyShare: folders of a NAS in Finder, and mounted as volumes | `brew install --cask klausencraft/tap/myshare` |

The apps update themselves. To remove one: `brew uninstall --cask myshare`.

## What is where

- `Casks/` has a recipe for each app: its version, where the download is, and its checksum. The first release of an app adds it.
- The releases have the downloads, tagged with the app, version and build, such as `myshare-0.1.0-130`.
- `updates/` has a file for each app that says which version is the newest. The app looks there.

All of it is written by the release script of each app, so do not edit it by hand.
