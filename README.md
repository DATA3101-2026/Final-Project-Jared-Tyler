# Jared Tyler's Final Project for DATA 3101

## Purpose

The purpose of this project was to examine whether or not there is a relationship between the **"quality" indicators**
of coffee, standardized by the Coffee Quality Institute (CQI), and the worldwide **popularity** of those same coffees.
I had originally wanted to explore this using coffee varietals, but was unable to find adequate data sources.  Instead,
I am using the amount of coffee _exported_ from a given country as the "popularity" of that country's coffee, then
comparing it with the average of that country's coffee quality indicators.


## Instructions to Run this Project

1. Clone this repository.
2. Open `Final-Project.Rproj` in RStudio as a _New Session_.
3. Open the file `main.R`.
4. "Source" the entire file, either:
   - from the top menu: Code > Source
   - or by running `source("main.R")` in your Console pane
   - or by using the keyboard shortcut:
      - Windows: Ctrl+Shift+S
      - Mac: Cmd+Shift+S
   - or however else you'd like, if you prefer another way!

**That should be it!**

It should automatically install any packages you don't have, then clean the raw data and generate the plot.  You can
find the freshly clean data under `data/clean/` and the plot(s) under `images/`.


## Results

![bar plot of Exports and Overall Score for each Country](./images/Exports-vs-OverallScore.png)
Caption: A bar plot with two vertical axes, showing Amount of Coffee Exported on the left axis and Overall Quality on
the right axis, for each Country listed along the x-axis.  As we can see, there is no discernable relationship.


## Ethics
My first data source was accessed under a Creative Commons BY-SA 4.0 license.

I was unable to find a clear license for my second data source (ICO), but it was provided with free & public access on
their website (detailed below), while indicating that "paying subscribers" gain access to _more_ detailed information.

None of my data sources include personal data of any kind.


## Data Source Overview

Only two data sources were ultimately used for this project:

1. **Coffee Quality with Locations of Origin** by RealDealAdamP on Kaggle
   - direct link: https://www.kaggle.com/datasets/adampq/coffee-quality-with-locations-of-origin
   - originally scraped from CQI's https://database.coffeeinstitute.org
   - downloaded for this project using Kaggle's API: `RKaggle`
   - saved to `data/raw/Coffee_Qlty.csv`
2. **Exports of coffee by exporting countries** by the International Coffee Organization (ICO)
   - direct link to PDF: https://ico.org/documents/prices/MTS-0324_T1.pdf
   - discoverable by following the link near the bottom of: https://ico.org/resources/public-market-information
   - downloaded PDF to `data/.do_not_delete/Coffee_Exports_Feb2024.pdf`, as it is hard to replace
   - the data table in the PDF was copied & pasted into `data/.do_not_delete/Coffee_Exports.txt`, as it is also hard to regenerate exactly, but this txt file is intended to be as close to the original source data & as unprocessed as possible
   - during the `02_fetch-raw-data` step, this "unrecoverable" txt file is then processed to become `data/raw/Coffee_Exports.csv`, allowing the "raw" CSV to be deleted & regenerated on a whim
