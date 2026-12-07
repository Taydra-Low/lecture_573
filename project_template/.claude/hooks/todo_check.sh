#!/usr/bin/env bash
# Stop hook: when Claude finishes a turn, remind it to update notes/TODO.md.
#
# Only fires when the TODO has open "- [ ]" items, and at most once per
# COOLDOWN seconds (default 15 min) so long sessions are not spammed.
# Registered in .claude/settings.json. Needs `jq` (to build JSON output).

notes="${CLAUDE_PROJECT_DIR:-.}/notes"
todo="$notes/TODO.md"
[ -f "$todo" ] || exit 0

# --- rate limit: one reminder per COOLDOWN seconds per project ---
COOLDOWN="${TODO_STOP_COOLDOWN:-900}"
stamp_dir="${TMPDIR:-/tmp}/claude-todo-stop"
mkdir -p "$stamp_dir" 2>/dev/null
stamp="$stamp_dir/$(echo "$notes" | tr '/' '_').stamp"
now=$(date +%s)
last=$(cat "$stamp" 2>/dev/null || echo 0)
case "$last" in ''|*[!0-9]*) last=0 ;; esac
[ $(( now - last )) -lt "$COOLDOWN" ] && exit 0

# --- only remind when there are real open items ---
n=$(grep '^\s*- \[ \]' "$todo" 2>/dev/null | grep -vc '_(add items here)_')
[ "${n:-0}" -eq 0 ] && exit 0
echo "$now" > "$stamp"

msg="TODO checkpoint: $n open item(s) in $todo.
Did this turn finish a listed item, or create new follow-up work or a plan that is not on the list?
If yes, edit the file and say what changed in one line. If no, say nothing about the TODO."

jq -n --arg msg "$msg" \
  '{hookSpecificOutput: {hookEventName: "Stop", additionalContext: $msg}}'
exit 0
