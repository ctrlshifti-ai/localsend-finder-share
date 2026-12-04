#!/bin/zsh
# Sets up the "Share via LocalSend" Quick Action for the current user.
# The installer package runs this as the logged-in user, from the shared
# folder it installed the files into. Safe to run again.
set -e

SRC="${0:A:h}"
SUPPORT="$HOME/Library/Application Support/LocalSend Quick Action"
SERVICES="$HOME/Library/Services"
WORKFLOW="Share via LocalSend.workflow"
AGENT_LABEL="com.localsend-finder-share.update-menu"
AGENT="$HOME/Library/LaunchAgents/$AGENT_LABEL.plist"

# Helper scripts the Quick Action runs.
mkdir -p "$SUPPORT"
cp "$SRC/share.sh" "$SRC/update-menu.sh" "$SUPPORT/"
chmod +x "$SUPPORT/share.sh" "$SUPPORT/update-menu.sh"

# The Quick Action itself.
mkdir -p "$SERVICES"
rm -rf "$SERVICES/$WORKFLOW"
cp -R "$SRC/$WORKFLOW" "$SERVICES/"

# LaunchAgent that keeps the menu label in step with whether LocalSend is installed.
mkdir -p "$HOME/Library/LaunchAgents"
sed "s|__HOME__|$HOME|g" "$SRC/launchagent.plist.template" > "$AGENT"

# Reload the agent; it runs once at load, which sets the menu label.
launchctl bootout "gui/$(id -u)/$AGENT_LABEL" 2>/dev/null || true
launchctl bootstrap "gui/$(id -u)" "$AGENT"

/System/Library/CoreServices/pbs -update
