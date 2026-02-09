-- ============================================
-- Supplier Management System Database Script
-- For XAMPP MySQL (phpMyAdmin)
-- ============================================

CREATE DATABASE IF NOT EXISTS supplier_management_system;
USE supplier_management_system;

-- Suppliers table
CREATE TABLE IF NOT EXISTS suppliers (
    id INT AUTO_INCREMENT PRIMARY KEY,
    name VARCHAR(100) NOT NULL,
    contact_person VARCHAR(100),
    email VARCHAR(100),
    phone VARCHAR(20),
    address VARCHAR(255),
    status VARCHAR(20) DEFAULT 'Active',
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

-- Users table
CREATE TABLE IF NOT EXISTS users (
    id INT AUTO_INCREMENT PRIMARY KEY,
    username VARCHAR(50) NOT NULL UNIQUE,
    password VARCHAR(255) NOT NULL,
    full_name VARCHAR(100) NOT NULL,
    email VARCHAR(100),
    role VARCHAR(20) DEFAULT 'User',
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);


-- Procurement Requests table
CREATE TABLE IF NOT EXISTS procurement_requests (
    id INT AUTO_INCREMENT PRIMARY KEY,
    request_number VARCHAR(50) NOT NULL UNIQUE,
    item_name VARCHAR(100) NOT NULL,
    quantity INT NOT NULL,
    estimated_cost DECIMAL(12,2),
    department VARCHAR(100),
    status VARCHAR(20) DEFAULT 'Pending',
    request_date DATE,
    notes TEXT,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

-- Purchase Orders table
CREATE TABLE IF NOT EXISTS purchase_orders (
    id INT AUTO_INCREMENT PRIMARY KEY,
    order_number VARCHAR(50) NOT NULL UNIQUE,
    supplier_name VARCHAR(100) NOT NULL,
    item_description VARCHAR(255),
    quantity INT NOT NULL,
    unit_price DECIMAL(12,2),
    total_amount DECIMAL(12,2),
    status VARCHAR(20) DEFAULT 'Pending',
    order_date DATE,
    delivery_date DATE,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

-- Payments table
CREATE TABLE IF NOT EXISTS payments (
    id INT AUTO_INCREMENT PRIMARY KEY,
    payment_number VARCHAR(50) NOT NULL UNIQUE,
    supplier_name VARCHAR(100) NOT NULL,
    amount DECIMAL(12,2) NOT NULL,
    payment_method VARCHAR(50),
    status VARCHAR(20) DEFAULT 'Pending',
    payment_date DATE,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

-- ============================================
-- Sample Data
-- ============================================

-- Sample suppliers
INSERT INTO suppliers (name, contact_person, email, phone, address, status) VALUES
('TechSupply Co.', 'John Smith', 'john@techsupply.com', '555-0101', '123 Tech Ave, Silicon Valley', 'Active'),
('Office Materials Inc.', 'Jane Doe', 'jane@officemat.com', '555-0102', '456 Office Blvd, New York', 'Active'),
('Industrial Parts Ltd.', 'Bob Wilson', 'bob@indparts.com', '555-0103', '789 Industrial Rd, Chicago', 'Active');

-- Sample users
INSERT INTO users (username, password, full_name, email, role) VALUES
('admin', 'admin123', 'Administrator', 'admin@sms.com', 'Admin'),
('user', 'user123', 'John Doe', 'john@sms.com', 'User');


-- Sample procurement requests
INSERT INTO procurement_requests (request_number, item_name, quantity, estimated_cost, department, status, request_date, notes) VALUES
('PR-2024-001', 'Laptop Computers', 10, 15000.00, 'IT Department', 'Approved', '2024-01-15', 'For new employees'),
('PR-2024-002', 'Office Chairs', 25, 5000.00, 'Administration', 'Pending', '2024-01-20', 'Ergonomic chairs needed'),
('PR-2024-003', 'Printer Cartridges', 50, 2500.00, 'All Departments', 'Approved', '2024-02-01', 'Monthly supply');

-- Sample purchase orders
INSERT INTO purchase_orders (order_number, supplier_name, item_description, quantity, unit_price, total_amount, status, order_date, delivery_date) VALUES
('PO-2024-001', 'TechSupply Co.', 'Dell Latitude 5540 Laptop', 10, 1500.00, 15000.00, 'Delivered', '2024-01-18', '2024-02-01'),
('PO-2024-002', 'Office Materials Inc.', 'Herman Miller Aeron Chair', 25, 200.00, 5000.00, 'Shipped', '2024-01-25', '2024-02-10'),
('PO-2024-003', 'Industrial Parts Ltd.', 'HP LaserJet Cartridges', 50, 50.00, 2500.00, 'Pending', '2024-02-05', '2024-02-20');

-- Sample payments
INSERT INTO payments (payment_number, supplier_name, amount, payment_method, status, payment_date) VALUES
('PAY-2024-001', 'TechSupply Co.', 15000.00, 'Bank Transfer', 'Completed', '2024-02-05'),
('PAY-2024-002', 'Office Materials Inc.', 5000.00, 'Check', 'Pending', '2024-02-15'),
('PAY-2024-003', 'Industrial Parts Ltd.', 2500.00, 'Bank Transfer', 'Processing', '2024-02-20');
