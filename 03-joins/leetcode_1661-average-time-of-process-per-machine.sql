-- Problem: 1661. Average Time of Process per Machine
-- Link: https://leetcode.com/problems/average-time-of-process-per-machine/
-- Topic: Self join
-- In plain English: Each process has a start row and an end row. Join the table to itself so each start sits next to its end, subtract the timestamps, then average per machine.
-- What tripped me up: I tried to subtract values from two different rows, but SQL
--   only works one row at a time. A self join puts both rows side by side.
--   I also averaged activity_type (text) instead of timestamp. My first subqueries
--   weren't tied to a machine, so every machine got the same number.
-- Self join method: (1) name the two copies by role, (2) put the matching keys
--   in ON, (3) put the row filters in WHERE, (4) do the math and GROUP BY.
-- ON vs WHERE: same result for an INNER JOIN. With a LEFT JOIN, a WHERE filter
--   on the right table drops the NULL rows.
-- Note: avoid aliases like "end", which is a reserved word.

-- Other approach: conditional aggregation, no join:
SELECT machine_id,
       ROUND(
         SUM(CASE WHEN activity_type = 'end' THEN timestamp ELSE -timestamp END)
         / COUNT(DISTINCT process_id)
       , 3) AS processing_time
FROM Activity
GROUP BY machine_id;

-- My solution
SELECT start.machine_id, ROUND(AVG(stop.timestamp - start.timestamp), 3) AS processing_time
FROM activity start
JOIN activity stop 
    ON start.machine_id = stop.machine_id
    AND start.process_id = stop.process_id
WHERE start.activity_type = 'start'
    AND stop.activity_type = 'end'
GROUP BY start.machine_id;
