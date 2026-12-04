# Write your MySQL query statement below
WITH rank_emp AS (
    SELECT employee_id,
        department_id,
        DENSE_RANK() OVER (PARTITION BY employee_id ORDER BY primary_flag) AS rnk
    FROM Employee
    -- GROUP BY employee_id ASC, primary_flag DESC
)

SELECT employee_id,
    department_id
FROM rank_emp
WHERE rnk = 1;