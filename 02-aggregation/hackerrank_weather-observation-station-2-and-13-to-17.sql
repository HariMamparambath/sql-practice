-- Problem: Weather Observation Station 2, 13-17 (HackerRank)
-- Link: https://www.hackerrank.com/challenges/weather-observation-station-17/problem
-- Topic: Aggregates
-- What tripped me up: Remember that Aggregates cannot be processed in the WHERE clause, so you need to use a subquery

-- Weather Observation Station 2; Output the total sum of latitudes and longitudes and round both values to 2 decimal places
SELECT ROUND(SUM(LAT_N), 2), ROUND(SUM(LONG_W),2)
FROM STATION;

-- Weather Observation Station 13; Output the Sum of latitudes that are between 38.7880 and 137.2345 and round the value to 4 decimal places
SELECT ROUND(SUM(LAT_N), 4)
FROM STATION
WHERE LAT_N BETWEEN 38.7880 AND 137.2345;

-- Weather Observation Station 14; Output the Maximum Latitude which is below 137.2345 and round it to 4 decimal places
SELECT ROUND(MAX(LAT_N), 4)
FROM STATION
WHERE LAT_N < 137.2345;

-- Weather Observation Station 15; Output the Longitude with the longest latitude that is below 137.2345, rounded by 4 decimal places
SELECT ROUND (LONG_W,4)
FROM STATION 
WHERE LAT_N = (
    SELECT MAX(LAT_N) 
    FROM STATION 
    WHERE LAT_N < 137.2345
);

-- Weather Observation Station 16; Output the smallest latitude that is below 38.7780, rounded by 4 decimal places
SELECT ROUND(MIN(LAT_N),4)
FROM STATION 
WHERE LAT_N > 38.7780;

-- Weather Observation Station 17; Output the longitude which has the smallest latitude above 38.7780, rounded by 4 decimal places
SELECT ROUND(LONG_W, 4)
FROM STATION 
WHERE LAT_N = (
    SELECT MIN(LAT_N)
    FROM STATION 
    WHERE LAT_N > 38.7780
);
