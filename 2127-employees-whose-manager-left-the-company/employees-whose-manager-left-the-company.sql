# Write your MySQL query statement below
WITH less_salary_employee AS (
    SELECT employee_id,
        manager_id
    FROM Employees
    WHERE salary < 30000
)
SELECT employee_id
FROM less_salary_employee
WHERE manager_id NOT IN (SELECT employee_id FROM Employees)
ORDER BY employee_id;