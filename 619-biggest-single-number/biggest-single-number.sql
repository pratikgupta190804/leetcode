# Write your MySQL query statement below
WITH rank_num AS (
    SELECT num,
        COUNT(*) as cnt
    FROM MyNumbers
    GROUP BY num
)
SELECT MAX(num) AS num
FROM rank_num
WHERE cnt = 1;