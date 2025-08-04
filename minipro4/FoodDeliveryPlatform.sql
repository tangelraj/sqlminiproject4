CREATE TABLE restaurants (
    restaurant_id INT PRIMARY KEY,
    restaurant_name VARCHAR(100),
    location VARCHAR(100)
);

CREATE TABLE delivery_agents (
    agent_id INT PRIMARY KEY,
    agent_name VARCHAR(100),
    contact_info VARCHAR(100)
);

CREATE TABLE orders (
    order_id INT PRIMARY KEY,
    restaurant_id INT,
    agent_id INT,
    order_date DATE,
    FOREIGN KEY (restaurant_id) REFERENCES restaurants(restaurant_id),
    FOREIGN KEY (agent_id) REFERENCES delivery_agents(agent_id)
);

CREATE TABLE order_items (
    item_id INT PRIMARY KEY,
    order_id INT,
    item_name VARCHAR(100),
    price DECIMAL(10,2),
    quantity INT,
    FOREIGN KEY (order_id) REFERENCES orders(order_id)
);
SELECT 
    r.restaurant_id,
    r.restaurant_name,
    COUNT(o.order_id) AS total_orders
FROM restaurants r
JOIN orders o ON r.restaurant_id = o.restaurant_id
GROUP BY r.restaurant_id, r.restaurant_name;
SELECT 
    da.agent_id,
    da.agent_name,
    SUM(oi.price * oi.quantity) AS total_order_value
FROM delivery_agents da
JOIN orders o ON da.agent_id = o.agent_id
JOIN order_items oi ON o.order_id = oi.order_id
GROUP BY da.agent_id, da.agent_name;
SELECT 
    r.restaurant_id,
    r.restaurant_name,
    SUM(oi.price * oi.quantity) AS total_revenue
FROM restaurants r
JOIN orders o ON r.restaurant_id = o.restaurant_id
JOIN order_items oi ON o.order_id = oi.order_id
GROUP BY r.restaurant_id, r.restaurant_name
HAVING SUM(oi.price * oi.quantity) > 50000;
SELECT 
    r.restaurant_name,
    o.order_id,
    o.order_date
FROM restaurants r
INNER JOIN orders o ON r.restaurant_id = o.restaurant_id;
SELECT 
    da.agent_id,
    da.agent_name,
    o.order_id,
    o.order_date
FROM delivery_agents da
LEFT JOIN orders o ON da.agent_id = o.agent_id;
SELECT 
    r1.restaurant_name AS restaurant_1,
    r2.restaurant_name AS restaurant_2,
    r1.location
FROM restaurants r1
JOIN restaurants r2 
    ON r1.location = r2.location 
    AND r1.restaurant_id < r2.restaurant_id;
