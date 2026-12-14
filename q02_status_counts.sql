SELECT study_status,
       COUNT(*) AS trials,
       ROUND(100.0 * COUNT(*) / (SELECT COUNT(*) FROM trials), 1) AS pct_of_all
FROM trials
GROUP BY study_status
ORDER BY trials DESC;
