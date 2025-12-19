CREATE DATABASE LEMONS;

USE LEMONS;
CREATE TABLE titles(
title_id INT PRIMARY KEY,
title_name VARCHAR(50),
title_type VARCHAR(50),
release_year INT,
genre VARCHAR(50),
rating FLOAT,
platform VARCHAR(50)
);

SELECT * FROM titles;

CREATE TABLE watch_history (
    watch_id INT PRIMARY KEY,
    title_id INT,
    date_watched DATE,
    episodes_watched INT,
    FOREIGN KEY (title_id) REFERENCES titles(title_id)
);

INSERT INTO titles (title_id, title_name, title_type, release_year, genre, rating, platform) VALUES
(1, 'Breaking Bad', 'TV Show', 2008, 'Drama', 9.8, 'Netflix'),
(2, 'Stranger Things', 'TV Show', 2016, 'Sci-Fi', 8.7, 'Netflix'),
(3, 'The Office', 'TV Show', 2005, 'Comedy', 8.9, 'Netflix'),
(4, 'Friends', 'TV Show', 1994, 'Comedy', 8.8, 'Netflix'),
(5, 'Game of Thrones', 'TV Show', 2011, 'Fantasy', 8.4, 'HBO'),
(6, 'The Crown', 'TV Show', 2016, 'Drama', 8.6, 'Netflix'),
(7, 'Money Heist', 'TV Show', 2017, 'Crime', 8.3, 'Netflix'),
(8, 'Dark', 'TV Show', 2017, 'Sci-Fi', 8.8, 'Netflix'),
(9, 'Peaky Blinders', 'TV Show', 2013, 'Crime', 8.8, 'Netflix'),
(10, 'Sherlock', 'TV Show', 2010, 'Mystery', 9.1, 'BBC'),
(11, 'Inception', 'Movie', 2010, 'Sci-Fi', 9.0, 'Netflix'),
(12, 'Interstellar', 'Movie', 2014, 'Sci-Fi', 8.9, 'Amazon Prime'),
(13, 'The Dark Knight', 'Movie', 2008, 'Action', 9.1, 'HBO'),
(14, 'Forrest Gump', 'Movie', 1994, 'Drama', 8.8, 'Netflix'),
(15, 'Fight Club', 'Movie', 1999, 'Drama', 8.7, 'Amazon Prime'),
(16, 'The Matrix', 'Movie', 1999, 'Sci-Fi', 8.7, 'Netflix'),
(17, 'Parasite', 'Movie', 2019, 'Thriller', 8.6, 'Hulu'),
(18, 'Whiplash', 'Movie', 2014, 'Drama', 8.5, 'Amazon Prime'),
(19, 'Joker', 'Movie', 2019, 'Drama', 8.4, 'HBO'),
(20, 'The Social Network', 'Movie', 2010, 'Drama', 8.0, 'Netflix'),
(21, 'Black Mirror', 'TV Show', 2011, 'Sci-Fi', 8.8, 'Netflix'),
(22, 'The Boys', 'TV Show', 2019, 'Action', 8.7, 'Amazon Prime'),
(23, 'Narcos', 'TV Show', 2015, 'Crime', 8.8, 'Netflix'),
(24, 'House of Cards', 'TV Show', 2013, 'Drama', 8.6, 'Netflix'),
(25, 'Better Call Saul', 'TV Show', 2015, 'Drama', 9.0, 'Netflix'),
(26, 'The Godfather', 'Movie', 1972, 'Crime', 9.2, 'Amazon Prime'),
(27, 'Pulp Fiction', 'Movie', 1994, 'Crime', 8.9, 'Netflix'),
(28, 'Avengers: Endgame', 'Movie', 2019, 'Action', 8.4, 'Disney+'),
(29, 'Gladiator', 'Movie', 2000, 'Action', 8.5, 'Amazon Prime'),
(30, 'Titanic', 'Movie', 1997, 'Romance', 7.9, 'Netflix');

INSERT INTO watch_history (watch_id, title_id, date_watched, episodes_watched) VALUES
(1, 1, '2024-01-05', 5),
(2, 2, '2024-01-07', 4),
(3, 3, '2024-01-10', 6),
(4, 4, '2024-01-12', 3),
(5, 5, '2024-01-15', 2),
(6, 6, '2024-01-18', 4),
(7, 7, '2024-01-20', 5),
(8, 8, '2024-01-22', 3),
(9, 9, '2024-01-25', 6),
(10, 10, '2024-01-28', 2),
(11, 11, '2024-02-01', NULL),
(12, 12, '2024-02-03', NULL),
(13, 13, '2024-02-05', NULL),
(14, 14, '2024-02-07', NULL),
(15, 15, '2024-02-09', NULL),
(16, 16, '2024-02-11', NULL),
(17, 17, '2024-02-13', NULL),
(18, 18, '2024-02-15', NULL),
(19, 19, '2024-02-17', NULL),
(20, 20, '2024-02-19', NULL),
(21, 21, '2024-03-01', 3),
(22, 22, '2024-03-03', 4),
(23, 23, '2024-03-05', 5),
(24, 24, '2024-03-07', 2),
(25, 25, '2024-03-09', 4),
(26, 26, '2024-03-11', NULL),
(27, 27, '2024-03-13', NULL),
(28, 28, '2024-03-15', NULL),
(29, 29, '2024-03-17', NULL),
(30, 30, '2024-03-19', NULL);

SELECT * FROM watch_history;

SELECT title_name, rating
FROM titles
ORDER BY rating DESC;

SELECT title_type, COUNT(*) 
FROM titles
GROUP BY title_type;

SELECT platform, COUNT(*) 
FROM titles
GROUP BY platform;

SELECT SUM(episodes_watched)
FROM watch_history;

SELECT MONTH(date_watched) AS month,
       COUNT(*) AS watches
FROM watch_history
GROUP BY MONTH(date_watched)
ORDER BY watches DESC;

SELECT AVG(rating), genre
FROM titles
GROUP BY genre;

SELECT title_name,
  SUM(episodes_watched)/COUNT(DISTINCT date_watched) as avg_eps_per_day
FROM watch_history
JOIN titles USING (title_id)
WHERE title_type = 'TV Show'
GROUP BY title_name
ORDER BY avg_eps_per_day DESC;

SELECT * FROM titles;
SELECT * FROM watch_history;

SELECT genre,
COUNT(DISTINCT genre) as count
FROM titles
GROUP BY genre
ORDER BY count DESC;

SELECT platform, AVG(rating) AS avg_rating
FROM titles
GROUP BY platform
ORDER BY avg_rating DESC;

