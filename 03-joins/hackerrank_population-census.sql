-- Problem: Population Census (HackerRank)
-- Link: https://www.hackerrank.com/challenges/asian-population/problem
-- Topic: INNER JOIN
-- In plain English: list the total population of all the cities in Asia
-- What tripped me up: Nothing

SELECT SUM(ci.population)
FROM CITY ci
INNER JOIN COUNTRY co
    ON ci.countrycode = co.code
WHERE co.continent = 'Asia';
