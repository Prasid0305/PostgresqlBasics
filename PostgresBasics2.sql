-- CREATE TABLE customers (
--     customer_id SERIAL PRIMARY KEY,
--     name VARCHAR(50),
--     city VARCHAR(50)
-- );
-- CREATE TABLE product (
--     product_id SERIAL PRIMARY KEY,
--     product_name VARCHAR(50),
--     price DECIMAL(10,2)
-- );

-- CREATE TABLE orders (
--     order_id SERIAL PRIMARY KEY,
--     customer_id INT REFERENCES customers(customer_id),
--     order_date DATE
-- );

-- CREATE TABLE order_items (
--     item_id SERIAL PRIMARY KEY,
--     order_id INT REFERENCES orders(order_id),
--     product_id INT REFERENCES product(product_id),
--     quantity INT
-- );


-- INSERT INTO customers (name, city) VALUES
-- ('Prasid', 'Delhi'),
-- ('Sid', 'Mumbai'),
-- ('Rob', 'Delhi'),
-- ('Roy', 'Chennai'),
-- ('Akash', 'Hyderabad');

-- INSERT INTO product (product_name, price) VALUES
-- ('Laptop', 60000),
-- ('Phone', 30000),
-- ('Keyboard', 1500),
-- ('Mouse', 800),
-- ('Monitor', 12000);

-- INSERT INTO orders (customer_id, order_date) VALUES
-- (1, '2025-01-10'),
-- (1, '2025-01-12'),
-- (2, '2025-02-01'),
-- (4, '2025-02-03'),
-- (5, '2025-02-10');

-- INSERT INTO order_items (order_id, product_id, quantity) VALUES
-- -- Order 1 (John)
-- (1, 1, 1),  -- Laptop ×1
-- (1, 3, 2),  -- Keyboard ×2

-- -- Order 2 (John)
-- (2, 2, 1),  -- Phone ×1

-- -- Order 3 (Alice)
-- (3, 5, 1),  -- Monitor ×1

-- -- Order 4 (Maria)
-- (4, 4, 3),  -- Mouse ×3
-- (4, 3, 1),  -- Keyboard ×1

-- -- Order 5 (Sam)
-- (5, 2, 2);  -- Phone ×2

-- SELECT * FROM customers;
-- SELECT * FROM product;
-- SELECT * FROM orders;
-- SELECT * FROM order_items;

-- Show customer name and their order_id.
-- SELECT c.name, o.order_id
-- FROM customers c 
-- JOIN orders o 
-- 	on c.customer_id = o.customer_id

-- Show all customers and their orders (including customers with no orders).
-- SELECT c.name, o.order_id
-- FROM customers c
-- Left JOIN orders o 
-- 	on c.customer_id = o.customer_id

-- Show all orders with their customer’s city.
-- SELECT o.order_id, c.city
-- FROM orders o
-- Left JOIN  customers c
-- 	on c.customer_id = o.customer_id

-- Show order_id, customer_name, product_name, quantity.
-- SELECT o.order_id, c.name, p.product_name, ot.quantity
-- FROM orders o
-- INNER JOIN  customers c
-- 	on c.customer_id = o.customer_id
-- LEFT JOIN order_items ot
-- 	ON o.order_id = ot.order_id
-- LEFT JOIN product p
-- 	ON   p.product_id = ot.product_id

-- Show all products that were never ordered.
-- SELECT p.product_id, p.product_name, p.price
-- FROM product p
-- LEFT JOIN order_items oi
--     ON p.product_id = oi.product_id
-- WHERE oi.product_id IS NULL;

-- Show every order with total products in that order.
-- SELECT ot.order_id, SUM(ot.quantity) AS total_orders
-- FROM order_items ot
-- GROUP BY (ot.order_id)

-- Find total revenue per order.
-- SELECT ot.order_id AS orderids, SUM (ot.quantity*p.price) AS total_revenue_per_product
-- FROM order_items ot JOIN product p
-- 	ON ot.product_id = p.product_id
-- GROUP BY ot.order_id
-- ORDER BY total_revenue_per_product DESC

-- Find total amount spent by each customer.

-- SELECT c.name , SUM(p.price*ot.quantity)  AS total_amount_spent
-- FROM customers c
-- JOIN orders o
-- 	on o.customer_id=c.customer_id
-- JOIN order_items ot
-- 	ON o.order_id = ot.order_id
-- JOIN product p
-- 	ON ot.product_id = p.product_id
-- GROUP BY c.customer_id

-- List customers who bought “Phone”.
-- SELECT c.name AS customers_how_bought_phone
-- FROM customers c
-- JOIN orders o
-- 	on o.customer_id=c.customer_id
-- JOIN order_items ot
-- 	ON o.order_id = ot.order_id
-- JOIN product p
-- 	ON ot.product_id = p.product_id
-- WHERE p.product_name ='Phone'

-- List products bought by customers from “Delhi”.
-- SELECT p.product_name
-- FROM customers c
-- JOIN orders o 
-- 	ON c.customer_id = o.customer_id
-- JOIN order_items oi 
-- 	ON o.order_id = oi.order_id
-- JOIN product p 
-- 	ON oi.product_id = p.product_id
-- WHERE c.city = 'Delhi';


-- Show products ordered more than 2 times total.
-- SELECT p.product_name, SUM(ot.quantity) AS total
-- FROM product p
-- LEFT JOIN order_items ot
-- ON p.product_id = ot.product_id
-- GROUP BY product_name
-- HAVING SUM(ot.quantity) >2


-- CREATE TABLE students_a (
--     id INT,
--     name VARCHAR(50)
-- );

-- CREATE TABLE students_b (
--     id INT,
--     name VARCHAR(50)
-- );

-- INSERT INTO students_a VALUES
-- (1, 'Rahul'),
-- (2, 'Sneha'),
-- (3, 'Amit');

-- INSERT INTO students_b VALUES
-- (3, 'Amit'),
-- (4, 'Kiran'),
-- (5, 'Priya');

-- SELECT id, name FROM students_a
-- UNION ALL
-- SELECT id, name FROM students_b;

-- SELECT id, name FROM students_a
-- UNION 
-- SELECT id, name FROM students_b;


-- Count total unique number of students
-- SELECT COUNT(*) FROM(
-- SELECT id, name FROM students_a
-- UNION 
-- SELECT id, name FROM students_b
-- )AS total_students;

-- SELECT id, name FROM students_a
-- INTERSECT
-- SELECT id, name FROM students_b;


-- students that are only in students_a but not in students_b.
-- SELECT id, name FROM students_a
-- EXCEPT
-- SELECT id, name FROM students_b;

-- Adding source
-- SELECT id, name, 'A' AS source FROM students_a
-- UNION ALL
-- SELECT id, name, 'B' AS source FROM students_b;

-- CREATE TABLE students (
--     id SERIAL PRIMARY KEY,
--     name VARCHAR(50),
--     age INT,
--     city VARCHAR(50)
-- );

-- INSERT INTO students (name, age, city) VALUES
-- ('Ravi', 21, 'Mumbai'),
-- ('Sneha', 22, 'Pune'),
-- ('Arjun', 23, 'Delhi'),
-- ('Meera', 22, 'Mumbai'),
-- ('Kiran', 21, 'Pune');

-- CREATE INDEX idx_city ON students(city);

-- SELECT * FROM students
-- WHERE city = 'Mumbai';

-- CREATE INDEX idx_age ON students(age);

-- SELECT * FROM students
-- WHERE age = 22;

-- CREATE INDEX idx_city_age ON students(city, age);
-- SELECT * FROM students
-- WHERE city = 'Pune' AND age = 21;

-- CREATE UNIQUE INDEX idx_name_uq ON students(name);

-- INSERT INTO students (name, age, city)
-- VALUES ('Ravi', 21, 'Mumbai');

-- search only for students from “Mumbai” aged above 20.
-- CREATE INDEX idx_city_age_above_20 ON students(name)
-- WHERE city='Mumbai' AND age>20;

-- SELECT * FROM students
-- WHERE city = 'Mumbai' AND age > 20;


























