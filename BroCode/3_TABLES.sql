USE myDB;

# Create table in myDB
CREATE TABLE employees (
    employee_id INT,
    first_name VARCHAR(50),
    last_name VARCHAR(50),
    hourly_pay DECIMAL(5, 2),
    hire_date DATE
);

# Select everything from employees
SELECT * FROM employees;

# Rename a Table
RENAME TABLE employees to workers;
RENAME TABLE workers to employees;

# Drop a Table
DROP TABLE employees;

# Add a phone number column
ALTER TABLE employees
ADD phone_number VARCHAR(15);

# Select everything from employees
SELECT * FROM employees;

# Rename a column
ALTER TABLE employees
RENAME COLUMN phone_number to email;

# Select everything from employees
SELECT * FROM employees;

# Modify the datatype
ALTER TABLE employees
MODIFY COLUMN email VARCHAR(100);

# Move Columns Around
ALTER TABLE employees
MODIFY email VARCHAR(100)
AFTER last_name;
# FIRST;
SELECT * FROM employees;

# Drop a column
ALTER TABLE employees
DROP COLUMN email;

SELECT * FROM employees;