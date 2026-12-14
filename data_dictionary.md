# Data dictionary

| Column | Type | Description |
|---|---|---|
| NCT Number | str | Unique ClinicalTrials.gov trial ID (primary key) |
| Study Title | str | Original ClinicalTrials.gov field |
| Study URL | str | Original ClinicalTrials.gov field |
| Study Status | str | Recruitment status as reported on ClinicalTrials.gov |
| Brief Summary | str | Original ClinicalTrials.gov field |
| Study Results | str | Original ClinicalTrials.gov field |
| Conditions | str | Original condition names as registered |
| Interventions | str | Original ClinicalTrials.gov field |
| Primary Outcome Measures | str | Original ClinicalTrials.gov field |
| Secondary Outcome Measures | str | Original ClinicalTrials.gov field |
| Sponsor | str | Lead sponsor name |
| Sex | str | Original ClinicalTrials.gov field |
| Age | str | Original ClinicalTrials.gov field |
| Phases | str | Original phase code from ClinicalTrials.gov |
| Enrollment | float64 | Number of enrolled participants |
| Funder Type | str | Original ClinicalTrials.gov field |
| Study Type | str | Original ClinicalTrials.gov field |
| Study Design | str | Original ClinicalTrials.gov field |
| Other IDs | str | Original ClinicalTrials.gov field |
| Start Date | datetime64[us] | Study start date (day set to 1 when only month was given) |
| Primary Completion Date | datetime64[us] | Original ClinicalTrials.gov field |
| Completion Date | datetime64[us] | Actual or planned completion date |
| First Posted | datetime64[us] | Original ClinicalTrials.gov field |
| Last Update Posted | datetime64[us] | Original ClinicalTrials.gov field |
| Locations | str | Site locations as text (detailed coordinates in sites.csv) |
| duration_days | float64 | Days from Start Date to Completion Date |
| phase_clean | str | Standard phase: II, III, or II/III |
| condition_clean | str | Lowercased, punctuation-free condition text |
| therapeutic_area | str | Therapeutic area group from keyword rules |
| why_stopped | str | Free-text reason the study was stopped (from JSON) |
| stop_category | str | Standard stop reason category from why_stopped |
| started | float64 | Participants who started (first period, from JSON) |
| completed | float64 | Participants who completed (first period, from JSON) |
| dropout_rate | float64 | (started - completed) / started |