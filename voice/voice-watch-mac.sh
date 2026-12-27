#!/bin/bash
# Jarvis voice watch (Mac): while this window is open, any new text in speak.txt is spoken aloud.
# The AI writes a spoken version of each reply to speak.txt; this script reads it with a voice built into macOS.
# Close the window to turn voice off. Writes no files. Optional pronunciation fixes go in pronounce.txt.
# Built-in voice: run "List Jarvis Voices (Mac).command" and set VOICE below to a voice's name.
# Optional neural voice: run "Install Jarvis Voice Upgrade (Mac).command" once; voice and speed come from voice-config.txt.
# With the upgrade, the spoken text is sent to Microsoft's online speech service; offline, it falls back to the built-in voice.
VOICE="${1:-Daniel}"   # Daniel is a British English voice that ships with macOS.
DIR="$(cd "$(dirname "$0")" && pwd)"
CFG="$DIR/voice-config.txt"
cfg() { [ -f "$CFG" ] && grep -E "^[[:space:]]*$1[[:space:]]*=" "$CFG" | head -1 | cut -d= -f2- | tr -d '\r' | sed 's/^ *//;s/ *$//'; }
NVOICE="$(cfg voice)"; NRATE="$(cfg rate)"; NRATE="${NRATE:--5%}"
NEURAL=""
if [ -n "$NVOICE" ] && command -v python3 >/dev/null 2>&1 && python3 -c 'import edge_tts' >/dev/null 2>&1; then NEURAL=1; fi
TMPTXT="${TMPDIR:-/tmp}/jarvis-speak.txt"; TMPMP3="${TMPDIR:-/tmp}/jarvis-speak.mp3"
FILE="$DIR/speak.txt"
DICT="$DIR/pronounce.txt"

if ! say -v '?' | awk '{print $1}' | grep -qx "$VOICE"; then
  echo "Voice '$VOICE' isn't installed; using the Mac's default voice."
  echo "(Add voices in System Settings > Accessibility > Spoken Content > System voice > Manage Voices.)"
  VOICE=""
fi
say_builtin() { if [ -n "$VOICE" ]; then say -v "$VOICE" -r 180 -- "$1"; else say -r 180 -- "$1"; fi; }
speak() {
  if [ -n "$NEURAL" ]; then
    rm -f "$TMPMP3"; printf '%s' "$1" > "$TMPTXT"
    if python3 -m edge_tts --voice "$NVOICE" "--rate=$NRATE" --file "$TMPTXT" --write-media "$TMPMP3" >/dev/null 2>&1 && [ -s "$TMPMP3" ]; then
      afplay "$TMPMP3" && return
    fi
    echo "  (neural voice unavailable just now; using the built-in voice)"
  fi
  say_builtin "$1"
}

mtime() { stat -f %m "$FILE" 2>/dev/null || echo 0; }

if [ -n "$NEURAL" ]; then echo "Jarvis voice is ON ($NVOICE, rate $NRATE; fallback ${VOICE:-default})."; else echo "Jarvis voice is ON${VOICE:+ ($VOICE)}."; fi
echo "Watching $FILE"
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
