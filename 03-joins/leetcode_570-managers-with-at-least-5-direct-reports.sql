-- Problem: 570. Managers with at Least 5 Direct Reports (Leetcode)
-- Link: https://leetcode.com/problems/managers-with-at-least-5-direct-reports/
-- Topic: Subquery with IN / Self join, GROUP BY + HAVING
-- In plain English: Find the manager ids that show up 5 or more times in the
--   managerId column, then look up the names that belong to those ids.
-- What tripped me up:
--   1. Didn't know where to start. Fix: break it into smaller questions.
--      First find the manager ids, then get their names.
--   2. Put COUNT() in WHERE. WHERE filters single rows BEFORE grouping, so
--      counts don't exist yet. Aggregates go in HAVING, after GROUP BY.
--      Clause order: SELECT, FROM, WHERE, GROUP BY, HAVING, ORDER BY, LIMIT.
--   3. "At least 5" means >= 5, not > 5.
--   4. In the self join I flipped the ON (e.id = m.managerId), which made m
--      the employees. Rule: managerId belongs to the EMPLOYEE copy, id to the
--      MANAGER copy. Read the ON aloud to check it.
-- Notes:
--   - COUNT(column) ignores NULLs; COUNT(*) counts every row.
--   - IN is safe with NULLs, but NOT IN returns nothing if the list has a NULL.
--     For "not in", use LEFT JOIN + IS NULL instead.
--   - GROUP BY m.id alone works in MySQL/PostgreSQL because id is the primary
--     key, but SQL Server/Oracle need m.name in GROUP BY too. Include it.

570. Managers with at Least 5 Direct Reports

-- self join method
SELECT m.name
FROM employee e
JOIN employee m
    ON e.managerId = m.id
GROUP BY m.id, m.name
HAVING COUNT(m.id) >= 5;

--subquery method
SELECT name
FROM employee
WHERE id in (SELECT managerId 
            FROM employee
            GROUP BY managerId
            HAVING COUNT(*) >= 5) 
