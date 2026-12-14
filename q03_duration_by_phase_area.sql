SELECT phase_clean,
       therapeutic_area,
       COUNT(*) AS trials,
       ROUND(AVG(duration_days) / 365.25, 1) AS avg_years
FROM trials
WHERE study_status = 'COMPLETED'
  AND duration_days IS NOT NULL
GROUP BY phase_clean, therapeutic_area
ORDER BY avg_years DESC;
