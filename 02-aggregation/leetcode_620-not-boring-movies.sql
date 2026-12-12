-- Problem: 620. Not Boring Movies (Leetcode)
-- Link: https://leetcode.com/problems/not-boring-movies/
-- Topic: Filtering (WHERE with MOD, AND, !=), ORDER BY
-- In plain English: Show movies with an odd id whose description isn't
--   'boring', sorted by rating from highest to lowest.
-- What tripped me up: Nothing.
-- Notes:
--   - Odd check: MOD(id, 2) != 0. This is safer than MOD(id, 2) = 1,
--     because MOD of a negative odd number gives -1, not 1.
--   - id % 2 does the same thing as MOD(id, 2) in MySQL.
--   - != and <> both mean "not equal". <> is the SQL standard; != works
--     in most databases.
--   - != never matches NULL. If description could be NULL, those rows
--     would be dropped too. Add OR description IS NULL to keep them.

SELECT *
FROM cinema
WHERE MOD(id,2) != 0 AND description != 'boring'
ORDER BY rating DESC;
