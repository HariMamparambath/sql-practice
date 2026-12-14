-- Problem: 1193. Monthly Transactions I (Leetcode)
-- Link: https://leetcode.com/problems/monthly-transactions-i/
-- Topic: GROUP BY two columns, DATE_FORMAT, conditional aggregation (CASE inside SUM)
-- In plain English: For each month and country, show the number of
--   transactions, how many were approved, the total amount, and the
--   approved amount.
-- What tripped me up:
--   1. Didn't know how to turn a date into year-month.
--      DATE_FORMAT(trans_date, '%Y-%m') gives '2018-12'.
--   2. Tried SUM(SELECT amount FROM ... WHERE state = 'approved') for the
--      approved total. A subquery inside SUM returns a whole list and isn't
--      tied to each group. Same fix as approved_count: CASE inside SUM.
-- Pattern to remember (CASE inside SUM):
--   - THEN 1           -> COUNTS the rows that match
--   - THEN some_column -> ADDS UP that column for the rows that match
--   - ELSE 0 so non-matching rows add nothing
-- Notes:
--   - Other ways to get year-month: LEFT(trans_date, 7) or
--     SUBSTRING(trans_date, 1, 7).

SELECT  DATE_FORMAT(trans_date, '%Y-%m') AS month,
        country, 
        COUNT(*) AS trans_count,
        SUM(CASE WHEN state = 'approved' THEN 1 ELSE 0 END) AS approved_count,
        SUM(amount) AS trans_total_amount,
        SUM(CASE WHEN state = 'approved' THEN amount ELSE 0 END) AS approved_total_amount
FROM transactions
GROUP BY country, month
