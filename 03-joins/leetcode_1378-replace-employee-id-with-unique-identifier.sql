-- Problem: 1378. Replace Employee ID With The Unique Identifier (Leetcode)
-- Link: https://leetcode.com/problems/replace-employee-id-with-the-unique-identifier/description/
-- Topic: LEFT JOIN
-- In plain English: Create a table with customer names and their unique ids which are on two different tables
-- What tripped me up: I used INNER JOIN at first but that gets rid of all the null value rows, to keep the null value rows lEFT JOIN is recommended

SELECT unique_id, name
FROM employees
LEFT JOIN employeeUNI
ON employees.id = employeeUNI.id;
