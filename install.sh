#!/bin/zsh
# Installs the "Share via LocalSend" Finder Quick Action for the current user.
# Safe to run again: it replaces any earlier install.
set -e

SRC="${0:A:h}/src"
SUPPORT="$HOME/Library/Application Support/LocalSend Quick Action"
SERVICES="$HOME/Library/Services"
WORKFLOW="Share via LocalSend.workflow"
AGENT_LABEL="com.localsend-finder-share.update-menu"
AGENT="$HOME/Library/LaunchAgents/$AGENT_LABEL.plist"

echo "Installing helper scripts to $SUPPORT"
mkdir -p "$SUPPORT"
cp "$SRC/share.sh" "$SRC/update-menu.sh" "$SUPPORT/"
chmod +x "$SUPPORT/share.sh" "$SUPPORT/update-menu.sh"

echo "Installing Quick Action to $SERVICES"
mkdir -p "$SERVICES"
rm -rf "$SERVICES/$WORKFLOW"
cp -R "$SRC/$WORKFLOW" "$SERVICES/"

echo "Installing LaunchAgent to $AGENT"
mkdir -p "$HOME/Library/LaunchAgents"
sed "s|__HOME__|$HOME|g" "$SRC/launchagent.plist.template" > "$AGENT"

# Reload the agent so it picks up any changes. It runs once at load,
# which sets the menu label to match whether LocalSend is installed.
launchctl bootout "gui/$(id -u)/$AGENT_LABEL" 2>/dev/null || true
launchctl bootstrap "gui/$(id -u)" "$AGENT"

/System/Library/CoreServices/pbs -update
echo "Done. Right-click a file in Finder and look under Quick Actions."
