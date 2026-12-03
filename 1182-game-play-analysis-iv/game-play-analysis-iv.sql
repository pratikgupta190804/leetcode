-- # Write your MySQL query statement below
-- WITH first_login AS(
--     SELECT player_id, MIN(event_date) AS first_login
--     FROM Activity
-- )
-- SELECT 
--     ROUND(
--         COUNT(DISTINCT a2.player_id)
--         / 
--         (SELECT COUNT(DISTINCT player_id) FROM Activity),
--         2
--     ) AS fraction
-- FROM first_login a1
-- JOIN Activity a2
--     ON a1.player_id = a2.player_id
--     AND a2.event_date = DATE_ADD(a1.first_login, INTERVAL 1 DAY);

SELECT 
    ROUND(
        COUNT(DISTINCT a2.player_id) / (SELECT COUNT(DISTINCT player_id) FROM Activity), 
    2) AS fraction
FROM (
    SELECT player_id, MIN(event_date) AS first_login
    FROM Activity
    GROUP BY player_id
) a1
JOIN Activity a2 
  ON a1.player_id = a2.player_id 
  AND a2.event_date = DATE_ADD(a1.first_login, INTERVAL 1 DAY);