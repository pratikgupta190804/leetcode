# Write your MySQL query statement below
-- WITH account_category AS (
--     SELECT
--         -- SUM(income < 20000) AS "Low Salary",
--         -- SUM(income >= 20000 AND income <= 50000) AS "Average Salary",
--         -- SUM(income > 50000) AS "High Salary"
--         CASE
--             WHEN income < 20000 THEN "Low Salary"
--             WHEN income >= 20000 AND income <= 50000 THEN "Average Salary"
--             ELSE "High Salary"
--         END AS category
--     FROM Accounts
-- )
-- SELECT category,
--     COUNT(*) AS accounts_count
-- FROM account_category
-- GROUP BY category;

SELECT 'Low Salary' AS category,
    COUNT(*) AS accounts_count
FROM Accounts
WHERE income < 20000

UNION ALL 

SELECT 'Average Salary' AS category,
    COUNT(*) AS accounts_count
FROM Accounts
WHERE income >= 20000 AND income <= 50000

UNION ALL 

SELECT 'High Salary' AS category,
    COUNT(*) AS accounts_count
FROM Accounts
WHERE income > 50000;
