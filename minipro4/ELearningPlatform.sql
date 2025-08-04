CREATE TABLE users (
    user_id INT PRIMARY KEY,
    user_name VARCHAR(100),
    email VARCHAR(100)
);

CREATE TABLE instructors (
    instructor_id INT PRIMARY KEY,
    instructor_name VARCHAR(100)
);

CREATE TABLE courses (
    course_id INT PRIMARY KEY,
    course_name VARCHAR(100),
    instructor_id INT,
    FOREIGN KEY (instructor_id) REFERENCES instructors(instructor_id)
);

CREATE TABLE enrollments (
    enrollment_id INT PRIMARY KEY,
    user_id INT,
    course_id INT,
    completion_rate DECIMAL(5,2), -- percentage (0-100)
    completed BOOLEAN,
    FOREIGN KEY (user_id) REFERENCES users(user_id),
    FOREIGN KEY (course_id) REFERENCES courses(course_id)
);
SELECT 
    c.course_id,
    c.course_name,
    COUNT(e.enrollment_id) AS total_enrollments
FROM courses c
LEFT JOIN enrollments e ON c.course_id = e.course_id
GROUP BY c.course_id, c.course_name;
SELECT 
    i.instructor_id,
    i.instructor_name,
    AVG(e.completion_rate) AS avg_completion_rate
FROM instructors i
JOIN courses c ON i.instructor_id = c.instructor_id
JOIN enrollments e ON c.course_id = e.course_id
GROUP BY i.instructor_id, i.instructor_name;
SELECT 
    c.course_id,
    c.course_name,
    COUNT(e.enrollment_id) AS completed_count
FROM courses c
JOIN enrollments e ON c.course_id = e.course_id
WHERE e.completed = TRUE
GROUP BY c.course_id, c.course_name
HAVING COUNT(e.enrollment_id) > 20;
SELECT 
    u.user_id,
    u.user_name,
    c.course_name,
    e.completion_rate
FROM users u
JOIN enrollments e ON u.user_id = e.user_id
JOIN courses c ON e.course_id = c.course_id;
SELECT 
    c.course_id,
    c.course_name
FROM courses c
LEFT JOIN enrollments e ON c.course_id = e.course_id
WHERE e.enrollment_id IS NULL;
SELECT 
    u1.user_name AS user_1,
    u2.user_name AS user_2,
    c.course_name
FROM enrollments e1
JOIN enrollments e2 
    ON e1.course_id = e2.course_id 
    AND e1.completed = TRUE
    AND e2.completed = TRUE
    AND e1.user_id < e2.user_id
JOIN users u1 ON e1.user_id = u1.user_id
JOIN users u2 ON e2.user_id = u2.user_id
JOIN courses c ON e1.course_id = c.course_id;
