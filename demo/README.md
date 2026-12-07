# Live demo: one project, start to finish (about 23 min)

The class votes on a topic and answers the questions; Claude Code does the work on screen. The steps
follow the workflow slides: set up → state the goal → verify → plan → build + test → check → record +
hand off.

Answer key: [`answer_key.md`](answer_key.md) · Fallback figures: [`fallback/`](fallback/) ·
Prompt template: [`prompt_template.md`](prompt_template.md)

## Steps

### 1. Switch to the demo (1 min)

- On the "Live demo: together" slide, read the two goals. Then switch to VS Code.
- Say: "You don't have Claude here, so I'll type and you decide. Same steps you'd do on your own."

### 2. Set up the project from the template (3 min)

```text
Copy the project_template/ folder from github.com/Taydra-Low/lecture_573 into this folder
(the files, not the folder itself). Then show me CLAUDE.md and .claude/settings.json and explain
in 3 bullets what the hooks do. Don't change anything yet.
```

If GitHub isn't reachable, copy it in the terminal instead:

```bash
cp -r /glade/u/home/taydral/lecture_573/project_template/. /glade/work/taydral/lecture/demo_run/
```

Point at: the **General rules** (apply anywhere), the empty **categories** (filled in next), and the
two hooks (SessionStart loads notes + TODO; Stop asks Claude to update the TODO).

### 3. Vote on a topic (1 min)

Show of hands on the "Live demo: together" slide:
A air temperature · B Keeling curve · C ENSO · D Arctic sea ice · E T–S diagram.

### 4. Fill in CLAUDE.md together (4 min)

Ask the class one question per category and type their answers (the topic table below has the goal,
data and checks). Then:

```text
Fill in CLAUDE.md for this project. Keep the General rules as they are. Under each category,
add these rules as short bullets and delete categories we don't need:
- Project: {goal in one sentence}
- Data + paths: raw data is {path} (read-only); output goes in figures/
- Environment: use the conda env at /glade/work/taydral/conda-envs/main (python by full path)
- Analysis + code: xarray / pandas; {units}; one script in src/
- Checks: {what should be true}
Show me the diff before saving.
```

Say: "Every rule here is one I'd otherwise have to repeat every session."

### 5. New conversation: the hook runs (1 min)

Start a **new conversation** in the Claude panel. The SessionStart hook prints the newest notes and
the TODO. Say: "I didn't ask for that. It runs on its own every session."

### 6. State the goal, check the data first (2 min)

```text
Goal: {one sentence for the topic, from the table below}.
Don't plan yet. First list the files, variables, units and time range you find in the data
folder, and anything that looks odd. Show where each answer came from.
```

If it trips on a format quirk (table below), say: "This is why we check before coding."

### 7. Build the prompt together, then plan (3 min)

Fill in the template with the class: Role / Goal / Data / Method / Output / **Check** / Don't. A
filled-in example for topic A is in [`prompt_template.md`](prompt_template.md). Send it in **plan mode**.

Read the plan aloud. Ask: "Anything missing? Anything you'd change?" Change one thing if someone
suggests it, then approve.

### 8. Build + run (3 min)

Claude writes the script and runs it. Watch for:

- It says **compute node** before running.
- It asks before installing anything.
- The figure is saved in `figures/`. Open it.

### 9. Check it together (2 min)

Ask: "Does this look physically right? How would we know?" Compare with the check values in the table
below. A different valid method can give slightly different numbers. If something's off, ask Claude to
explain the difference rather than trusting either number.

### 10. Record + hand off (2 min)

```text
Add today's decisions to notes/design.md, update notes/TODO.md (move done items, add one next step),
and write notes/2026-12-07_demo.md: what we did, the result, what's next.
Show me the diff, then commit all changes with a clear message. Don't push.
```

Point at the Stop hook reminder when Claude finishes. Optional: type `COMPACT` for the handoff summary.

### 11. Back to slides

Takeaways slide. Say: "Everything I just did is in the repo; copy the template and try it."

### If something breaks

- **Claude is slow or errors out:** show `fallback/{topic}.png` and walk through `answer_key.md`.
- **Short on time:** skip step 5, and do steps 7–8 in one prompt.
- **Wrong answer from Claude:** ask the class to find why.

## Topics

Data is in `/glade/work/taydral/lecture/demo_data/` (downloaded 2026-12-06). Each topic runs in under
a minute on one core.

| | Goal | Data file | Format quirk | Check values |
|---|---|---|---|---|
| A | Where is the seasonal cycle of air temperature biggest? Map DJF − JJA. | `A_air_temp/air_temperature.nc`, `air` (K), 2013–2014 | — | Range −40.3 to 0.1 K; minimum at 65.0°N, 267.5°E (continental interior); negative almost everywhere |
| B | How fast is CO₂ rising, and how big is the seasonal cycle? | `B_co2/co2_mm_mlo.csv` | `#` header lines; negative = missing | Trend 1.67 ppm/yr (full), 2.53 ppm/yr (last 10 yr); seasonal amplitude 6.3 ppm, max May, min Oct |
| C | Which winters had the strongest El Niño and La Niña? | `C_enso/nina34.anom.data` (backup `sstoi.indices`) | Fixed-width; −99.99 = missing; footer lines | Top El Niño DJF: 2015/16, 1997/98, 1982/83; top La Niña: 1973/74, 1988/89, 2007/08 (±0.5 °C, 3-month mean) |
| D | How fast is September Arctic sea ice shrinking? | `D_sea_ice/N_09_extent_v4.0.csv` | Column names have leading spaces | −0.74 million km² per decade; record low 2012 (3.57 million km²) |
| E | Which water masses show up in one ocean profile off Portugal? | `E_ts_diagram/woa23_decav_{t,s}00_01.nc`, profile 36.5°N, 12.5°W | Open with `decode_times=False` | Surface 18.6 °C / 36.36; salinity max 36.12 at 1150 m = Mediterranean Outflow Water; bottom 2.5 °C / 34.91 |

### Data sources

| | Dataset | Source |
|---|---|---|
| A | xarray tutorial dataset `air_temperature` (NCEP reanalysis subset) | loaded with `xarray.tutorial` |
| B | Mauna Loa monthly CO₂, NOAA GML | <https://gml.noaa.gov/webdata/ccgg/trends/co2/co2_mm_mlo.csv> |
| C | Niño 3.4 anomaly, NOAA PSL; backup NOAA CPC | <https://psl.noaa.gov/data/correlation/nina34.anom.data>, <https://www.cpc.ncep.noaa.gov/data/indices/sstoi.indices> |
| D | Sea Ice Index G02135 v4.0, NSIDC | <https://noaadata.apps.nsidc.org/NOAA/G02135/north/monthly/data/> |
| E | World Ocean Atlas 2023, 1° annual, NOAA NCEI | <https://www.ncei.noaa.gov/data/oceans/woa/WOA23/DATA/> |

## Files

- [`prompt_template.md`](prompt_template.md): the prompt template, a filled-in example, guiding questions.
- [`answer_key.md`](answer_key.md): reference values per topic, made by `answer_key.py`.
- [`answer_key.py`](answer_key.py): recomputes the reference values and fallback figures.
- [`fallback/`](fallback/): one reference figure per topic.
