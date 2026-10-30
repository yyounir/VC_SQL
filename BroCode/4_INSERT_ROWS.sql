USE mydb;

# Insert a value into employees row
INSERT INTO employees
VALUES(1, "Eugene", "Krabbs", 25.50, "2023-01-02");

# Insert multiple rows
INSERT INTO employees
VALUES(2, "Squidward", "Tentacles", 15.00, "2023-01-03"),
      (3, "Spongebob", "Squarepants", 12.50, "2023-01-04"),
      (4, "Patrick", "Star",12.50,"2023-01-05"),
      (5, "Sandy", "Cheeks", 12.50, "2023-01-6");

# Insert specific values to a row
INSERT INTO employees (employee_id, first_name, last_name)
VALUES(6, "Sheldon", "Plankton");

# Select everything from Employees
SELECT * FROM employees;

# Delete a row
DELETE FROM employees
WHERE employee_id = 1;

SELECT * FROM employees;