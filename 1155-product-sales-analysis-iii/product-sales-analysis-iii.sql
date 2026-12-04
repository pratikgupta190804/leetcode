# Write your MySQL query statement below
SELECT e.product_id,
    e.first_year,
    s.quantity,
    s.price
FROM (SELECT product_id, 
    MIN(year) AS first_year
FROM Sales
GROUP BY product_id) AS e, Sales AS s
WHERE e.product_id = s.product_id
    AND e.first_year = s.year;