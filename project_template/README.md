# Claude Code project template

A starting point for a research project that uses [Claude Code](https://code.claude.com/docs).
It gives Claude three things at the start of every session:

1. **`CLAUDE.md`**: what the project is, where things live, and how you want Claude to work.
2. **Your newest notes**: so you can pick up where you left off.
3. **Your to-do list** (`notes/TODO.md`): Claude shows open items and keeps the list up to date.

## What's inside

```
project_template/
├── README.md                  ← this file
├── CLAUDE.md                  ← instructions Claude reads every session (fill this in)
├── examples/
│   └── CLAUDE_full.md         ← a longer, filled-in CLAUDE.md to borrow rules from
├── .gitignore
├── notes/
│   └── TODO.md                ← to-do list: Now / Soon / Someday / Done
└── .claude/
    ├── settings.json          ← registers the two hooks below
    └── hooks/
        ├── session_start.sh   ← runs when a session starts: lists newest notes + pastes TODO
        └── todo_check.sh      ← runs when Claude finishes a turn: reminds it to update TODO
```

## Use it

1. Copy this folder into a new project folder. One way, from a clone of this repo:
   ```bash
   cp -r project_template ~/my_new_project
   cd ~/my_new_project
   chmod +x .claude/hooks/*.sh
   ```
   Or download the files from GitHub and keep the same layout (the `.claude` folder is hidden).
2. Edit `CLAUDE.md`: keep the general rules, add your own rules under each category, replace every
   `{...}`, and delete categories you don't need. `examples/CLAUDE_full.md` has more rules to borrow.
3. Put your project name in the first line of `notes/TODO.md`.
4. Optional: `git init` to make it a git repo.
5. Start Claude Code in that folder (`claude`). The first reply should list your Now items.

Requirements: `bash` and `jq` (the Stop hook uses `jq` to build its output).
Check with `which jq`.

## How the pieces work

**`CLAUDE.md`.** Claude Code loads this file automatically when you start it in this folder.
Everything in it is sent every session, so keep it short and specific.
A global `~/.claude/CLAUDE.md` holds rules for all your projects.

**Notes.** At the end of a work session, ask Claude to write a dated summary, e.g.
`notes/2026-12-07_first_analysis.md`: what was done, what's next, open questions.
The SessionStart hook lists the 3 newest notes, so the next session knows where you left off.

**TODO list.** `notes/TODO.md` has four sections:

| Section | Use for |
|---|---|
| Now | Things you're working on this week |
| Soon | Next up |
| Someday | Ideas, nice-to-haves |
| Done | Finished items, with the date |

Open items are `- [ ] ...`. Finished items move to Done as `- YYYY-MM-DD — what was done`.
Claude reads the rules in `session_start.sh` and adds, checks off, and moves items for you.

**Hooks.** A hook is a shell command Claude Code runs at a set moment.
`.claude/settings.json` registers two:

- **SessionStart** → `session_start.sh`. Whatever it prints is added to Claude's context.
- **Stop** → `todo_check.sh`. When Claude finishes replying, it gets a short reminder to update
  the TODO. Fires at most once every 15 minutes, and only if there are open items.

`$CLAUDE_PROJECT_DIR` is set by Claude Code to the project root, so the hooks work wherever you
put the folder. To change what's injected, edit the scripts. Hook docs:
<https://code.claude.com/docs/en/hooks>.

`settings.json` is meant to be committed and shared. For personal settings you don't want in git,
use `.claude/settings.local.json` instead (same format).

## Tips

- Keep the TODO short (each item 1–2 lines). It's sent every session, and long lists cost tokens.
- Put detail in dated notes and link them from the TODO.
- Check Claude's work: run the code, look at the plots, check every citation exists.
