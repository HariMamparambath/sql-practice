-- Problem: Japanese Cities' Names (HackerRank)
-- Link: https://www.hackerrank.com/challenges/japanese-cities-name/problem
-- Topic: SELECT, WHERE
-- In plain English: show only the names of Japanese cities
-- What tripped me up: nothing, made a minor mistake and entered 'JAPAN' instead of 'JPN' for the Country code

SELECT NAME
FROM CITY
WHERE COUNTRYCODE = 'JPN';
