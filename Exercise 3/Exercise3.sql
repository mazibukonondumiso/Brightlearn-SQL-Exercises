-- Step create the database/catalog
CREATE CATALOG IF NOT EXISTS exercise3;

--THE PRODUCTS TABLE
--Create schema
CREATE SCHEMA IF NOT EXISTS exercise3.classroom;

--Create table
CREATE  TABLE IF NOT EXISTS exercise3.classroom.products(product_id INT,product_name STRING,price INT);

--Insert the data into the table 
INSERT INTO exercise3.classroom.products VALUES (1,'Laptop',1200),(2,'Phone',800),(3,'Keyboard',45),(4,'Monitor',300),(5,'Mouse',25)

SELECT*
FROM exercise3.classroom.products;

--Question1:Classify each product by price into the three tiers below
SELECT product_name,
price, 

CASE 
WHEN PRICE>1000 THEN 'Expensive' 
WHEN PRICE BETWEEN 100 and 1000 THEN 'Mid-range'
WHEN PRICE<100 THEN 'Bugdet' 
END AS price_category
FROM exercise3.classroom.products;

--2.THE ORDERS TABLE
CREATE SCHEMA IF NOT EXISTS exercise3.classroom2;

CREATE TABLE IF NOT EXISTS exercise3.classroom2.orders(order_id INT, customer_name STRING, amount DECIMAL);
INSERT INTO exercise3.classroom2.orders VALUES (1,'Alice',150.00),
(2,'Bob',560.00),
(3,'Charlie',999.99),
(4,'Diana',45.50),
(5,'Ethan',1200.00);

--Check if the table is created correctly
SELECT*
FROM exercise3.classroom2.orders;

--Question2 Label each order by its value.
SELECT customer_name,
amount,
CASE

WHEN amount>=1000 THEN 'High value'
WHEN amount BETWEEN 500 AND 999.99 THEN 'Medium value'
WHEN amount<500 THEN 'Low value'
END AS order_value_category
FROM exercise3.classroom2.orders;


--3.THE EMPLOYEES TABLE 
CREATE SCHEMA IF NOT EXISTS exercise3.classroom3;

CREATE TABLE IF NOT EXISTS exercise3.classroom3.employees(emp_id INT, emp_name STRING, department STRING, salary INT)
INSERT INTO exercise3.classroom3.employees VALUES(1,'John','IT',85000),
(2,'Sara','HR',60000), 
(3,'Mark','IT',75000),
(4,'Lucy','Finance',95000), 
(5,'Tom','HR',55000);

--Check if the table inserted correctly
SELECT*
FROM exercise3.classroom3.employees;

--Question3:Categorise each employee position level using both depatment and salary
SELECT emp_name,
department,
salary,
CASE 
WHEN department='IT'AND salary>80000 THEN 'Senior IT'
WHEN department='HR'AND salary>55000 THEN 'Experienced HR'
ELSE 'Staff'
END AS position_level
FROM exercise3.classroom3.employees;

--4.THE STUDENTS TABLE
CREATE SCHEMA IF NOT EXISTS exercise3.classroom4;
CREATE TABLE IF NOT EXISTS exercise3.classroom4.students(student_id INT, student_name STRING,score INT)
INSERT INTO exercise3.classroom4.students VALUES (1,'Anna',92),
(2,'Ben',76),
(3,'Cara',59),
(4,'David',83),
(5,'Ella',68); 
--Check if the table is created correctly,
SELECT*
FROM exercise3.classroom4.students;

--Question4:Assign each student a letter grade based on their score.
SELECT student_name,
score,
CASE

WHEN score>=90 THEN 'A'
WHEN score BETWEEN 80 AND 89 THEN 'B'
WHEN score BETWEEN 70 AND 79 THEN 'C'
WHEN score BETWEEN 60 AND 69 THEN 'D'
WHEN score<60 THEN 'F'
END AS grade
FROM exercise3.classroom4.students;

--5.THE DELIVERIES TABLE
CREATE SCHEMA IF NOT EXISTS exercise3.classroom5;

CREATE TABLE IF NOT EXISTS exercise3.classroom5.deliveries(delivery_id INT,delivery_time_minutes INT);
INSERT INTO exercise3.classroom5.deliveries VALUES(1,45),
(2,80),
(3,30),
(4,65),
(5,100);

SELECT*
FROM exercise3.classroom5.deliveries;

--QUESTION5:Label delivery perfomance based on time taken.
SELECT delivery_id,
delivery_time_minutes,
CASE

WHEN delivery_time_minutes<=30 THEN 'Fast'
WHEN delivery_time_minutes BETWEEN 31 AND 60 THEN 'On time'
WHEN delivery_time_minutes>60 THEN 'Late'
END AS perfomance
FROM exercise3.classroom5.deliveries;

--6.THE TICKECTS TABLE

CREATE SCHEMA IF NOT EXISTS exercise3.classroom6;
CREATE TABLE IF NOT EXISTS exercise3.classroom6.tickets(ticket_id INT,issue_type STRING,priority INT);
INSERT INTO exercise3.classroom6.tickets VALUES (1,'Login issue',1),
(2,'Server down',3),
(3,'Slow system',2),
(4,'Email error',2),
(5,'Password reset',1);

SELECT*
FROM exercise3.classroom6.tickets;

--QUESTION6:Convert the numeric priority into a readable label
SELECT issue_type,
priority,
CASE 

WHEN priority=3 THEN 'High'
WHEN priority=2 THEN 'Medium'
WHEN priority=1 THEN 'Low'
END AS priority_label
FROM exercise3.classroom6.tickets;


--7.THE ATTENDANCE TABLE
CREATE SCHEMA IF NOT EXISTS exercise3.classroom7;
CREATE TABLE IF NOT EXISTS exercise3.classroom7.attendance(student_id INT,days_present INT,total_days INT);
INSERT INTO exercise3.classroom7.attendance VALUES(1,45,50),
(2,30,50),
(3,48,50),
(4,25,50),
(5,50,50);

SELECT*
FROM exercise3.classroom7.attendance;  

--QUESTION7: Calculate attendance percentage and classify the results
SELECT student_id,
 (days_present/total_days)*100 AS attendance_percentage,
CASE

WHEN attendance_percentage>=90 THEN 'Excelent'
WHEN attendance_percentage BETWEEN 75 AND 89 THEN 'Good'
WHEN attendance_percentage<75 THEN 'Needs Improvement'
END AS attendance_status
FROM exercise3.classroom7.attendance;

--8.THE PRODUCTS_INVENTORY TABLE
CREATE SCHEMA IF NOT EXISTS exercise3.classroom8;
CREATE TABLE IF NOT EXISTS exercise3.classroom8.products_inventory(product_id INT,stock_qty INT);
INSERT INTO exercise3.classroom8.products_inventory VALUES(1,5),
(2,0),
(3,25),
(4,10),
(5,3); 
SELECT*
FROM exercise3.classroom8.products_inventory;

--QUESTION8: Lael the stock status of each product.
SELECT product_id,
stock_qty,
CASE

WHEN stock_qty=0 THEN 'Out of Stock'
WHEN stock_qty BETWEEN 1 AND 5 THEN 'Low stock'
WHEN stock_qty>5 THEN 'In stock'
END AS stock_status
FROM exercise3.classroom8.products_inventory;

--9.THE CLASSES TABLE 
CREATE SCHEMA IF NOT EXISTS exercise3.classroom9;
CREATE TABLE IF NOT EXISTS exercise3.classroom9.classes(class_id INT,subject STRING,enrolled_students INT);
INSERT INTO exercise3.classroom9.classes VALUES(1,'Math',30),
(2,'English',25),
(3,'Science',15),
(4,'Art',5),
(5,'History',20);
SELECT*
FROM exercise3.classroom9.classes;

--QUESTION9:Classify each class by the number of enrolled students.
SELECT subject,
enrolled_students,

CASE 
WHEN enrolled_students>=25 THEN 'Large'
WHEN enrolled_students BETWEEN 10 AND 24 THEN 'Medium'
WHEN enrolled_students<10 THEN 'Small' 
END AS class_size_category
FROM exercise3.classroom9.classes;

--10.THE PAYMENTS TABLE
CREATE SCHEMA IF NOT EXISTS exercise3.classroom10;
CREATE TABLE IF NOT EXISTS exercise3.classroom10.payments(payment_id INT,amount DECIMAL,payment_method STRING);
INSERT INTO exercise3.classroom10.payments VALUES(1,50,'Card'),
(2,200,'Cash'),
(3,150,'Card'),
(4,75,'Paypal'),
(5,300,'Cash');
SELECT*
FROM exercise3.classroom10.payments;

--QUESTION10: Apply a discount flag based on the payment method and amount.
SELECT payment_id,
payment_method,amount,
CASE 

WHEN payment_method= 'Cash' AND amount>=200 THEN 'Eligible for Discount'
ELSE 'Not Eligible'
END AS discount_eligibility
FROM exercise3.classroom10.payments;
