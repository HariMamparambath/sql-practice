-- Problem: 1068. Product Sales Analysis I (Leetcode)
-- Link: https://leetcode.com/problems/product-sales-analysis-i/
-- Topic: 
-- In plain English: select the name of the product, the year, and it's price
-- What tripped me up: A couple of good habits to keep moving forward is assigning aliases to the tables and also using INNER JOIN when you know every row needs to have a match, just like in this case

SELECT product_name, year, price
FROM sales
INNER JOIN product
    ON sales.product_id = product.product_id;
