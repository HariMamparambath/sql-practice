-- Problem: Weather Observation Station 3 (HackerRank)
-- Link: https://www.hackerrank.com/challenges/weather-observation-station-3/problem
-- Topic: SELECT DISTINCT, MOD
-- In plain English: show every unique city from the station table whose ID is an even number
-- What tripped me up: I put CITY in brackets at first, but it's not a function; I used the '%' function instead of MOD() which is more portable 

SELECT DISTINCT CITY
FROM STATION 
WHERE MOD(ID, 2) = 0;
