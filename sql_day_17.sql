-- DuckDB SQL:



-- Day 17: Every single time
-- Hard
-- The edit nights are the dates with a night entry (00:00 to 04:59) on terminal
-- LOGI-07. Return the elves who swiped in to the Logistics Bay between 00:00 and 
-- 04:59 on every edit night: just elf, sorted by name.

-- ночі з редагуваннями:
WITH edit_nights_cte AS (
  SELECT DISTINCT CAST(logged_at AS DATE) as edit_nights
  FROM nice_list_log
  WHERE 
    terminal = 'LOGI-07'
    AND EXTRACT(HOUR FROM logged_at) BETWEEN 0 AND 4
)
-- ночі входів та ельфи:
SELECT e.name AS elf
FROM elves AS e
JOIN door_swipes AS d
  ON e.id = d.elf_id
WHERE 
  d.door = 'Logistics Bay'
  AND d.direction = 'in'
  AND EXTRACT(HOUR FROM d.swiped_at) BETWEEN 0 AND 4 
  -- ночі редагувань:
  AND CAST (d.swiped_at AS DATE) IN (
    SELECT edit_nights
    FROM edit_nights_cte
  )
GROUP BY e.name
HAVING 
  -- де дата входу = даті редагувань
  COUNT (DISTINCT CAST (d.swiped_at AS DATE)) = (
  SELECT COUNT(*)
  FROM edit_nights_cte
)
ORDER BY elf ASC;









--_________
-- Solution to think about
WITH edit_nights AS (
  SELECT list(DISTINCT logged_at::DATE) AS nights
  FROM nice_list_log
  WHERE terminal = 'LOGI-07' AND hour(logged_at) < 5
), present AS (
  SELECT elf_id, list(DISTINCT swiped_at::DATE) AS nights
  FROM door_swipes
  WHERE door = 'Logistics Bay' AND direction = 'in' AND hour(swiped_at) < 5
  GROUP BY ALL
)
SELECT e.name AS elf
FROM present p
CROSS JOIN edit_nights n
JOIN elves e ON e.id = p.elf_id
WHERE list_has_all(p.nights, n.nights)
ORDER BY elf;