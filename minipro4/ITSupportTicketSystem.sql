CREATE TABLE technicians (
    technician_id INT PRIMARY KEY,
    technician_name VARCHAR(100),
    specialization VARCHAR(100)
);

CREATE TABLE clients (
    client_id INT PRIMARY KEY,
    client_name VARCHAR(100),
    company VARCHAR(100)
);

CREATE TABLE tickets (
    ticket_id INT PRIMARY KEY,
    client_id INT,
    technician_id INT,
    issue_type VARCHAR(100),
    opened_at DATETIME,
    resolved_at DATETIME,
    FOREIGN KEY (client_id) REFERENCES clients(client_id),
    FOREIGN KEY (technician_id) REFERENCES technicians(technician_id)
);
SELECT 
    t.technician_id,
    t.technician_name,
    COUNT(k.ticket_id) AS ticket_count
FROM technicians t
LEFT JOIN tickets k ON t.technician_id = k.technician_id
GROUP BY t.technician_id, t.technician_name;
SELECT 
    AVG(TIMESTAMPDIFF(HOUR, opened_at, resolved_at)) AS avg_resolution_time_hours
FROM tickets
WHERE resolved_at IS NOT NULL;
SELECT 
    t.technician_id,
    t.technician_name,
    COUNT(k.ticket_id) AS ticket_count
FROM technicians t
JOIN tickets k ON t.technician_id = k.technician_id
GROUP BY t.technician_id, t.technician_name
HAVING COUNT(k.ticket_id) > 10;
SELECT 
    k.ticket_id,
    k.issue_type,
    k.opened_at,
    t.technician_name
FROM tickets k
INNER JOIN technicians t ON k.technician_id = t.technician_id;
SELECT 
    c.client_id,
    c.client_name,
    k.ticket_id,
    k.issue_type
FROM clients c
LEFT JOIN tickets k ON c.client_id = k.client_id;
SELECT 
    t1.ticket_id AS ticket_1,
    t2.ticket_id AS ticket_2,
    t1.issue_type
FROM tickets t1
JOIN tickets t2 
    ON t1.issue_type = t2.issue_type 
    AND t1.ticket_id < t2.ticket_id;
