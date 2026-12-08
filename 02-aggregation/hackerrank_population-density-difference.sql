-- Problem: Population Density Difference (HackerRank)
-- Link: https://www.hackerrank.com/challenges/population-density-difference/problem
-- Topic: MAX(), MIN()
-- In plain English: find the difference between the city with the most and least population
-- What tripped me up: nothing
  
SELECT MAX(POPULATION) - MIN(POPULATION)
FROM CITY;
