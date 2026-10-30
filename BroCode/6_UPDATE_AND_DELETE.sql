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