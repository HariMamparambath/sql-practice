-- Problem: Weather Observation Station 7 (HackerRank)
-- Link: https://www.hackerrank.com/challenges/weather-observation-station-7/problem
-- Topic: LIKE, wildcards, DISTINCT
-- In plain English: list each city name once if it ends with a vowel
-- What tripped me up: nothing
-- Other approach: REGEXP (below)

--My solution
SELECT DISTINCT CITY
FROM STATION
WHERE RIGHT(CITY,1) IN ('a','e','i','o','u');

--REGEXP solution
SELECT DISTINCT CITY
FROM STATION
WHERE CITY REGEXP '[aeiou]$';
