-- Create Company Database
CREATE DATABASE IF NOT EXISTS company_db;
USE company_db;

-- Create Employee Table
CREATE TABLE IF NOT EXISTS employee (
    emp_id INT PRIMARY KEY AUTO_INCREMENT,
    emp_name VARCHAR(100) NOT NULL,
    department VARCHAR(50) NOT NULL,
    salary DECIMAL(10, 2) NOT NULL,
    email VARCHAR(100),
    phone VARCHAR(15),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

-- Create Student Table
CREATE TABLE IF NOT EXISTS student (
    student_id INT PRIMARY KEY AUTO_INCREMENT,
    student_name VARCHAR(100) NOT NULL,
    email VARCHAR(100) NOT NULL,
    phone VARCHAR(15),
    course VARCHAR(50),
    batch_year INT,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

-- Insert Sample Employee Records
INSERT INTO employee (emp_name, department, salary, email, phone) VALUES
('John Doe', 'IT', 75000.00, 'john@company.com', '9876543210'),
('Jane Smith', 'HR', 55000.00, 'jane@company.com', '9876543211'),
('Robert Johnson', 'Finance', 65000.00, 'robert@company.com', '9876543212'),
('Mary Williams', 'IT', 80000.00, 'mary@company.com', '9876543213'),
('James Brown', 'Sales', 60000.00, 'james@company.com', '9876543214');

-- Insert Sample Student Records
INSERT INTO student (student_name, email, phone, course, batch_year) VALUES
('Alice Cooper', 'alice@college.edu', '9001122333', 'B.Tech CSE', 2024),
('Bob Dylan', 'bob@college.edu', '9001122334', 'B.Tech IT', 2024),
('Charlie Davis', 'charlie@college.edu', '9001122335', 'MCA', 2023);
