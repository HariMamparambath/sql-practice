-- Problem: 602. Friend Requests II: Who Has the Most Friends (LeetCode)
-- Link: https://leetcode.com/problems/friend-requests-ii-who-has-the-most-friends/
-- Topic: UNION ALL, subquery in FROM, GROUP BY, ORDER BY + LIMIT
-- In plain English:
--   Every accepted request makes two people friends, one in each column.
--   Count how many times each person appears in EITHER column,
--   then return the person with the most.
-- What tripped me up:
--   - I counted INSIDE each half, then used NOT IN to avoid overlaps. That
--     threw away real friendships (person 3 is a requester AND an accepter,
--     so NOT IN dropped his 2 accepter friendships).
--     Fix: stack first, count after. The inner query returns only ids.
--   - GROUP BY requester_id, accepter_id grouped by PAIRS, so every count was 1.
--   - Wrote GROUP BY t DESC: t is the TABLE alias, not a column, and DESC
--     belongs to ORDER BY, not GROUP BY.
--   - ORDER BY id DESC sorted by the id number (4 came first). Sort by
--     what "the top" means in the question: num.
-- What to remember:
--   - UNION ALL, not UNION: the repeats ARE the friendships. UNION would
--     delete duplicate ids and every person would show 1 friend.
--   - No DISTINCT inside COUNT here for the same reason.
--   - Both halves of a UNION need the same column names/count; AS id on both.
--   - A subquery in FROM always needs an alias (AS t).

SELECT id, COUNT(*) AS num
FROM (
    SELECT requester_id AS id FROM RequestAccepted
    UNION ALL
    SELECT accepter_id AS id FROM RequestAccepted
) AS t
GROUP BY id
ORDER BY num DESC
LIMIT 1;
