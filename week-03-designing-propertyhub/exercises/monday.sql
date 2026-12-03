-- Week 3 · Monday
-- Task: Copy your SQLBolt lesson 1–3 answers here.
-- Write your solution below, run it, then commit and push.
 
-- Lesson 1
-- Find the title of each film
SELECT title FROM movies;

-- Find the director of each film
SELECT director FROM movies;

-- Find the title and director of each film
SELECT title, director FROM movies;

-- Find the title and year of each film
SELECT title, year FROM movies;

-- Find all the information about each film
SELECT * FROM movies;

-- Lesson 2

-- Find the movie with a row id of 6
SELECT * FROM movies 
WHERE id = 6;

-- Find the movies released in the years between 2000 and 2010
SELECT * FROM movies
WHERE year BETWEEN 2000 AND 2010;

-- Find the movies not released in the years between 2000 and 2010
SELECT * FROM movies
WHERE year NOT BETWEEN 2000 AND 2010;

-- Find the first 5 Pixar movies and their release year
SELECT * FROM movies
LIMIT 5;

-- Lesson 3

-- Find all the Toy Story movies
SELECT * FROM movies
WHERE title LIKE '%toy%';

-- Find all the movies directed by John Lasseter
SELECT * FROM movies
WHERE director = 'John Lasseter';

-- Find all the movies (and director) not directed by John Lasseter
SELECT * FROM movies
WHERE director != 'John Lasseter';

--  Find all the WALL-* movies
SELECT * FROM movies
WHERE title LIKE 'WALL-_';


-- NOTE: 
-- No ORDER BY means no guaranteed order. You'll meet ORDER BY in lesson 4 today.
-- PostgreSQL's LIKE is case-sensitive. Use ILIKE there.