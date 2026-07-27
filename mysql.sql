CREATE DATABASE sql_data_kit;
USE sql_data_kit;
-- employees 
CREATE TABLE employees (
    employee_id INT PRIMARY KEY AUTO_INCREMENT,
    first_name VARCHAR(50),
    last_name VARCHAR(50),
    gender ENUM('Male','Female'),
    department_id INT,
    salary DECIMAL(10,2),
    hire_date DATE,
    city VARCHAR(100),
    email VARCHAR(100),
    phone VARCHAR(20)
);
INSERT INTO employees (first_name, last_name, gender, department_id, salary, hire_date, city, email, phone) 
VALUES 
('John','Doe','Male',2,65000,'2021-01-10','Kochi','john@gmail.com','9876543210'),
('Alice','Smith','Female',1,52000,'2020-05-18','Kochi','alice@gmail.com','9876543211'),
('David','Wilson','Male',3,72000,'2019-08-12','Calicut','david@gmail.com','9876543212'),
('Sophia','Johnson','Female',4,81000,'2018-03-25','Trivandrum','sophia@gmail.com','9876543213'),
('Michael','Brown','Male',2,92000,'2017-09-15','Kochi','michael@gmail.com','9876543214');
-- customer
CREATE TABLE customers (
customer_id INT PRIMARY KEY AUTO_INCREMENT,
first_name VARCHAR(50),
last_name VARCHAR(50),
gender ENUM('Male','Female'),
city VARCHAR(100),
state VARCHAR(100),
signup_date DATE,
email VARCHAR(100)
); 
INSERT INTO customers
(first_name,last_name,gender,city,state,signup_date,email)
VALUES
('Rahul','Nair','Male','Kochi','Kerala','2023-01-15','rahul@gmail.com'),
('Anu','Joseph','Female','Calicut','Kerala','2023-02-20','anu@gmail.com'),
('Arjun','Kumar','Male','Thrissur','Kerala','2023-03-11','arjun@gmail.com'),
('Neha','Das','Female','Bangalore','Karnataka','2023-04-05','neha@gmail.com'),
('Ajay','Menon','Male','Kochi','Kerala','2023-05-12','ajay@gmail.com');
-- categories
CREATE TABLE categories (
category_id INT PRIMARY KEY AUTO_INCREMENT,
category_name VARCHAR(100)
); 
INSERT INTO categories(category_name)
VALUES
('Electronics'),
('Furniture'),
('Books'),
('Clothing'),
('Sports');
-- products 
CREATE TABLE products (
product_id INT PRIMARY KEY AUTO_INCREMENT,
category_id INT,
product_name VARCHAR(100),
price DECIMAL(10,2),
stock INT,
FOREIGN KEY(category_id)
REFERENCES categories(category_id)
);
INSERT INTO products
(category_id,product_name,price,stock)
VALUES
(1,'Laptop',65000,25),
(1,'Smartphone',30000,50),
(2,'Office Chair',8000,40),
(3,'SQL Interview Guide',750,100),
(4,'T-Shirt',700,120),
(5,'Football',1200,80);
-- orders
CREATE TABLE orders (
order_id INT PRIMARY KEY AUTO_INCREMENT,
customer_id INT,
employee_id INT,
order_date DATE,
order_status VARCHAR(30),
FOREIGN KEY(customer_id)
REFERENCES customers(customer_id),
FOREIGN KEY(employee_id)
REFERENCES employees(employee_id)
);
INSERT INTO orders
(customer_id,employee_id,order_date,order_status)
VALUES
(1,3,'2024-01-05','Delivered'),
(2,3,'2024-01-08','Delivered'),
(3,5,'2024-01-10','Pending'),
(4,5,'2024-01-15','Delivered'),
(5,1,'2024-01-18','Cancelled');
-- order items
CREATE TABLE order_items (
item_id INT PRIMARY KEY AUTO_INCREMENT,
order_id INT,
product_id INT,
quantity INT,
unit_price DECIMAL(10,2),
FOREIGN KEY(order_id) REFERENCES orders(order_id),
FOREIGN KEY(product_id) REFERENCES products(product_id)); 
 INSERT INTO order_items
(order_id,product_id,quantity,unit_price)
VALUES
(1,1,1,65000),
(1,4,2,750),
(2,2,1,30000),
(3,3,2,8000),
(4,6,3,1200),
(5,5,5,700);
-- payments
CREATE TABLE payments (
payment_id INT PRIMARY KEY AUTO_INCREMENT,
order_id INT,
payment_method VARCHAR(30),
payment_date DATE,
amount DECIMAL(10,2),
FOREIGN KEY(order_id)
REFERENCES orders(order_id)
); 
INSERT INTO payments
(order_id,payment_method,payment_date,amount)
VALUES
(1,'UPI','2024-01-05',66500),
(2,'Credit Card','2024-01-08',30000),
(3,'Cash','2024-01-10',16000),
(4,'UPI','2024-01-15',3600),
(5,'Debit Card','2024-01-18',3500);
-- reviews
 CREATE TABLE reviews (
review_id INT PRIMARY KEY AUTO_INCREMENT,
customer_id INT,
product_id INT,
rating INT,
review_date DATE,
FOREIGN KEY(customer_id)
REFERENCES customers(customer_id),
FOREIGN KEY(product_id)
REFERENCES products(product_id)
);
INSERT INTO reviews
(customer_id,product_id,rating,review_date)
VALUES
(1,1,5,'2024-01-08'),
(2,2,4,'2024-01-09'),
(3,3,5,'2024-01-15'),
(4,6,3,'2024-01-18'),
(5,5,4,'2024-01-20');
-- departments 
CREATE TABLE departments (
department_id INT PRIMARY KEY AUTO_INCREMENT,
department_name VARCHAR(100)
); 
INSERT INTO departments (department_name) VALUES
('HR'),
('IT'),
('Sales'),
('Finance'),
('Marketing');