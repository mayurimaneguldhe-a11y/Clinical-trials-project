# Findings Memo: Phase II vs Phase III Clinical Trials

**Project:** Clinical Trial Optimization and Attrition Analysis
**Author:** Mayuri
**Data:** ClinicalTrials.gov, interventional Phase II and III trials starting from 1 January 2010 (82,257 trials after cleaning)

## Purpose

This memo answers two questions from the project brief:

1. Is trial duration significantly different between Phase II and Phase III?
2. Is participant dropout significantly different between Phase II and Phase III?

## Key findings

**1. Phase II trials take slightly longer than Phase III trials.**
- Completed Phase II trials average 2.91 years (median 2.31).
- Completed Phase III trials average 2.68 years (median 2.07).
- The difference is about 0.22 years, or roughly 2.7 months.
- The difference is statistically significant (p ≈ 2 × 10⁻²⁰).

**2. Phase II trials lose more participants than Phase III trials.**
- Average dropout for Phase II trials is 24.7%.
- Average dropout for Phase III trials is 22.7%.
- The difference is about 2 percentage points.
- The difference is statistically significant (p ≈ 2 × 10⁻⁶).

**3. Early termination usually happens about two and a half years into a trial.**
- Terminated trials stop, on average, around 31 to 33 months after starting, with little difference between phases.

**4. Enrollment problems are the most common reason for stopping early.**
- Among stopped Phase II trials, 34% cite enrollment problems. For Phase III, the figure is 27%.
- Safety concerns are more common in Phase III (11%) than in Phase II (8%).

## Method

- Two-sample t-tests comparing the two phases, with the F-test used to choose the version of the t-test.
- Both F-tests gave very small p-values, so the spread differs between phases. The unequal-variances t-test was used for both comparisons.
- Duration analysis used completed trials only, with a positive duration.
- Dropout analysis used all trials with participant numbers in the first reporting period.
- Descriptive statistics and histograms showed right-skewed data (skewness about 1.4 to 1.6), so averages are higher than medians.

## Limitations

- **Statistical significance is not the same as practical importance.** With over 14,000 trials in each group, very small differences become significant. The differences found here are small in practice.
- **Averages are pulled up by long trials.** Medians are included to show the typical trial.
- **Dropout is weighted by participants.** Large trials carry more weight. The result depends partly on a few large trials.
- **Some data is incomplete or uncertain.** About 14.5% of trials have an "Unknown" status. About 25% have an "Other" therapeutic area. Some completion dates are planned dates in the future.
- **Recent trials are not yet finished.** Termination rates for trials starting from 2022 are understated, so trend conclusions use 2010 to 2021.
- **These are associations, not causes.** The analysis cannot say why Phase II trials differ, only that they do.

## Conclusion

Phase II trials take slightly longer and lose slightly more participants than Phase III trials. Both differences are statistically significant but small. The most common reason for stopping early, in both phases, is slow enrollment rather than safety or lack of efficacy.

## Suggested next steps

- Check the two trials with a 0.01-year duration, which are likely data entry errors.
- Repeat the dropout comparison excluding the largest trials, to test how much they affect the result.
- Review the "Other" categories to reduce the share of unclassified trials.
