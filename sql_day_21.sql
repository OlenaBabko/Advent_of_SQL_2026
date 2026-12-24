-- DuckDB SQL:




-- Day  21: Racing the sun
-- Medium
-- For the children who are nice on the true list (ignoring the fake entries), 
-- group by utc_offset. Return utc_offset, children and load_kg (the weight of 
-- all their wished toys), from the biggest offset to the smallest.

WITH true_list_cte AS (
  SELECT 
    child_id,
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
load_cte AS (
  SELECT
    tcte.child_id,
    SUM(t.weight_g)/1000.0 AS load_kg
  FROM true_list_cte AS tcte
  JOIN wishes AS w
    ON tcte.child_id = w.child_id
  JOIN toys AS t
    ON w.toy_id = t.id
  WHERE tcte.true_points >=0
  GROUP BY tcte.child_id
)
SELECT 
  c.utc_offset, 
  COUNT(DISTINCT l.child_id) AS children,
  SUM(l.load_kg) AS load_kg
FROM children AS c
JOIN load_cte AS l
  ON c.id= l.child_id
GROUP BY c.utc_offset
ORDER BY c.utc_offset DESC