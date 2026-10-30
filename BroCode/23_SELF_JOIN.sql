-- SELF join
# Join another copy of a table to iteself, used to compare rows of the same table, helps to display a heirarchy of data

ALTER TABLE customers
ADD referral_id INT;

UPDATE customers
SET referral_id = 1
WHERE customer_id = 4;
SELECT * FROM customers;

UPDATE customers
SET referral_id = 2
WHERE customer_id = 3;
SELECT * FROM customers;

UPDATE customers
SET referral_id = 2
WHERE customer_id = 4;
SELECT * FROM customers;

# The referral id of table a is linked to customer id of table b
SELECT * FROM customers AS a
INNER JOIN customers AS b
ON a.referral_id = b.customer_id;

SELECT  a.customer_id, a.first_name, a.last_name,
        CONCAT(b.first_name, " ", b.last_name) AS "referred_by"
FROM customers AS a
INNER JOIN customers AS b
ON a.referral_id = b.customer_id;

SELECT  a.customer_id, a.first_name, a.last_name,
        CONCAT(b.first_name, " ", b.last_name) AS "referred_by"
FROM customers AS a
LEFT JOIN customers AS b
ON a.referral_id = b.customer_id;

ALTER TABLE employees
ADD supervisor_id INT;

UPDATE employees
SET employees.supervisor_id = 5
WHERE employee_id = 2;

UPDATE employees
SET employees.supervisor_id = 5
WHERE employee_id = 3;

UPDATE employees
SET employees.supervisor_id = 1
WHERE employee_id = 5;

SELECT * FROM employees;

# Display first and last names along with their supervisor in full name
SELECT a.first_name, a.last_name,
       concat(b.first_name, " ", b.last_name) AS "reports to"
FROM employees AS a
INNER JOIN employees AS b
ON a.supervisor_id = b.employee_id;


