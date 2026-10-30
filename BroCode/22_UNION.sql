# UNION combines the results of two or more SELECT statements

CREATE TABLE income(
    income_name VARCHAR(50),
    amount DECIMAL(20,2)
);

CREATE TABLE expenses(
    expense_name VARCHAR(50),
    amount DECIMAL(20,2)
);

INSERT INTO income
VALUES("wages", 100.00),
      ("merchandise", 500.00),
      ("services", 12500.00);

INSERT INTO expenses
VALUES("wages", -20.00),
      ("tax", -500.00),
      ("repairs", -150.00);

SELECT * FROM income
UNION
SELECT * FROM expenses;

# ----------------------------------------------------
# This will not work because they have different number of columns
SELECT * FROM employees
UNION
SELECT  * FROM customers;

# This will work, UNION will not show duplicates
SELECT first_name, last_name FROM employees
UNION
SELECT  first_name, last_name FROM customers;

INSERT INTO customers
VALUES(5, "Sheldon", "Plankton");
SELECT * FROM customers;