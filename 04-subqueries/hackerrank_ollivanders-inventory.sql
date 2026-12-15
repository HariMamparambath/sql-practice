-- Problem: Ollivander's Inventory (HackerRank)
-- Link: https://www.hackerrank.com/challenges/harry-potter-and-wands/problem
-- Topic: JOIN + subquery with a three-column IN, MIN per group
-- In plain English: For each combination of power and age, find the cheapest
--   non-evil wand. Show id, age, coins_needed, power. Sort by power (high to
--   low), then age (high to low).
-- What tripped me up:
--   1. My subquery found ONE minimum for the whole table. "For each power and
--      age" means the subquery needs a GROUP BY.
--   2. Sorted power ascending. Both sorts needed DESC.
--   3. Didn't know how to build the IN tuple. Recipe:
--      (a) find the group from "for each" -> age and power
--      (b) find the value per group -> MIN(coins_needed)
--      (c) left side = group columns + value column, in the same order as the
--          subquery's SELECT.
-- Why code instead of age: age lives in Wands_Property, but each code has
--   exactly one age, so same code = same age. Grouping by code keeps the
--   subquery inside Wands with no extra join.

SELECT w.id, wp.age, w.coins_needed, w.power
FROM wands w
JOIN wands_property wp
    ON w.code = wp.code
WHERE wp.is_evil = 0
AND (w.code, w.power, w.coins_needed) IN (
    SELECT code, power, MIN(coins_needed)
    FROM wands
    GROUP BY code, power
)
ORDER BY w.power DESC, wp.age DESC;
