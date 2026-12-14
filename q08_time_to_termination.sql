SELECT phase_clean,
       COUNT(*) AS terminated_trials,
       ROUND(AVG(duration_days) / 30.44, 1) AS avg_months_to_stop
FROM trials
WHERE study_status = 'TERMINATED'
  AND duration_days > 0
GROUP BY phase_clean
ORDER BY avg_months_to_stop;
