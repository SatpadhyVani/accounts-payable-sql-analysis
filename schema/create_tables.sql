-- Accounts Payable Database Schema

CREATE DATABASE accounts_payable;
USE accounts_payable;

CREATE TABLE vendors (
    vendor_id INT PRIMARY KEY,
    vendor_name VARCHAR(100),
    vendor_type VARCHAR(30),
    city VARCHAR(50),
    country VARCHAR(50),
    onboard_date DATE
);

CREATE TABLE purchase_orders (
    po_id INT PRIMARY KEY,
    vendor_id INT,
    po_date DATE,
    po_amount DECIMAL(12,2),
    po_status VARCHAR(20),
    FOREIGN KEY (vendor_id) REFERENCES vendors(vendor_id)
);

CREATE TABLE invoices (
    invoice_id INT PRIMARY KEY,
    vendor_id INT,
    po_id INT,
    invoice_date DATE,
    due_date DATE,
    invoice_amount DECIMAL(12,2),
    invoice_status VARCHAR(30),
    FOREIGN KEY (vendor_id) REFERENCES vendors(vendor_id),
    FOREIGN KEY (po_id) REFERENCES purchase_orders(po_id)
);

CREATE TABLE payments (
    payment_id INT PRIMARY KEY,
    invoice_id INT,
    payment_date DATE,
    paid_amount DECIMAL(12,2),
    payment_mode VARCHAR(20),
    FOREIGN KEY (invoice_id) REFERENCES invoices(invoice_id)
);

CREATE TABLE employees (
    employee_id INT PRIMARY KEY,
    employee_name VARCHAR(100),
    department VARCHAR(50),
    role VARCHAR(50)
);

CREATE TABLE invoice_approvals (
    approval_id INT PRIMARY KEY,
    invoice_id INT,
    employee_id INT,
    approval_date DATE,
    approval_status VARCHAR(20),
    FOREIGN KEY (invoice_id) REFERENCES invoices(invoice_id),
    FOREIGN KEY (employee_id) REFERENCES employees(employee_id)
);
