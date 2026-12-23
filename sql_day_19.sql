-- DuckDB SQL:



-- Day 19: A heavy sleigh
-- Hard
-- Compute the sleigh load in kg for two versions of the list: 'recorded' 
-- (every entry counts) and 'true' (ignoring the fake entries: night entries on 
-- LOGI-07). Return version and load_kg, sorted by version.

WITH nice_cte AS (
  SELECT 
    child_id,
    SUM(points) AS total_points,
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
toys_cte AS (
  SELECT ncte.child_id,
    SUM(weight_g)/1000.0 AS load_kg
  FROM nice_cte AS ncte
  JOIN wishes AS w
    ON ncte.child_id = w.child_id
  JOIN toys AS t
    ON w.toy_id = t.id
  GROUP BY ncte.child_id
) 
SELECT 'recorded' AS version,
  SUM(tcte.load_kg) AS load_kg
FROM nice_cte AS ncte
JOIN toys_cte AS tcte
  ON ncte.child_id = tcte.child_id
WHERE 
  ncte.total_points >=0

UNION ALL
  
SELECT 'true' AS version,
  SUM(tcte.load_kg) AS load_kg
FROM nice_cte AS ncte
JOIN toys_cte AS tcte
  ON ncte.child_id = tcte.child_id
WHERE 
  ncte.true_points >=0 
  
ORDER BY version;

