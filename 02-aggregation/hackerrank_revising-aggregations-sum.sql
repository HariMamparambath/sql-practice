-- Problem: Revising Aggregations - The Sum Function (HackerRank)
-- Link: https://www.hackerrank.com/challenges/revising-aggregations-sum/problem
-- Topic: SUM()
-- In plain English: output the total population of all the cities in california
-- What tripped me up: nothing

SELECT SUM(POPULATION)
FROM CITY
WHERE DISTRICT = 'California';
