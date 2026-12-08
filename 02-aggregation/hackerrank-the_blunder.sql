-- Problem: The Blunder (HackerRank)
-- Link: https://www.hackerrank.com/challenges/the-blunder/problem
-- Topic: CEIL(), AVG(), REPLACE()
-- In plain English: fins the difference between the actual average salary and the erroneous salary entered by samantha(without the zeroes)
-- What tripped me up: I used ROUND() instead of CEIL() --> its always important to round numbers up esepcially when it comes to financial data
                      -- I was also unsure of functions like REPLACE(), CAST()
                      -- Use CAST() and then 'AS UNSIGNED' to automatically keep it as the INTEGER it was since REPLACE converts it to text. While AVG() converts that text back into NUMBER its a good practice to keep in mind. Use 'AS UNSIGNED' for MySQL, for other databases use 'AS INT'

-- My solution
SELECT CEIL(AVG(SALARY) - AVG(CAST(REPLACE(SALARY,'0','') AS UNSIGNED)))
FROM EMPLOYEES;
