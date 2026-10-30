# GROUP BY = aggregate all rows by a specific column often used with aggregate functions
# ex. SUM(), MAX(), MIN(), AVG(), COUNT()

SELECT * FROM transactions;

INSERT INTO transactions
VALUES(1005, 1.80, 4), (1006, 1.75, 5);

SELECT * FROM transactions;

ALTER TABLE transactions
ADD COLUMN order_date DATE;
SELECT * FROM transactions;

UPDATE transactions
SET order_date = "2023-01-01" WHERE transaction_id = 1000;

UPDATE transactions
SET order_date = "2023-01-01" WHERE transaction_id = 1001;

UPDATE transactions
SET order_date = "2023-01-02" WHERE transaction_id = 1002;

UPDATE transactions
SET order_date = "2023-01-02" WHERE transaction_id = 1003;

UPDATE transactions
SET order_date = "2023-01-03" WHERE transaction_id = 1004;

UPDATE transactions
SET order_date = "2023-01-03" WHERE transaction_id = 1005;

UPDATE transactions
SET order_date = "2023-01-03" WHERE transaction_id = 1006;

SELECT * FROM transactions;

SELECT SUM(amount), order_date
FROM transactions
GROUP BY order_date;

SELECT MAX(amount), order_date
FROM transactions
GROUP BY order_date;

SELECT MIN(amount), order_date
FROM transactions
GROUP BY order_date;

SELECT AVG(amount), order_date
FROM transactions
GROUP BY order_date;

SELECT COUNT(amount), order_date
FROM transactions
GROUP BY order_date;

# --- Amount of times the customer visited the establishment

SELECT SUM(amount), customer_id
FROM transactions
GROUP BY customer_id;

SELECT MAX(amount), customer_id
FROM transactions
GROUP BY customer_id;

SELECT MIN(amount), customer_id
FROM transactions
GROUP BY customer_id;

SELECT AVG(amount), customer_id
FROM transactions
GROUP BY customer_id;

SELECT COUNT(amount), customer_id
FROM transactions
GROUP BY customer_id
HAVING COUNT(amount) > 1 AND customer_id IS NOT NULL;