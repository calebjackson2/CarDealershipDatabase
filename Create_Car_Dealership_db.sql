DROP DATABASE IF EXISTS CarDealership;
CREATE DATABASE CarDealership;
USE CarDealership;

-- Dealerships
DROP TABLE IF EXISTS dealerships;
CREATE TABLE dealerships (
    dealership_id INT AUTO_INCREMENT PRIMARY KEY,
    name VARCHAR(50),
    address VARCHAR(50),
    phone VARCHAR(12)
);
-- Vehicles
DROP TABLE IF EXISTS vehicles;
CREATE TABLE vehicles (
    VIN VARCHAR(17) PRIMARY KEY,
    make VARCHAR(30),
    model VARCHAR(30),
    year INT,
    color VARCHAR(20),
    price DECIMAL(10,2),
    SOLD BIT DEFAULT 0
);

-- Inventory
DROP TABLE IF EXISTS inventory;
CREATE TABLE inventory (
    dealership_id INT,
    VIN VARCHAR(17),
    PRIMARY KEY (dealership_id, VIN),
    FOREIGN KEY (dealership_id) REFERENCES dealerships(dealership_id),
    FOREIGN KEY (VIN) REFERENCES vehicles(VIN)
);
-- Sales Contracts
DROP TABLE IF EXISTS sales_contracts;
CREATE TABLE sales_contracts (
    contract_id INT AUTO_INCREMENT PRIMARY KEY,
    VIN VARCHAR(17),
    customer_name VARCHAR(50),
    sale_price DECIMAL(10,2),
    sale_date DATE,
    FOREIGN KEY (VIN) REFERENCES vehicles(VIN)
);
-- Lease Contracts
DROP TABLE IF EXISTS lease_contracts;
CREATE TABLE lease_contracts (
    lease_id INT AUTO_INCREMENT PRIMARY KEY,
    VIN VARCHAR(17),
    customer_name VARCHAR(50),
    monthly_payment DECIMAL(10,2),
    lease_start DATE,
    lease_end DATE,
    FOREIGN KEY (VIN) REFERENCES vehicles(VIN)
);
-- Sample Data
INSERT INTO dealerships (name, address, phone) VALUES
('Auto Galaxy', '123 Main St', '555-111-2222'),
('Super Cars Depot', '456 Oak Ave', '555-333-4444'),
('Luxury Motors', '789 Pine Rd', '555-777-8888');

INSERT INTO vehicles (VIN, make, model, year, color, price, SOLD) VALUES
('1A2B3C4D5E6F7G8H1', 'Ford', 'Mustang', 2020, 'Red', 35000, 0),
('2B3C4D5E6F7G8H9I2', 'Toyota', 'Camry', 2021, 'Blue', 24000, 0),
('3C4D5E6F7G8H9I0J3', 'Honda', 'Civic', 2019, 'Black', 19000, 1),
('4D5E6F7G8H9I0J1K4', 'Tesla', 'Model 3', 2023, 'White', 42000, 0),
('5E6F7G8H9I0J1K2L5', 'Ford', 'F-150', 2022, 'Gray', 50000, 0);

INSERT INTO inventory (dealership_id, VIN) VALUES
(1, '1A2B3C4D5E6F7G8H1'),
(1, '2B3C4D5E6F7G8H9I2'),
(2, '3C4D5E6F7G8H9I0J3'),
(2, '5E6F7G8H9I0J1K2L5'),
(3, '4D5E6F7G8H9I0J1K4');

INSERT INTO sales_contracts (VIN, customer_name, sale_price, sale_date) VALUES
('3C4D5E6F7G8H9I0J3', 'John Doe', 18500, '2024-01-15');

INSERT INTO lease_contracts (VIN, customer_name, monthly_payment, lease_start, lease_end) VALUES
('4D5E6F7G8H9I0J1K4', 'Sarah Smith', 499.99, '2024-02-01', '2027-02-01');