-- Problem: The Report (HackerRank)
-- Link: https://www.hackerrank.com/challenges/the-report/problem
-- Topic: Non-equi join (JOIN ON ... BETWEEN), CASE, multi-column ORDER BY
-- In plain English: Match each student to a grade using the range their marks
--   fall in. Show the name only if the grade is 8 or higher, otherwise NULL.
--   Sort by grade (high to low), then name (A-Z), then marks (low to high).
-- What tripped me up:
--   1. The tables share no column, so there's nothing to match with "=".
--      ON can hold ANY true/false condition. Here: marks BETWEEN min and max.
--      This is called a non-equi join.
--   2. Wrote "IS BETWEEN". IS only goes with NULL (IS NULL / IS NOT NULL).
--   3. No WHERE needed: every student appears, low grades just show NULL. 
--      Rememeber that where filters in a way that rest of the data is deleted
-- Ordering trick: all low-grade names are NULL, so they tie on name and
--   SQL falls through to the next column (marks). Three ORDER BY columns
--   handle both rules.

SELECT CASE WHEN grade >= 8 THEN s.name ELSE NULL END, g.grade, s.marks
FROM students s
JOIN grades g
ON marks BETWEEN min_mark AND max_mark
ORDER BY g.grade DESC, s.name, s.marks;
