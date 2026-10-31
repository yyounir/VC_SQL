-- ON DELETE SET NULL   = When a Foreign Key is deleted, replace Foreign Key with NULL
-- ON DELETE CASCASE    = When a FK is deleted, delete row

SELECT * FROM transactions;

SET foreign_key_checks = 1;

# This wont work because a foreign key is tied to it unless you set foreign_key_checks to 0
DELETE FROM customers
WHERE customer_id = 4;
SELECT * FROM customers;

INSERT INTO customers
VALUES (4, "Poppy", "Puff", 2, "Ppuff@email.com");

# Create table with ON DELETE
CREATE TABLE transactions (
    transaction_id INT PRIMARY KEY,
    amount DECIMAL(5,2),
    customer_id INT,
    order_date DATE,
    FOREIGN KEY (customer_id) REFERENCES customers(customer_id)
    ON DELETE SET NULL
);

ALTER TABLE transactions DROP FOREIGN KEY fk_customer_id;

ALTER TABLE transactions
ADD CONSTRAINT fk_customer_id
FOREIGN KEY(customer_id) REFERENCES customers(customer_id)
ON DELETE SET NULL;

DELETE FROM customers
WHERE customer_id = 4;
SELECT * FROM customers;

ALTER TABLE transactions DROP FOREIGN KEY fk_customer_id;

ALTER TABLE transactions
ADD CONSTRAINT fk_transactions_id
FOREIGN KEY (customer_id) REFERENCES customers(customer_id)
ON DELETE CASCADE;

UPDATE transactions
SET customer_id = 4
WHERE transaction_id = 1005;

DELETE FROM customers
WHERE customer_id = 4;

SELECT * FROM transactions;