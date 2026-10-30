use mydb;

SELECT * FROM employees;

# Update data from table AT employee_id = 6
UPDATE employees
SET hourly_pay = 10.25
WHERE employee_id = 6;
SELECT * FROM employees;

# Update data from table AT employee_id = 6 and set hire_date
UPDATE employees
SET hourly_pay = 10.50,
    hire_date = "2023-01-07"
WHERE employee_id = 6;
SELECT * FROM employees;

# Set hire_date to NULL
UPDATE employees
SET hire_date = NULL
WHERE employee_id = 6;
SELECT * FROM employees;

# Exclude WHERE clause, where ALL values of column change
# UPDATE employees
# SET hire_date = NULL;
# SELECT * FROM employees;

# Delete the entire table
# DELETE FROM employees;

# Delete a specific row from employees
DELETE FROM employees
WHERE employee_id = 6;
SELECT * FROM employees;