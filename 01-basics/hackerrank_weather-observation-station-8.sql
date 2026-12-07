-- Problem: Weather Observation Station 8 (HackerRank)
-- Link: https://www.hackerrank.com/challenges/weather-observation-station-8/problem
-- Topic: LIKE, wildcards, DISTINCT
-- In plain English: list each city name once if it starts and ends with a vowel
-- What tripped me up: I used square brackets for the list, confusing sql syntax with python
-- Other approach: REGEXP (below)

-- My solution
SELECT DISTINCT CITY
FROM STATION
WHERE LEFT(CITY,1) IN ('a','e','i','o','u') AND RIGHT(CITY,1) IN ('a','e','i','o','u');

--Alternate solution
SELECT DISTINCT CITY
FROM STATION
WHERE CITY REGEXP '^[aeiou].*[aeiou]$';
