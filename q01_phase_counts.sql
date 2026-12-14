SELECT phase_clean, COUNT(*) AS trials
FROM trials
GROUP BY phase_clean;
