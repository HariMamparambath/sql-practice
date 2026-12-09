-- Problem: 1280. Students and Examinations (Leetcode)
-- Link: https://leetcode.com/problems/students-and-examinations/description/
-- Topic: CROSS JOIN, LEFT JOIN, ORDER BY, GROUP BY
-- In plain English: output the student name and the possible subjects they can take examinations for and how many examinations for each of those subjects they took
-- What tripped me up:
--   1. Output needs EVERY student x subject pair, even with 0 exams.
--      Joining through examinations only gives pairs that already exist.
--      Fix: CROSS JOIN students and subjects first to build the full grid.
--   2. The LEFT JOIN onto the grid needs BOTH conditions in ON
--      (same student AND same subject), or every exam a student took
--      attaches to every subject row.
--   3. COUNT(*) counts the NULL row as 1. COUNT(column) skips NULLs,
--      so a missing exam correctly shows 0.
--   4. GROUP BY / ORDER BY with the grid's columns, not the
--      examinations columns, which can be NULL.
--
-- Pattern: "show every combination, even zeros"
--   = CROSS JOIN for the grid, LEFT JOIN the facts, COUNT(column).

SELECT s.student_id, s.student_name, sb.subject_name, COUNT(e.subject_name) AS attended_exams
FROM students s
CROSS JOIN subjects sb
LEFT JOIN examinations e
    ON s.student_id = e.student_id AND sb.subject_name = e.subject_name
GROUP BY s.student_id, sb.subject_name
ORDER BY s.student_id, sb.subject_name;
