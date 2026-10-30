use mydb;

# Select everything from employees
SELECT * FROM employees;

# Select rows from their first and last name
SELECT employees.last_name, employees.first_name
FROM employees;

# Select all rows where employee id = 3
SELECT *
FROM employees
WHERE employee_id = 2;

# ...where first name is Spongebob
SELECT *
FROM employees
WHERE first_name = "Spongebob";

# ...where hourly pay is greater than or equal than 15
SELECT *
FROM employees
WHERE hourly_pay >= 15;

# ...where hourly pay is less than or equal than 15
SELECT *
FROM employees
WHERE hourly_pay <= 15;

# ...hire data is less than or equal to 2023
SELECT *
FROM employees
WHERE hire_date <= "2023-01-03";

# ...where employee_id is not equal to 1
SELECT *
FROM employees
WHERE employee_id != 1;

# ...where hire_date is NULL
SELECT *
FROM employees
WHERE hire_date is NULL;

# ...where hire_date is NOT NULL
SELECT *
FROM employees
WHERE hire_date is NOT NULL;