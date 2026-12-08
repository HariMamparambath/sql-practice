-- Problem: Japan Population (HackerRank)
-- Link: https://www.hackerrank.com/challenges/japan-population/problem
-- Topic: SUM()
-- In plain English: ouptut japan's total population
-- What tripped me up: nothing

SELECT SUM(POPULATION)
FROM CITY
WHERE COUNTRYCODE = 'JPN';
