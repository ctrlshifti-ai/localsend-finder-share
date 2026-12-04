#!/bin/zsh
# Rename the Finder Quick Action to match whether LocalSend is installed:
#   installed     -> "Share via LocalSend"
#   not installed -> "Install LocalSend"
# Run by a LaunchAgent whenever the Applications folders change.

PLIST="$HOME/Library/Services/Share via LocalSend.workflow/Contents/Info.plist"
BUNDLE_ID="org.localsend.localsendApp"

if [[ -d /Applications/LocalSend.app || -d "$HOME/Applications/LocalSend.app" ||
      -n "$(mdfind "kMDItemCFBundleIdentifier == '$BUNDLE_ID'" | head -1)" ]]; then
  title="Share via LocalSend"
else
  title="Install LocalSend"
fi

current=$(plutil -extract NSServices.0.NSMenuItem.default raw "$PLIST")

# Only touch the file (and refresh the Services menu) when the title changes.
if [[ "$current" != "$title" ]]; then
  plutil -replace NSServices.0.NSMenuItem.default -string "$title" "$PLIST"
  /System/Library/CoreServices/pbs -update
fi
