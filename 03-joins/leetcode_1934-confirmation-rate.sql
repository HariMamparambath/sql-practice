-- Problem: 1934. Confirmation Rate (Leetcode)
-- Link: https://leetcode.com/problems/confirmation-rate/
-- Topic: LEFT JOIN + conditional aggregation (CASE inside AVG)
-- In plain English: For every user who signed up, work out what fraction of
--   their confirmation requests were 'confirmed'. Users with no requests get 0.
--   Round to 2 decimals.
-- What tripped me up:
--   1. Used CROSS JOIN, which pairs every signup with EVERY confirmation, even
--      other users'. Needed LEFT JOIN ON user_id so users with no requests
--      still appear.
--   2. Tried to filter with HAVING/WHERE action = 'confirmed'. Filtering deletes
--      the timeout rows, which are part of the denominator, so every rate
--      becomes 1. WHERE would also delete the NULL rows from the LEFT JOIN.
--      Rule: for part / whole, DON'T filter. Keep all rows and count
--      conditionally with CASE inside the aggregate.
-- Key trick: AVG of 1s and 0s = the fraction of 1s = the rate.
--   User 2: confirmed, timeout -> 1, 0 -> AVG = 0.5
--   User 6: no requests -> action is NULL -> ELSE 0 -> AVG = 0
-- Debug tip: an error "near X" usually means the mistake is just BEFORE X
--   (an unclosed bracket, a missing or extra comma).

SELECT s.user_id, ROUND(AVG(CASE WHEN c.action = 'confirmed' THEN 1 ELSE 0 END), 2) as confirmation_rate
FROM signups s
LEFT JOIN confirmations c
    ON s.user_id = c.user_id
GROUP BY s.user_id;
