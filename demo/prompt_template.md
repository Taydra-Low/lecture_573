# Prompt template

Fill in each line. Short is fine. The **Check** line is the most important one.

```text
Role:    You are helping a {grad student / researcher} in {field}.
Goal:    {The question I want answered, in one sentence.}
Data:    {path}, variables {names}, units {units}, time range {range}.
Method:  {How to compute it, or "propose a method and wait for my OK".}
Output:  {Figure type, axes, units, title; where to save it; any numbers to report.}
Check:   {What would prove the result is right? A known value, a conservation check,
          a sanity plot, a comparison to a published number.}
Don't:   {Constraints: don't modify the data, don't install packages, don't run on the
          login node, don't use more than {N} cores, ...}
```

## Example (topic A: seasonal cycle of air temperature)

```text
Role:    You are helping an atmospheric science grad student.
Goal:    Where on this map is the seasonal cycle of surface air temperature biggest?
Data:    {demo data dir}/A_air_temp/air_temperature.nc, variable `air` (K), 2013–2014, 6-hourly.
Method:  Mean DJF minus mean JJA at each grid point.
Output:  One map of DJF − JJA (K), diverging colormap centred on 0, save as PNG in figures/.
         Report the min, max, and the lat/lon of the min.
Check:   The difference should be negative almost everywhere. Make a second small plot of the
         monthly mean time series at the grid point with the biggest difference.
Don't:   Don't modify the data file. Use the existing conda env. Plan first, then wait for my OK.
```

## Guiding questions (ask the class)

1. What question do we want answered?
2. Which variable, region, season, time range?
3. What figure would convince you?
4. What would tell us it's **wrong**?
5. What should Claude **not** do?
