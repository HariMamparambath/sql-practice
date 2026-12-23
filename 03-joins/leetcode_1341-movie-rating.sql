-- Problem: 1341. Movie Rating (LeetCode)
-- Link: https://leetcode.com/problems/movie-rating/
-- Topic: UNION ALL of two "top 1" queries, JOIN, GROUP BY, ORDER BY with tiebreaker, date filter
-- In plain English:
--   Two separate answers stacked into one column called results:
--   1. The user who rated the most movies (tie: alphabetically first name).
--   2. The movie with the highest AVERAGE rating in February 2020
--      (tie: alphabetically first title).
-- What tripped me up:
--   - HAVING MAX(num): HAVING needs a CONDITION, not a value ("Invalid use of
--     group function"). "Pick the top one" = sort + LIMIT 1, not a filter.
--   - user_id IN (SELECT COUNT(*) ...) compared ids to counts.
--   - ORDER BY rating DESC after GROUP BY: rating has many values per group.
--     Sort by an aggregate: COUNT(*) for "most movies", AVG(rating) for
--     "highest average".

(
    SELECT u.name AS results
    FROM movierating mr
    JOIN users u
        ON mr.user_id = u.user_id
    GROUP BY mr.user_id
    ORDER BY COUNT(*) DESC, u.name
    LIMIT 1
)
UNION ALL
(
    SELECT m.title AS results
    FROM movierating mr
    JOIN movies m
        ON mr.movie_id = m.movie_id
    WHERE created_at BETWEEN '2020-02-01' AND '2020-02-29'
    GROUP BY mr.movie_id
    ORDER BY AVG(rating) DESC, m.title
    LIMIT 1
) 

