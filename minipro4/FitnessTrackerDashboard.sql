CREATE TABLE users (
    user_id INT PRIMARY KEY,
    user_name VARCHAR(100),
    goal_id INT
);

CREATE TABLE trainers (
    trainer_id INT PRIMARY KEY,
    trainer_name VARCHAR(100)
);

CREATE TABLE workouts (
    workout_id INT PRIMARY KEY,
    user_id INT,
    trainer_id INT,
    workout_date DATE,
    workout_type VARCHAR(50),
    calories_burned INT,
    FOREIGN KEY (user_id) REFERENCES users(user_id),
    FOREIGN KEY (trainer_id) REFERENCES trainers(trainer_id)
);

CREATE TABLE goals (
    goal_id INT PRIMARY KEY,
    goal_description VARCHAR(100)
);
SELECT 
    workout_type,
    AVG(calories_burned) AS avg_calories
FROM workouts
GROUP BY workout_type;
SELECT 
    u.user_id,
    u.user_name,
    COUNT(w.workout_id) AS session_count
FROM users u
JOIN workouts w ON u.user_id = w.user_id
GROUP BY u.user_id, u.user_name
HAVING COUNT(w.workout_id) > 10;
SELECT 
    u.user_name,
    w.workout_date,
    w.workout_type,
    w.calories_burned
FROM users u
INNER JOIN workouts w ON u.user_id = w.user_id;
SELECT 
    t.trainer_id,
    t.trainer_name,
    u.user_name
FROM trainers t
LEFT JOIN workouts w ON t.trainer_id = w.trainer_id
LEFT JOIN users u ON w.user_id = u.user_id;
SELECT 
    u1.user_name AS user_1,
    u2.user_name AS user_2,
    g.goal_description
FROM users u1
JOIN users u2 ON u1.goal_id = u2.goal_id AND u1.user_id < u2.user_id
JOIN goals g ON u1.goal_id = g.goal_id;
