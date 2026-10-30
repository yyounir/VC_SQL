# INDEX (BTree data structure)
# Indexes are used to find values within a specific column more quickly
# When using MySQL or DataGrip, searches go sequentially through a column
# The longer the column, the more expensive the operation is
# UPDATE takes more time, SELECT takes less time

SHOW INDEXES FROM customers;

CREATE INDEX last_name_idx
ON customers(last_name);

SHOW INDEXES FROM customers;

SELECT * FROM customers
WHERE last_name = "Puff";

# Multi-column index
CREATE INDEX last_name_first_name_idx
ON customers(last_name, first_name);
SHOW INDEXES FROM customers;

# Drop an index
ALTER TABLE customers
DROP INDEX last_name_idx;

SHOW INDEXES FROM customers;

SELECT * FROM customers
WHERE last_name = "Puff" AND first_name = "Poppy";