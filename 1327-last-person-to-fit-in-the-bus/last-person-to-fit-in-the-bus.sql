# Write your MySQL query statement below
WITH running_sum AS (
    SELECT person_name,
        SUM(weight) OVER(ORDER BY turn) AS Total_WEIGHT
    FROM Queue
)

SELECT person_name
FROM running_sum
WHERE Total_WEIGHT <= 1000
ORDER BY Total_WEIGHT DESC
LIMIT 1;