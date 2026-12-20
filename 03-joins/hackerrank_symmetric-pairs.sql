-- Problem: Symmetric Pairs (HackerRank)
-- Link: https://www.hackerrank.com/challenges/symmetric-pairs/problem
-- Topic: Self join with a CROSSED condition, GROUP BY + HAVING, UNION
-- In plain English:
--   A row (X, Y) is symmetric if a DIFFERENT row has the numbers flipped: (Y, X).
--   Print each symmetric pair once (the version with X <= Y), sorted by X.
-- How I read the definition:
--   X1 = Y2 and X2 = Y1, so f1's X matches f2's Y, and f1's Y matches f2's X.
-- What tripped me up:
--   - Joining X = X and Y = Y just matches every row to itself. The condition
--     has to be CROSSED (f1.X = f2.Y AND f1.Y = f2.X).
--   - Why one join isn't enough: rows where X = Y break it.
--       * A lone (20, 20) matches ITSELF in the join (20 = 20 both ways),
--         so it gets printed even though it has no partner.
--       * Two (20, 20) rows (A and B) give 4 matches: A-A, A-B, B-A, B-B.
--     So: X < Y uses the join (a row can't match itself when X != Y),
--         X = Y uses GROUP BY + HAVING COUNT(*) > 1 (does it appear twice?).

-- UNION rules:
--   - UNION removes duplicate rows; UNION ALL keeps them.
--     Here, UNION also cleans up any pair the join outputs more than once.
--   - Both halves need the same number of columns, in the same order.
--   - One ORDER BY at the end sorts the combined result.

-- My solution
SELECT f1.X, f1.Y 
FROM functions f1
JOIN functions f2
 ON f1.X = f2.Y 
 AND f1.Y = f2.X
WHERE f1.X < f1.Y
UNION 
SELECT X, Y 
FROM functions 
WHERE X = Y 
GROUP BY X, Y
HAVING COUNT(*) > 1
ORDER BY X;

-- Other approach (one query, no UNION):
SELECT f1.X, f1.Y
FROM Functions f1
JOIN Functions f2
  ON f1.X = f2.Y AND f1.Y = f2.X
WHERE f1.X <= f1.Y
GROUP BY f1.X, f1.Y
HAVING COUNT(*) > 1 OR f1.X < f1.Y
ORDER BY f1.X;
