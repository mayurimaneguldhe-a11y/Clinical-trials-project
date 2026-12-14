WITH area_dropout AS (
    SELECT therapeutic_area,
           COUNT(*) AS trials_with_flow,
           SUM(started) AS total_started,
           SUM(started - completed) AS total_dropped,
           ROUND(100.0 * SUM(started - completed) / SUM(started), 1) AS dropout_pct
    FROM trials
    WHERE started > 0
    GROUP BY therapeutic_area
)
SELECT RANK() OVER (ORDER BY dropout_pct DESC) AS rank,
       therapeutic_area,
       trials_with_flow,
       total_started,
       total_dropped,
       dropout_pct
FROM area_dropout
WHERE trials_with_flow >= 20
ORDER BY rank
LIMIT 10;
