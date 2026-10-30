# Create table including primary key
CREATE TABLE transactions(
    transaction_id INT PRIMARY KEY,
    amount DECIMAL(5,2)
);

# Alter table including primary key
ALTER TABLE transactions
ADD CONSTRAINT
PRIMARY KEY(transaction_id);

# You can only have one primary key, this wont work.
ALTER TABLE transactions
ADD CONSTRAINT
PRIMARY KEY(amount);

INSERT INTO transactions
VALUES(1000, 4.99);

INSERT INTO transactions
VALUES(1001, 24.99);

# This will cause an error where youre mentioning the same primary key
INSERT INTO transactions
VALUES(1001, 224.99);

INSERT INTO transactions
VALUES(1002, 241.99);

INSERT INTO transactions
VALUES(1003, 23.99);

SELECT * FROM transactions;

SELECT amount FROM transactions
WHERE transaction_id = 1003;