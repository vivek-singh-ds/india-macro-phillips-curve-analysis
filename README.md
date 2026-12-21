# India Macroeconomic & Phillips Curve Analysis (1991-2025)

An applied Statistics, Economics, and Data Science project testing two empirical questions on annual Indian macroeconomic data (1991 to 2025):

1. Did average CPI inflation change significantly after India's shift toward flexible inflation targeting around 2015?
2. Does the textbook downward-sloping Phillips Curve hold in India's annual data?

![Does the Phillips Curve Hold in India? (1991-2025)](india_phillips_curve_visual.png)

## Data Sources
Annual indicators for India (IND, 1991 to 2025) downloaded from World Bank Open Data:
* GDP growth (annual %): NY.GDP.MKTP.KD.ZG
* Inflation, consumer prices (annual %): FP.CPI.TOTL.ZG
* Unemployment, total (% of total labor force, ILO estimate): SL.UEM.TOTL.ZS

## Repository Files
* analysis.ipynb: Loads the three World Bank CSVs into SQLite (gdp_growth, cpi_inflation, unemployment), creates the joined india_macro_1991_2025 table and inflation_regime_summary SQL view, computes 3-year rolling averages, flags 2020, and runs Welch's two-sample t-test and OLS regressions in Python.
* plots.R: Builds the two-panel trend and Phillips Curve scatter plot in R using ggplot2 and patchwork.
* india_phillips_curve_visual.png: Exported 300 DPI summary visual.

## Key Results
* *Welch two-sample t-test (CPI inflation, pre-2015 vs post-2015):* t = 4.046, p = 0.0003. Average CPI inflation shifted significantly lower in the post-2015 regime (p < 0.05).
* *Phillips Curve OLS (cpi_inflation ~ unemployment):* R-squared = 0.0826, slope = 0.8322, p = 0.0942. The classic negative Phillips Curve relationship is not statistically significant in annual data, consistent with supply-side food and fuel shocks playing a major role in Indian inflation.
* *Multiple Regression OLS (gdp_growth ~ cpi_inflation + unemployment):* R-squared = 0.0587, Adjusted R-squared = -0.0001. Annual CPI inflation and unemployment alone explain very little variation in India's annual GDP growth.

## Limitations & Next Steps
* Uses 35 annual observations without accounting for time-series autocorrelation or lagged effects.
* Planned improvements include quarterly data, lagged predictors, and Newey-West standard errors.

## How to Run
1. Download the three World Bank CSV files for India (IND) and save them as gdp_growth.csv, cpi_inflation.csv, and unemployment.csv inside a data/ folder next to your notebook directory.
2. Install Python packages: pip install pandas numpy scipy statsmodels matplotlib.
3. Run analysis.ipynb to build india_macro.db, export india_macro_clean.csv, and print all test and regression results.
4. Run plots.R in RStudio (ggplot2 and patchwork required) and select india_macro_clean.csv to regenerate india_phillips_curve_visual.png.

## Author
Vivek Singh — MSc Data Science (2026-2028), Department of Technology, Savitribai Phule Pune University (BSc in Statistics, Mathematics, and Economics, Ewing Christian College, 2022-2025).
