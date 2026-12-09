-- Week 3 · Tuesday
-- Task: Copy your SQLBolt lesson 4–7 answers here.
-- Write your solution below, run it, then commit and push.

-- Exercise 4

-- List all directors of Pixar movies(alphabetically), without duplicates

SELECT DISTINCT director FROM movies
ORDER BY director ASC;

-- List the last four Pixar movies released (ordered from most recent to least)

SELECT * FROM movies
ORDER BY year DESC
LIMIT 4;

-- List the first five Pixar movies sorted alphabetically

SELECT * FROM movies
ORDER BY title ASC
LIMIT 5;

-- List the next five Pixar movies sorted alphabetically

SELECT * FROM movies
ORDER BY title ASC
LIMIT 5 OFFSET 5;

-- Exercise 5

-- List all the Canadian cities and their populations

SELECT * FROM north_american_cities
WHERE country = 'Canada';

-- Order all the cities in the United States by their latitude from north to south

SELECT * FROM north_american_cities
WHERE country = 'United States'
ORDER BY latitude DESC;

-- List all the cities west of Chicago, ordered from west to east

SELECT city, longitude FROM north_american_cities
WHERE longitude < -87.629798
ORDER BY longitude ASC;

-- List the two largest cities in Mexico (by population)

SELECT city FROM north_american_cities
WHERE country = 'Mexico'
ORDER BY population DESC
LIMIT 2;

-- List the third and fourth largest cities (by population) in the United States and their population

SELECT city, population FROM north_american_cities
WHERE country = 'United States'
ORDER BY population DESC
LIMIT 2 OFFSET 2;

-- Exercise 6

-- Find the domestic and international sales for each movie

SELECT title, domestic_sales, international_sales FROM movies
INNER JOIN boxoffice
ON movies.id = boxoffice.movie_id;

-- Show the sales numbers for each movie that did better internationally rather than domestically

SELECT title, domestic_sales, international_sales FROM movies
INNER JOIN boxoffice
ON movies.id = boxoffice.movie_id
WHERE boxoffice.international_sales > boxoffice.domestic_sales;

-- List all the movies by their ratings in descending order

SELECT title, domestic_sales, international_sales, rating FROM movies
INNER JOIN boxoffice
ON movies.id = boxoffice.movie_id
ORDER BY rating DESC;

-- Exercise 7

-- Find the list of all buildings that have employees 

SELECT DISTINCT building_name FROM buildings
INNER JOIN employees
ON buildings.building_name = employees.building
WHERE buildings.building_name = employees.building;

-- Find the list of all buildings and their capacity

SELECT * FROM buildings;

-- List all buildings and the distinct employee roles in each building (including empty buildings)

SELECT DISTINCT building_name, role FROM buildings
LEFT JOIN employees
ON buildings.building_name = employees.building;

-- NOTE
-- 1. Double quotes mean something different in PostgreSQL.

-- sql
-- WHERE country = "Canada"   -- you
-- WHERE country = 'Canada'   -- correct

-- SQLite is forgiving, and treats "Canada" as text if no column has that name. In PostgreSQL, double quotes always mean a column or table name, so you'd get column "Canada" does not exist. The rule: single quotes for text values, always. You switch between both in this file, so pick single and stick with it.

-- 2. Qualify column names in joins.

-- sql
-- ON id = movie_id                     -- works here by luck
-- ON movies.id = boxoffice.movie_id    -- says exactly which table

-- It works on SQLBolt because only movies has an id. In PropertyHub, every table will have an id: properties.id, users.id, enquiries.id. A bare id in a join would be ambiguous and fail. Get used to writing table.column in joins now.

-- Exercise 8

-- Find the name and role of all employees who have not been assigned to a building 

SELECT name, role FROM employees
WHERE building IS NULL;

-- Find the names of the buildings that hold no employees

SELECT DISTINCT building_name
FROM buildings 
  LEFT JOIN employees
    ON building_name = building
WHERE building IS NULL;


-- Exercise 9

-- List all movies and their combined sales in millions of dollars

SELECT title, (domestic_sales + international_sales) / 1000000 AS combined_sales_millions
FROM movies
INNER JOIN boxoffice
ON movies.id = boxoffice.movie_id;

-- List all movies and their ratings in percent

SELECT title, rating * 10 AS rating_in_percentage
FROM movies
INNER JOIN boxoffice
ON movies.id = boxoffice.movie_id;

-- List all movies that were released on even number years

SELECT title
FROM movies
WHERE year % 2 = 0;


-- Exercise 10

-- Find the longest time that an employee has been at the studio

SELECT role, MAX(years_employed) AS longest_years_employed 
FROM employees;


-- For each role, find the average number of years employed by employees in that role

SELECT role, AVG(years_employed) as Average_years_employed
FROM employees
GROUP BY role;

-- Find the total number of employee years worked in each building 

SELECT building, SUM(years_employed) AS employees_years
FROM employees
GROUP BY building;