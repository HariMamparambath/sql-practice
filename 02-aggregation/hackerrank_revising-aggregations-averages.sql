-- Problem: Revising Aggregations - Averages (HackerRank)
-- Link: https://www.hackerrank.com/challenges/revising-aggregations-the-average-function/problem
-- Topic: AVG()
-- In plain English: ouptut the average population of all the cities in california
-- What tripped me up: nothing

SELECT AVG(POPULATION)
FROM CITY
WHERE DISTRICT = 'California';
