
-- ============================================
-- DELETE (DROP) ALL TYPES OF CONSTRAINTS
-- ============================================

-- 1. DROP PRIMARY KEY CONSTRAINT
ALTER TABLE C_PRIMARY
DROP PRIMARY KEY;

-- 2. DROP UNIQUE CONSTRAINT
-- (UNIQUE is stored as an index in MySQL)
ALTER TABLE C_UNIQUE
DROP INDEX EMAIL;

-- 3. DROP FOREIGN KEY CONSTRAINT
ALTER TABLE C_EMP
DROP FOREIGN KEY FK_DEPT;

-- 4. DROP CHECK CONSTRAINT
ALTER TABLE C_CHECK
DROP CHECK CHK_SALARY;

-- 5. REMOVE NOT NULL CONSTRAINT
ALTER TABLE C_NOTNULL
MODIFY EMP_NMAE VARCHAR(50) NULL;

-- 6. DROP DEFAULT CONSTRAINT
ALTER TABLE C_DEFAULT
ALTER CITY DROP DEFAULT;

-- 7. REMOVE AUTO_INCREMENT PROPERTY
ALTER TABLE C_AUTO
MODIFY EMP_ID INT;

-- ============================================
-- VERIFICATION
-- ============================================

DESC C_PRIMARY;
DESC C_UNIQUE;
DESC C_EMP;
DESC C_CHECK;
DESC C_NOTNULL;
DESC C_DEFAULT;
DESC C_AUTO;

-- LETS CREATE A TABLE 

CREATE TABLE employees (
emp_id INT, emp_name VARCHAR(50),
department VARCHAR(30), job_title VARCHAR(30),
salary DECIMAL(10,2), bonus DECIMAL(10,2),
city VARCHAR(30), hire_date DATE, manager_id INT);

desc employees;

-- 10 employees; NULL means no value
INSERT INTO employees VALUES
(1,'Ravi','IT','Manager',90000,10000,'Hyderabad','2018-03-15',NULL),
(2,'Priya','IT','Developer',65000,5000,'Bangalore','2020-07-01',1),
(3,'Arjun','IT','Developer',60000,NULL,'Hyderabad','2021-01-20',1),
(4,'Sneha','HR','Manager',75000,7000,'Chennai','2019-05-10',NULL),
(5,'Kiran','HR','Executive',40000,NULL,'Chennai','2022-08-25',4),
(6,'Meena','Sales','Manager',80000,12000,'Mumbai','2017-11-05',NULL),
(7,'Rahul','Sales','Executive',45000,3000,'Mumbai','2021-06-18',6),
(8,'Anita','Sales','Executive',45000,NULL,'Pune','2023-02-14',6),
(9,'Vikram','Finance','Analyst',55000,4000,'Bangalore','2020-09-30',10),
(10,'Divya','Finance','Manager',85000,9000,'Pune','2018-12-01',NULL);

select * from employees;

--- UPDATE: i want to update Ravi from city from hyderabad to chennai

update employees
set city='chennai'
where emp_id=1;

-- employees has no primary key, so MySQL Workbench may block UPDATE and DELETE. Turn safe mode off before practising.
SET SQL_SAFE_UPDATES = 0;

--- Note: before running any update, first validate records by selecting

select * from employees
where emp_id=1;

--- how to update multiple columns at a time

UPDATE employees
SET salary = 70000, city = 'Hyderabad'
WHERE emp_id = 2;

--- DELETE : before Delete, first select the rows which you want to delete, once you confirm the data then only delete. otherwise you might delete all.

DELETE FROM employees WHERE emp_id = 10;

--- TRUNCATE: before doing truncate or drop pls create backup tables it will save us if anything goes wrong.

CREATE TABLE employees_BKP AS
SELECT * FROM employees;

SELECT * FROM employees_BKP;

TRUNCATE TABLE employees;

DESC employees;

--- DROP:

drop table employees;

-- NOTE: -- IMP FOR INTERVIEW WHAT IS DIFFRENCE BETWEEN DELETE,TRUNCATE,DROP ?
/*
DELETE is a row-level operation used to remove specific rows.
TRUNCATE is a table-level operation that removes all rows but keeps the table structure.
DROP removes the entire table including its structure, data, indexes, and constraints.
*/

---- OPERATORS ---------
SELECT * FROM employees;

-- 1. Arithmetic operators: (+,-,*,/,DIV,% or MOD)

-- Addition
SELECT salary + bonus FROM employees WHERE emp_id = 1;

-- Subtraction
SELECT salary - bonus FROM employees WHERE emp_id = 1;

-- Multiplication
SELECT salary * 12 FROM employees WHERE emp_id = 1;

-- Division
SELECT salary / 2 FROM employees WHERE emp_id = 1;

-- Integer Division

SELECT 10 DIV 2;

-- Modulus
SELECT salary % 2 FROM employees WHERE emp_id = 1;
-- OR
SELECT MOD(salary,7000) FROM employees WHERE emp_id = 1;

-- NOTE: DIV GIVE COFFECIENT AND MOD GIVE REMAINDER

-- SIMPLE EXAMPLE

SELECT 10 DIV 2;

SELECT 10 % 2;

-- 2. Comparison Operators (=, <>, !=, >, <, >=, <=)

-- Equal
SELECT * FROM employees
WHERE salary = 45000;

-- Not Equal
SELECT * FROM employees
WHERE department <> 'Sales';

-- OR
SELECT * FROM employees
WHERE department != 'Sales';

-- Greater Than
SELECT * FROM employees
WHERE salary > 80000;

-- Less Than
SELECT * FROM employees
WHERE salary < 45000;

-- Greater Than or Equal
SELECT * FROM employees
WHERE salary >= 85000;

-- Less Than or Equal
SELECT * FROM employees
WHERE salary <= 45000;

-- 3. Logical Operators (AND, OR, NOT, XOR)

-- AND (Both conditions must be true)
SELECT * FROM employees
WHERE department = 'IT'
AND salary > 62000;

-- OR (Any one condition can be true)
SELECT * FROM employees
WHERE department = 'HR'
OR salary > 85000;

-- NOT (Reverse the condition)
SELECT * FROM employees
WHERE NOT department = 'Sales';

-- XOR (Exactly one condition must be true)
SELECT * FROM employees
WHERE department = 'IT'
XOR salary > 80000;


-- 4. Special Operators (BETWEEN, IN, LIKE, REGEXP, NULL)

-- BETWEEN (Range, inclusive)
SELECT * FROM employees
WHERE salary BETWEEN 55000 AND 65000;

-- NOT BETWEEN (Outside range)
SELECT * FROM employees
WHERE salary NOT BETWEEN 45000 AND 85000;

-- IN (Match any value in list)
SELECT * FROM employees
WHERE city IN ('Pune', 'Mumbai');

-- NOT IN (Not in the list)
SELECT * FROM employees
WHERE department NOT IN ('IT', 'Sales');

-- LIKE Operator Examples

-- Starts with R
SELECT * FROM employees
WHERE emp_name LIKE 'R%';

-- Ends with a
SELECT * FROM employees
WHERE emp_name LIKE '%a';

-- Contains a
SELECT * FROM employees
WHERE emp_name LIKE '%a%';

-- Contains ravi anywhere
SELECT * FROM employees
WHERE emp_name LIKE '%ravi%';

-- Second character is a
SELECT * FROM employees
WHERE emp_name LIKE '_a%';

-- Third character is v
SELECT * FROM employees
WHERE emp_name LIKE '__v%';

-- Starts with Ra
SELECT * FROM employees
WHERE emp_name LIKE 'Ra%';

-- Starts with R and ends with i
SELECT * FROM employees
WHERE emp_name LIKE 'R%i';

-- Does not start with R
SELECT * FROM employees
WHERE emp_name NOT LIKE 'R%';

-- Does not contain a
SELECT * FROM employees
WHERE emp_name NOT LIKE '%a%';
