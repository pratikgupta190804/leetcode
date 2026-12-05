# Write your MySQL query statement below
WITH product_rank AS(
    SELECT product_id,
        new_price AS price,
        DENSE_RANK() OVER(PARTITION BY product_id ORDER BY change_date DESC) AS rnk
    FROM Products
    WHERE change_date < '2019-08-17'
)

SELECT product_id, 
    price
FROM product_rank
WHERE rnk = 1

UNION

SELECT product_id,
    10 AS price
FROM Products
WHERE product_id NOT IN (SELECT product_id FROM product_rank WHERE rnk = 1);