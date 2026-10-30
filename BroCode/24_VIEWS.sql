# Views:
# A virtual table based on the result-set of an SQL statement
# The fields in a view are fields from one or more real tables in the database
# They're not real tables, but can be interacted with as if they were.

SELECT * FROM employees;

# Create a view
CREATE VIEW employee_attendance AS
SELECT first_name, last_name FROM employees;

SELECT * FROM employee_attendance
ORDER BY last_name ASC;

# Removing a view
DROP VIEW employee_attendance;

ALTER TABLE customers
ADD COLUMN email VARCHAR(50);
SELECT * FROM customers;

UPDATE customers
SET email = "FFish@email.com"
WHERE customer_id = 1;

UPDATE customers
SET email = "LLobster@email.com"
WHERE customer_id = 2;

UPDATE customers
SET email = "BBass@email.com"
WHERE customer_id = 3;

UPDATE customers
SET email = "PPuff@email.com"
WHERE customer_id = 4;

UPDATE customers
SET email = "SPlankton69@email.com"
WHERE customer_id = 5;

SELECT * FROM customers;

CREATE VIEW customer_emails AS
SELECT email FROM customers;

SELECT * FROM customer_emails;

# The view will update automatically once we add stuff to the customer emails
INSERT INTO customers
VALUES (6, "Pearl", "Krabs", NULL, "PKrabs@email.com");
SELECT * FROM customers;