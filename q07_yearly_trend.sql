SELECT substr(start_date, 1, 4) AS start_year,
       COUNT(*) AS trials,
       SUM(CASE WHEN study_status = 'TERMINATED' THEN 1 ELSE 0 END) AS terminated,
       ROUND(100.0 * SUM(CASE WHEN study_status = 'TERMINATED' THEN 1 ELSE 0 END) / COUNT(*), 1) AS termination_pct
FROM trials
WHERE start_date IS NOT NULL
GROUP BY start_year
ORDER BY start_year;
