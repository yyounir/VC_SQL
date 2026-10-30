use mydb;

INSERT INTO products
VALUES(104, "Straw", 0.00),
      (105, "Napkin", 0.00),
      (106, "fork", 0.00),
      (107, "spoon", 0.00);

# If we dont set price, default constraint would be 0.00
DELETE FROM products
WHERE product_id >= 104;

# Add constraints when creating table
# CREATE TABLE products (
#     product_id INT,
#     product_name VARCHAR(25),
#     price DECIMAL(4,2) DEFAULT 0.00
# )

ALTER TABLE products
ALTER price SET DEFAULT 0;

INSERT INTO products(product_id, product_name)
VALUES (104, "Straw"),
       (105, "Napkin"),
       (106, "fork"),
       (107, "spoon");

SELECT * FROM products;

CREATE TABLE transactions(
    transaction_id INT,
    amount DECIMAL(5,2),
    transaction_date DATETIME DEFAULT NOW());

INSERT INTO transactions (transaction_id, amount)
VALUES (1, 2.99);

UPDATE transactions
SET transaction_id = 2
WHERE amount = 2.99;

SELECT * FROM transactions;

DROP TABLE transactions;