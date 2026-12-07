# CLAUDE.md categories for the sea-ice project (prefilled)

Paste these under the matching headings in CLAUDE.md. Keep the General rules as they are.
Delete the Literature category.

## Project

- Goal: How fast is September Arctic sea-ice extent shrinking, and which year was the lowest?
- Status: class demo, 2026-12-07. Result = one figure + a trend + the lowest years.

## Data + paths

- Raw data (read-only): `/glade/work/taydral/lecture/demo_data/D_sea_ice/N_09_extent_v4.0.csv`
  (NSIDC Sea Ice Index G02135 v4.0, Arctic, September monthly values, 1979–2026).
- Columns: `year`, `mo`, `source_dataset`, `region`, `extent`, `area`. Extent and area are in
  million km².
- Column names have leading spaces: read with `skipinitialspace=True`.
- Output: figures in `figures/` (PNG), scripts in `src/`.

## Environment

- Python: `/glade/work/taydral/conda-envs/main/bin/python` (full path). Don't install packages.

## Analysis + code

- pandas, numpy, matplotlib. One script: `src/sea_ice_trend.py`.
- Use `extent` (not `area`) for the main result.
- Trend = least-squares linear fit of extent vs year, reported in million km² per decade.

## Checks

- The trend should be negative.
- The lowest year should match the widely reported 2012 record low.
- Second estimate: compare the first-10-year mean with the last-10-year mean; it should agree
  roughly with the fitted trend.
- Always show the data and the fit line in one figure.

## Shared server

- Run on a compute node, 1 core. This is a tiny job (one 48-row CSV).
- Say which node a command needs before running it.

## Notes + TODO

- Session notes: `notes/YYYY-MM-DD_{topic}.md`. To-do list: `notes/TODO.md`.

## How I want you to work

- This is a live class demo: short answers, one line explaining each step.
