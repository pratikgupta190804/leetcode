# Write your MySQL query statement below
WITH ranking AS (
    SELECT id,
        ROW_NUMBER() OVER(PARTITION BY email ORDER BY id) AS rnk
    FROM Person
)
DELETE p
FROM Person p
JOIN ranking r
ON p.id = r.id
WHERE r.rnk > 1;