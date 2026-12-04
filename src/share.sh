#!/bin/zsh
# Finder Quick Action: send the selected files/folders to LocalSend.
# - If LocalSend is not installed, point the user to its download page.
# - If LocalSend is not running, start it and wait until it is ready.
# - Then hand the files to LocalSend, which shows them on its Send screen.

BUNDLE_ID="org.localsend.localsendApp"
LOCALSEND_PORT=53317        # LocalSend's default server port
STARTUP_TIMEOUT=30          # seconds to wait for LocalSend to start
DOWNLOAD_URL="https://localsend.org/download"
HERE="${0:A:h}"

notify() {
  osascript -e "display notification \"$1\" with title \"LocalSend\""
}

is_installed() {
  [[ -d /Applications/LocalSend.app || -d "$HOME/Applications/LocalSend.app" ]] && return 0
  # Fallback: ask Spotlight, in case it was installed somewhere else.
  [[ -n "$(mdfind "kMDItemCFBundleIdentifier == '$BUNDLE_ID'" | head -1)" ]]
}

is_running() {
  pgrep -xq LocalSend
}

# LocalSend is ready once its local server accepts connections.
is_ready() {
  nc -z 127.0.0.1 $LOCALSEND_PORT 2>/dev/null
}

# The user installs LocalSend themselves; we only point them to the download page.
offer_install() {
  answer=$(osascript -e 'button returned of (display dialog "LocalSend is not installed. Install it, then try again." with title "Share via LocalSend" buttons {"Cancel", "Open Download Page"} default button "Open Download Page" with icon caution)' 2>/dev/null)

  if [[ "$answer" == "Open Download Page" ]]; then
    open "$DOWNLOAD_URL"
  fi

  # Update the Finder menu label to match the new state.
  "$HERE/update-menu.sh"
}

start_and_wait() {
  notify "Starting LocalSend…"
  open -b $BUNDLE_ID

  # Wait for the process, then for its server, giving up after the timeout.
  for (( i = 0; i < STARTUP_TIMEOUT * 2; i++ )); do
    if is_running && is_ready; then
      sleep 1   # let the window finish drawing before files arrive
      return
    fi
    sleep 0.5
  done
  # Timed out (e.g. the server is turned off in settings): try anyway.
}

# --- main ---

if ! is_installed; then
  offer_install
  exit 0
fi

if ! is_running; then
  start_and_wait
fi

# Hand the files to the running LocalSend; it opens its Send screen with them.
open -b $BUNDLE_ID "$@"
