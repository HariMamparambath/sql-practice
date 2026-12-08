-- Problem: The PADS (HackerRank)
-- Link: https://www.hackerrank.com/challenges/the-pads/problem
-- Topic: CONCAT, LEFT, LOWER, GROUP BY, COUNT, ORDER BY
-- In plain English: (1) list every name followed by the first letter of
--   their occupation in brackets, alphabetically; (2) count how many people
--   have each occupation and print it as a sentence, smallest count first
-- What tripped me up:
--   1. This is TWO separate queries, each ending in its own semicolon.
--   2. CONCAT glues pieces exactly as given and adds no spaces, so put
--      the spaces in yourself ('... of ' and ' ').
--   3. You can't put a whole SELECT or an alias inside CONCAT. Write
--      COUNT(Occupation) directly as one of the pieces.
--   4. To sort by the count, ORDER BY COUNT(Occupation) itself, then
--      by Occupation to break ties alphabetically.
--   5. Output must match exactly, including the full stop in 's.'
-- Python comparison: Query 1 is like f"{name}({occupation[0]})";
--   Query 2 is like value_counts() plus an f-string.


SELECT CONCAT (Name, '(', LEFT(Occupation,1),')')
FROM OCCUPATIONS
ORDER BY Name;

SELECT CONCAT (
    'There are a total of ', 
    COUNT(Occupation),
    ' ',
    LOWER(Occupation), 
    's.')
FROM OCCUPATIONS
GROUP BY Occupation
ORDER BY COUNT(Occupation), occupation;
