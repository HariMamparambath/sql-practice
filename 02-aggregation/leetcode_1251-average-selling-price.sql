-- Problem: 1251. Average Selling Price (Leetcode)
-- Link: https://leetcode.com/problems/average-selling-price/
-- Topic: LEFT JOIN with a range condition in ON, weighted average, IFNULL
-- In plain English: For each product, find the average price per unit sold:
--   total revenue / total units. Each sale uses the price that was active on
--   its purchase date. Products with no sales show 0. Round to 2 decimals.
-- What tripped me up:
--   1. JOIN dropped products with no sales. Needed LEFT JOIN to keep every
--      product.
--   2. The date check had to move from WHERE into ON. With a LEFT JOIN, a
--      WHERE on the right table runs after the join and drops the NULL rows
--      again.
--   3. Products with no sales gave NULL (NULL / NULL). IFNULL(x, 0) turns
--      that into 0.
-- Why the date check can't go in HAVING: joining on product_id alone pairs
--   every price period with every sale (2 prices x 2 sales = 4 rows). The
--   mismatched pairs must be removed BEFORE SUM runs. HAVING runs after
--   grouping, so it can only keep or drop whole products, not single rows.
-- Notes:
--   - Weighted average = SUM(price * units) / SUM(units), not AVG(price).
--     AVG(price) would count a 1-unit sale the same as a 100-unit sale.
--   - COALESCE(x, 0) does the same as IFNULL(x, 0) and works in every
--     database.

SELECT p.product_id, ROUND(IFNULL(SUM(p.price * u.units)/SUM(u.units),0),2) AS average_price
FROM prices p
LEFT JOIN unitssold u
    ON p.product_id = u.product_id
    AND u.purchase_date BETWEEN p.start_date AND p.end_date
GROUP BY p.product_id;
