use mydb;

# Add a new column
ALTER TABLE employees
ADD COLUMN job VARCHAR(25) AFTER hourly_pay;

# Add some jobs to the employees
UPDATE employees
SET job = "manager"
WHERE employee_id = 1;

# Add some jobs to the employees
UPDATE employees
SET job = "cook"
WHERE employee_id = 4;

# Get someone whos a cook AND that is hired before jan. 5th
SELECT * FROM employees
WHERE job = "cook"
  AND hire_date < "2023-01-05";

# Find any cooks OR cashiers
SELECT * FROM employees
WHERE job = "cook"
  OR job = "cashier";

# Find employees who are NOT a manager AND NOT an assistant manager
SELECT * FROM employees
WHERE NOT job = "manager" AND NOT job = "assistant manager";

# Find employees where hire data is BETWEEN january 4th - 6th (data is always inclusive when using BETWEEN)
SELECT * FROM employees
WHERE hire_date BETWEEN "2023-01-04" AND "2023-01-06";

SELECT * FROM employees
WHERE job in ("cook", "cashier", "janitor");