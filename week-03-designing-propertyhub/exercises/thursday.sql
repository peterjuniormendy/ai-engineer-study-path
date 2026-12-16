-- Week 3 · Thursday
-- Task: SQLBolt up to lesson 18. Copy your answers here.
-- Write your solution below, run it, then commit and push.

-- Exercise 8

-- A short note on NULLs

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

-- Queries with expressions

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

-- Queries with aggregates (PT 1)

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

-- Exercise 11

-- Queries with aggregates (PT 2)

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

-- Exercise 12

-- Order of execution of a Query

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

-- Exercise 13

-- Inserting rows

-- Add the studio's new production, Toy Story 4 to the list of movies (you can use any director)

INSERT INTO movies
(Title, Director, Year, Length_minutes)
VALUES("Toy Story 4","John Lasseter", 2000, 86);

-- Toy Story 4 has been released to critical acclaim! It had a rating of 8.7, and made 340 million domestically and 270 million internationally. Add the record to the BoxOffice table.

INSERT INTO boxoffice
(Movie_id, Rating, Domestic_sales, International_sales)
VALUES(15,8.7, 340000000, 270000000);

-- Exercise 14

-- Updating rows

-- The director for A Bug's Life is incorrect, it was actually directed by John Lasseter

UPDATE movies
SET Director = 'John Lasseter'
WHERE Title = 'A Bug''s Life';

-- The year that Toy Story 2 was released is incorrect, it was actually released in 1999

UPDATE movies
SET year = 1999
WHERE Title = 'Toy Story 2';

-- Both the title and director for Toy Story 8 is incorrect! The title should be "Toy Story 3" and it was directed by Lee Unkrich

UPDATE movies
SET title = 'Toy Story 3', director = 'Lee Unkrich'
WHERE Title = 'Toy Story 8';

-- Exercise 15

-- Deleting rows

-- This database is getting too big, lets remove all movies that were released before 2005.

DELETE FROM movies
WHERE year < 2005;

-- Andrew Stanton has also left the studio, so please remove all movies directed by him.

DELETE FROM movies
WHERE director = 'Andrew Stanton';

-- Exercise 16

-- Creating tables

-- Create a new table named Database with the following columns:
-- – Name A string (text) describing the name of the database
-- – Version A number (floating point) of the latest version of this database
-- – Download_count An integer count of the number of times this database was downloaded
-- This table has no constraints.

CREATE TABLE database (
    name TEXT,
    version FLOAT,
    download_count INTEGER
);

-- Exercise 17

-- Altering tables

-- Add a column named Aspect_ratio with a FLOAT data type to store the aspect-ratio each movie was released in.

ALTER TABLE movies
ADD "Aspect_ratio" FLOAT;

-- Add another column named Language with a TEXT data type to store the language that the movie was released in. Ensure that the default for this language is English.

ALTER TABLE movies
ADD "Language" TEXT DEFAULT "English";

-- Exercise 18

-- Dropping tables

-- We've sadly reached the end of our lessons, lets clean up by removing the Movies table

DROP TABLE IF EXISTS movies;

-- And drop the BoxOffice table as well

DROP TABLE IF EXISTS boxoffice;