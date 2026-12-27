#!/bin/bash
# Jarvis voice watch (Mac): while this window is open, any new text in speak.txt is spoken aloud.
# The AI writes a spoken version of each reply to speak.txt; this script reads it with a voice built into macOS.
# Close the window to turn voice off. Writes no files. Optional pronunciation fixes go in pronounce.txt.
# Pick the voice: run "List Jarvis Voices (Mac).command" and set VOICE below to a voice's name.
VOICE="${1:-Daniel}"   # Daniel is a British English voice that ships with macOS.
DIR="$(cd "$(dirname "$0")" && pwd)"
FILE="$DIR/speak.txt"
DICT="$DIR/pronounce.txt"

if ! say -v '?' | awk '{print $1}' | grep -qx "$VOICE"; then
  echo "Voice '$VOICE' isn't installed; using the Mac's default voice."
  echo "(Add voices in System Settings > Accessibility > Spoken Content > System voice > Manage Voices.)"
  VOICE=""
fi
speak() { if [ -n "$VOICE" ]; then say -v "$VOICE" -r 180 -- "$1"; else say -r 180 -- "$1"; fi; }

mtime() { stat -f %m "$FILE" 2>/dev/null || echo 0; }

echo "Jarvis voice is ON${VOICE:+ ($VOICE)}. Watching $FILE"
echo "Leave this window open. Close it to turn voice off."
speak "Voice is on."
last="$(mtime)"
while true; do
  sleep 0.7
  [ -f "$FILE" ] || continue
  now="$(mtime)"
  if [ "$now" != "$last" ]; then
    sleep 0.3
    last="$(mtime)"
    text="$(cat "$FILE")"
    [ -n "$(printf '%s' "$text" | tr -d '[:space:]')" ] || continue
    if [ -f "$DICT" ] && command -v perl >/dev/null 2>&1; then
      while IFS='=' read -r k v; do
        case "$k" in ''|\#*) continue ;; esac
        k="$(printf '%s' "$k" | sed 's/^ *//;s/ *$//')"; v="$(printf '%s' "$v" | sed 's/^ *//;s/ *$//')"
        [ -n "$k" ] || continue
        text="$(K="$k" V="$v" perl -pe 's/\b\Q$ENV{K}\E\b/$ENV{V}/gi' <<<"$text")"
      done < "$DICT"
    fi
    echo "[$(date +%T)] Speaking: ${text:0:70}..."
    speak "$text"
  fi
done
