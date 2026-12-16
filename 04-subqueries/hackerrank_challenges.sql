-- Problem: Challenges (HackerRank)
-- Link: https://www.hackerrank.com/challenges/challenges/problem
-- Topic: Subqueries in FROM (derived tables), HAVING with subqueries, nested counts
-- In plain English: Show each student's id, name and number of challenges
--   created, sorted by count (high to low) then hacker_id. Keep a student if
--   their count is the HIGHEST count, OR if no other student has the same count.
-- What tripped me up:
--   1. Wrote MAX(COUNT(...)). SQL can't stack aggregates directly. Count first
--      in a subquery, put it in FROM like a table, then take the MAX of that.
--   2. Compared (hacker_id, challenge_id) IN (...). The rule is about each
--      hacker's COUNT, not individual challenge_ids.
--   3. A condition on COUNT goes in HAVING, not WHERE.
--   4. Lost track of brackets. Fix: write each ( and its ) at the same time,
--      lined up, then fill in the middle.
-- How it's built (4 pieces):
--   Piece 1: each hacker's count -> GROUP BY hacker_id, COUNT(*)
--   Piece 2: highest count       -> SELECT MAX(cnt) FROM (Piece 1) AS t
--   Piece 3: counts only one hacker has -> GROUP BY cnt HAVING COUNT(*) = 1
--            (same "appears only once" pattern as LC 585)
--   Piece 4: main query keeps hackers whose count = Piece 2 OR IN Piece 3
-- Notes:
--   - A subquery inside FROM must have a name (AS t).
--   - Piece 1 is written three times here. Redo this with a CTE on Day 10
--     (WITH counts AS (...)) so it's written once.

SELECT h.hacker_id, h.name, COUNT(*) as challenges_created
FROM hackers h
JOIN challenges c
    ON h.hacker_id = c.hacker_id
GROUP BY h.hacker_id, h.name
HAVING challenges_created = (
    SELECT MAX(cnt)
    FROM (
        SELECT hacker_id, COUNT(*) as cnt
        FROM challenges
        GROUP BY hacker_id
    ) AS t 
)
    OR challenges_created IN (
        SELECT cnt
        FROM (
            SELECT hacker_id, COUNT(*) as cnt
            FROM challenges
            GROUP BY hacker_id ) AS t
        GROUP BY cnt
        HAVING COUNT(*) = 1
)
ORDER BY challenges_created DESC, h.hacker_id;
