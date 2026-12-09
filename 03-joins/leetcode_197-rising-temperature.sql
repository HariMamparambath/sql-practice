-- Problem: 197. Rising Temperature (Leetcode)
-- Link: https://leetcode.com/problems/rising-temperature/description/
-- Topic: SELF JOIN
-- In plain English: list the id of the table where the corresponding temperature is higher than the temperature of the previous day 
-- What tripped me up:
--   1. Joined the table to itself ON id = id, which pairs each row with
--      itself. For "compare to the previous day", join on the DATE relation:
--      yest.recordDate = today.recordDate - INTERVAL 1 DAY
--   2. My WHERE compared w.recordDate to w.recordDate - 1 (same alias on
--      both sides), so it could never be true.
--   3. Got the temperature direction backwards. Clear aliases (today / yest)
--      instead of w / z make the logic read like English.
--   4. Never subtract a plain number from a date. date - 1 turns the date
--      into a number (Feb 1 becomes 20150200) and breaks at month and year
--      boundaries. Casting doesn't fix it. Use INTERVAL / DATE_SUB.
--   5. Used LEFT JOIN, but a day with no "yesterday" can't qualify,
--      so a plain JOIN is enough.

SELECT today.id AS Id
FROM weather today
JOIN weather yest 
    ON yest.recordDate = today.recordDate - INTERVAL 1 DAY
WHERE today.temperature > yest.temperature;
