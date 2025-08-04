CREATE TABLE rooms (
    room_id INT PRIMARY KEY,
    room_type VARCHAR(50), -- e.g., 'Deluxe', 'Suite', 'Standard'
    rate DECIMAL(10,2)
);

CREATE TABLE guests (
    guest_id INT PRIMARY KEY,
    guest_name VARCHAR(100),
    contact_info VARCHAR(100)
);

CREATE TABLE bookings (
    booking_id INT PRIMARY KEY,
    guest_id INT,
    room_id INT,
    check_in DATE,
    check_out DATE,
    FOREIGN KEY (guest_id) REFERENCES guests(guest_id),
    FOREIGN KEY (room_id) REFERENCES rooms(room_id)
);

CREATE TABLE payments (
    payment_id INT PRIMARY KEY,
    booking_id INT,
    amount DECIMAL(10,2),
    payment_date DATE,
    FOREIGN KEY (booking_id) REFERENCES bookings(booking_id)
);
SELECT 
    g.guest_id,
    g.guest_name,
    SUM(p.amount) AS total_paid
FROM guests g
JOIN bookings b ON g.guest_id = b.guest_id
JOIN payments p ON b.booking_id = p.booking_id
GROUP BY g.guest_id, g.guest_name;
SELECT 
    r.room_id,
    r.room_type,
    COUNT(b.booking_id) AS total_bookings
FROM rooms r
JOIN bookings b ON r.room_id = b.room_id
GROUP BY r.room_id, r.room_type
HAVING COUNT(b.booking_id) > 5;
SELECT 
    r.room_type,
    AVG(DATEDIFF(b.check_out, b.check_in)) AS avg_stay_duration
FROM bookings b
JOIN rooms r ON b.room_id = r.room_id
GROUP BY r.room_type;
SELECT 
    g.guest_name,
    r.room_type,
    b.check_in,
    b.check_out
FROM guests g
JOIN bookings b ON g.guest_id = b.guest_id
JOIN rooms r ON b.room_id = r.room_id;
-- For databases that support FULL OUTER JOIN:
SELECT 
    r.room_id,
    r.room_type,
    b.booking_id,
    b.check_in,
    b.check_out
FROM rooms r
FULL OUTER JOIN bookings b ON r.room_id = b.room_id;

-- Alternative for MySQL:
SELECT 
    r.room_id,
    r.room_type,
    b.booking_id,
    b.check_in,
    b.check_out
FROM rooms r
LEFT JOIN bookings b ON r.room_id = b.room_id

UNION

SELECT 
    r.room_id,
    r.room_type,
    b.booking_id,
    b.check_in,
    b.check_out
FROM rooms r
RIGHT JOIN bookings b ON r.room_id = b.room_id;
SELECT 
    g1.guest_name AS guest,
    r.room_id,
    COUNT(*) AS bookings_count
FROM bookings b1
JOIN bookings b2 
    ON b1.room_id = b2.room_id 
    AND b1.guest_id = b2.guest_id 
    AND b1.booking_id < b2.booking_id
JOIN guests g1 ON b1.guest_id = g1.guest_id
JOIN rooms r ON b1.room_id = r.room_id
GROUP BY g1.guest_name, r.room_id
HAVING COUNT(*) >= 1;
