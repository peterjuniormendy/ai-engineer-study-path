-- Week 3 · Tuesday
-- Task: Copy your SQLBolt lesson 4–7 answers here.
-- Write your solution below, run it, then commit and push.

-- Exercise 4

-- List all directors of Pixar movies(alphabetically), without duplicates

SELECT DISTINCT director FROM movies
ORDER BY director ASC

-- List the last four Pixar movies released (ordered from most recent to least)

SELECT * FROM movies
ORDER BY year DESC
LIMIT 4

-- List the first five Pixar movies sorted alphabetically

SELECT * FROM movies
ORDER BY title ASC
LIMIT 5

-- List the next five Pixar movies sorted alphabetically

SELECT * FROM movies
ORDER BY title ASC
LIMIT 5 OFFSET 5

-- Exercise 5

-- List all the Canadian cities and their populations

SELECT * FROM north_american_cities
WHERE country = "Canada"

-- Order all the cities in the United States by their latitude from north to south

SELECT * FROM north_american_cities
WHERE country = "United States"
ORDER BY latitude DESC

-- List all the cities west of Chicago, ordered from west to east

SELECT city, longitude FROM north_american_cities
WHERE longitude < -87.629798
ORDER BY longitude ASC;

-- List the two largest cities in Mexico (by population)

SELECT city FROM north_american_cities
WHERE country = 'Mexico'
ORDER BY population DESC
LIMIT 2

-- List the third and fourth largest cities (by population) in the United States and their population

SELECT city, population FROM north_american_cities
WHERE country = 'United States'
ORDER BY population DESC
LIMIT 2 OFFSET 2

-- Exercise 6

-- Find the domestic and international sales for each movie

SELECT title, domestic_sales, international_sales FROM movies
INNER JOIN boxoffice
ON id = movie_id

-- Show the sales numbers for each movie that did better internationally rather than domestically

SELECT title, domestic_sales, international_sales FROM movies
INNER JOIN boxoffice
ON id = movie_id
WHERE international_sales > domestic_sales 

-- List all the movies by their ratings in descending order

SELECT title, domestic_sales, international_sales FROM movies
INNER JOIN boxoffice
ON id = movie_id
ORDER BY rating DESC 

-- Exercise 7

-- Find the list of all buildings that have employees 

SELECT DISTINCT building_name FROM buildings
LEFT JOIN employees
ON building_name = building
WHERE building_name = building

-- Find the list of all buildings and their capacity

SELECT * FROM buildings

-- List all buildings and the distinct employee roles in each building (including empty buildings)

SELECT DISTINCT building_name, role FROM buildings
LEFT JOIN employees
ON building_name = building