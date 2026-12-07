-- Problem: Weather Observation Station 6 (HackerRank)
-- Link: https://www.hackerrank.com/challenges/weather-observation-station-6/problem
-- Topic: LIKE, wildcards, DISTINCT
-- In plain English: list each city name once if it starts with a vowel
-- What tripped me up: LIKE with five ORs works, but it gets long and repetitive
-- Other approach: LEFT() + IN, or REGEXP (below)

-- My solution
SELECT DISTINCT CITY
FROM STATION
WHERE CITY LIKE 'a%' OR CITY LIKE 'e%' OR CITY LIKE 'i%'
   OR CITY LIKE 'o%' OR CITY LIKE 'u%';

-- Cleaner: check the first letter against a list
SELECT DISTINCT CITY
FROM STATION
WHERE LEFT(CITY, 1) IN ('a', 'e', 'i', 'o', 'u');

-- Shortest (MySQL): a regular expression
SELECT DISTINCT CITY
FROM STATION
WHERE CITY REGEXP '^[aeiou]';
