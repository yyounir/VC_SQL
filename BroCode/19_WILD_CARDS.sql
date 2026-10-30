-- wild card characters %
-- used to substitute one or more characters in a string

use mydb;

# Select an employee that have a specific character in first_name starts with
SELECT * FROM employees
WHERE first_name LIKE "s%";

# Ends with
SELECT * FROM employees
WHERE last_name LIKE "%r";

# Select an employee that have a specific character in first_name
SELECT * FROM employees
WHERE first_name LIKE "sp%";

SELECT * FROM employees
WHERE job LIKE "_ook";

SELECT * FROM employees
WHERE hire_date LIKE "____-__-04";

SELECT * FROM employees
WHERE job LIKE "_a%";