use mydb;

SELECT * FROM employees;

# Set autocommit to off, transactions would not automatically save, by default its on
SET AUTOCOMMIT = OFF;

# Create save point
COMMIT;

# Delete everything from employees
DELETE from employees;
SELECT * FROM employees;

# Restore save point
ROLLBACK;

# Select everything from employees
SELECT * FROM employees;