-- Problem: Weather Observation Station 10 (HackerRank)
-- Link: https://www.hackerrank.com/challenges/weather-observation-station-10/problem
-- Topic: LIKE, wildcards, DISTINCT
-- In plain English: list each city name once if it doesn't end with a vowel
-- What tripped me up: nothing
-- Other approach: REGEXP (below)

-- My solution
SELECT DISTINCT CITY
FROM STATION
WHERE RIGHT(CITY,1) NOT IN ('a','e','i','o','u');

-- Other approach
SELECT DISTINCT CITY
FROM STATION
WHERE CITY NOT REGEXP '[aeiou]$';
