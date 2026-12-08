-- Problem: Revising Aggregations - The Count Function (HackerRank)
-- Link: https://www.hackerrank.com/challenges/revising-aggregations-the-count-function/problem
-- Topic: COUNT()
-- In plain English: output the count of cities whose population is over 100000
-- What tripped me up: nothing

SELECT COUNT(NAME)
FROM CITY
WHERE POPULATION > 100000;
