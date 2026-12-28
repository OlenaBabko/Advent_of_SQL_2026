-- DuckDB SQL:


-- my longest query:

-- Day 22: Two trips
-- Hard
-- Using the true list and delivery order (biggest offset first), compute the running total
-- of the load. A time zone goes on trip 1 if the running total up to and  including it is
-- at most the capacity of the reindeer that have flown since 2026-11-26, otherwise trip 2. 
-- Return utc_offset, cumulative_kg and trip, in delivery order.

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
),
delivery_cte AS (
  SELECT 
    c.utc_offset, 
    COUNT(DISTINCT l.child_id) AS children,
    SUM(l.load_kg) AS load_kg
  FROM children AS c
  JOIN load_cte AS l
    ON c.id= l.child_id
  GROUP BY c.utc_offset
  ORDER BY c.utc_offset DESC
),
capacity_cte AS (
  SELECT
    SUM(max_load_kg) AS capacity_kg
  FROM reindeer
  WHERE id IN (
    SELECT reindeer_id
    FROM flights
    WHERE flown_on >= '2026-11-26'
  )
),
cumulative_cte AS (
  SELECT 
    utc_offset, 
    SUM(load_kg) OVER (
      ORDER BY utc_offset DESC
      ROWS BETWEEN UNBOUNDED PRECEDING AND CURRENT ROW
    ) AS cumulative_kg
  FROM delivery_cte
)
SELECT
  utc_offset,
  cumulative_kg,
  CASE WHEN cumulative_kg <= (
    SELECT capacity_kg
    FROM capacity_cte
  )
  THEN 1
  ELSE 2
  END AS trip
FROM cumulative_cte
ORDER BY utc_offset DESC;
