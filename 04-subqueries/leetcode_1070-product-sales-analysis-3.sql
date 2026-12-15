-- Problem: 1070. Product Sales Analysis III (Leetcode)
-- Link: https://leetcode.com/problems/product-sales-analysis-iii/
-- Topic: Subquery with (who, what) IN, MIN per group, keeping ALL matching rows
-- In plain English: For each product, find the first year it was sold, then
--   return EVERY sale from that year (product_id, first_year, quantity, price).
-- What tripped me up:
--   1. Put MIN(year) and GROUP BY product_id in the main query. It passed the
--      example by luck: quantity and price weren't grouped or aggregated, so
--      MySQL picked one row at random. It also squashes multiple first-year
--      sales into one row, but the problem wants ALL of them.
--   2. Didn't get why MIN can't go in the outer query. MIN is an aggregate, and
--      aggregates squash many rows into one. You can't squash rows and keep
--      every row in the same query level.
-- The fix (two steps):
--   Step 1, subquery: squash only to FIND each product's first year.
--   Step 2, outer query: go back to the full table and keep every row whose
--     (product_id, year) matches. No GROUP BY outside, so every match survives.
-- Red flag: a plain column in SELECT that isn't in GROUP BY and isn't inside
--   COUNT/SUM/MAX etc. usually means the query is wrong, even if it runs.


SELECT product_id, year AS first_year, quantity, price
FROM sales
WHERE (product_id, year) IN (
    SELECT product_id, MIN(year)
    FROM sales
    GROUP BY product_id 
);
