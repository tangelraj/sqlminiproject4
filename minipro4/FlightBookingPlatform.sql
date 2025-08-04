CREATE TABLE airlines (
    airline_id INT PRIMARY KEY,
    airline_name VARCHAR(100)
);

CREATE TABLE flights (
    flight_id INT PRIMARY KEY,
    airline_id INT,
    route VARCHAR(100),         -- e.g., 'DEL → BOM'
    capacity INT,               -- max seats available
    flight_date DATE,
    FOREIGN KEY (airline_id) REFERENCES airlines(airline_id)
);

CREATE TABLE passengers (
    passenger_id INT PRIMARY KEY,
    passenger_name VARCHAR(100),
    email VARCHAR(100)
);

CREATE TABLE bookings (
    booking_id INT PRIMARY KEY,
    flight_id INT,
    passenger_id INT,
    booking_date DATE,
    seat_number VARCHAR(10),
    FOREIGN KEY (flight_id) REFERENCES flights(flight_id),
    FOREIGN KEY (passenger_id) REFERENCES passengers(passenger_id)
);
SELECT 
    a.airline_id,
    a.airline_name,
    COUNT(b.booking_id) AS total_bookings
FROM airlines a
JOIN flights f ON a.airline_id = f.airline_id
JOIN bookings b ON f.flight_id = b.flight_id
GROUP BY a.airline_id, a.airline_name;
SELECT 
    p.passenger_id,
    p.passenger_name,
    COUNT(b.booking_id) AS flights_taken
FROM passengers p
JOIN bookings b ON p.passenger_id = b.passenger_id
GROUP BY p.passenger_id, p.passenger_name
ORDER BY flights_taken DESC;
SELECT 
    f.flight_id,
    f.route,
    f.flight_date,
    f.capacity,
    COUNT(b.booking_id) AS booked_seats,
    ROUND((COUNT(b.booking_id) * 100.0 / f.capacity), 2) AS occupancy_percent
FROM flights f
LEFT JOIN bookings b ON f.flight_id = b.flight_id
GROUP BY f.flight_id, f.route, f.flight_date, f.capacity
HAVING (COUNT(b.booking_id) * 100.0 / f.capacity) > 80;
SELECT 
    b.booking_id,
    f.flight_id,
    f.route,
    p.passenger_name,
    b.booking_date,
    b.seat_number
FROM bookings b
JOIN flights f ON b.flight_id = f.flight_id
JOIN passengers p ON b.passenger_id = p.passenger_id;
SELECT 
    a.airline_name,
    f.flight_id,
    f.route,
    f.flight_date
FROM airlines a
RIGHT JOIN flights f ON a.airline_id = f.airline_id;
SELECT 
    p1.passenger_name AS passenger_1,
    p2.passenger_name AS passenger_2,
    f1.route
FROM bookings b1
JOIN flights f1 ON b1.flight_id = f1.flight_id
JOIN bookings b2 ON f1.route = (SELECT route FROM flights WHERE flight_id = b2.flight_id)
JOIN flights f2 ON b2.flight_id = f2.flight_id
JOIN passengers p1 ON b1.passenger_id = p1.passenger_id
JOIN passengers p2 ON b2.passenger_id = p2.passenger_id
WHERE p1.passenger_id < p2.passenger_id
  AND f1.route = f2.route;
SELECT 
    p1.passenger_name AS passenger_1,
    p2.passenger_name AS passenger_2,
    f1.route
FROM bookings b1
JOIN flights f1 ON b1.flight_id = f1.flight_id
JOIN bookings b2 ON b1.passenger_id <> b2.passenger_id
JOIN flights f2 ON b2.flight_id = f2.flight_id AND f1.route = f2.route
JOIN passengers p1 ON b1.passenger_id = p1.passenger_id
JOIN passengers p2 ON b2.passenger_id = p2.passenger_id
WHERE p1.passenger_id < p2.passenger_id;
