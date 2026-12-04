-- Problem: Weather Observation Station V (HackerRank)
-- Link: https://www.hackerrank.com/challenges/weather-observation-station-5/problem
-- Topic: SELECT, CHAR_LENGTH(), ORDER BY, LIMIT
-- In plain English: show the two cities with the highest and lowest character counts and their respective counts (if there are two or more cities with the lowest or highest cahracters, choose the one that comes alphabetically first)
-- What tripped me up: I forgot how to select specific lines through LIMIT, I thought the function to select the character lengths was just CHAR() - which hust converts numbers into characters

SELECT CITY, CHAR_LENGTH(CITY)
FROM STATION 
ORDER BY CHAR_LENGTH(CITY), CITY
LIMIT 1;

SELECT CITY, CHAR_LENGTH(CITY)
FROM STATION 
ORDER BY CHAR_LENGTH(CITY) DESC, CITY
LIMIT 1;
