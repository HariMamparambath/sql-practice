-- Problem: Revising the Select Query I (HackerRank)
-- Link: https://www.hackerrank.com/challenges/revising-the-select-query/problem
-- Topic: SELECT, WHERE, AND
-- In plain English: show every column for US cities with more than 100,000 people
-- What tripped me up: nothing, but use single quotes for text values
SELECT *
FROM CITY
WHERE POPULATION > 100000 AND COUNTRYCODE = 'USA';
