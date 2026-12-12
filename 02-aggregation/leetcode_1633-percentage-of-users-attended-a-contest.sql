-- Problem: 1633. Percentage of Users Attended a Contest (Leetcode)
-- Link: https://leetcode.com/problems/percentage-of-users-attended-a-contest/
-- Topic: GROUP BY with a scalar subquery (one fixed number used in every row)
-- In plain English: For each contest, what percent of ALL users registered
--   for it? Round to 2 decimals. Sort by percentage (highest first), then
--   contest_id (lowest first) for ties.
-- What tripped me up: I tried to JOIN Register and Users and use the counts
--   from both tables for the percentage. The problem is that after the join
--   and GROUP BY, each group only sees the users who registered for THAT
--   contest, so the "total users" count comes out wrong. The total number
--   of users is one fixed number, the same for every contest, so it needs
--   its own small query: (SELECT COUNT(user_id) FROM Users).
-- Notes:
--   - A subquery that returns a single value (a scalar subquery) can be used
--     in SELECT like any other number.
--   - MySQL division returns decimals, so COUNT / COUNT works. In SQL Server,
--     integer / integer drops the decimals (e.g. 2 / 3 = 0). Multiplying by
--     100.0 first avoids that in any database.
--   - Pattern to remember: "percent of ALL x" = group count / total count
--     from a subquery.

SELECT contest_id, ROUND(((COUNT(user_id))/(SELECT COUNT(user_id) FROM users))*100,2) AS percentage
FROM register
GROUP BY contest_id
ORDER BY percentage DESC, contest_id;
