-- Problem: 1141. User Activity for the Past 30 Days I (Leetcode)
-- Link: https://leetcode.com/problems/user-activity-for-the-past-30-days-i/
-- Topic: Date range filter (BETWEEN), GROUP BY date, COUNT(DISTINCT)
-- In plain English: For each day in the 30 days ending 2019-07-27, count how
--   many different users were active that day.
-- What tripped me up:
--   1. Left the dates without quotes. MySQL read 2019-06-27 as arithmetic
--      (2019 - 6 - 27 = 1986), so nothing matched. Dates go in quotes.
--   2. Got the range wrong. BETWEEN includes both ends, so 30 days ending
--      07-27 starts on 06-28, not 06-27 (that would be 31 days).
--   3. Grouped by user_id, which gives one row per user. Rule: GROUP BY
--      whatever you want one row per. One row per day -> group by the date.
--   4. Filtered on all four activity types, which filters nothing. Every row
--      is already an activity. To guard against NULLs, IS NOT NULL is clearer.
-- Notes:
--   - COUNT(DISTINCT user_id) counts each user once per day, even if they
--     did several things that day.
--   - GROUP BY day uses the SELECT alias. MySQL allows that, but other
--     databases need GROUP BY activity_date.

-- My solution
SELECT activity_date AS day, COUNT(DISTINCT user_id) AS active_users
FROM activity 
WHERE activity_date BETWEEN '2019-06-28' AND '2019-07-27'
GROUP BY day;

-- Other approach (calculate the start date instead of counting by hand)
SELECT activity_date AS day,
       COUNT(DISTINCT user_id) AS active_users
FROM Activity
WHERE activity_date > DATE_SUB('2019-07-27', INTERVAL 30 DAY)
  AND activity_date <= '2019-07-27'
GROUP BY activity_date;
