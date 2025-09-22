CREATE DATABASE summa;
USE summa;
show databases;
 
DROP TABLE IF EXISTS employees;
DROP TABLE IF EXISTS sales;
DROP TABLE IF EXISTS orders;
DROP TABLE IF EXISTS products;

-- Employees Table
CREATE TABLE employees (
    employee_id INT PRIMARY KEY,
    name VARCHAR(50),
    department_id INT,
    job_title VARCHAR(50),
    salary DECIMAL(10, 2)
);

INSERT INTO employees VALUES
(1, 'Alice', 101, 'Engineer', 70000),
(2, 'Bob', 101, 'Engineer', 80000),
(3, 'Charlie', 102, 'Analyst', 65000),
(4, 'Daisy', 103, 'Manager', 90000),
(5, 'Ethan', 102, 'Analyst', 70000);

-- Sales Table
CREATE TABLE sales (
    sale_id INT PRIMARY KEY,
    product_id INT,
    category_id INT,
    sales_amount DECIMAL(10, 2),
    sale_date DATE
);

INSERT INTO sales VALUES
(1, 201, 10, 1000.00, '2024-01-01'),
(2, 202, 10, 1500.00, '2024-01-03'),
(3, 203, 11, 2000.00, '2024-01-04'),
(4, 201, 10, 500.00, '2024-01-05'),
(5, 203, 11, 1000.00, '2024-01-06');

-- Orders Table
CREATE TABLE orders (
    order_id INT PRIMARY KEY,
    customer_id INT,
    product_id INT,
    order_date DATE,
    region VARCHAR(50),
    status VARCHAR(20),
    sales_amount DECIMAL(10, 2)
);

INSERT INTO orders VALUES
(1001, 301, 201, '2024-02-01', 'North', 'Shipped', 500.00),
(1002, 302, 202, '2024-02-01', 'North', 'Pending', 600.00),
(1003, 303, 203, '2024-02-02', 'South', 'Shipped', 800.00),
(1004, 301, 202, '2024-02-03', 'North', 'Shipped', 900.00),
(1005, 304, 203, '2024-02-03', 'South', 'Cancelled', 750.00),
(1006, 302, 201, '2024-02-04', 'North', 'Pending', 300.00);

-- Products Table
CREATE TABLE products (
    product_id INT PRIMARY KEY,
    product_name VARCHAR(50),
    category_id INT,
    price DECIMAL(10, 2)
);

INSERT INTO products VALUES
(201, 'Widget', 10, 25.00),
(202, 'Gadget', 10, 40.00),
(203, 'Thingamajig', 11, 100.00),
(204, 'Doohickey', 12, 10.00);

USE sys;
SHOW TABLES;

-- Question 1
SELECT sales.category_id, products.product_name, SUM(sales.sales_amount) AS total_sales
FROM sales
JOIN products ON sales.product_id = products.product_id
GROUP BY sales.category_id, products.product_name
HAVING SUM(sales.sales_amount) = (
    SELECT MAX(total_sales) 
    FROM (
        SELECT category_id, SUM(sales_amount) AS total_sales
        FROM sales
        GROUP BY category_id, product_id
    ) t
    WHERE t.category_id = sales.category_id
);

-- Question 2
SELECT department_id, AVG(salary) AS avg_salary 
FROM employees
GROUP BY department_id
ORDER BY avg_salary DESC
LIMIT 1; 

-- Question 3
SELECT employees.employee_id, employees.name, employees.department_id, employees.salary
FROM employees
JOIN (
    SELECT department_id, AVG(salary) AS dept_avg
    FROM employees
    GROUP BY department_id
) d ON employees.department_id = d.department_id
WHERE employees.salary > d.dept_avg;

-- Question  4
SELECT orders.region, 
       orders.customer_id, 
       COUNT(*) AS total_orders
FROM orders
GROUP BY orders.region, orders.customer_id
HAVING COUNT(*) = (
    SELECT MAX(cnt)
    FROM (
        SELECT region, customer_id, COUNT(*) AS cnt
        FROM orders
        WHERE region = orders.region
        GROUP BY region, customer_id
    ) t
);

-- Question 5
SELECT category_id, AVG(price) AS avg_category_price
FROM products
GROUP BY category_id
HAVING AVG(price) > (SELECT AVG(price) FROM products);

-- Question 6
SELECT products.product_id, product_name 
FROM products
LEFT JOIN orders on orders.product_id = products.product_id
WHERE orders.product_id IS NULL;



