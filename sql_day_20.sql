-- DuckDB SQL:




-- Day 20: Seven reindeer
-- Medium
-- Add up the max_load_kg of every reindeer that has flown on or after 2026-11-26.
-- Return one row: capacity_kg.

WITH flown_cte AS (
  SELECT 
    DISTINCT reindeer_id
  FROM flights
  WHERE flown_on >= '2026-11-26'
)
SELECT
  SUM(max_load_kg) AS capacity_kg
FROM reindeer AS r
JOIN flown_cte AS f
  ON r.id = f.reindeer_id







-- OR:
SELECT
  SUM(max_load_kg) AS capacity_kg
FROM reindeer
WHERE id IN (
  SELECT reindeer_id
  FROM flights
  WHERE flown_on >= '2026-11-26'
)

