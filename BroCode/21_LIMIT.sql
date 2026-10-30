# Limit clause is used to limit the number of records
# Useful if youre working with a lot of data
# Can be used to display a large data on pages (pagination)

use mydb;
SELECT * FROM customers
ORDER BY last_name DESC LIMIT 3;

# Offset, the second one will be displayed
SELECT * FROM customers
LIMIT 1, 1;

SELECT * FROM customers
LIMIT 2, 1;