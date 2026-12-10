-- DuckDB SQL:


-- Day 2: Letters from everywhere
-- Count the children per country. 
-- Return country and children, the most children first, then by country name.
SELECT country,
  COUNT(id) AS children
FROM children
GROUP BY country
ORDER BY children DESC, country ASC;


