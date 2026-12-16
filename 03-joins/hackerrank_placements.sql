-- Problem: Placements (HackerRank)
-- Link: https://www.hackerrank.com/challenges/placements/problem
-- Topic: Multiple joins, joining the same table twice (Packages) for two different roles
-- In plain English: For each student, find their own salary AND their best friend's salary.
--   Keep students whose best friend earns more, sorted by the friend's salary.
-- What tripped me up:
--   - use a unique alias if your joing an already joined table

-- My solution
SELECT s.name
FROM students s
JOIN friends f
    ON s.id = f.id
JOIN packages p 
 ON s.id = p.id
JOIN packages pf 
 ON f.friend_id = pf.id
WHERE pf.salary > p.salary
ORDER BY pf.salary;

-- Other approach:
--   Subqueries in WHERE instead of the second Packages join:
--   WHERE (SELECT salary FROM Packages WHERE id = f.friend_id)
--       > (SELECT salary FROM Packages WHERE id = s.id)
--   Works, but sorting by the friend's salary then needs that subquery again
--   in ORDER BY. The double join is cleaner.
SELECT s.name
FROM Students s
JOIN Friends f
    ON s.id = f.id
WHERE (SELECT salary FROM Packages WHERE id = f.friend_id)
    > (SELECT salary FROM Packages WHERE id = s.id)
ORDER BY (SELECT salary FROM Packages WHERE id = f.friend_id);
