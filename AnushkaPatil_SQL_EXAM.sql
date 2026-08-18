-- Healthcare_Analytics_DB_Answers

-- =================================================================================================================
-- Use Database
USE Healthcare_Analytics_DB;

-- =================================================================================================================
-- Q1 | Marks: 3
-- List the first 10 patients from the city ‘Bengaluru’, showing patient_id, full name, city, and blood group.
-- Query:
SELECT 
    patient_id,
    CONCAT(first_name, '', last_name) AS full_name,
    city,
    blood_group
FROM
    patients
WHERE
    LOWER(city) = 'Bengaluru'
LIMIT 10;

-- =================================================================================================================
-- Q2 | Marks: 3
-- Display all doctors who are currently ‘Active’ and have more than 10 years of experience.
-- Query:
SELECT 
    *
FROM
    doctors;
SELECT 
    doctor_id,
    CONCAT(first_name, '', last_name) AS full_name,
    specialization,
    experience_years,
    status
FROM
    doctors
WHERE
    status = 'Active'
        AND experience_years > 10;

-- =================================================================================================================
-- Q3 | Marks: 5
-- Find the total number of patients treated by each doctor.
-- Display doctor_id, doctor name, and patient_count.
-- Query:
SELECT 
    *
FROM
    appointments;
SELECT 
    *
FROM
    doctors;
SELECT 
    d.doctor_id,
    CONCAT(d.first_name, '', d.last_name) AS doctor_name,
    COUNT(DISTINCT a.patient_id) AS patient_count
FROM
    doctors AS d
        LEFT JOIN
    appointments AS a ON d.doctor_id = a.doctor_id
GROUP BY d.doctor_id , d.first_name , d.last_name;

-- =================================================================================================================
-- Q4 | Marks: 4
-- For each payment mode, find how many bills are ‘Paid’ and their total net_amount.
-- Query:
SELECT 
    *
FROM
    bills;
SELECT 
    payment_mode,
    COUNT(bill_id) AS paid_bill_count,
    SUM(net_amount) AS total_net_amount
FROM
    bills
WHERE
    payment_status = 'Paid'
GROUP BY payment_mode;

-- =================================================================================================================
-- Q5 | Marks: 5
-- Show top 5 departments with the highest total revenue generated from patient bills.
-- Query:
SELECT 
    d.department_id,
    d.department_name,
    SUM(b.net_amount) AS total_revenue
FROM
    departments AS d
        JOIN
    appointments AS a ON d.department_id = a.department_id
        JOIN
    bills AS b ON a.appointment_id = b.appointment_id
WHERE
    b.payment_status = 'Paid'
GROUP BY d.department_id , d.department_name
ORDER BY total_revenue DESC
LIMIT 5;

-- =================================================================================================================
-- Q6 | Marks: 4                                                              
-- Create a view named “vw_doctor_revenue” that displays each doctor’s total revenue collected from paid bills.
-- The view should include:
/* 
●	Doctor ID
●	Doctor Full Name
●	Total Revenue (sum of net_amount from paid bills)
Then write a query to:
1.	Select all columns from vw_doctor_revenue.
2.	Display only those doctors whose total revenue exceeds ₹1000
*/
-- Query:
CREATE VIEW vw_doctor_revenue AS
    SELECT 
        d.doctor_id,
        CONCAT(d.first_name, '', last_name) AS doctor_full_name,
        SUM(b.net_amount) AS total_revenue
    FROM
        doctors AS d
            JOIN
        bills AS b ON d.doctor_id = b.doctor_id
    WHERE
        b.payment_status = 'Paid'
    GROUP BY d.doctor_id , d.first_name , d.last_name;

SELECT *
FROM
    vw_doctor_revenue
WHERE
    total_revenue > 1000;
-- =================================================================================================================
-- Q7 | Marks: 5
-- Identify the top 5 patients who have paid the highest total amount across all their bills.
-- Show patient name and total amount paid.
-- Query:
SELECT 
    CONCAT(p / first_name, '', last_name) AS patient_name,
    SUM(b.net_amount) AS total_amount_paid
FROM
    patients AS p
        JOIN
    bills AS b ON p.patient_id = b.patient_id
WHERE
    b.payment_status = 'Paid'
GROUP BY p.patient_id , p.first_name , p.last_name
ORDER BY total_amount_paid DESC
LIMIT 5;

-- =================================================================================================================
-- Q8 | Marks: 4                                                                                                                                                  
-- Show a list of medications prescribed by doctors belonging to departments whose name contains ‘ology’ (like Cardiology, Neurology, etc.).
-- Query:
SELECT DISTINCT
    m.medication_id,
    m.brand_name,
    m.generic_name,
    m.frequency,
    d.department_name,
    CONCAT(doc.first_name, '', last_name) AS doctor_name
FROM
    medications AS m
        JOIN
    doctors AS doc ON m.doctor_id = doc.doctor_id
        JOIN
    departments AS d ON doc.department_id = d.department_id
WHERE
    LOWER(d.department_name) LIKE '%ology%';
-- =================================================================================================================
-- Q9 | Marks:5                                                                                                                                                   
-- Using a window function, list the top 3 earning patients per city based on total amount paid (net_amount from bills).
-- Output should include:
/*
●	City
●	Patient Name
●	Total Paid
●	Rank within the city
Use RANK() or DENSE_RANK() with PARTITION BY city.
(Hint: Use a subquery to filter only rows where rank_in_city <= 3.)
*/
-- Query:
WITH RankedPatients AS (
    SELECT 
        p.city,
        CONCAT(p.first_name, ' ', p.last_name) AS patient_name,
        SUM(b.net_amount) AS total_paid,
        DENSE_RANK() OVER (
            PARTITION BY p.city 
            ORDER BY SUM(b.net_amount) DESC
        ) AS rank_in_city
    FROM patients p
    JOIN bills b ON p.patient_id = b.patient_id
    WHERE b.payment_status = 'Paid'
    GROUP BY p.city, p.patient_id, p.first_name, p.last_name
)
SELECT 
    city,
    patient_name,
    total_paid,
    rank_in_city
FROM RankedPatients
WHERE rank_in_city <= 3
ORDER BY city ASC, rank_in_city ASC;
-- =================================================================================================================
-- Q10 | Marks: 4                                                                                                                                             
-- Increase the discount by 5% for all bills where payment_status = ‘Pending’.
-- Before updating:
/*
1.	Check how many such records exist.
2.	Preview a few rows.
After update:
3.	Verify that discounts are correctly applied.
*/
-- Query:
SELECT 
    COUNT(*) AS pending_bills_count
FROM
    bills
WHERE
    payment_status = 'Pending';

SELECT 
    bill_id,
    patient_id,
    total_amount,
    discount,
    net_amount,
    payment_status
FROM
    bills
WHERE
    payment_status = 'Pending'
LIMIT 5;

UPDATE bills 
SET 
    discount = discount + 5.00
WHERE
    payment_status = 'Pending';

SELECT 
    bill_id,
    patient_id,
    total_amount,
    discount,
    net_amount,
    payment_status
FROM
    bills
WHERE
    payment_status = 'Pending'
LIMIT 5;
-- =================================================================================================================
-- Q11 | Marks: 5                                                                                                                                                 
-- Part A – CTE:
-- Write a CTE (Common Table Expression) to find doctors who have handled more than 8 appointments.
-- Display doctor_id, doctor_name, and appointment_count.
-- Query:
WITH DoctorAppointments AS (
    SELECT 
        d.doctor_id,
        CONCAT(d.first_name, ' ', d.last_name) AS doctor_name,
        COUNT(a.appointment_id) AS appointment_count
    FROM doctors d
    JOIN appointments a ON d.doctor_id = a.doctor_id
    GROUP BY d.doctor_id, d.first_name, d.last_name
)
SELECT 
    doctor_id,
    doctor_name,
    appointment_count
FROM DoctorAppointments
WHERE appointment_count > 8
ORDER BY appointment_count DESC;
-- =================================================================================================================
-- Q11
-- Part B – Trigger:
-- Create a trigger named trg_update_discount that automatically updates the discount field in the bills table
-- to 10% of net_amount whenever a new bill is inserted with a NULL discount
-- Query: 
create trigger trg_update_discount
before insert on bills
for each row
set new.discount = 
if(new.discount is null,
new.net_amount * 0.10,
new.discount);

-- =================================================================================================================
-- Q12 (DDL Task) | Marks: 3                                                                                                                      
/*
Create a new database named ‘Hospital_Training_DB’ and inside it create two tables:
test_doctors and test_patients.
Requirements:
1.	test_doctors table:
o	doctor_id (INT, Primary Key, Auto Increment)
o	first_name (VARCHAR(50), Not Null)
o	last_name (VARCHAR(50), Not Null)
o	specialization (VARCHAR(100))
o	experience_years (INT)
2.	test_patients table:
o	patient_id (INT, Primary Key, Auto Increment)
o	first_name (VARCHAR(50), Not Null)
o	last_name (VARCHAR(50), Not Null)
o	doctor_id (INT, Foreign Key references test_doctors(doctor_id))
o	city (VARCHAR(100))
Once created, insert two records in each table and verify the relationship using a JOIN query.
*/
-- Query:
#CREATE AND USE DATABASE
create database Hospital_Training_DB;
Use Hospital_Training_DB;

# CREATE TEST_DOCTORS TABLE
create table test_doctors (
doctor_id int auto_increment primary key,
first_name varchar(50) not null,
last_name varchar(50) not null,
specialization varchar(100),
experience_years int
);

# CREATE TEST_PATIENTS TABLE
CREATE TABLE test_patients (
    patient_id INT AUTO_INCREMENT PRIMARY KEY,
    first_name VARCHAR(50) NOT NULL,
    last_name VARCHAR(50) NOT NULL,
    doctor_id INT,
    city VARCHAR(100),
    FOREIGN KEY (doctor_id) REFERENCES test_doctors(doctor_id)
);

# INSERT RECORDS INTO TEST_DOCTORS
INSERT INTO test_doctors (first_name, last_name, specialization, experience_years) 
VALUES 
    ('Ananya', 'Sharma', 'Cardiology', 12),
    ('Rohan', 'Mehta', 'Neurology', 8);

# INSERT RECORDS INTO TEST_PATIENTS
INSERT INTO test_patients (first_name, last_name, doctor_id, city) 
VALUES 
    ('Aarav', 'Patel', 1, 'Mumbai'),
    ('Priya', 'Nair', 2, 'Bengaluru');

# VERIFY RELATIONSHIPS (JOINS)
SELECT 
    p.patient_id,
    CONCAT(p.first_name, ' ', p.last_name) AS patient_name,
    p.city,
    CONCAT(d.first_name, ' ', d.last_name) AS assigned_doctor,
    d.specialization
FROM test_patients p
JOIN test_doctors d ON p.doctor_id = d.doctor_id;














