-- Problem: Japanese Cities' Attributes (HackerRank)
-- Link: https://www.hackerrank.com/challenges/japanese-cities-attributes/problem
-- Topic: SELECT, WHERE
-- In plain English: show every column for Japanese cities
-- What tripped me up: nothing

SELECT *
FROM CITY
WHERE COUNTRYCODE = 'JPN';
