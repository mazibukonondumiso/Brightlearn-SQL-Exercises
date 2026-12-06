-- Create a database/catalog
CREATE CATALOG IF NOT EXISTS brightlearn;

-- Create the schema
CREATE SCHEMA IF NOT EXISTS brightlearn.course;

-- Create a table
CREATE TABLE IF NOT EXISTS brightlearn.course.students(student_id INT, name STRING, age INT,department STRING);

-- Insert the information into the table
INSERT INTO brightlearn.course.students VALUES
(1,'Alice',20,'IT'),
(2,'Bob',22,'HR'),
(3,'Charlie',21,'IT'),
(4,'Diana',23,'Finance'),
(5,'Eve',22,'HR');

-- Check if the table is created correctly
SELECT * FROM brightlearn.course.students;


--EXCERCISE2 TABLE1:
--1. Select all distinct departments in the student table 
SELECT DISTINCT department
FROM brightlearn.course.students;

--2. Get the avarage age of students per department
SELECT department,AVG(age) AS avarage_age
FROM brightlearn.course.students
GROUP BY department;

--3. Show departments with more than one student
SELECT department,
COUNT(*) AS student_count
FROM brightlearn.course.students
GROUP BY department
HAVING student_count > 1

--4. Get all students whose age is between 21 and 23
SELECT*
FROM brightlearn.course.students
WHERE age BETWEEN 21 AND 23;

--5. List all students in the IT or HR department who are older than 21
SELECT*
FROM brightlearn.course.students
WHERE department IN('IT','HR') AND age >21


--Table2 Courses table
--Create the schema
CREATE SCHEMA IF NOT EXISTS brightlearn.course1;

--Create a table
CREATE TABLE IF NOT EXISTS brightlearn.course1.courses_table(course_id INT, course_name STRING,department STRING,credits INT);

--Insert the information into the table 
INSERT INTO brightlearn.course1.courses_table VALUES (101,'SQL Basics','IT',3),
(102,'Python','IT',4),
(103,'Data Science','IT',4),
(104,'Excel','Finance',2),
(105,'Statistics','HR',3);

--check if the table is created corretly
SELECT*
FROM brightlearn.course1.courses_table;

--EXERCISE2 TABLE2:
--6.Show total credits per department,only for departments with more than 5 total credits
SELECT department,
SUM(credits) AS Total_credits
FROM brightlearn.course1.courses_table
GROUP BY department
HAVING SUM(credits) > 5;

--7.List all courses that do not have 4 credits
SELECT course_id,course_name,
credits,department
FROM brightlearn.course1.courses_table
WHERE credits <>4;

--8.Show the top 3 courses by credits in descending order
SELECT course_name ,
course_id,
credits
FROM brightlearn.course1.courses_table
ORDER BY credits DESC;

--Table3 Enrollments
--Create the schema
CREATE SCHEMA IF NOT EXISTS brightlearn.course2;

--Create the table 
CREATE TABLE IF NOT EXISTS brightlearn.course2.enrollments_table(enrollment_id INT,student_id INT,course_id INT,grade INT);

--Insert the information into the table 
INSERT INTO brightlearn.course2.enrollments_table VALUES(1,1,101,85),
(2,2,102,78),
(3,3,103,90),
(4,4,104,88),
(5,5,105,82);

--Check if the table is created correctly
SELECT*
FROM brightlearn.course2.enrollments_table;

--EXERCISE 2 TABLE3 
--9.Get the maximum,minimum,and avarage grade across all enrollments
SELECT MAX(grade) AS max_grade,
MIN(grade) AS min_grade,
AVG(grade) AS avg_grade
FROM brightlearn.course2.enrollments_table;

--10.Count how many enrollments exists per course
SELECT course_id,COUNT(*) AS enrollment_count
FROM brightlearn.course2.enrollments_table
GROUP BY course_id;

--Table4 salaries 
--Create schema 
CREATE SCHEMA IF NOT EXISTS brightlearn.course3;

--Create the table
CREATE TABLE IF NOT EXISTS brightlearn.course3.salaries_table(employee_id INT,name STRING,department STRING,salary INT,bonus INT);

--Insert the information into the table 
INSERT INTO brightlearn.course3.salaries_table VALUES
(1,'Tom','IT',60000,5000),
(2,'Jerry','HR',55000,4000),
(3,'Spike','Finance',70000,6000),
(4,'Tyke','IT',62000,5500),
(5,'Butch','HR',54000,3500);

--Check if the table is inserted correctly
SELECT*
FROM brightlearn.course3.salaries_table;


--Table4 Questions
--11.Find total salary and total bonus per department
SELECT department,
SUM (salary) AS total_salary,
SUM(bonus) AS total_bonus
FROM brightlearn.course3.salaries_table
GROUP BY department;

--12 Show departments where avarage is above 55000
SELECT department,
AVG(salary) AS avg_salary
FROM brightlearn.course3.salaries_table
GROUP BY department
HAVING AVG(salary)>55000;

--13 List employees whose salary plus bonus is greator than 60000
SELECT name,
employee_id,
salary,
bonus,
SUM(salary+bonus) AS total_compensation
FROM brightlearn.course3.salaries_table
GROUP BY name,employee_id,salary,bonus
HAVING SUM(salary+bonus)>60000;

--Table5 Projects
--Create schema 
CREATE SCHEMA IF NOT EXISTS brightlearn.course4;

--Create the table
CREATE TABLE IF NOT EXISTS brightlearn.course4.projects_table(project_id INT,project_name STRING,department STRING,bugdet INT);

--Insert the inforation into the table 
INSERT INTO brightlearn.course4.projects_table VALUES(1,'AI App','IT',120000),
(2,'Payroll System','Finance',80000),
(3,'Dashboard','IT',150000),
(4,'Website','Marketing',60000),
(5,'HR Portal','HR',50000);

SELECT*
FROM brightlearn.course4.projects_table;


--14 Show total and average budget per department.Only include departments with average budget above 70000
SELECT department,
SUM(bugdet) AS total_bugdet,
AVG(bugdet) AS avg_bugdet
FROM brightlearn.course4.projects_table
GROUP BY department
HAVING AVG(bugdet)>70000;

--15 List all projects with budgets between 50000 and 120000 excluding the marketing department
SELECT project_id,project_name,
department,
bugdet,
COUNT (*) AS total_projects
FROM brightlearn.course4.projects_table
WHERE bugdet BETWEEN 50000 AND 120000 AND department <> 'Marketing'
GROUP BY project_id,project_name, department,bugdet;
