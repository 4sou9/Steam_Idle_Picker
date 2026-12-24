# Steam Idle Picker

Keep selected Steam games running simultaneously.

![Screenshot](01.png)

## Features

- Idle up to 32 games at once
- Search, favorites, filters and sorting
- Idling stops with the app, even if it crashes

## Getting Started

Requires Windows 10/11 and Steam running.

1. Download the installer (`-setup.exe`) from [Releases](../../releases) and run it. If there is a `-portable.zip`, you can extract that and run the EXE inside instead
2. Launch Steam Idle Picker
3. Click the refresh button to load your games
4. Check the games you want to idle
5. Click the play button

## Before You Install

### What it does to your PC

- **Files**: the installer writes to `%LOCALAPPDATA%\Steam Idle Picker`. Settings and the game list are kept in `%APPDATA%\com.steamidlepicker.app`, and the WebView2 window data in `%LOCALAPPDATA%\com.steamidlepicker.app`.
- **Steam**: it reads your library files and asks the running Steam client for game names. It does not change Steam's files or settings, and never asks for your password.
- **Network**: the app has no network code of its own. Idling goes through your Steam client, so the games show as being played and gain play time. The installer downloads Microsoft WebView2 if your PC does not have it.
- **Permissions**: administrator rights are not needed.

### Checking the download

The app is not code-signed, so Windows may show "Windows protected your PC". You do not have to take the file on trust:

- **SHA-256**: compare the output of `Get-FileHash <file>` in PowerShell with the value GitHub shows next to the file on the release page.
- **Build origin**: releases with a `SHA256SUMS.txt` are built by [GitHub Actions](.github/workflows/release.yml) from the source in this repository. Confirm it with the [GitHub CLI](https://cli.github.com/):

  ```powershell
  gh attestation verify Steam.Idle.Picker_<version>_x64-setup.exe --repo 4sou9/Steam_Idle_Picker
  ```

If both match and you trust this repository, choose **More info** → **Run anyway**. PCs with Smart App Control turned on may block the app without offering that choice. Turning Smart App Control off just for this app is not recommended.

### Removing it

Uninstall it from Windows **Settings → Apps**, and tick the option to delete app data to remove your settings too. For the zip version, delete the folder, `%APPDATA%\com.steamidlepicker.app` and `%LOCALAPPDATA%\com.steamidlepicker.app`.
