# LocalSend Finder Share

Adds a **Share via LocalSend** option to Finder's right-click menu on macOS. It works for any file or folder, and for several selected at once.

## What it does

- **LocalSend running:** the selected items go straight to LocalSend's Send screen, ready for you to pick a device.
- **LocalSend not running:** it starts LocalSend, waits until it is ready (its server is listening on port 53317, for up to 30 seconds), then loads the items.
- **LocalSend not installed:** the menu item reads **Install LocalSend**. Clicking it offers to install LocalSend with Homebrew (`brew install --cask localsend`), or opens the download page if Homebrew isn't present.

A LaunchAgent watches `/Applications` and `~/Applications` and switches the menu label whenever LocalSend is installed or removed.

## Install

```bash
./install.sh
```

Then right-click a file in Finder → **Quick Actions → Share via LocalSend**.

If it doesn't appear, relaunch Finder (Option + right-click the Finder icon in the Dock → Relaunch), or turn it on in System Settings → Keyboard → Keyboard Shortcuts → Services → Files and Folders.

## Uninstall

```bash
./uninstall.sh
```

## What gets installed

| Path | Purpose |
| --- | --- |
| `~/Library/Services/Share via LocalSend.workflow` | The Finder Quick Action |
| `~/Library/Application Support/LocalSend Quick Action/` | `share.sh` and `update-menu.sh` |
| `~/Library/LaunchAgents/com.localsend-finder-share.update-menu.plist` | Keeps the menu label up to date |

## Project layout

- `src/share.sh`: the logic the Quick Action runs
- `src/update-menu.sh`: switches the menu label between Share and Install
- `src/Share via LocalSend.workflow`: the Automator Quick Action bundle
- `src/launchagent.plist.template`: the LaunchAgent; `install.sh` fills in the home path

## License

MIT. See [LICENSE](LICENSE).
