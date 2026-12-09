-- Problem: 577. Employee Bonus (Leetcode)
-- Link: https://leetcode.com/problems/employee-bonus/description/
-- Topic: JOINS
-- In plain English: find the name and bonus of the employees whose bonus is less than 1000 and employee didn't get any bonus
-- What tripped me up: nothing

SELECT e.name, b.bonus
FROM employee e
LEFT JOIN bonus b
    ON e.empID = b.empID
WHERE b.bonus < 1000 OR b.bonus IS NULL;
