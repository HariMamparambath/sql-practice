-- Problem: 1789. Primary Department for Each Employee (LeetCode)
-- Link: https://leetcode.com/problems/primary-department-for-each-employee/
-- Topic: UNION, GROUP BY + HAVING, subquery with IN
-- In plain English: Select the employee and their respective department_id when they have only one department or their primary department 
-- What tripped me up:
--   First try: WHERE primary_flag = 'Y' AND ( SELECT employee_id, department_id ... )
--   Error: "Operand should contain 1 column(s)". So a good reminder is that when we use a subquery in where it should return one value not multiple unless use use IN

-- My approach
SELECT employee_id, department_id
FROM employee
WHERE primary_flag = 'Y'
UNION
SELECT employee_id, department_id
FROM employee
GROUP BY employee_id
HAVING COUNT(*) = 1;

-- Other approach (one query, the fixed version of my first try):
SELECT employee_id, department_id
FROM Employee
WHERE primary_flag = 'Y'
 OR employee_id IN (
  SELECT employee_id
  FROM Employee
  GROUP BY employee_id
  HAVING COUNT(*) = 1
);
