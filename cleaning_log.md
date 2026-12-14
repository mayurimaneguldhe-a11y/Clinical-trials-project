# Cleaning log (Week 1)

Source: ClinicalTrials.gov, downloaded as CSV (all fields, 96,030 studies) and JSON (full records).
Filters used: Interventional, Phase 2 and Phase 3, study start on or after 01/01/2010.

## Steps
1. Loaded CSV: 96,030 rows, 30 columns.
2. Checked for missing values. Dropped columns with more than 40% missing: Other Outcome Measures (88.7%), Study Documents (79.6%), Results First Posted (72.1%), Acronym (68.2%), Collaborators (67.8%). Now 25 columns.
3. Checked for duplicate NCT Numbers: 0 found. Still 96,030 rows.
4. Converted dates (Start Date, Primary Completion Date, Completion Date, First Posted, Last Update Posted) to date values with mixed-format parsing.
   - Dates given only as year and month were set to day 1. This is an assumption.
   - Missing after conversion: Primary Completion Date 38, Completion Date 894. Left blank, not filled.
5. Standardized phases with regex: PHASE2 = II, PHASE3 = III, PHASE2|PHASE3 = II/III.
   - Removed PHASE1|PHASE2 (13,773 trials), which is out of scope. Now 82,257 rows.
6. Standardized conditions: lowercased, removed punctuation, unified COVID spellings.
   - Grouped into 14 therapeutic areas with keyword rules. 20,162 trials (about 25%) are "Other" because their conditions didn't match any rule. Left as Other.
7. Extracted from the JSON file: stop reasons (10,390 trials), site locations (1,633,612 rows), participant flow counts (23,612 trials).
8. Grouped stop reasons into categories with keyword rules: Enrollment problems, Funding, Business decision, Safety, Efficacy/futility, Other (3,000 trials), and Not stopped.
9. Calculated duration_days (Start Date to Completion Date) and dropout_rate ((started - completed) / started, where started > 0).
   - Dropout uses the first reporting period only. This is an assumption.
   - Some completion dates are in the future (planned dates for ongoing trials). Filter to completed trials before analysis.
10. Enrollment had no missing values, so no median imputation was needed.

## Final output
- data/processed/trials_clean.csv: 82,257 rows, 34 columns.
- data/processed/sites.csv, stop_reasons.csv, participant_flow.csv.
