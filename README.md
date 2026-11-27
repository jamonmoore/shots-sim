# Soccer Shots and xG Simulator

An R Shiny app that simulates a season of shots from a few assumptions: shots per game, average non-penalty xG per shot, and home advantages in shot volume and shot quality.

## What you can adjust
- Games per season and number of seasons simulated
- Target average shots per game and xG per shot
- Home shot-volume advantage (%) and home xG advantage (%)
- Mode: Basic, or Advanced with a mix of five shot categories (progressive pass, basic pass, set-piece pass, individual play, set-piece kick)
- A "random shot" readout to sample a single simulated shot

## Why it exists
It makes the relationship between shot volume, shot quality and outcomes tangible, and helps sanity-check xG-based expectations.

## Run it
```r
install.packages(c("shiny", "ggplot2"))
shiny::runApp()
```

## Notes
Defaults are illustrative. The advanced mode's category mix is an input you set, and no external data is read.

## How AI was used
Built iteratively with Claude: I described what I wanted, reviewed the results, and refined it over many rounds. I write R myself, so I also edited and extended the code by hand along the way.
