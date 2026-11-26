# claude-sounds

A sound for Claude Code when Claude needs your approval or asks you a question. Works in every project, on Windows, Mac and Linux.

## Install (once)

In Claude Code (terminal or the desktop app), type these two commands:

```
/plugin marketplace add thealexmarciuc/claude-sounds
/plugin install approval-sound@claude-sounds
```

Then start a new session. That's it.

## When it plays

- Claude asks for permission to run something
- Claude asks you a question (a question dialog, or the desktop app's end-of-turn box with a question)

## Use your own sound

In Claude Code, type:

```
/approval-sound:set-sound C:path	oyour-sound.mp3
```

mp3, wav, m4a and aiff all work. It plays the new sound once so you can hear it, and it keeps your choice across plugin updates. To go back to the built-in sound:

```
/approval-sound:set-sound default
```

(Under the hood it copies your file to `~/.claude/approval-sound/sound.<ext>`; you can also put it there yourself.)

## Update or remove

```
/plugin marketplace update claude-sounds
/plugin uninstall approval-sound@claude-sounds
```
