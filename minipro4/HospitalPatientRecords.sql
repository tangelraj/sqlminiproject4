CREATE TABLE patients (
    patient_id INT PRIMARY KEY,
    patient_name VARCHAR(100),
    birth_date DATE
);

CREATE TABLE doctors (
    doctor_id INT PRIMARY KEY,
    doctor_name VARCHAR(100),
    specialization VARCHAR(100)
);

CREATE TABLE appointments (
    appointment_id INT PRIMARY KEY,
    patient_id INT,
    doctor_id INT,
    appointment_date DATE,
    FOREIGN KEY (patient_id) REFERENCES patients(patient_id),
    FOREIGN KEY (doctor_id) REFERENCES doctors(doctor_id)
);

CREATE TABLE treatments (
    treatment_id INT PRIMARY KEY,
    appointment_id INT,
    treatment_description VARCHAR(255),
    cost DECIMAL(10,2),
    FOREIGN KEY (appointment_id) REFERENCES appointments(appointment_id)
);
SELECT 
    d.doctor_id,
    d.doctor_name,
    COUNT(DISTINCT a.patient_id) AS total_patients
FROM doctors d
JOIN appointments a ON d.doctor_id = a.doctor_id
GROUP BY d.doctor_id, d.doctor_name;
SELECT 
    d.doctor_id,
    d.doctor_name,
    AVG(t.cost) AS avg_treatment_cost
FROM doctors d
JOIN appointments a ON d.doctor_id = a.doctor_id
JOIN treatments t ON a.appointment_id = t.appointment_id
GROUP BY d.doctor_id, d.doctor_name;
SELECT 
    d.doctor_id,
    d.doctor_name,
    COUNT(DISTINCT a.patient_id) AS total_patients
FROM doctors d
JOIN appointments a ON d.doctor_id = a.doctor_id
GROUP BY d.doctor_id, d.doctor_name
HAVING COUNT(DISTINCT a.patient_id) > 10;
SELECT 
    a.appointment_id,
    a.appointment_date,
    p.patient_name,
    d.doctor_name
FROM appointments a
JOIN doctors d ON a.doctor_id = d.doctor_id
JOIN patients p ON a.patient_id = p.patient_id;
SELECT 
    d.doctor_id,
    d.doctor_name,
    a.appointment_id,
    a.appointment_date
FROM appointments a
RIGHT JOIN doctors d ON a.doctor_id = d.doctor_id;
SELECT 
    p1.patient_name AS patient_1,
    p2.patient_name AS patient_2,
    p1.birth_date
FROM patients p1
JOIN patients p2 
    ON p1.birth_date = p2.birth_date 
    AND p1.patient_id < p2.patient_id;
