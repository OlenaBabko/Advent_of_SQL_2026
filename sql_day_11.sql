-- DuckDB SQL:



-- Day 11: Grounded
-- Easy
-- Find every reindeer whose last flight was before 2026-11-26. 
-- Return reindeer and last_flight (the date of that flight), sorted by name.
SELECT r.name AS reindeer,
  MAX(f.flown_on) AS last_flight 
FROM flights AS f
JOIN reindeer AS r
  ON f.reindeer_id = r.id
GROUP BY r.name
HAVING MAX(f.flown_on) < '2026-11-26'
ORDER BY r.name ASC;