-- Problem: Average Population (HackerRank)
-- Link: https://www.hackerrank.com/challenges/average-population/problem
-- Topic: AVG(), ROUND()
-- In plain English: list the average population of all the cities in the table
-- What tripped me up: i tried to overcomplicate it and thought the question was asking me to find the averages of all the cities in country

SELECT ROUND(AVG(POPULATION),0)
FROM CITY;
