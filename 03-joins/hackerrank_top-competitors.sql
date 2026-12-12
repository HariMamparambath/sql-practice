-- Problem: Top Competitors (HackerRank)
-- Link: https://www.hackerrank.com/challenges/full-score/problem
-- Topic: Multi-table JOIN (4 tables), WHERE, GROUP BY + HAVING, ORDER BY
-- In plain English: Find hackers who got a full score on more than one
--   challenge. Show their id and name, sorted by number of full-score
--   challenges (most first), then by hacker_id (lowest first) for ties.
-- How I planned it (wrote this in comments before coding):
--   1. Start from submissions (the main table)
--   2. Join hackers on hacker_id to get the name
--   3. Join challenges on challenge_id to get the difficulty level
--   4. Join difficulty on difficulty_level to get the max possible score
--   5. WHERE: keep only submissions where score = max score
--   6. GROUP BY hacker, HAVING COUNT > 1
--   7. ORDER BY count DESC, hacker_id ASC
-- What tripped me up:
--   1. Wrote the sort rule in my comments but forgot the ORDER BY.
--      HackerRank checks row order. Before submitting, reread the plan
--      and tick off each step in the query.
--   2. Used LEFT JOIN, but a WHERE on a right-table column (d.score)
--      throws out the unmatched NULL rows anyway, so it acts like a
--      plain JOIN. Only matching rows are needed here: use JOIN.
-- Notes:
--   - ORDER BY can use aggregates like COUNT(*).
--   - COUNT(*) counts full-score submissions. If a hacker could get full
--     marks on the same challenge twice, COUNT(DISTINCT s.challenge_id)
--     is safer because it counts challenges.

SELECT h.hacker_id, h.name
FROM submissions s
JOIN hackers h
    ON s.hacker_id = h.hacker_id
JOIN challenges c
    ON s.challenge_id = c.challenge_id
JOIN difficulty d
    ON c.difficulty_level = d.difficulty_level
WHERE d.score = s.score 
GROUP BY h.hacker_id, h.name
HAVING COUNT(*)>1
ORDER BY COUNT(*) DESC, h.hacker_id;
