#!/bin/bash
# Double-click to list the voices on this Mac. Writes voices.txt next to this file.
cd "$(dirname "$0")" || exit 1
say -v '?' > voices.txt
echo "Wrote voices.txt. English voices:"
grep -E 'en_(GB|US|AU|IE|IN|ZA)' voices.txt
echo
echo "To use one, open voice-watch-mac.sh and change VOICE=\"Daniel\" to its name."
read -r -p "Press Return to close."
