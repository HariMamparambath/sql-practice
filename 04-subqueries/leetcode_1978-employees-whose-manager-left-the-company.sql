-- Problem: 1978. Employees Whose Manager Left the Company (Leetcode)
-- Link: https://leetcode.com/problems/employees-whose-manager-left-the-company/
-- Topic: NOT IN with a subquery, NULL handling, ORDER BY
-- In plain English: Find employees earning under $30,000 whose manager is no
--   longer in the company (their manager_id doesn't match any employee_id).
--   Sort by employee_id.
-- What tripped me up:
--   1. Wrote manager_id NOT IN employee_id. Without a subquery, that compares
--      each row with ITSELF ("is my manager someone other than me?"), which is
--      true for almost everyone. NOT IN needs a LIST, which means a subquery
--      in brackets: (SELECT employee_id FROM Employees).
-- NULL checks:
--   - The list inside NOT IN: if it has even one NULL, NOT IN returns nothing.
--     Safe here, because employee_id is the primary key and can't be NULL.
--   - Employees with no manager (NULL) are dropped automatically, which is
--     correct: having no manager isn't the same as a manager who left.

SELECT employee_id
FROM employees
WHERE salary < 30000 AND manager_id NOT IN (SELECT employee_id FROM employees)
ORDER BY employee_id;
