# Live demo: Arctic sea ice, start to finish (about 22 min)

One topic, chosen ahead of time: **how fast is September Arctic sea ice shrinking?** The documents
Claude needs are already written in [`prefilled/`](prefilled/), so the prompts on screen stay short
and point to them. The class reads along, predicts, and checks.

- [`prefilled/CLAUDE_categories.md`](prefilled/CLAUDE_categories.md): the project rules (step 4)
- [`prefilled/analysis_request.md`](prefilled/analysis_request.md): the filled-in prompt template (step 7)
- Backup figure: [`../fallback/D_sea_ice_september.png`](../fallback/D_sea_ice_september.png)
- Check values (presenter only, not in `prefilled/` so Claude can't see them): table under step 9.

Data: `/glade/work/taydral/lecture/demo_data/D_sea_ice/N_09_extent_v4.0.csv`
(NSIDC Sea Ice Index G02135 v4.0, <https://noaadata.apps.nsidc.org/NOAA/G02135/north/monthly/data/>).

## Steps

### 1. Switch to the demo (1 min)

Switch to VS Code, opened on the empty folder `/glade/work/taydral/lecture/demo_run/`.
Say: "You don't have Claude here, so I'll type and you decide. Same steps you'd do on your own."

### 2. Set up the project from the template (3 min)

```text
Copy the project_template/ folder from github.com/Taydra-Low/lecture_573 into this folder
(the files, not the folder itself), and copy demo/sea_ice/prefilled/ into a prefilled/ folder.
Then show me CLAUDE.md and .claude/settings.json and explain in 3 bullets what the hooks do.
Don't change anything yet.
```

If GitHub isn't reachable, use the terminal:

```bash
cp -r /glade/u/home/taydral/lecture_573/project_template/. /glade/work/taydral/lecture/demo_run/
cp -r /glade/u/home/taydral/lecture_573/demo/sea_ice/prefilled /glade/work/taydral/lecture/demo_run/
```

Point at: the **General rules**, the empty **categories**, and the two hooks (SessionStart loads
notes + TODO; Stop asks Claude to update the TODO).

### 3. The question + a prediction (1 min)

Say: "Today's question: how fast is September Arctic sea ice shrinking?"
Ask: "Guess: how much has it shrunk since 1979? Which year was the lowest?" Take 2–3 answers.

### 4. Fill in CLAUDE.md (4 min)

Open `prefilled/CLAUDE_categories.md` on screen and scroll through it with the class. Then:

```text
Fill in CLAUDE.md using prefilled/CLAUDE_categories.md. Keep the General rules as they are.
Before saving, open the data file and check that every Data + paths bullet is true; tell me
any that aren't. Show me the diff.
```

Say: "Every rule here is one I'd otherwise have to repeat every session. And even my own rules
get checked against the data."

### 5. New conversation: the hook runs (1 min)

Start a **new conversation** in the Claude panel. The SessionStart hook prints the newest notes and
the TODO. Say: "I didn't ask for that. It runs on its own every session."

### 6. Check the data first (2 min)

```text
Read CLAUDE.md. Don't plan yet. List the columns, units and years in the data file, and
anything that looks odd. Show where each answer came from.
```

What it should find: 48 Septembers (1979–2026), no missing values, extent and area in million km².
Something odd: **`source_dataset` changes from NSIDC-0051 to NSIDC-0803 in 2025.**
Ask: "Does that matter for a trend? Who would you ask?" (The data provider's documentation;
don't guess on stage.) Say: "This is why we check before coding."

### 7. Plan from the prefilled request (3 min)

Open `prefilled/analysis_request.md` on screen and read the 7 lines with the class.
Ask: "Anything missing? What would tell us it's wrong?" If someone suggests a change, edit the file
live. Then type `/plan` and send:

```text
Our request is in prefilled/analysis_request.md. Read it and make a plan.
```

Read the plan aloud, then approve.

### 8. Build + run (3 min)

Claude writes `src/sea_ice_trend.py` and runs it. Watch for:

- It says **compute node** before running.
- It asks before installing anything.
- The figure is saved as `figures/sea_ice_september.png`. Open it.

### 9. Check it together (2 min)

Ask: "Does this look physically right? How close were your guesses?" Compare with:

| Check | Value (from `../answer_key.md` + same CSV) |
|---|---|
| Trend | −0.74 million km² per decade (about −10% of the 1979–1988 mean per decade) |
| Lowest 5 years | 2012 (3.57), 2020 (4.00), 2007 (4.27), 2024 (4.35), 2019 (4.36) |
| 1979–1988 mean → 2017–2026 mean | 7.21 → 4.61 million km² (−2.6, about −0.68 per decade: agrees with the fit) |
| Area trend (if it uses `area` by mistake) | −0.47 million km² per decade |

If a number is off, ask Claude to explain the difference rather than trusting either number.

### 10. Record + hand off (2 min)

```text
Add today's decisions to notes/design.md, update notes/TODO.md (move done items, add one next step),
and write notes/2026-12-07_demo.md: what we did, the result, what's next.
Show me the diff, then commit all changes with a clear message. Don't push.
```

Point at the Stop hook reminder when Claude finishes. Optional: type `COMPACT`.

### 11. Back to slides

Takeaways slide. Say: "Everything I just did is in the repo; copy the template and try it."

## If something breaks

- **Claude is slow or errors out:** show `../fallback/D_sea_ice_september.png` and the step 9 table.
- **Short on time:** skip step 5, and do steps 7–8 in one prompt (no `/plan`).
- **Wrong answer from Claude:** ask the class to find why (`area` vs `extent` is the likely mix-up).
