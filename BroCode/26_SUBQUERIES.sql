# Subquery - a query within another query
# query(subquery)

SELECT AVG(hourly_pay) FROM employees;

SELECT first_name, last_name, hourly_pay,
       (SELECT AVG(hourly_pay) FROM employees)
FROM employees;

(SELECT AVG(employees.hourly_pay) from employees);

SELECT first_name, last_name, hourly_pay
FROM employees
WHERE hourly_pay > (SELECT AVG(employees.hourly_pay) from employees);

SELECT * FROM employees;

# Get first name and last name who has never placed an order
# Distinct means no duplicates
SELECT DISTINCT customer_id
FROM transactions
WHERE customer_id IS NOT NULL;

SELECT first_name, last_name
FROM customers
WHERE customer_id IN
(SELECT DISTINCT customer_id
FROM transactions
WHERE customer_id IS NOT NULL);
