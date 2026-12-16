# Write your MySQL query statement below
WITH ranking AS (
    SELECT tiv_2016,
        COUNT(*) OVER(PARTITION BY tiv_2015) AS tiv2015,
        COUNT(*) OVER(PARTITION BY lat, lon) AS location
    FROM Insurance
)
SELECT ROUND(SUM(tiv_2016), 2) AS tiv_2016
FROM ranking
WHERE tiv2015 > 1 AND location = 1;