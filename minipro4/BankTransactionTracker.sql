CREATE TABLE customers (
    customer_id INT PRIMARY KEY,
    customer_name VARCHAR(100),
    city VARCHAR(100)
);

CREATE TABLE accounts (
    account_id INT PRIMARY KEY,
    customer_id INT,
    account_type VARCHAR(50),
    FOREIGN KEY (customer_id) REFERENCES customers(customer_id)
);

CREATE TABLE transactions (
    transaction_id INT PRIMARY KEY,
    account_id INT,
    transaction_type VARCHAR(20), -- 'deposit' or 'withdrawal'
    amount DECIMAL(10,2),
    transaction_date DATE,
    FOREIGN KEY (account_id) REFERENCES accounts(account_id)
);
SELECT 
    a.account_id,
    SUM(CASE WHEN t.transaction_type = 'deposit' THEN t.amount ELSE 0 END) AS total_deposits,
    SUM(CASE WHEN t.transaction_type = 'withdrawal' THEN t.amount ELSE 0 END) AS total_withdrawals
FROM accounts a
LEFT JOIN transactions t ON a.account_id = t.account_id
GROUP BY a.account_id;
SELECT 
    MAX(amount) AS highest_transaction,
    MIN(amount) AS lowest_transaction
FROM transactions;
SELECT 
    a.account_id,
    SUM(CASE WHEN t.transaction_type = 'withdrawal' THEN t.amount ELSE 0 END) AS total_withdrawals
FROM accounts a
JOIN transactions t ON a.account_id = t.account_id
GROUP BY a.account_id
HAVING SUM(CASE WHEN t.transaction_type = 'withdrawal' THEN t.amount ELSE 0 END) > 10000;
SELECT 
    c.customer_id,
    c.customer_name,
    a.account_id,
    a.account_type
FROM customers c
INNER JOIN accounts a ON c.customer_id = a.customer_id;
SELECT 
    a.account_id,
    a.account_type,
    c.customer_name
FROM accounts a
LEFT JOIN transactions t ON a.account_id = t.account_id
JOIN customers c ON a.customer_id = c.customer_id
WHERE t.transaction_id IS NULL;
SELECT 
    c1.customer_name AS customer_1,
    c2.customer_name AS customer_2,
    c1.city
FROM customers c1
JOIN customers c2 
    ON c1.city = c2.city 
    AND c1.customer_id < c2.customer_id;
