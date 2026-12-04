#!/bin/zsh
# Removes everything install.sh added. LocalSend itself is left alone.

AGENT_LABEL="com.localsend-finder-share.update-menu"

launchctl bootout "gui/$(id -u)/$AGENT_LABEL" 2>/dev/null
rm -f "$HOME/Library/LaunchAgents/$AGENT_LABEL.plist"
rm -rf "$HOME/Library/Services/Share via LocalSend.workflow"
rm -rf "$HOME/Library/Application Support/LocalSend Quick Action"

/System/Library/CoreServices/pbs -update
echo "Uninstalled."
