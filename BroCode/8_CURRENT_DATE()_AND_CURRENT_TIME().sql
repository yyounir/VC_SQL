CREATE TABLE test(
  my_date DATE,
  my_time TIME,
  my_datetime DATETIME
);

SELECT * FROM test;

# Insert into test with the current date, time, and datetime
INSERT INTO test
VALUES(CURRENT_DATE(), CURRENT_TIME(), NOW());

SELECT * FROM test;

# Tommorow
INSERT INTO test
VALUES(CURRENT_DATE() + 1, NULL, NULL);

SELECT * FROM test;

# Yesterday
INSERT INTO test
VALUES(CURRENT_DATE() - 1, NULL, NULL);

SELECT * FROM test;