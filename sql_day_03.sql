-- DuckDB SQL:


-- Day 3: Most wanted
-- Find the 3 most wished-for toys. Return toy (the toy's name) and wishes
-- (how many wish lists include it), most wishes first. Break ties by toy name.
SELECT t.name AS toy,
  COUNT(w.toy_id) AS wishes
FROM wishes AS w
JOIN toys AS t
  ON w.toy_id = t.id
GROUP BY w.toy_id, t.name
ORDER BY wishes DESC, toy ASC
LIMIT 3;


