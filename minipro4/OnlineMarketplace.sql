CREATE TABLE sellers (
    seller_id INT PRIMARY KEY,
    seller_name VARCHAR(100),
    city VARCHAR(100)
);

CREATE TABLE buyers (
    buyer_id INT PRIMARY KEY,
    buyer_name VARCHAR(100),
    email VARCHAR(100)
);

CREATE TABLE products (
    product_id INT PRIMARY KEY,
    product_name VARCHAR(100),
    price DECIMAL(10,2),
    seller_id INT,
    FOREIGN KEY (seller_id) REFERENCES sellers(seller_id)
);

CREATE TABLE purchases (
    purchase_id INT PRIMARY KEY,
    product_id INT,
    buyer_id INT,
    quantity INT,
    purchase_date DATE,
    FOREIGN KEY (product_id) REFERENCES products(product_id),
    FOREIGN KEY (buyer_id) REFERENCES buyers(buyer_id)
);
SELECT 
    s.seller_id,
    s.seller_name,
    SUM(p.price * pu.quantity) AS total_revenue
FROM sellers s
JOIN products p ON s.seller_id = p.seller_id
JOIN purchases pu ON p.product_id = pu.product_id
GROUP BY s.seller_id, s.seller_name;
SELECT 
    p.product_id,
    p.product_name,
    COUNT(pu.purchase_id) AS total_purchases
FROM products p
JOIN purchases pu ON p.product_id = pu.product_id
GROUP BY p.product_id, p.product_name
ORDER BY total_purchases DESC;
SELECT 
    s.seller_id,
    s.seller_name,
    SUM(p.price * pu.quantity) AS total_revenue
FROM sellers s
JOIN products p ON s.seller_id = p.seller_id
JOIN purchases pu ON p.product_id = pu.product_id
GROUP BY s.seller_id, s.seller_name
HAVING SUM(p.price * pu.quantity) > 100000;
SELECT 
    pu.purchase_id,
    pu.purchase_date,
    pr.product_name,
    pr.price,
    pu.quantity,
    s.seller_name
FROM purchases pu
INNER JOIN products pr ON pu.product_id = pr.product_id
INNER JOIN sellers s ON pr.seller_id = s.seller_id;
SELECT 
    s.seller_id,
    s.seller_name,
    p.product_name
FROM sellers s
LEFT JOIN products p ON s.seller_id = p.seller_id;
SELECT 
    s1.seller_name AS seller_1,
    s2.seller_name AS seller_2,
    s1.city
FROM sellers s1
JOIN sellers s2 
    ON s1.city = s2.city 
    AND s1.seller_id < s2.seller_id;
