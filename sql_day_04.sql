-- DuckDB SQL:


-- Day 4: Workshop hours
-- For each toy category, add up the build time of every wished-for toy and
-- return it in hours (minutes ÷ 60). Most hours first, then by category.
SELECT category,
  SUM(build_minutes)/60.0 AS hours
FROM toys AS t
JOIN wishes AS w
  ON t.id = w.toy_id
GROUP BY category
ORDER BY hours DESC, category ASC


