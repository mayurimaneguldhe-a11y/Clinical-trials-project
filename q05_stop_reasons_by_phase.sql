SELECT phase_clean,
       stop_category,
       COUNT(*) AS stopped_trials,
       ROUND(100.0 * COUNT(*) / SUM(COUNT(*)) OVER (PARTITION BY phase_clean), 1) AS pct_within_phase
FROM trials
WHERE stop_category <> 'Not stopped'
GROUP BY phase_clean, stop_category
ORDER BY phase_clean, stopped_trials DESC;
