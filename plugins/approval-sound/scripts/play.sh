#!/usr/bin/env bash
# Plays the approval sound (yours if you set one, otherwise the default). Works on Windows (Git Bash), macOS and Linux.
# --only-if-ask: play only when the desktop app's end-of-turn box asks a question.

ROOT="$(cd "$(dirname "$0")/.." && pwd)"
SOUND="$ROOT/sounds/approval.mp3"

# Your own sound, if you set one: <claude config>/approval-sound/sound.<mp3|wav|m4a|aiff>
# (set it with /approval-sound:set-sound, or drop the file there yourself).
CUSTOM_DIR="${CLAUDE_CONFIG_DIR:-$HOME/.claude}/approval-sound"
for ext in mp3 wav m4a aiff; do
  if [ -f "$CUSTOM_DIR/sound.$ext" ]; then SOUND="$CUSTOM_DIR/sound.$ext"; break; fi
done

if [ "$1" = "--only-if-ask" ]; then
  input="$(cat)"
  echo "$input" | grep -Eq '"ask"[[:space:]]*:[[:space:]]*"[^"]' || exit 0
fi

case "$(uname -s)" in
  Darwin)
    afplay "$SOUND" ;;
  MINGW*|MSYS*|CYGWIN*)
    win="$(cygpath -w "$SOUND")"
    powershell.exe -NoProfile -Command "Add-Type -AssemblyName PresentationCore; \$p = New-Object System.Windows.Media.MediaPlayer; \$p.Open([uri]'$win'); \$p.Play(); Start-Sleep -Seconds 3" ;;
  *)
    for player in paplay ffplay mpg123; do
      if command -v "$player" >/dev/null 2>&1; then
        case "$player" in
          ffplay) ffplay -nodisp -autoexit -loglevel quiet "$SOUND" ;;
          *) "$player" "$SOUND" ;;
        esac
        break
      fi
    done ;;
esac
exit 0
