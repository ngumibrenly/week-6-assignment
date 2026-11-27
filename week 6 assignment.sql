-- Week 6 Assignment: SQL Joins and Relationships
-- Database: classicmodels (MySQL)

-- Question 1: INNER JOIN - Employees and Offices
-- officeCode exists in both tables, so it is qualified with the table name.
SELECT e.firstName,
       e.lastName,
       e.email,
       e.officeCode
FROM employees AS e
INNER JOIN offices AS o
        ON e.officeCode = o.officeCode;

-- Question 2: LEFT JOIN - Products and Product Lines
-- Keeps every product, even if it has no matching product line.
SELECT p.productName,
       p.productVendor,
       p.productLine
FROM products AS p
LEFT JOIN productlines AS pl
       ON p.productLine = pl.productLine;

-- Question 3: RIGHT JOIN - Customers and Orders (first 10 orders)
-- Keeps every order, even if it has no matching customer.
-- ORDER BY makes "first 10" predictable (lowest order numbers first).
SELECT o.orderDate,
       o.shippedDate,
       o.status,
       o.customerNumber
FROM customers AS c
RIGHT JOIN orders AS o
        ON c.customerNumber = o.customerNumber
ORDER BY o.orderNumber
LIMIT 10;
