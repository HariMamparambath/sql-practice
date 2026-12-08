-- Problem: Weather Observation Station 18 and 19 (HackerRank)
-- Link: https://www.hackerrank.com/challenges/weather-observation-station-18/problem ; https://www.hackerrank.com/challenges/weather-observation-station-19/problem
-- Topic: Aggregates
-- In plain English: find the manhattan distance
-- What tripped me up: Knowing the SQRT() POWER(x,2) functions

-- Weather Observation Station 18
SELECT ROUND(ABS(MIN(LAT_N)-MAX(LAT_N)) + ABS(MIN(LONG_W)-MAX(LONG_W)),4)
FROM STATION;

-- Weather Observation Station 19
SELECT ROUND(SQRT(POWER(MIN(LAT_N)-MAX(LAT_N),2)+POWER(MIN(LONG_W)-MAX(LONG_W),2)),4)
FROM STATION;
