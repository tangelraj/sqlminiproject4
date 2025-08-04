CREATE TABLE sales_reps (
    rep_id INT PRIMARY KEY,
    rep_name VARCHAR(100),
    region VARCHAR(100)
);

CREATE TABLE leads (
    lead_id INT PRIMARY KEY,
    rep_id INT,
    lead_date DATE,
    conversion_date DATE, -- NULL if not converted
    client_id INT,        -- NULL if not converted
    FOREIGN KEY (rep_id) REFERENCES sales_reps(rep_id)
);

CREATE TABLE clients (
    client_id INT PRIMARY KEY,
    client_name VARCHAR(100),
    rep_id INT,
    FOREIGN KEY (rep_id) REFERENCES sales_reps(rep_id)
);

CREATE TABLE meetings (
    meeting_id INT PRIMARY KEY,
    rep_id INT,
    client_id INT,
    meeting_date DATE,
    notes TEXT,
    FOREIGN KEY (rep_id) REFERENCES sales_reps(rep_id),
    FOREIGN KEY (client_id) REFERENCES clients(client_id)
);
SELECT 
    sr.rep_id,
    sr.rep_name,
    COUNT(l.lead_id) AS total_leads
FROM sales_reps sr
LEFT JOIN leads l ON sr.rep_id = l.rep_id
GROUP BY sr.rep_id, sr.rep_name;
SELECT 
    AVG(DATEDIFF(l.conversion_date, l.lead_date)) AS avg_conversion_days
FROM leads l
WHERE l.conversion_date IS NOT NULL;
SELECT 
    sr.rep_id,
    sr.rep_name,
    COUNT(l.lead_id) AS deals_closed
FROM sales_reps sr
JOIN leads l ON sr.rep_id = l.rep_id
WHERE l.conversion_date IS NOT NULL
GROUP BY sr.rep_id, sr.rep_name
HAVING COUNT(l.lead_id) > 5;
SELECT 
    sr.rep_name,
    l.lead_id,
    l.lead_date,
    l.conversion_date
FROM sales_reps sr
JOIN leads l ON sr.rep_id = l.rep_id;
SELECT 
    sr.rep_name,
    c.client_id,
    c.client_name
FROM sales_reps sr
RIGHT JOIN clients c ON sr.rep_id = c.rep_id;
SELECT 
    r1.rep_name AS rep_1,
    r2.rep_name AS rep_2,
    r1.region
FROM sales_reps r1
JOIN sales_reps r2 
    ON r1.region = r2.region 
    AND r1.rep_id < r2.rep_id;
