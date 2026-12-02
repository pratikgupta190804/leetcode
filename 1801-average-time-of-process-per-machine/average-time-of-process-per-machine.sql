# Write your MySQL query statement below
WITH start_process AS (
    SELECT machine_id, 
    SUM(timestamp) AS start_time,
    COUNT(DISTINCT process_id) as total_count
    FROM Activity
    WHERE activity_type = 'start'
    GROUP BY machine_id
),
end_process AS(
    SELECT machine_id,
    SUM(timestamp) AS end_time
    FROM Activity
    WHERE activity_type = 'end'
    GROUP BY machine_id
)

SELECT s.machine_id, 
    ROUND(
        (e.end_time - s.start_time) / s.total_count, 3
    ) AS processing_time
FROM start_process s, end_process e
WHERE s.machine_id = e.machine_id;