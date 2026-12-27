#!/bin/bash
# Double-click to open the Jarvis Control Center on a Mac.
# First time only: if macOS says it can't be opened, right-click this file, choose Open, then Open again.
cd "$(dirname "$0")" || exit 1
VAULT="$(cd .. && pwd)"
osascript -l JavaScript "$(pwd)/jarvis-control-center-mac.js" "$VAULT"
