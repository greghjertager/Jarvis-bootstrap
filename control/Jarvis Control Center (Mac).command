#!/bin/bash
# Double-click to open the Jarvis Control Center on a Mac.
# First time only: if macOS blocks it, click Done, then System Settings > Privacy & Security > Open Anyway, and open it again.
cd "$(dirname "$0")" || exit 1
VAULT="$(cd .. && pwd)"
osascript -l JavaScript "$(pwd)/jarvis-control-center-mac.js" "$VAULT"
