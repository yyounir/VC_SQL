use mydb;

# SELECT * FROM employees (
#               employee_id INT,
#               first_name VARCHAR(50),
#               last_name VARCHAR(50),
#               hourly_pay DECIMAL(5,2),
#               hire_date DATE,
#               CONSTRAINT  chk_hourly_pay CHECK (hourly_pay >= 10.00)
# );

# Add constraint to checking hourly pay if its valid
ALTER TABLE employees
ADD CONSTRAINT chk_hourly_pay CHECK(hourly_pay >= 10.00);

SELECT * FROM employees;

# This wont work since we violated the constraints
INSERT INTO employees
VALUES(1, "Eugene", "Krabbs", 25.00, "2023-01-01");

SELECT * FROM employees;

# Remove a constraint
ALTER TABLE employees
DROP CHECK chk_hourly_pay;