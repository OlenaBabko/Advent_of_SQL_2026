-- DuckDB SQL:




-- Day 23: Setting it right
-- Medium
-- Count the children on each side of the true list, ignoring the fake entries (night entries 
-- on LOGI-07). Return status ('nice' or 'naughty') and children, sorted by status.

WITH true_list_cte AS (
  SELECT child_id,
    SUM (CASE WHEN
      terminal = 'LOGI-07'
      AND EXTRACT(HOUR FROM logged_at) BETWEEN 0 AND 4
      THEN 0
      ELSE points
      END
    ) AS true_points
  FROM nice_list_log
  GROUP BY child_id
),
score_cte AS (
  SELECT child_id,
    SUM(true_points) AS score
  FROM true_list_cte
  GROUP BY child_id
)
SELECT
  CASE 
    WHEN score >= 0 THEN 'nice'
    WHEN score < 0 THEN 'naughty'
  END AS status,
  COUNT(*) AS children
FROM score_cte
GROUP BY status
ORDER BY status;

