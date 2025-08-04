CREATE TABLE users (
    user_id INT PRIMARY KEY,
    user_name VARCHAR(100),
    subscription_id INT
);

CREATE TABLE subscriptions (
    subscription_id INT PRIMARY KEY,
    plan_name VARCHAR(50),
    price DECIMAL(10,2)
);

CREATE TABLE movies (
    movie_id INT PRIMARY KEY,
    title VARCHAR(100),
    genre VARCHAR(50)
);

CREATE TABLE views (
    view_id INT PRIMARY KEY,
    user_id INT,
    movie_id INT,
    watch_time INT,  -- in minutes
    view_date DATE,
    FOREIGN KEY (user_id) REFERENCES users(user_id),
    FOREIGN KEY (movie_id) REFERENCES movies(movie_id)
);
SELECT 
    m.movie_id,
    m.title,
    COUNT(v.view_id) AS total_views
FROM movies m
JOIN views v ON m.movie_id = v.movie_id
GROUP BY m.movie_id, m.title;
SELECT 
    m.genre,
    AVG(v.watch_time) AS avg_watch_time
FROM movies m
JOIN views v ON m.movie_id = v.movie_id
GROUP BY m.genre;
SELECT 
    m.movie_id,
    m.title,
    COUNT(v.view_id) AS total_views
FROM movies m
JOIN views v ON m.movie_id = v.movie_id
GROUP BY m.movie_id, m.title
HAVING COUNT(v.view_id) > 500;
SELECT 
    v.view_id,
    v.user_id,
    m.title,
    v.watch_time,
    v.view_date
FROM views v
INNER JOIN movies m ON v.movie_id = m.movie_id;
SELECT 
    u.user_id,
    u.user_name,
    s.plan_name,
    s.price
FROM users u
LEFT JOIN subscriptions s ON u.subscription_id = s.subscription_id;
SELECT 
    u1.user_name AS user_1,
    u2.user_name AS user_2,
    s.plan_name
FROM users u1
JOIN users u2 
    ON u1.subscription_id = u2.subscription_id 
    AND u1.user_id < u2.user_id
JOIN subscriptions s ON u1.subscription_id = s.subscription_id;
