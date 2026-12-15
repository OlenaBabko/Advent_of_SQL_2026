-- DuckDB SQL:



-- Day 7: The night shift
-- Medium
-- Find the entries made between 00:00 and 04:59, and count them per night. 
-- Return night (the date, as a DATE) and entries, in date order.
--_____
--CAST(logged_at AS DATE)      //перетворити на дату
--DATE(logged_at)              //перетворити на дату
--DATE_TRUNC('day', logged_at) //обрізати те що менше "day"/week...

SELECT
  CAST(logged_at AS DATE) AS night,
  SUM(
    CASE WHEN
      EXTRACT(HOUR FROM logged_at) BETWEEN 0 AND 4 THEN 1
      ELSE 0
    END
  ) AS entries
FROM nice_list_log
GROUP BY CAST(logged_at AS DATE)
HAVING SUM(
  CASE WHEN
    EXTRACT(HOUR FROM logged_at) BETWEEN 0 AND 4 THEN 1
    ELSE 0
  END
) > 0
ORDER BY night;