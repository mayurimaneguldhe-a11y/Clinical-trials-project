WITH ranked AS (
    SELECT nct_number,
           enrollment,
           dropout_rate,
           NTILE(4) OVER (ORDER BY enrollment) AS size_quartile
    FROM trials
    WHERE enrollment > 0
      AND dropout_rate IS NOT NULL
)
SELECT size_quartile,
       COUNT(*) AS trials,
       MIN(enrollment) AS min_enrolled,
       MAX(enrollment) AS max_enrolled,
       ROUND(100.0 * AVG(dropout_rate), 1) AS avg_dropout_pct
FROM ranked
GROUP BY size_quartile
ORDER BY size_quartile;
