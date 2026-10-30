use mydb;

# ORDER BY returns ascending order by default
SELECT * FROM employees
ORDER BY first_name;

SELECT * FROM employees
ORDER BY first_name DESC;

SELECT * FROM employees
ORDER BY hire_date;

SELECT * FROM employees
ORDER BY hire_date DESC;

SELECT * FROM employees
ORDER BY employee_id;

SELECT * FROM employees
ORDER BY employee_id DESC;

SELECT * FROM transactions
ORDER BY amount ASC, customer_id DESC;