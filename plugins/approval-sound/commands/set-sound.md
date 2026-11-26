---
description: Change the approval sound to your own file, or back to the default
argument-hint: <path to an mp3, wav, m4a or aiff file> | default
allowed-tools: Bash
---

The user wants to change the sound the approval-sound plugin plays. Their input: `$ARGUMENTS`

The custom sound lives in the folder `${CLAUDE_CONFIG_DIR:-$HOME/.claude}/approval-sound/`, as a file named `sound.<ext>`. The plugin plays it instead of the default when it exists.

- If the input is empty: ask which file they want to use (mp3, wav, m4a or aiff), or "default" to go back to the built-in sound, and stop.
- If the input is `default`: delete every `sound.*` file in that folder.
- Otherwise: check the file exists and its extension is mp3, wav, m4a or aiff (any letter case). If not, say so in one line and stop. Create the folder if needed, delete any existing `sound.*` files in it, then copy the file there as `sound.<lowercase ext>`. Don't move or change the original.

Then play the sound once so they can hear it: run `bash "${CLAUDE_PLUGIN_ROOT}/scripts/play.sh"`.

Finish with one short line: which sound is set now. It works in new and current sessions straight away; nothing to restart.
