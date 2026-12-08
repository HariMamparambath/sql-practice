-- Problem: Top Earners (HackerRank)
-- Link: https://www.hackerrank.com/challenges/earnings-of-employees/problem
-- Topic: 
-- In plain English: output the maximum total salary and how many people have that maximum total salary
-- What tripped me up: Aggregates can't go in WHERE. HAVING only sees one group at a time. To get the top group: GROUP BY, ORDER BY DESC, LIMIT 1
-- Other approach: subquery method(below)

-- My solution
SELECT months*salary as total_salary, COUNT(*)
FROM Employee
GROUP BY total_salary
ORDER BY total_salary DESC
LIMIT 1;

-- Other approach (The subquery in brackets runs first and calculates the overall maximum. By the time WHERE checks each row, that number already exists. That's how we get around "no aggregates in WHERE", which tripped me up on my first try)
SELECT MAX(months*salary), COUNT(*)
FROM Employee
WHERE months*salary = (SELECT MAX(months*salary) FROM Employee);
