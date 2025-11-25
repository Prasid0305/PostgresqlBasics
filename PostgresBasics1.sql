-- CREATE TABLE employees(
-- id SERIAL Primary key,
-- name VARCHAR(50),
-- salary NUMERIC(10,2)
-- );

-- INSERT INTO employees(name, salary)
-- values ('Sid', 40000)
-- SELECT *
-- FROM employees


-- CREATE TABLE students(
-- id SERIAL PRIMARY KEY,
-- name VARCHAR(50),
-- age INT
-- );
-- INSERT INTO students(name, age)
-- VALUES
-- ('Prasid',22),
-- ('prajwal',21),
-- ('Roy',34)

-- SELECT name AS student_names,age, age+1 AS age_next_year
-- FROM students

-- UPDATE students
-- SET age = 24
-- where id = 3;
-- DELETE FROM students
-- WHERE ID =2;

-- SELECT * FROM students

-- CREATE TABLE departments (
--     id SERIAL PRIMARY KEY,
--     name VARCHAR(50) UNIQUE NOT NULL
-- );

-- DROP TABLE employees;

-- CREATE TABLE employee(
-- id SERIAL PRIMARY KEY,
-- full_name VARCHAR(50) NOT NULL,
-- email VARCHAR(100) UNIQUE NOT NULL,
-- age INT CHECK (age>=18),
-- salary NUMERIC (10,2) CHECK(salary>0),
-- department_id INT REFERENCES departments(id)
-- );
-- INSERT INTO employee(full_name, email, age, salary)
-- VALUES ('Yamal', 'yamal@gmail.com', 18, 12000);

-- INSERT INTO departments(name) VALUES ('supply_chain');

-- SELECT id, full_name, age, salary,city FROM employee;
-- SELECT * FROM departments;
-- INSERT INTO departments(name)
-- VALUES ('tmu')


-- SELECT full_name, age
-- FROM employees
-- WHERE age BETWEEN 20 AND  30;


-- SELECT full_name, age, salary*12 AS Yearly_Salary 
-- FROM employee
-- ORDER BY age,salary DESC

-- SELECT full_name, salary AS second_highest_salary
-- FROM employee
-- LIMIT 1 OFFSET 1

-- SELECT SUM(salary) 
-- FROM employee
-- WHERE salary>50000


-- SELECT AVG(age) 
-- FROM employee
-- WHERE salary>50000

-- ALTER TABLE employee
-- ADD COLUMN city varchar(50);

-- UPDATE employee
-- SET city = 'delhi'
-- WHERE id = 6;

-- SELECT  city, AVG(salary)
-- FROM employee
-- GROUP BY city
-- HAVING AVG(salary) >40000


-- CREATE TABLE products (
--     id SERIAL PRIMARY KEY,
--     name VARCHAR(50) NOT NULL
-- );

-- CREATE TABLE sales (
--     id SERIAL PRIMARY KEY,
--     product_id INT REFERENCES products(id),
--     quantity INT NOT NULL,
--     sale_date DATE NOT NULL
-- );

-- INSERT INTO products (name) VALUES
-- ('Laptop'),
-- ('Mobile'),
-- ('Headphones'),
-- ('Keyboard');

-- INSERT INTO sales (product_id, quantity, sale_date) VALUES
-- (1, 20, '2025-11-01'),
-- (1, 40, '2025-11-05'),
-- (2, 15, '2025-11-02'),
-- (2, 10, '2025-11-04'),
-- (2, 30, '2025-11-10'),
-- (3, 25, '2025-11-01'),
-- (3, 35, '2025-11-08'),
-- (4, 15, '2025-11-03');








