-- Week 3 · Thursday
-- Task: SQLBolt up to lesson 18. Copy your answers here.
-- Write your solution below, run it, then commit and push.

-- A short note on NULLs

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

-- Queries with expressions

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

-- Queries with aggregates (PT 1)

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

-- Queries with aggregates (PT 2)

-- Exercise 11

-- Find the number of Artists in the studio (without a HAVING clause)

SELECT COUNT(role) as number_of_artist FROM employees
WHERE role = 'Artist';

-- Find the number of Employees of each role in the studio

SELECT role, COUNT(role) as number_of_employees FROM employees
WHERE role IS NOT ''
GROUP BY role;

-- Find the total number of years employed by all Engineers

SELECT role, SUM(years_employed) as total_number_of_engineers_employment FROM employees
WHERE years_employed IS NOT ''
GROUP BY role
HAVING role = 'Engineer';

-- Order of execution of a Query

-- Exercise 12

-- Find the number of movies each director has

SELECT director, COUNT(id) as Num_movies_directed
FROM movies
GROUP BY director;

-- Find the total domestic and international sales that can be attributed to each director

SELECT director, SUM(domestic_sales + international_sales) as Cumulative_sales_from_all_movies
FROM movies
    INNER JOIN boxoffice
        ON movies.id = boxoffice.movie_id
GROUP BY director;