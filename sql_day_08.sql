-- DuckDB SQL:



-- Day 8: Whose badge?
-- Medium
-- For the night entries (00:00 to 04:59), count the entries per elf. 
-- Return elf (the elf's name) and entries, most entries first, then by name.
SELECT e.name AS elf,
  SUM(
    CASE WHEN
      EXTRACT(HOUR FROM logged_at) BETWEEN 0 AND 4 THEN 1
      ELSE 0
    END
  ) AS entries
FROM elves AS e
JOIN nice_list_log AS n
  ON e.id = n.recorded_by
GROUP BY e.name
HAVING SUM(
  CASE WHEN
    EXTRACT(HOUR FROM logged_at) BETWEEN 0 AND 4 THEN 1
    ELSE 0
  END
) > 0
ORDER BY entries DESC, e.name ASC;