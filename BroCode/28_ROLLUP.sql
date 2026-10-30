# ROLLUP, extension of the GROUP BY clause
# Produces another row wand shows the GRAND TOTAL (super-aggregate value)

SELECT * FROM transactions;

SELECT SUM(amount), transactions.order_date
FROM transactions
GROUP BY order_date WITH ROLLUP ;

SELECT COUNT(transactions.transaction_id) AS "# of orders", customer_id
FROM transactions
GROUP BY customer_id WITH ROLLUP ;

SELECT * FROM employees;
SELECT SUM(employees.hourly_pay) AS "hourly_pay", employees.employee_id
FROM employees
GROUP BY employees.employee_id WITH ROLLUP ;