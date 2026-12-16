-- DuckDB SQL:



-- Day 10: Reindeer games
-- Easy
-- Total the kilometres each reindeer flew in November 2026. 
-- Return reindeer (the name) and km, most first, then by name.
SELECT r.name AS reindeer,
  SUM(f.km) AS km
FROM flights AS f
JOIN reindeer AS r
  ON f.reindeer_id = r.id
WHERE flown_on >= '2026-11-01' AND flown_on <= '2026-11-30'
GROUP BY r.name
ORDER BY km DESC, r.name ASC;