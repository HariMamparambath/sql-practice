-- Problem: 596. Classes More Than 5 Students (Leetcode)
-- Link: https://leetcode.com/problems/classes-more-than-5-students/
-- Topic: GROUP BY + HAVING
-- In plain English: Find every class that has 5 or more students.
-- What tripped me up: Put COUNT() in WHERE. Forgot that aggregations can't
--   be used in the WHERE clause because WHERE runs BEFORE GROUP BY. It checks
--   one row at a time, so there are no groups to count yet.
-- Check before every query:
--   - Condition uses COUNT, SUM, AVG, MAX or MIN? -> HAVING (after GROUP BY)
--   - Condition is about a plain value in one row? -> WHERE
-- Notes:
--   - "At least 5" means >= 5.
--   - DISTINCT isn't needed here because (student, class) is the primary key,
--     so no student appears twice in a class. It's a safe habit when
--     duplicates are possible.

SELECT class
FROM Courses
GROUP BY class
HAVING COUNT(DISTINCT student) >= 5;
