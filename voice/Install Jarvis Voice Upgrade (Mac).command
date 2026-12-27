#!/bin/bash
# Jarvis voice upgrade (Mac): installs the free edge-tts tool so Jarvis can speak in a natural neural voice
# (Thomas by default; set in voice-config.txt). Run once. With the upgrade, spoken text goes to Microsoft's online speech service.
# First time only: if macOS blocks it, click Done, then System Settings > Privacy & Security > Open Anyway, and open it again.
cd "$(dirname "$0")"
echo "Jarvis voice upgrade (Mac)"
echo
if ! python3 -c 'import sys' >/dev/null 2>&1; then
  echo "Python 3 isn't set up yet. macOS may offer to install the 'command line developer tools'."
  echo "Click Install, wait for it to finish, then run this file again."
  python3 --version >/dev/null 2>&1
  read -n 1 -s -r -p "Press any key to close."; exit 1
fi
echo "Installing edge-tts..."
python3 -m pip install --user --upgrade edge-tts || python3 -m pip install --user --upgrade --break-system-packages edge-tts
V="$(grep -E '^[[:space:]]*voice[[:space:]]*=' voice-config.txt 2>/dev/null | head -1 | cut -d= -f2- | tr -d '\r' | sed 's/^ *//;s/ *$//')"; V="${V:-en-GB-ThomasNeural}"
echo
echo "Testing $V..."
if python3 -m edge_tts --voice "$V" --rate=-5% --text "Good evening. The upgrade is complete." --write-media "${TMPDIR:-/tmp}/jarvis-test.mp3" && afplay "${TMPDIR:-/tmp}/jarvis-test.mp3"; then
  echo "Done. Close and reopen 'Jarvis Voice On (Mac)' to use the new voice."
else
  echo "The test didn't play. Check the internet connection and tell Jarvis exactly what this window says."
fi
echo
read -n 1 -s -r -p "Press any key to close."
