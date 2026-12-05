# Write your MySQL query statement below
WITH user_with_greatest_no_of_rating AS (
    SELECT u.name AS results
    FROM MovieRating mr
    LEFT JOIN Users u
    ON mr.user_id = u.user_id
    GROUP BY mr.user_id 
    ORDER BY COUNT(*) DESC, results ASC 
    LIMIT 1
),
movie_with_highest_avg_rating_in_feb AS (
    SELECT m.title AS results
    FROM MovieRating mr
    LEFT JOIN Movies m
    ON mr.movie_id = m.movie_id
    WHERE DATE_FORMAT(created_at, '%Y-%m') = '2020-02'
    GROUP BY mr.movie_id
    ORDER BY AVG(mr.rating) DESC, results ASC
    LIMIT 1
)
SELECT results
FROM user_with_greatest_no_of_rating
UNION ALL
SELECT results
FROM movie_with_highest_avg_rating_in_feb;