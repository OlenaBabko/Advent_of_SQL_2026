-- DuckDB SQL:



-- wow! cant belive its done!

-- Day 18: Caught in the act
-- Hard
-- An elf was inside at the moment of an entry when their latest door swipe
-- at or before that moment was an 'in' at the 'Logistics Bay'. For each fake
-- entry (night entries on LOGI-07), find who was inside. Return elf and entries
-- (how many fake entries they were inside for), most first, then by name.

--______________
--1 Відібрати фальшиві записи. Нічні записи на LOGI-07
--2 Зіставити редагування та дії ельфів. Знайти дії з карткою, що відбулися не пізніше редагування
--3 Відібрати останню дію кожного ельфа.Окремо для кожного редагування
--4 Перевірити останню дію. direction = 'in' та door = 'Logistics Bay'
--5 Агрегувати результат. GROUP BY, COUNT, ORDER BY

WITH night_logs_cte AS (
  SELECT 
    id AS entry_id,
    logged_at AS night_logs
  FROM nice_list_log
  WHERE 
    terminal = 'LOGI-07'
    AND EXTRACT(HOUR FROM logged_at) BETWEEN 0 AND 4
),
swipes_cte AS (
  SELECT
    elf_id,
    swiped_at,
    door,
    direction
  FROM door_swipes 
),
last_swipes_cte AS (
  SELECT 
    l.entry_id,
    s.elf_id, 
    l.night_logs, 
    MAX(s.swiped_at) AS last_swipe
  FROM night_logs_cte AS l
  JOIN swipes_cte AS s
    ON s.swiped_at <= l.night_logs
  GROUP BY l.entry_id, s.elf_id, l.night_logs
)
SELECT 
  e.name AS elf, 
  COUNT( DISTINCT ls.night_logs) AS entries
FROM last_swipes_cte AS ls
JOIN swipes_cte AS s
  ON ls.elf_id = s.elf_id
  AND ls.last_swipe = s.swiped_at
JOIN elves AS e
  ON ls.elf_id = e.id
WHERE 
  s.door = 'Logistics Bay'
  AND s.direction = 'in'
GROUP BY e.id,e.name  
ORDER BY entries DESC, elf ASC;








--_________
-- Solution
WITH edits AS (
  SELECT id, logged_at
  FROM nice_list_log
  WHERE terminal = 'LOGI-07' AND hour(logged_at) < 5
), pairs AS (
  SELECT e.id AS entry_id, e.logged_at, x.elf_id
  FROM edits e
  CROSS JOIN (SELECT DISTINCT elf_id FROM door_swipes) x
)
SELECT el.name AS elf, count(*) AS entries
FROM pairs p
ASOF JOIN door_swipes s ON s.elf_id = p.elf_id AND s.swiped_at <= p.logged_at
JOIN elves el ON el.id = p.elf_id
WHERE s.door = 'Logistics Bay' AND s.direction = 'in'
GROUP BY ALL
ORDER BY entries DESC, elf;
