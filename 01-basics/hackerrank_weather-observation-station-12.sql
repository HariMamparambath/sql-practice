-- Problem: Weather Observation Station 12 (HackerRank)
-- Link: https://www.hackerrank.com/challenges/weather-observation-station-12/problem
-- Topic: LIKE, wildcards, DISTINCT
-- In plain English: list each city name once if it doesnt end with and start with a vowel
-- What tripped me up: nothing
-- Other approach: REGEXP (below)

-- My solution
SELECT DISTINCT CITY
FROM STATION
WHERE LEFT(CITY,1) NOT IN ('a','e','i','o','u') AND RIGHT(CITY,1) NOT IN ('a','e','i','o','u');

-- Other approach
SELECT DISTINCT CITY
FROM STATION
WHERE CITY NOT REGEXP '^[aeiou]'
  AND CITY NOT REGEXP '[aeiou]$';
