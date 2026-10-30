CREATE TABLE customers(
    customer_id INT PRIMARY KEY AUTO_INCREMENT,
    first_name VARCHAR(50),
    last_name VARCHAR(50)
);

# Populate customers table
INSERT INTO customers (first_name, last_name)
VALUES("Fred", "Fish"),
      ("Larry", "Lobster"),
      ("Bubble", "Bass");
SELECT * FROM customers;

# Create a link between our customer's table and transactions table
DROP TABLE transactions;

CREATE TABLE transactions (
    transaction_id INT PRIMARY KEY AUTO_INCREMENT,
    amount DECIMAL(5,2),
    customer_id INT,
    FOREIGN KEY(customer_id) REFERENCES customers(customer_id)
);
SELECT * FROM transactions;

# Drop a foreign key
ALTER TABLE transactions
DROP FOREIGN KEY transactions_ibfk_1;

# Give a foreign key a name to a foreign key that already exists
ALTER TABLE transactions
ADD CONSTRAINT fk_customer_id
FOREIGN KEY(customer_id) REFERENCES customers(customer_id);

DELETE FROM transactions;
SELECT * FROM transactions;

ALTER TABLE transactions
AUTO_INCREMENT = 1000;

INSERT INTO mydb.transactions(amount, customer_id)
VALUES (4.99,3),
       (2.89, 2),
       (3.38, 3),
       (4.99, 1);

# This will cause an error
DELETE FROM customers
WHERE customer_id = 3;

SELECT * FROM transactions;