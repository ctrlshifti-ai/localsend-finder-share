# LocalSend Finder Share

Adds a **Share via LocalSend** option to Finder's right-click menu on macOS. It works for any file or folder, and for several selected at once.

This is an unofficial add-on and is not affiliated with LocalSend.

## What it does

- **LocalSend running:** the selected items go straight to LocalSend's Send screen, ready for you to pick a device.
- **LocalSend not running:** it opens LocalSend, waits until it is ready, then loads the selected items into it. LocalSend comes up on its Send screen with your items, ready for you to pick a device.
- **LocalSend not installed:** the menu item reads **Install LocalSend**. You need to install LocalSend yourself, however you prefer; clicking the option opens the [LocalSend download page](https://localsend.org/download). Once it's installed, the menu item changes back to **Share via LocalSend**.

A LaunchAgent watches `/Applications` and `~/Applications` and switches the menu label whenever LocalSend is installed or removed.

## Install

1. Download **Install LocalSend Finder Share.pkg** from the [Releases page](https://github.com/ctrlshifti-ai/localsend-finder-share/releases).
2. Double-click it and follow the steps. You'll be asked for your Mac password.
3. Right-click a file in Finder → **Quick Actions → Share via LocalSend**.

It is set up for the user who is logged in while installing. Other users on the same Mac run the installer from their own account.

If macOS says the package "can't be opened" because it is from an unidentified developer, open **System Settings → Privacy & Security**, scroll down, and click **Open Anyway**.

If the option doesn't appear in Finder, relaunch Finder (Option + right-click the Finder icon in the Dock → Relaunch), or turn it on in System Settings → Keyboard → Keyboard Shortcuts → Services → Files and Folders.

## Uninstall

Download and open **Uninstall LocalSend Finder Share.pkg** from the same Releases page. It removes everything the installer added. LocalSend itself is left alone.

## What gets installed

| Path | Purpose |
| --- | --- |
| `/Library/Application Support/LocalSend Finder Share/` | The installer's copy of the files, used for per-user setup |
| `~/Library/Services/Share via LocalSend.workflow` | The Finder Quick Action |
| `~/Library/Application Support/LocalSend Quick Action/` | `share.sh` and `update-menu.sh` |
| `~/Library/LaunchAgents/com.localsend-finder-share.update-menu.plist` | Keeps the menu label up to date |

## Building the packages

```bash
./build.sh
```

This writes both packages to `dist/`. To sign them with an Apple Developer ID, set `SIGN_IDENTITY` first:

```bash
SIGN_IDENTITY="Developer ID Installer: Your Name (TEAMID)" ./build.sh
```

## Project layout

- `src/share.sh`: the logic the Quick Action runs
- `src/update-menu.sh`: switches the menu label between Share and Install
- `src/setup-user.sh`: sets everything up for one user; run by the installer
- `src/Share via LocalSend.workflow`: the Automator Quick Action bundle
- `src/launchagent.plist.template`: the LaunchAgent; `setup-user.sh` fills in the home path
- `packaging/install/`: installer window (welcome page, layout) and its `postinstall` script
- `packaging/uninstall/`: uninstaller window and the `postinstall` script that removes everything
- `build.sh`: builds both packages into `dist/`

## License

MIT. See [LICENSE](LICENSE).
