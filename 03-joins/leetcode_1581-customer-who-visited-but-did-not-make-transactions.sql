-- Problem: 1581. Customer Who Visited but Did Not Make Any Transactions
-- Link: https://leetcode.com/problems/customer-who-visited-but-did-not-make-any-transactions/description/
-- Topic: JOINS
-- In plain English: find the ids of users who visited without making any transactions and how many times they visited like this
-- What tripped me up: Inner JOIN kept the visits WITH transactions, the opposite of what I needed. COUNT() can't filter. Anti-join pattern: LEFT JOIN, then WHERE right_table.key IS NULL.

SELECT v.customer_id, COUNT(*) AS count_no_trans
FROM visits v
LEFT JOIN transactions t
    ON v.visit_id = t.visit_id
WHERE t.visit_id IS NULL
GROUP BY v.customer_id;
