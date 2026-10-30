use mydb;

DROP TABLE transactions;

CREATE TABLE transactions (
    transaction_id INT PRIMARY KEY AUTO_INCREMENT,
    amount DECIMAL(5,2)
);

INSERT INTO mydb.transactions (amount)
VALUES (4.99);

INSERT INTO mydb.transactions (amount)
VALUES (24.99);

INSERT INTO mydb.transactions (amount)
VALUES (1.99);

# Set primary key at different value, lets say 1000
ALTER TABLe transactions
AUTO_INCREMENT = 1000;

DELETE FROM transactions;

INSERT INTO mydb.transactions (amount)
VALUES (4.99);

INSERT INTO mydb.transactions (amount)
VALUES (24.99);

INSERT INTO mydb.transactions (amount)
VALUES (1.99);

SELECT * FROM transactions;