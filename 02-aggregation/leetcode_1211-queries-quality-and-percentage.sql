-- Problem: 1211. Queries Quality and Percentage (Leetcode)
-- Link: https://leetcode.com/problems/queries-quality-and-percentage/
-- Topic: GROUP BY, AVG of a ratio, conditional aggregation (CASE inside SUM/AVG)
-- In plain English: For each query name, find (1) quality = average of
--   rating / position, and (2) the percent of its rows with rating < 3.
--   Round both to 2 decimals.
-- What tripped me up:
--   1. Used a subquery with GROUP BY for the poor-query count. It returned
--      one row per query name, so MySQL threw "Subquery returns more than
--      1 row". A subquery used as a value must return ONE number.
--   2. Forgot SUM around the CASE at first. After GROUP BY there is one row
--      per group, so a bare CASE (one value per row) has no single answer.
-- When to use which:
--   - Percent of a fixed overall total (LC 1633, "% of ALL users")
--     -> scalar subquery, runs once
--   - Percent within each group (this problem) -> CASE inside the aggregate

-- My solution
SELECT query_name, 
    ROUND(AVG(rating/position),2) AS quality, 
    ROUND(SUM(CASE WHEN rating < 3 THEN 1 ELSE 0 END)/COUNT(*)*100, 2) AS poor_query_percentage
FROM queries
GROUP BY query_name;

-- Other approach
SELECT query_name, 
    ROUND(AVG(rating/position),2) AS quality, 
    ROUND(AVG(CASE WHEN rating < 3 THEN 1 ELSE 0 END), 2) AS poor_query_percentage
FROM queries
GROUP BY query_name;
