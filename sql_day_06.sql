-- DuckDB SQL:



-- Day 6: Changed overnight
-- Medium
-- How many children were nice at the end of November 16
-- (their score from entries before 2026-11-17 was 0 or more; no entries counts as 0)
-- but are naughty now? Return one row with one column, children.
WITH score_cte AS (
  SELECT child_id,
    SUM(CASE WHEN logged_at <= '2026-11-16' THEN points ELSE 0 END) AS score_before,
    SUM(CASE WHEN logged_at >= '2026-11-17' THEN points ELSE 0 END) AS score_after,
    SUM(points) AS score_total
  FROM nice_list_log
  GROUP BY child_id
)
SELECT
  COUNT (child_id) AS children
FROM score_cte
WHERE score_before >= 0 AND score_total < 0;