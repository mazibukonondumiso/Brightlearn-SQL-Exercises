--Create a catalog /database
CREATE CATALOG IF NOT EXISTS exercise1;

--Create the schema
CREATE SCHEMA IF NOT EXISTS exercise1.classroom;

--Create a table
CREATE TABLE IF NOT EXISTS exercise1.classroom.employees_table(id INT,first_name STRING,last_name STRING,department STRING,salary INT,hire_date DATE,city STRING);

--Insert the information into the table 
INSERT INTO exercise1.classroom.employees_table VALUES (1,'Alice','Green','IT',70000,DATE,'2020-01-10','Johannesburg'),
(2,'Brian','Lee','HR',45000,DATE,'2019-03-22','Cape Town'),
(3,'Cathy','Zulu','Finance',65000,DATE,'2018-07-18','Durban'),
(4,'David','Mokoena','Marketing',50000,DATE,'2021-11-05','Pretoria'),
(5,'Eva','Naidoo','IT',72000,DATE,'2017-09-30','Johannesburg');

SELECT*
FROM exercise1.classroom.employees_table;

--EXERCISE1 SELECT AND FILTERING
--Question1:Retrieve all columns from the employees table 
SELECT*
FROM exercise1.classroom.employees_table;

--Question2: Find all unique departments.
SELECT DISTINCT department
FROM exercise1.classroom.employees_table;

--Question3:Retrieve first and last_names ordered by salary descending.
SELECT first_name,
last_name
FROM exercise1.classroom.employees_table
ORDER BY salary DESC;

--Question4:Retrieve the top 3 highest-paid employees.
SELECT id,
first_name,
Last_name,
salary
FROM exercise1.classroom.employees_table
ORDER BY salary DESC
LIMIT 3;

--Question5:Find employees in the IT department.
SELECT id,
first_name,
last_name,
department
FROM exercise1.classroom.employees_table
WHERE department='IT';

--Question6:Find employees in Finance with salary >60000
SELECT id,
first_name,
last_name,
department,
salary

FROM exercise1.classroom.employees_table
WHERE department='Finance' AND salary>60000;

--Question7:Find employees in HR or Marketing.
SELECT id,
first_name,
last_name,
department

FROM exercise1.classroom.employees_table
WHERE department='HR' OR department= 'Marketing';

--Question8:Find employees not in IT.
SELECT id,
first_name,
last_name,
department
 FROM exercise1.classroom.employees_table
 WHERE department<>'IT';

 --Question9:Find employees in IT,HR or Finance using IN.
 SELECT id,
 first_name,
 last_name,
 department

 FROM exercise1.classroom.employees_table
 WHERE department IN('HR','IT') OR department='Finance';

 --Question10:Find employees in IT with salary >65000 and city Johannesburg.
SELECT id,
first_name,
last_name,
department,
salary,
city
FROM exercise1.classroom.employees_table
WHERE department='IT'AND salary>65000 AND city='Johannesburg';
