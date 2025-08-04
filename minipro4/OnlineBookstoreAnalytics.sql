CREATE TABLE authors (
    author_id INT PRIMARY KEY,
    author_name VARCHAR(100)
);

CREATE TABLE books (
    book_id INT PRIMARY KEY,
    title VARCHAR(100),
    author_id INT,
    genre VARCHAR(50),
    rating DECIMAL(2,1),
    FOREIGN KEY (author_id) REFERENCES authors(author_id)
);

CREATE TABLE customers (
    customer_id INT PRIMARY KEY,
    customer_name VARCHAR(100),
    email VARCHAR(100)
);

CREATE TABLE sales (
    sale_id INT PRIMARY KEY,
    book_id INT,
    customer_id INT,
    quantity INT,
    sale_date DATE,
    FOREIGN KEY (book_id) REFERENCES books(book_id),
    FOREIGN KEY (customer_id) REFERENCES customers(customer_id)
);
SELECT 
    a.author_id,
    a.author_name,
    SUM(s.quantity) AS total_books_sold
FROM authors a
JOIN books b ON a.author_id = b.author_id
JOIN sales s ON b.book_id = s.book_id
GROUP BY a.author_id, a.author_name
ORDER BY total_books_sold DESC;
SELECT 
    b.book_id,
    b.title,
    b.rating,
    SUM(s.quantity) AS total_sold
FROM books b
JOIN sales s ON b.book_id = s.book_id
WHERE b.rating > 4.5
GROUP BY b.book_id, b.title, b.rating
HAVING SUM(s.quantity) > 100;
SELECT 
    c.customer_id,
    c.customer_name,
    COUNT(s.sale_id) AS total_purchases
FROM customers c
JOIN sales s ON c.customer_id = s.customer_id
GROUP BY c.customer_id, c.customer_name
HAVING COUNT(s.sale_id) > 5;
SELECT 
    b.title,
    c.customer_name,
    s.quantity,
    s.sale_date
FROM sales s
JOIN books b ON s.book_id = b.book_id
JOIN customers c ON s.customer_id = c.customer_id;
-- If FULL OUTER JOIN is supported (e.g., PostgreSQL):
SELECT 
    a.author_name,
    b.title
FROM authors a
FULL OUTER JOIN books b ON a.author_id = b.author_id;

-- For MySQL (workaround using UNION):
SELECT 
    a.author_name,
    b.title
FROM authors a
LEFT JOIN books b ON a.author_id = b.author_id

UNION

SELECT 
    a.author_name,
    b.title
FROM authors a
RIGHT JOIN books b ON a.author_id = b.author_id;
SELECT 
    b1.title AS book_1,
    b2.title AS book_2,
    b1.genre
FROM books b1
JOIN books b2 
    ON b1.genre = b2.genre 
    AND b1.book_id < b2.book_id;
