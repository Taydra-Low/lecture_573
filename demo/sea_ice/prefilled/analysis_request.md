# Analysis request: September Arctic sea ice (prefilled prompt template)

```text
Role:    You are helping an atmospheric/ocean science grad student, live in front of a class.
Goal:    How fast is September Arctic sea-ice extent shrinking, and which year was the lowest?
Data:    /glade/work/taydral/lecture/demo_data/D_sea_ice/N_09_extent_v4.0.csv,
         column `extent` (million km²), September only, 1979–2026.
Method:  Least-squares linear fit of extent vs year. Trend per decade. List the 5 lowest years.
Output:  One figure, figures/sea_ice_september.png: extent vs year (dots + line), the trend as a
         dashed line, the record low marked, axes with units, data source in the title.
         Print: the trend (million km² per decade, and % per decade of the 1979–1988 mean),
         and the 5 lowest years with their extent.
Check:   The trend is negative. The lowest year matches the widely reported 2012 record low.
         The first-10-year mean minus the last-10-year mean roughly agrees with the trend.
Don't:   Don't modify the data file. Don't install packages. Don't run on the login node.
         Use 1 core. Plan first, then wait for my OK.
```
