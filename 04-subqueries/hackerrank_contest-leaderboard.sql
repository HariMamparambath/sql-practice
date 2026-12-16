-- Problem: Contest Leaderboard (HackerRank)
-- Link: https://www.hackerrank.com/challenges/contest-leaderboard/problem
-- Topic: Subquery in FROM (derived table), GROUP BY at two levels, HAVING
-- In plain English: find the hacker's total score by taking the maximum score 
--   they earn in each challenege they submit, ordered by the scores in descending order, and hacker_id in ascending
-- What tripped me up:
--   I first filtered with WHERE (hacker_id, challenge_id, score) IN (subquery of maxes)
--   and summed s.score from Submissions. If a hacker hit their max score on a
--   challenge more than once (two submissions of 100), BOTH Submissions rows
--   match the one subquery row, so the max gets counted twice (200).
--   Rule: IN filters rows, but it never collapses duplicates. If two rows match,
--   both are kept.
--   MAX(DISTINCT score) doesn't fix it: the max is the same with or without
--   DISTINCT. The duplicates were in the OUTER table, not the subquery.
--   Fix: put the subquery in FROM and sum ITS rows, which are already
--   one per hacker + challenge, so nothing can repeat.
-- Notes:
--   - Two GROUP BYs, two different "one row per" questions:
--     inner = one row per hacker + challenge, outer = one row per hacker.
--   - HAVING total_score > 0: scores can't be negative, so > 0 and != 0 both work.
--     Using the SELECT alias in HAVING works in MySQL but not in every database;
--     HAVING SUM(m.max_score) > 0 is the portable version.
--   - When to use which: filtering with IN is fine when you only need to KEEP
--     rows. When you need to SUM or COUNT after matching to a max, take the
--     values from a grouped subquery in FROM so duplicates can't inflate them.
--   - When does a subquery need an alias? if the subquery acts as a TABLE, it needs a name.


SELECT h.hacker_id, h.name, SUM(m.max_score) as total_score 
FROM hackers h 
JOIN (
    SELECT hacker_id, challenge_id, MAX(score) as max_score
    FROM submissions
    GROUP by hacker_id, challenge_id
) AS m
  ON h.hacker_id = m.hacker_id
GROUP BY h.hacker_id, h.name
HAVING total_score > 0
ORDER BY total_score DESC, h.hacker_id;
