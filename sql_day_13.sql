-- DuckDB SQL:



-- this was hard
-- Day 13: Chain of command
-- Medium
-- List everyone above Holly Frostwhistle in the chain of command.
-- Return name and level (1 = her direct manager, 2 = their manager, 
-- and so on), in level order.
WITH RECURSIVE level_cte AS (
  -- шукаєм першого керівника
  SELECT id,
    name,
    manager_id,
    1 AS level
  FROM elves
  WHERE id=(
    SELECT manager_id
    FROM elves
    WHERE name = 'Holly Frostwhistle'
      AND department= 'Nice List Office'
  )

  UNION ALL

  --шукаєм наступного керівника
  SELECT e.id,
    e.name, 
    e.manager_id,
    cte.level + 1 AS level
  FROM elves AS e
  JOIN level_cte AS cte
    ON e.id = cte.manager_id
)
--виводимо накопичений результат
SELECT name, level
FROM level_cte
ORDER BY level ASC;