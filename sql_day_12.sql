-- DuckDB SQL:



-- Day 12: Quality control
-- Medium
-- Among elves with at least 20 builds, find the 3 with the highest failure rate
-- (failed builds ÷ builds). Return elf, builds and failed, highest rate first, ties by name.
WITH failed_cte AS (
  SELECT elf_id,
    COUNT(id) AS builds,
    SUM(CASE WHEN passed_qc= false THEN 1 ELSE 0 END) AS failed
  FROM builds
  GROUP BY elf_id
  HAVING builds >=20
) 
SELECT e.name AS elf, builds, failed
FROM elves AS e
JOIN failed_cte AS f
  ON e.id = f.elf_id
ORDER BY 
  (f.failed * 1.0/f.builds) DESC,
  elf ASC
LIMIT 3;



