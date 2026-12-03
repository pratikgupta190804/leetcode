# Write your MySQL query statement below
WITH first_order AS(
    SELECT customer_id,
        order_date,
        customer_pref_delivery_date as delivery_date,
        ROW_NUMBER() OVER (
            PARTITION BY customer_id
            ORDER BY order_date ASC
        ) AS rn
    FROM Delivery
),
tag_table AS (
    SELECT customer_id,
        (CASE WHEN delivery_date <> order_date THEN "schedule"
        ELSE "immediate" END) as del
    FROM first_order
    WHERE rn = 1
)
SELECT ROUND(
        SUM(del="immediate") / (SELECT COUNT(DISTINCT customer_id) FROM Delivery) * 100,
        2
    ) AS immediate_percentage
FROM tag_table;
