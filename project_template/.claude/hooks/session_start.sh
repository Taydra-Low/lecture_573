#!/usr/bin/env bash
# SessionStart hook: at the start of every Claude Code session in this project,
# tell Claude which notes are newest and paste in the TODO list.
#
# Claude Code adds this script's plain-text output to Claude's context.
# Registered in .claude/settings.json. Claude Code sets $CLAUDE_PROJECT_DIR
# to the project root, so nothing here needs a hard-coded path.

notes="${CLAUDE_PROJECT_DIR:-.}/notes"
todo="$notes/TODO.md"

echo "== Newest notes (read only if the task needs them) =="
ls -1t "$notes"/*.md 2>/dev/null | grep -v '/TODO.md$' | head -3

if [ -f "$todo" ]; then
  echo
  echo "== TODO ($todo) =="
  head -c 3000 "$todo"   # cap length: this text is sent every session
  echo
  echo
  echo "== TODO rules =="
  echo "1. Start the first reply with the open Now items (1-3 short bullets)."
  echo "2. Add items when I state a plan, defer something, or you find follow-up work; say so in one line."
  echo "3. Move finished items to Done with the date. Never delete items silently."
  echo "4. If unsure whether something belongs on the list, ask."
  echo "5. Keep each item to 1-2 lines; put detail in a dated note and link it."
fi
exit 0
