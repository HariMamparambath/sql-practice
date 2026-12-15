-- Problem: 550. Game Play Analysis IV (Leetcode)
-- Link: https://leetcode.com/problems/game-play-analysis-iv/
-- Topic: Subquery with (who, what) IN, DATE_SUB, scalar subquery for a total
-- In plain English: What fraction of players logged in again on the day right
--   after their first login? Count those players / total players, 2 decimals.
-- What tripped me up:
--   1. Wrote CASE WHEN event_date = event_date - 1. That compares a row with
--      itself, so it's never true. "Did they log in the next day?" is about
--      ANOTHER row (their day-2 login), so one row alone can't answer it.
--   2. Filtered to first-login rows only, which throws away the day-2 rows.
--      Every player has a first login, so that version always gives 1.00.
--   3. Grouped by player_id AND device_id, which finds a first login per device.
--      The question is per player, so GROUP BY player_id only.
--   4. event_date - 1 turns a date into a number in MySQL. Use
--      DATE_SUB(event_date, INTERVAL 1 DAY) to get the day before.
-- The trick: flip the question. For every login, ask "was the day BEFORE this
--   the player's first login?" If yes, this row is their day 2, so they count.
--   The subquery finds day 1, and the outer WHERE keeps rows whose day before
--   is day 1.
-- Notes:
--   - COUNT(DISTINCT player_id) on both top and bottom counts players, not rows.
--   - The bottom number is a fixed total, so it's a scalar subquery (like LC 1633).


SELECT ROUND(COUNT(DISTINCT player_id)/(SELECT COUNT(DISTINCT player_id) FROM activity),2) AS fraction
FROM activity
WHERE (player_id, DATE_SUB(event_date, INTERVAL 1 DAY)) IN (
    SELECT player_id, MIN(event_date)
    FROM activity
    GROUP BY player_id
);
