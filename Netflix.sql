CREATE DATABASE Netflix1;
USE Netflix1;
DROP TABLE IF EXISTS netflix;
CREATE TABLE netflix
(
    show_id      VARCHAR(5),
    type         VARCHAR(10),
    title        VARCHAR(250),
    director     VARCHAR(550),
    casts        VARCHAR(1050),
    country      VARCHAR(550),
    date_added   VARCHAR(55),
    release_year INT,
    rating       VARCHAR(15),
    duration     VARCHAR(15),
    listed_in    VARCHAR(250),
    description  VARCHAR(550)
);

-- 1. Count the number of Movies vs TV shows
SELECT type, COUNT(*) AS total_content
FROM netflix
GROUP BY type;

-- 2. Find the most common rating for movies and TV shows
SELECT type, rating
FROM (
    SELECT type, rating, COUNT(*) AS rating_count,
           RANK() OVER (PARTITION BY type ORDER BY COUNT(*) DESC) AS ranking
    FROM netflix
    GROUP BY type, rating
) AS t1
WHERE ranking = 1;

-- 3. List all movies released in a specific year (e.g., 2020)
SELECT * FROM netflix
WHERE type = 'Movie' AND release_year = 2020;

-- 4. Find the top 5 countries with the most content on Netflix
SELECT country, COUNT(*) AS total_content
FROM netflix
WHERE country IS NOT NULL AND country <> ''
GROUP BY country
ORDER BY total_content DESC
LIMIT 5;


-- 5. Identify the longest movie
SELECT * FROM netflix
WHERE type = 'Movie' 
AND duration = (select max(duration) from netflix)

-- 6. Find content added in the last 5 years
SELECT * FROM netflix
WHERE 
    TO_DATE(date_added, 'Month DD, YYYY') >= CURRENT_DATE - INTERVAL '5 years';

-- 7. Find all Movies/TV Shows by Director 'Rajiv Chilaka'
SELECT *
FROM netflix
WHERE director LIKE '%Rajiv Chilaka%';


-- 8. List All TV Shows with More Than 5 Seasons
SELECT *
FROM netflix
WHERE type = 'TV Show'
  AND CAST(SUBSTRING_INDEX(duration, ' ', 1) AS UNSIGNED) > 5;


-- 9. Count the number of content items in each genre
SELECT listed_in AS genre, COUNT(*) AS total_content
FROM netflix
GROUP BY listed_in;

-- 10. Find each year and the average number of content releases in India on Netflix
SELECT release_year, COUNT(*) AS total_release
FROM netflix
WHERE country LIKE '%India%'
GROUP BY release_year
ORDER BY total_release DESC
LIMIT 5;


-- 11. List All Movies that are Documentaries
SELECT *
FROM netflix
WHERE listed_in LIKE '%Documentaries%'
  AND type = 'Movie';


-- 12. Find all content without a director
SELECT * FROM netflix
WHERE director IS NULL OR TRIM(director) = '';

-- 13. Find how many movies actor 'Salman Khan' appeared in the last 10 years
SELECT * FROM netflix
WHERE casts ILIKE '%Salman Khan%'
AND release_year > EXTRACT(YEAR FROM CURRENT_DATE) - 10;

-- 14. Find the Top 10 Actors Who Have Appeared in the Highest Number of Movies Produced in India
SELECT casts, COUNT(*) AS appearances
FROM netflix
WHERE country LIKE '%India%'
GROUP BY casts
ORDER BY appearances DESC
LIMIT 10;

-- 15. Categorize content based on the presence of 'Kill' and 'Violence' keywords
SELECT 
    CASE 
        WHEN description LIKE '%kill%' OR description LIKE '%violence%' THEN 'Bad'
        ELSE 'Good'
    END AS category,
    COUNT(*) AS content_count
FROM netflix
GROUP BY category;

