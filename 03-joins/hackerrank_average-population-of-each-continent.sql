-- Problem: Average Population of Each Continent (HackerRank)
-- Link: https://www.hackerrank.com/challenges/average-population-of-each-continent/problem
-- Topic: FLOOR(), JOIN()
-- In plain English: find the average population of all the cities in each continent
-- What tripped me up: was unaware of the FLOOR() function to round down. Keep in mind we use ROUND(x,2) to round to specific decimal places or when we want to round to the nearest integer irrespective of if its down or up. and we use CEIL() to round up.

SELECT co.continent, FLOOR(AVG(ci.population))
FROM city ci
INNER JOIN country co
    ON ci.countrycode = co.code
GROUP BY co.continent;
