# Stored Procedures = prepared SQL code that you can save, greate if there's a query you write often
-- reduces network traffic
-- increases performance
-- secure, admin can grant permission to use
-- increases memory usage of every connection

SELECT DISTINCT first_name, last_name
FROM transactions
INNER JOIN customers
ON transactions.customer_id = customers.customer_id;

# CALL get_customers();

DELIMITER $$

CREATE PROCEDURE get_customers()
BEGIN
    SELECT * FROM customers;
END $$

DELIMITER ;

CALL get_customers();

# Drop a procedure
# DROP PROCEDURE get_customers();

DELIMITER $$
CREATE PROCEDURE find_customer(IN id INT)
BEGIN
    SELECT * FROM customers
    WHERE customer_id = id;

END $$
DELIMITER ;

CALL find_customer(1)

# DROP PROCEDURE find_customer()

DELIMITER $$
CREATE PROCEDURE find_customers(IN f_name VARCHAR(50), IN l_name VARCHAR(50))
BEGIN
    SELECT * FROM customers
    WHERE first_name = f_name AND last_name = l_name;
end;
DELIMITER ;

CALL find_customers("Larry", "Lobster")