-- Problem: 1731. The Number of Employees Which Report to Each Employee (LeetCode)
-- Link: https://leetcode.com/problems/the-number-of-employees-which-report-to-each-employee/
-- Topic: Self join (employee -> manager), GROUP BY, COUNT, AVG, ROUND
-- In plain English: For each manager: their id, name, how many people report to them, and the average age of those reports (rounded to a whole number).
-- What tripped me up: visualizing what the join does and deciding what alias needs to be used for each column when using the select query

SELECT m.employee_id, m.name, COUNT(e.reports_to) AS reports_count, ROUND(AVG(e.age),0) AS average_age
FROM employees e
JOIN employees m
    ON e.reports_to = m.employee_id
GROUP BY m.employee_id
ORDER BY employee_id;
