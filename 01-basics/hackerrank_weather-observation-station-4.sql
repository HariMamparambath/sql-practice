-- Problem: Weather Observation Station IV (HackerRank)
-- Link: https://www.hackerrank.com/challenges/weather-observation-station-4/problem
-- Topic: SELECT, WHERE, COUNT()
-- In plain English: show the difference between total number of cities and distinct cities
-- What tripped me up: I used MINUS but MINUS is a set operator (Rows in A not in B), not arithmetic

SELECT COUNT(CITY) - COUNT(DISTINCT CITY)
FROM STATION;
