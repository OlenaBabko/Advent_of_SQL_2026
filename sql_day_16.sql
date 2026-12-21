-- DuckDB SQL:



-- Day 16: Who was there?
-- Medium
-- Which elves swiped in to the Logistics Bay between 00:00 and 04:59 in November,
-- and on how many different nights? Return elf and nights, most nights first, then by name
SELECT elf_id AS elf, 
  COUNT (DISTINCT CAST (swiped_at AS DATE)) as nights
FROM door_swipes
--витягти лише годину,без хв та без дати
WHERE 
  door = 'Logistics Bay'
  AND direction = 'in'
  AND EXTRACT(HOUR FROM swiped_at) BETWEEN 0 AND 4 
  AND EXTRACT(MONTH FROM swiped_at) = 11
GROUP BY elf_id
ORDER BY nights DESC, elf ASC;
