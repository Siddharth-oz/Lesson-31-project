CREATE TABLE IF NOT EXISTS hacker_news (
    id REAL,
    title TEXT,
    url TEXT,
    score REAL,
    year REAL
);

INSERT INTO hacker_news (id, title, url, score, year) VALUES
    (1, 'Future of AI', 'http://ai.com', 850.5, 2023),
    (2, 'SQL for Beginners', 'http://sql.org', 120.0, 2023),
    (3, 'Hiring: Data Scientist', 'http://jobs.com', 15.2, 2022),
    (4, 'New JS Framework', 'http://js.io', 420.7, 2022),
    (5, 'Ask HN: Best DB?', 'http://ask.com', 310.0, 2021),
    (6, 'Show HN: My App', 'http://myapp.com', 270.3, 2021),
    (7, 'Hiring: SQL Dev', 'http://jobs.com', 10.0, 2020),
    (8, 'History of Unix', 'http://unix.edu', 560.8, 2020);

SELECT 
    year , 
    COUNT(*) AS total_stories, 
    SUM(score) AS total_score, 
    AVG(score) AS average_score
FROM hacker_news
WHERE score > 10
GROUP BY year
HAVING COUNT(*) >= 1
ORDER BY total_score DESC;