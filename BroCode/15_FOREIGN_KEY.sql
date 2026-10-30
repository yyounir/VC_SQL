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

