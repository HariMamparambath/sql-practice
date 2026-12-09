-- Problem: African Cities (HackerRank)
-- Link: https://www.hackerrank.com/challenges/african-cities/problem
-- Topic: INNER JOIN, WHERE
-- In plain English: Select all the names of cities in Africa
-- What tripped me up: nothing

SELECT ci.name 
FROM city ci
INNER JOIN country co
    ON ci.countrycode = co.code
WHERE continent = 'Africa';
