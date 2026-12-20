--create a catalog or database
CREATE CATALOG IF NOT EXISTS exercise5;

--Create the schema
CREATE SCHEMA IF NOT EXISTS exercise5.classroom;

--Create a table
CREATE TABLE IF NOT EXISTS exercise5.classroom.employees(employee_id INT,name STRING, derpartment STRING ,salary INT); 

INSERT INTO exercise5.classroom.employees VALUES(1,'Alice','HR',5000),
(2,'Bob','IT',NULL),
(3,'Charlie',NULL,7000),
(4,'Dana','Finance',NULL);

--check if the table is created
SELECT*
FROM exercise5.classroom.employees;

--Table1 :Employees
--Question1: Show all the employees with their salary.If salary is NULL, display 0
SELECT employee_id,
name,
COALESCE(salary,0) AS salary
FROM exercise5.classroom.employees;

--Question2:Show employee name with thei derparment.If department is NULL show 'Not Assigned'
SELECT employee_id,
name,
COALESCE(derpartment,'Not Assigned') AS derpartment
FROM exercise5.classroom.employees;

---Table2:Orders

--Create a table
CREATE TABLE IF NOT EXISTS exercise5.classroom.orders(order_id INT,customer_id INT,delivery_date DATE); 
INSERT INTO exercise5.classroom.orders VALUES(101,201,'2024-12-01'),
(102,202,NULL),
(103,NULL,'2024-12-03');

SELECT*
FROM exercise5.classroom.orders;

--Question3:
--Find orders with NUll customer_id using ISNULL().
SELECT order_id,
customer_id
FROM exercise5.classroom.orders
WHERE customer_id IS NULL;

--Question4:Show all orders .If delivery _date is NULL,show 'Pending'
SELECT order_id,
customer_id,
COALESCE(CAST(delivery_date AS STRING),'Pending') AS delivery_status
FROM exercise5.classroom.orders;



--Table 3 Students 
CREATE TABLE IF NOT EXISTS exercise5.classroom.students(student_id INT,name STRING,grade INT);
INSERT INTO exercise5.classroom.students VALUES(1,'Ethan',85),
(2,'Maya',NULL),
(3,'Olivio',90);

SELECT*
FROM exercise5.classroom.students;

--Question 5:Show all students and their grades.Replace NULL with 0
SELECT student_id,
name,
COALESCE(grade,0)AS grade
FROM exercise5.classroom.students;

--Question 6:
--Count students who haven't been graded.
SELECT COUNT(*) AS not_graded_count
FROM exercise5.classroom.students
WHERE grade IS NULL;

--Table4:Products
CREATE TABLE IF NOT EXISTS exercise5.classroom.products(product_id INT,name STRING,price INT,discount INT);
INSERT INTO exercise5.classroom.products VALUES(501,'Keyboard',25,NULL),
(502,'Mouse',15,5),
(503,'Monitor',100,NULL);

SELECT*
FROM exercise5.classroom.products;

--Question 7
--Show product name ,price, and final price after discount (assume 0 if discount is NULL)
SELECT name,
price,
price-COALESCE(discount,0) AS final_price
FROM exercise5.classroom.products;


--Table5 Customers
CREATE TABLE IF NOT EXISTS exercise5.classroom.customers(customer_id INT,name STRING,email STRING);
INSERT INTO exercise5.classroom.customers VALUES(1,'Linda',NULL),
(2,'Joseph','joseph@mail.com'),
(3,'Nia',NULL);

--Question8
--Count how many customers have no email
SELECT COUNT (*) AS missing_email_count
FROM exercise5.classroom.customers
WHERE email IS NULL;

--Question9
--Show all customers and their emails. If email is NULL, show 'No email'.
SELECT customer_id,
name,
COALESCE(email,'No email') AS email
FROM exercise5.classroom.customers;

--Table 6:Payments
CREATE TABLE IF NOT EXISTS exercise5.classroom.payments(payment_id INT,method STRING,status STRING);
INSERT INTO exercise5.classroom.payments VALUES(301,'Credit',NULL),
(302,'Paypal','Sucess'),
(303,'NULL','Failed');


SELECT*
FROM exercise5.classroom.payments;

--drop table exercise5.classroom.payments;

--Question 10
--Show payment details with method replaced by 'Unknown'IF NULL.
SELECT payment_id,
status,
CASE
WHEN method IS NULL THEN 'Unknown'
ELSE method
END AS payment_method
FROM exercise5.classroom.payments;

--Table7 :Inventory
CREATE TABLE IF NOT EXISTS exercise5.classroom.inventory(item_id INT,item_name STRING,quantity INT);
INSERT INTO exercise5.classroom.inventory VALUES(1,'Pan',NULL),
(2,'Notebook',150),
(3,'Eraser',NULL);

SELECT*
FROM exercise5.classroom.inventory;

--Question11:
--Show items and and their quantity (0 if null).
SELECT item_id,
item_name,
COALESCE(quantity,0) AS quantity_checked
FROM exercise5.classroom.inventory;

--Table 8:Employees_Extra
CREATE TABLE IF NOT EXISTS exercise5.classroom.employees_extra(emp_id INT,bonus INT,commission INT);
INSERT INTO exercise5.classroom.employees_extra VALUES(1, NULL,300),
(2,100,NULL),
(3,NULL,NULL);

SELECT*
FROM exercise5.classroom.employees_extra;

--Question12:
--Show employee ID and the first available value among bonus or commission 
SELECT emp_id,
COALESCE(bonus,commission) AS first_bonus_available_reward
FROM exercise5.classroom.employees_extra;


--Table 9 Classes

CREATE TABLE IF NOT EXISTS exercise5.classroom.classes(class_id INT,subject STRING,room STRING);
INSERT INTO exercise5.classroom.classes VALUES(11,'Math',NULL),
(12,'Science','Lab A'),
(13,'English',NULL);

SELECT*
FROM exercise5.classroom.classes;

--Question 13
--Count classes that dont have a room assigned
SELECT COUNT(*) AS no_room_count
FROM exercise5.classroom.classes
WHERE room IS NULL;

--Table10 :Attendence

CREATE TABLE IF NOT EXISTS exercise5.classroom.attendance(student_id INT,date DATE,status STRING);
INSERT INTO exercise5.classroom.attendance VALUES(1,'2025-04-01',NULL),
(2,'2025-04-01','Present'),
(3,'2025-04-01','Absent');

SELECT*
FROM exercise5.classroom.attendance;

--Question 14
--Show attendence records with status .Replace null with 'No marked'
SELECT student_id,
COALESCE(status,'No marked') AS attendance_status
FROM exercise5.classroom.attendance;


--Table11 : Bank account

CREATE OR REPLACE TABLE exercise5.classroom.bank_accounts(account_id STRING,account_type STRING,balance INT);
INSERT INTO exercise5.classroom.bank_accounts VALUES('A1','Savings',NULL),
('A2','Current',5000),
('A3',NULL,2000);


SELECT*
FROM exercise5.classroom.bank_accounts;

--Question 15
--Show account ID ,Account type(or unknown)and balance (or 0)
SELECT account_id,
COALESCE(account_type,'Unknown') AS type_displayed,
COALESCE(balance,0) AS balance_checked
FROM exercise5.classroom.bank_accounts;

--Table 12 Projects
CREATE OR REPLACE TABLE exercise5.classroom.projects(project_id INT,title STRING,start_date DATE,end_date DATE);
INSERT INTO exercise5.classroom.projects VALUES(1,'Website Revamp','2025-01-10',NULL),
(2,'Mobile App',NULL,'2025-06-01'),
(3,'Data Migration',NULL,NULL);

SELECT*
FROM exercise5.classroom.projects;

--Question16
 --Show all projects with a start date.If start date is NULL, desplay 'TBD'
 SELECT project_id,
 title,
 COALESCE(CAST(start_date AS STRING),'TBD') AS start_display
 FROM exercise5.classroom.projects;

 --Table 13 Reviews
 CREATE OR REPLACE TABLE exercise5.classroom.reviews(review_id INT,product_id INT,comment STRING,rating INT);
INSERT INTO exercise5.classroom.reviews VALUES(1,501,'Great product',4),
(2,502,NULL,NULL),
(3,503,'Works fine',3);

SELECT*
FROM exercise5.classroom.reviews;

--Question 17
--Display reviews showing comment ('No comment')and rating (or 0)

SELECT review_id,
product_id,
COALESCE(comment,'No comment') AS comment_display,
COALESCE(rating,0) AS rating_display
FROM exercise5.classroom.reviews;

--Table 14:Supliers
 CREATE OR REPLACE TABLE exercise5.classroom.supliers(suplier_id INT,name STRING,phone INT,alt_phone INT);
INSERT INTO exercise5.classroom.supliers VALUES(1,'Global goods',NULL,123456789),
(2,'Best suplies',987654321,NULL),
(3,'Value source',NULL,NULL);

SELECT*
FROM exercise5.classroom.supliers;

--Question18
--Show the suplier contact number .Use coalesce(phone, alt_phone,'No Contact')
SELECT suplier_id ,
name,
COALESCE(CAST(phone AS STRING), CAST(alt_phone AS STRING),'No Contact') AS contact_number
FROM exercise5.classroom.supliers;

Table 15
--Table 15:user_settings
 CREATE OR REPLACE TABLE exercise5.classroom.user_settings(user_id INT,theme STRING,language STRING,timezone STRING);
INSERT INTO exercise5.classroom.user_settings VALUES(1,NULL,'English',NULL),
(2,'Dark',NULL,'UTC+1'),
(3,NULL,NULL,NULL);

SELECT*
FROM exercise5.classroom.user_settings;

--Question19
--Show all users and their preferences .replace all nulls with defaults
--theme-Light
--Lnguage-English
--Timezone-UTC

SELECT user_id,
COALESCE(theme,'Light') AS theme_set,
COALESCE(language,'English') AS language_set,
COALESCE(timezone,'UTC') AS timezone_set
FROM exercise5.classroom.user_settings;

--Table16: Maintanance
 CREATE OR REPLACE TABLE exercise5.classroom.maintenance(record_id INT,machine_id STRING,issue STRING,technician STRING);
INSERT INTO exercise5.classroom.maintenance VALUES(1,'M101','Overheating',NULL),
(2,'M102',NULL,NULL),
(3,'M103','Jammed','Alex');

SELECT*
FROM exercise5.classroom.maintenance;

--Question20
--Show maintenance log with
--issue-default to unkonwn issue
--technician- default to not assigned
SELECT record_id,
machine_id,
COALESCE(issue,'Unknown issue') AS issue_log,
COALESCE(technician,'Not assigned') AS technician_name
FROM exercise5.classroom.maintenance;
