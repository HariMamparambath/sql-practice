-- Problem: Type of Triangle (HackerRank)
-- Link: https://www.hackerrank.com/challenges/what-type-of-triangle/problem
-- Topic: CASE
-- In plain English: categorize the rows into types of triangles based on their three sides
-- What tripped me up:
--   1. Started with WHERE, but WHERE filters rows out. To LABEL every row,
--      use CASE inside the SELECT.
--   2. CASE checks top to bottom and the first match wins. Put the
--      overriding cases first (Not A Triangle and Equilateral before Isosceles).
--   3. Triangle rule: any two sides must add up to MORE than the third.
--      Check all three pairs, and use <= (1,2,3 lies flat, not a triangle).
--   4. "All equal" is A = B AND A = C. My (A+B)/2 = C trick failed on 1,3,2.
--   5. The leftover category goes in ELSE. Don't write a condition for it.
--   6. Output text must match exactly: 'Not A Triangle' with a capital A.
--
-- Habit: test each condition against small edge cases (1,2,3 / 1,3,2 / 5,1,1)
-- before submitting.

SELECT
    CASE
        WHEN A+B <= C OR B+C <= A OR A+C <= B THEN 'Not A Triangle'
        WHEN A = B AND A = C THEN 'Equilateral'
        WHEN A = B OR A = C OR B = C THEN 'Isosceles'
        ELSE 'Scalene'
    END
FROM TRIANGLES;
