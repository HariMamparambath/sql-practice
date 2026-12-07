-- Problem: Higher Than 75 Marks (HackerRank)
-- Link: https://www.hackerrank.com/challenges/more-than-75-marks/problem
-- Topic: SELECT, WHERE, ORDER BY, RIGHT()
-- In plain English: list the names of students who have scored more than 75 maarks and arrange them by the last three letters of their name, follwoed by their id number
-- What tripped me up: nothing

SELECT NAME
FROM STUDENTS
WHERE MARKS > 75
ORDER BY RIGHT(NAME,3), ID;
