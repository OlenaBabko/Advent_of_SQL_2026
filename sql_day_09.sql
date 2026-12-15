-- DuckDB SQL:



-- Day 9: Wish you were here
-- Medium
-- Count the Nice List entries (at any time of day) that were 
-- recorded under the badge of an elf who was on leave that day. 
-- Return elf and entries, most entries first, then by name.
--___
-- LEFT JOIN - виведе NULL де нема збігу, тобто всі рядки виведем
-- JOIN - виведе тільки з відпусткою, без зайвих рядків

SELECT e.name AS elf,
  COUNT(*) AS entries
FROM elves AS e
JOIN nice_list_log AS n
  ON e.id = n.recorded_by
JOIN elf_leave AS el
  ON e.id = el.elf_id
  AND CAST (n.logged_at AS DATE) BETWEEN el.from_date AND el.to_date
GROUP BY e.name
ORDER BY entries DESC, e.name ASC;