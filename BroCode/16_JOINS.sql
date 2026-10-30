use mydb;

INSERT INTO transactions (amount, customer_id)
VALUES (1.00, NULL);
SELECT * FROM transactions;

INSERT INTO customers (first_name, last_name)
VALUES ("Poppy", "Puff");
SELECT * FROM customers;

# Inner Joins
# Transactions is on the left, customers on the right
SELECT *
FROM transactions INNER JOIN customers
ON transactions.customer_id = customers.customer_id;

SELECT transactions.transaction_id, amount, first_name, last_name
FROM transactions INNER JOIN customers
ON transactions.customer_id = customers.customer_id;

# Left Joins
SELECT *
FROM transactions LEFT JOIN customers
ON transactions.customer_id = customers.customer_id;

# Right Joins
SELECT *
FROM transactions RIGHT JOIN customers
ON transactions.customer_id = customers.customer_id;