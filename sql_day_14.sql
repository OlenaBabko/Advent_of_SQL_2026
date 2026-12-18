-- DuckDB SQL:



-- Day 14: Which terminal?
-- Medium
-- For the night entries (00:00 to 04:59), count entries per terminal. 
-- Return terminal, location and entries, most entries first, then by terminal.
WITH list_cte AS (
  SELECT
    terminal,
    COUNT(*) AS entries
  FROM nice_list_log
  --витягти лише годину,без хв та без дати
  WHERE EXTRACT(HOUR FROM logged_at) BETWEEN 0 AND 4
  GROUP BY terminal
)
SELECT t.id AS terminal,
  t.location,
  l.entries
FROM terminals AS t
JOIN list_cte AS l
  ON t.id  = l.terminal
ORDER BY l.entries DESC, terminal ASC;





--_______________
-- Given solution to think about
SELECT l.terminal, 
  t.location, 
  count(*) AS entries
FROM nice_list_log l
JOIN terminals t ON t.id = l.terminal
WHERE hour(l.logged_at) < 5
GROUP BY ALL
ORDER BY entries DESC, l.terminal;