-- DuckDB SQL:


-- Day 5: Checking it twice
-- Count the children on each side of the list. Return status 
-- ('nice' or 'naughty') and children, sorted by status.
WITH score_cte AS (
  SELECT child_id,
    SUM(points) AS score
  FROM nice_list_log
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