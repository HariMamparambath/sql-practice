-- Problem: 1174. Immediate Food Delivery II (Leetcode)
-- Link: https://leetcode.com/problems/immediate-food-delivery-ii/
-- Topic: Subquery with IN on two columns, MIN per group, AVG of CASE
-- In plain English: Look only at each customer's FIRST order. What percent of
--   those first orders were "immediate" (delivered on the preferred date)?
--   Round to 2 decimals.
-- What tripped me up:
--   1. Used GROUP BY + ORDER BY + LIMIT 1 to find first orders. LIMIT 1 keeps
--      ONE row for the whole table, not one per customer. Each customer's first
--      order date is MIN(order_date) with GROUP BY customer_id.
--   2. Forgot END to close the CASE. Every CASE needs END.
--   3. Divided by order_date to get a percentage. AVG of 1s and 0s already
--      gives the fraction, then multiply by 100.
--   4. Didn't know how to keep only the first orders. Match on
--      (customer_id, order_date) IN (subquery) to filter on two columns at once.
-- Why two columns, not just order_date: a date alone forgets WHOSE first order
--   it was. If customer 2 ordered on 08-01 (customer 1's first date), a
--   date-only match would wrongly keep it. Match on who AND what.
-- How to read it: inside out. The subquery finds each customer's first date,
--   WHERE keeps only those orders, and the outer SELECT averages them.
-- Pattern to remember: "the first / latest / highest X per person"
--   -> subquery with MIN/MAX + GROUP BY, then (person, value) IN (subquery)

-- My solution
SELECT ROUND(AVG(CASE WHEN order_date = customer_pref_delivery_date THEN 1 ELSE 0 END)*100,2) AS immediate_percentage
FROM delivery
WHERE (customer_id, order_date) IN (
    SELECT customer_id, MIN(order_date)
    FROM delivery
    GROUP BY customer_id);
