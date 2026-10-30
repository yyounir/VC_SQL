# Initialize something unique
CREATE TABLE products (
    product_id INT,
    product_name VARCHAR(25) UNIQUE,
    price DECIMAL(4,2)
);

# Make something unique
ALTER TABLE products
ADD CONSTRAINT
UNIQUE(product_name);

SELECT * FROM products;

INSERT INTO products
VALUES(100, "Hamburger", 3.99),
      (101, "Loaded Cheese Fries", 1.89),
      (102, "Orange Juice", 1.00),
      (103, "Cookies", 1.49),
      (104, "Loaded Cheese Fries", 1.49) # this will give a warning

SELECT * FROM products;