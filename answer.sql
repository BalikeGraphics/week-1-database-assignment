-- =====================================================
-- PROJECT: HOTEL MANAGEMENT SYSTEM
-- AUTHOR: Martin Balike
-- DESCRIPTION: A database for managing hotel operations,
-- including guests, rooms, employees, reservations and payments.
-- =====================================================

-- STEP 1: CREATE DATABASE

CREATE DATABASE IF NOT EXISTS hotel_management_system;

-- Select the database
USE hotel_management_system;


-- STEP 2: CREATE GUESTS TABLE

CREATE TABLE IF NOT EXISTS guests (
    guest_id INT AUTO_INCREMENT PRIMARY KEY,
    first_name VARCHAR(50) NOT NULL,
    last_name VARCHAR(50) NOT NULL,
    email VARCHAR(100) UNIQUE,
    phone VARCHAR(20),
    address VARCHAR(150)
);


-- STEP 3: CREATE ROOMS TABLE

CREATE TABLE IF NOT EXISTS rooms (
    room_id INT AUTO_INCREMENT PRIMARY KEY,
    room_number VARCHAR(10) NOT NULL UNIQUE,
    room_type VARCHAR(50) NOT NULL,
    price_per_night DECIMAL(10,2) NOT NULL,
    room_status VARCHAR(20) DEFAULT 'Available'
);


-- STEP 4: CREATE EMPLOYEES TABLE

CREATE TABLE IF NOT EXISTS employees (
    employee_id INT AUTO_INCREMENT PRIMARY KEY,
    first_name VARCHAR(50) NOT NULL,
    last_name VARCHAR(50) NOT NULL,
    position VARCHAR(50),
    phone VARCHAR(20),
    salary DECIMAL(10,2)
);


-- STEP 5: CREATE RESERVATIONS TABLE

CREATE TABLE IF NOT EXISTS reservations (
    reservation_id INT AUTO_INCREMENT PRIMARY KEY,
    guest_id INT NOT NULL,
    room_id INT NOT NULL,
    check_in DATE NOT NULL,
    check_out DATE NOT NULL,
    booking_date DATE NOT NULL,
    reservation_status VARCHAR(30) DEFAULT 'Confirmed',

    FOREIGN KEY (guest_id) REFERENCES guests(guest_id),
    FOREIGN KEY (room_id) REFERENCES rooms(room_id)
);


-- STEP 6: CREATE PAYMENTS TABLE

CREATE TABLE IF NOT EXISTS payments (
    payment_id INT AUTO_INCREMENT PRIMARY KEY,
    reservation_id INT NOT NULL,
    payment_date DATE NOT NULL,
    amount DECIMAL(10,2) NOT NULL,
    payment_method VARCHAR(30),
    payment_status VARCHAR(30) DEFAULT 'Pending',

    FOREIGN KEY (reservation_id)
    REFERENCES reservations(reservation_id)
);


-- STEP 7: INSERT SAMPLE GUESTS

INSERT INTO guests (first_name, last_name, email, phone, address)
VALUES
('John', 'Smith', 'john@gmail.com', '0712345678', 'Nairobi'),
('Mary', 'Johnson', 'mary@gmail.com', '0723456789', 'Mombasa'),
('David', 'Brown', 'david@gmail.com', '0734567890', 'Kakuma');


-- STEP 8: INSERT SAMPLE ROOMS

INSERT INTO rooms (room_number, room_type, price_per_night, room_status)
VALUES
('101', 'Single', 2500.00, 'Available'),
('102', 'Double', 4000.00, 'Available'),
('103', 'Deluxe', 6500.00, 'Available'),
('104', 'Suite', 10000.00, 'Available');


-- STEP 9: INSERT SAMPLE EMPLOYEES

INSERT INTO employees (first_name, last_name, position, phone, salary)
VALUES
('Peter', 'James', 'Manager', '0711111111', 50000.00),
('Sarah', 'Grace', 'Receptionist', '0722222222', 30000.00),
('Michael', 'Paul', 'Chef', '0733333333', 35000.00);


-- STEP 10: INSERT SAMPLE RESERVATIONS

INSERT INTO reservations
(guest_id, room_id, check_in, check_out, booking_date, reservation_status)
VALUES
(1, 1, '2026-12-15', '2026-12-18', '2026-12-14', 'Confirmed'),
(2, 2, '2026-12-16', '2026-12-19', '2026-12-14', 'Confirmed'),
(3, 3, '2026-12-17', '2026-12-20', '2026-12-14', 'Confirmed');


-- STEP 11: INSERT SAMPLE PAYMENTS

INSERT INTO payments
(reservation_id, payment_date, amount, payment_method, payment_status)
VALUES
(1, '2026-12-14', 7500.00, 'Cash', 'Paid'),
(2, '2026-12-14', 12000.00, 'M-Pesa', 'Paid'),
(3, '2026-12-14', 19500.00, 'Card', 'Paid');


-- STEP 12: VERIFY DATABASE RECORDS

SELECT * FROM guests;
SELECT * FROM rooms;
SELECT * FROM employees;
SELECT * FROM reservations;
SELECT * FROM payments;

-- END OF HOTEL MANAGEMENT SYSTEM PROJECT