SELECT sponsor,
       COUNT(*) AS trials,
       SUM(CASE WHEN study_status = 'TERMINATED' THEN 1 ELSE 0 END) AS terminated,
       ROUND(100.0 * SUM(CASE WHEN study_status = 'TERMINATED' THEN 1 ELSE 0 END) / COUNT(*), 1) AS termination_pct
FROM trials
GROUP BY sponsor
HAVING COUNT(*) >= 100
ORDER BY trials DESC
LIMIT 10;
