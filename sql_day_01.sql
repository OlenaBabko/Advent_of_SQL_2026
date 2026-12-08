-- DuckDB SQL:


-- Day 1: Report for duty
-- List the names of everyone in the Wrapping department, in alphabetical order. 
-- Return just name
SELECT name
FROM elves
WHERE department = 'Wrapping'
ORDER BY name ASC;


