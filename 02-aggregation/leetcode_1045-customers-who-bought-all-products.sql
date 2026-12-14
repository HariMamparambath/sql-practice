-- Problem: 1045. Customers Who Bought All Products (Leetcode)
-- Link: https://leetcode.com/problems/customers-who-bought-all-products/
-- Topic: GROUP BY + HAVING compared against a scalar subquery
-- In plain English: Find customers who bought every product in the Product
--   table. A customer qualifies if the number of DIFFERENT products they
--   bought equals the total number of products.
-- What tripped me up:
--   1. Planned a LEFT JOIN to Product so products nobody bought would be
--      counted. Not needed: the total comes from Product directly, so every
--      product is included anyway.
--   2. Wrote COUNT(SELECT product_key FROM Product). COUNT can't wrap a
--      subquery. The subquery goes in its own brackets with COUNT inside:
--      (SELECT COUNT(product_key) FROM Product).
--   3. Needed DISTINCT inside COUNT. The Customer table has no primary key,
--      so a customer could buy the same product twice and get counted twice.
-- Pattern to remember ("did X do ALL of Y?"):
--   GROUP BY x
--   HAVING COUNT(DISTINCT y) = (SELECT COUNT(*) FROM all_y_table)
-- Notes:
--   - SELECT DISTINCT isn't needed after GROUP BY; grouping already gives
--     one row per customer.

SELECT customer_id 
FROM customer
GROUP BY customer_id
HAVING COUNT(DISTINCT product_key) = (SELECT COUNT(product_key) FROM product);
