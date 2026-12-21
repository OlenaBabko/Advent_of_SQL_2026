-- DuckDB SQL:



-- Day 15: Cookie fuel
-- Medium
-- Total the cookies per day, and add a 3-day moving average (that day and the two before it).
-- Return day (a DATE), cookies and avg_3d for November 24 to 30, in date order.
WITH daily_cte AS (
  SELECT 
    CAST (baked_at AS DATE) as day,
    SUM(cookies) AS cookies
  FROM cookie_batches
  GROUP BY CAST (baked_at AS DATE)
),
avg_cte AS (
  SELECT day,
    cookies,
    AVG(cookies) OVER (
      ORDER BY day
      ROWS BETWEEN 2 PRECEDING AND CURRENT ROW
    ) AS avg_3d
  FROM daily_cte 
)
SELECT day, 
  cookies,
  avg_3d
FROM avg_cte 
WHERE day >= '2026-11-24' AND day <= '2026-11-30' 
ORDER BY day ASC;







--_________
-- Solution to think about
SELECT baked_at::DATE AS day,
       sum(cookies) AS cookies,
       avg(sum(cookies)) OVER (ORDER BY day ROWS BETWEEN 2 PRECEDING AND CURRENT ROW) AS avg_3d
FROM cookie_batches
GROUP BY day
QUALIFY day >= DATE '2026-11-24'
ORDER BY day;