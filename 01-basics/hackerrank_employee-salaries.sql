-- Problem: Employee Salaries (HackerRank)
-- Link: https://www.hackerrank.com/challenges/salary-of-employees/problem
-- Topic: SELECT, WHERE, ORDER BY
-- In plain English: Create a list of all the employees ordered by employee ids whose salries are above 2000USD per month and have been working for less than 10 months
-- What tripped me up: nothing

SELECT name
FROM employee
WHERE salary > 2000
    AND months < 10
ORDER BY employee_id;
