use mydb;

# CREATE TABLE products (
#     product_1d INT,
#     product_name VARCHAR(25),
#     price DECIMAL(4,2), NOT NULL
# );

# Make something not null
ALTER TABLE products
MODIFY price DECIMAL(4, 2) NOT NULL;

# Add new item to menu
INSERT INTO products
VALUES(104, "cookie", NULL); # This will cause an error, put 0 instead of NULL

SELECT * FROM products;
