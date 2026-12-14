SELECT country,
       COUNT(DISTINCT nct_number) AS trials,
       COUNT(*) AS sites
FROM sites
WHERE country IS NOT NULL
GROUP BY country
ORDER BY trials DESC
LIMIT 15;
