# Clinical Trial Optimization & Attrition Analysis

An end-to-end data analysis of interventional clinical trials registered on ClinicalTrials.gov, covering phase 2 and 3 studies that started from 2010 onward. The project looks at how often trials stop early, how long they take, how many participants drop out, and where trial sites are located.

## Key findings

- **13.4%** of trials were stopped early (terminated or withdrawn).
- Completed trials take a **median of 2.17 years**.
- Participants drop out at an **average of 23.8%**.
- Phase II trials show slightly higher average dropout (about 24.7%) than Phase III trials (about 22.7%). Both differences are statistically significant (Excel t-test and F-test, Week 3).
- Trial sites are concentrated in a small number of countries. Each site is counted separately, so site counts are not unique trial counts.

## Data source

- **Source:** ClinicalTrials.gov (public registry)
- **Filters:** Interventional studies, Phase 2 and Phase 3, start date from 01/01/2010
- **Records downloaded:** 96,030 studies
- **After cleaning:** 82,257 trials
- **Download formats:** CSV and JSON (all fields)
- **Download date:** [add the date you downloaded the data]

## Tools

- **Python** (pandas, ijson, re) for cleaning and JSON extraction, run in Jupyter Notebook
- **SQLite** database (`trials.db`) queried with DB Browser for SQLite
- **Microsoft Excel** (Analysis ToolPak) for statistical tests
- **Power BI Desktop** for the dashboard
- **draw.io** for the entity relationship diagram

## Project structure

```
clinical-trials-project/
├── data/
│   ├── raw/                  # Downloaded CSV and JSON (not uploaded to GitHub)
│   ├── processed/            # Cleaned CSV files
│   ├── exports/              # SQL query results (CSV)
│   └── trials.db             # SQLite database
├── notebooks/                # Jupyter notebooks (cleaning, loading)
├── sql/                      # SQL queries q01 to q10 and schema
├── excel/                    # Statistical analysis workbook and inputs
├── dashboard/                # Power BI file (.pbix), kept locally
└── docs/                     # Reports, memo, ERD, evidence, presentation
```

## How to run

1. Download the data from ClinicalTrials.gov using the filters above, and save it to `data/raw/`.
2. Open the cleaning notebook in Jupyter and run every cell. This creates the files in `data/processed/`.
3. Open the loading notebook to create `data/trials.db`.
4. Open `trials.db` in DB Browser for SQLite and run the queries in `sql/`.
5. Open `excel/statistical_analysis.xlsx` to view the statistics.
6. 6. The dashboard is shown in docs/evidence/clinical_analysis.pdf. To rebuild it in Power BI Desktop, load data/processed/trials_clean.csv and data/processed/sites.csv.

## Dashboard

The dashboard has three pages:

1. **Executive overview:** KPI cards (total trials, stopped early rate, median duration, average dropout), stop reasons, trial status, phase split, and a country slicer.
2. **Where trials happen:** a map of trial sites, sites by country, top 10 countries, and a funnel of the top countries.
3. **Phases and dropout:** Phase II vs Phase III dropout, dropout by therapeutic area, median duration by phase, and a phase slicer.

The dashboard is exported as a PDF in docs/evidence/w4_dashboard.pdf. The Power BI file (.pbix) is kept locally because of GitHub's file size limit.

## Limitations

- About 14.5% of trials have a status of UNKNOWN.
- About 25% of trials have a therapeutic area of "Other."
- About 29% of stopped trials have no clear stop reason, so they appear as "Other."
- Trials that started recently may show fewer terminations, because they have not had time to stop.
- Dropout uses only the first reporting period, and a few large trials strongly affect the participant-weighted averages.
- Some records have implausible values, such as future completion dates and very short durations. These were reviewed but kept.

## Citation

ClinicalTrials.gov. U.S. National Library of Medicine. https://clinicaltrials.gov
