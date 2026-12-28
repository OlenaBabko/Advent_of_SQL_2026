-- DuckDB SQL:




-- Day 24: Santa's message
-- Hard
-- Take the fake entries (night entries on LOGI-07) in the order they were made. For
-- each one, take the first letter of that child's top wish (rank 1, the first toy
-- on their list), and join the letters into one string. Return one row with message.

-- LEFT(t.name, 1) AS letter - к-сть символів які взяти зліва

WITH fake_entries_cte AS (
  SELECT child_id, logged_at
  FROM nice_list_log
  WHERE 
    terminal = 'LOGI-07'
    AND EXTRACT(HOUR FROM logged_at) BETWEEN 0 AND 4
),
top_wish_cte AS (
  SELECT child_id,
    toy_id AS top_wish
  FROM wishes
  WHERE rank = 1
),
letters_cte AS (
  SELECT 
    f.logged_at,
    twc.child_id, 
    twc.top_wish, 
    t.name,
    LEFT(t.name, 1) AS letter    -- к-сть символів які взяти зліва
  FROM fake_entries_cte AS f
  JOIN top_wish_cte AS twc
    ON f.child_id = twc.child_id
  JOIN toys AS t
    ON twc.top_wish = t.id
  ORDER BY logged_at
)

SELECT
  STRING_AGG(letter, '' ORDER BY logged_at) AS message
FROM letters_cte;
