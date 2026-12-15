-- Problem: 585. Investments in 2016 (Leetcode)
-- Link: https://leetcode.com/problems/investments-in-2016/
-- Topic: Two subquery filters with GROUP BY + HAVING COUNT, two-column IN
-- In plain English: Add up tiv_2016 for policyholders who (1) share their
--   tiv_2015 value with at least one other policyholder, and (2) are the only
--   one at their (lat, lon) location. Round to 2 decimals.
-- What tripped me up:
--   1. Thought GROUP BY lat, lon would make COUNT(*) always 1. It doesn't:
--      GROUP BY makes piles, and COUNT(*) counts how many rows went into each
--      pile BEFORE it's squashed into one output row.
--   2. First wrote tiv_2016 NOT IN (all tiv_2015 values), which asks a
--      different question. "Shares tiv_2015 with someone else" means tiv_2015
--      appears more than once: GROUP BY tiv_2015 HAVING COUNT(*) > 1.
-- Pattern to remember:
--   "appears only once"       -> GROUP BY col HAVING COUNT(*) = 1
--   "appears more than once"  -> GROUP BY col HAVING COUNT(*) > 1
--   Put it in a subquery, then filter with col IN (...). Use (a, b) IN for pairs.


SELECT ROUND(SUM(tiv_2016),2) AS tiv_2016
FROM insurance
WHERE tiv_2015 IN (
    SELECT tiv_2015
    FROM insurance
    GROUP BY tiv_2015
    HAVING COUNT(*) > 1
)
AND (lat, lon) IN (
    SELECT lat,lon
    FROM insurance
    GROUP BY lat,lon
    HAVING COUNT(*) = 1
);
