
-- CREATE TABLE department : Stores department names and locations.
DROP TABLE department;

CREATE TABLE department (
    department           VARCHAR(50) PRIMARY KEY,
    department_location  VARCHAR(50),
    department_head      VARCHAR(50),
    annual_budget        DECIMAL(15,2),
    contact_number       VARCHAR(15)
);

-- INSERT SAMPLE DATA INTO department TABLE.

INSERT INTO department
    (department, department_location, department_head, annual_budget, contact_number)
VALUES
    ('IT',        'Block A', 'Ravi',           25000000, '9000000101'),
    ('HR',        'Block B', 'Sneha',          12000000, '9000000102'),
    ('Finance',   'Block C', 'Divya',          18000000, '9000000103'),
    ('Sales',     'Block D', 'Meena',          30000000, '9000000104'),
    ('Marketing', 'Block E', 'To be assigned', 15000000, '9000000105'),
	('Operations', 'Block F', 'Anil',           20000000, '9000000106'),
    ('Research',   'Block G', 'To be assigned', 10000000, '9000000107');


SELECT * FROM department;

SELECT * FROM employees;

INSERT INTO employees VALUES
(11,'Karthik','Legal','Manager',   78000, 8000,'Delhi',  '2019-04-12',NULL),
(12,'Pooja',  'Legal','Executive', 42000, NULL,'Delhi',  '2022-10-03',11),
(13,'Suresh', NULL,   'Trainee',   30000, NULL,'Chennai','2024-01-08',NULL),
(14,'Neha',   'Admin','Executive', 38000, 2000,'Pune',   '2023-09-21',NULL);


--- INNER JOIN or JOIN 

select e.emp_name,d.department_location,d.department_head
FROM employees e
join department d
on e.department=d.department;


-- LEFT JOIN or LEFT OUTER JOIN


select e.emp_name,d.department_location,d.department_head
FROM employees e
LEFT join department d
on e.department=d.department;

-- RIGHT JOIN OR RIGHT OUTER JOIN

select e.emp_name,d.department_location,d.department_head
FROM employees e
RIGHT join department d
on e.department=d.department;


-- FULL JOIN

select e.emp_name,d.department_location,d.department_head
FROM employees e
LEFT join department d
on e.department=d.department
UNION
select e.emp_name,d.department_location,d.department_head
FROM employees e
RIGHT join department d
on e.department=d.department;

    
-- CROSS JOIN 
select e.emp_name,d.department_location,d.department_head
FROM employees e
CROSS join department d;


-- ============================================
-- SUBQUERIES
-- A subquery is a query written inside another query.
-- ============================================

SELECT * FROM employees;

select emp_name,salary
from employees
where salary >(  -- 59142.857143
SELECT AVG(salary)
from employees);

select emp_name,department,salary
from employees
where department in ( -- it,sales,finance
select department
from employees where salary >=80000);


--- exists


drop table customers;
CREATE TABLE customers (
    customer_id INT,
    customer_name VARCHAR(50)
);

CREATE TABLE orders (
    order_id INT,
    customer_id INT
);

INSERT INTO customers VALUES
(1,'Ravi'),
(2,'Priya'),
(3,'Arjun');

INSERT INTO orders VALUES
(101,1),
(102,1),
(103,2);


select * from customers;

select * from orders;

-- Display customers who have placed at least one order.

SELECT c.customer_name
FROM customers c
WHERE EXISTS
(
    SELECT 1
);

SELECT c.customer_name
FROM customers c
WHERE EXISTS
(
    SELECT 'ravi'
);

-- EXISTS (SELECT 1)
-- EXISTS (SELECT *)
-- EXISTS (SELECT emp_name FROM employees)
-- EXISTS (SELECT 'RAVI')

SELECT c.customer_name
FROM customers c
WHERE EXISTS (
select 1 from orders o
where o.customer_id=c.customer_id);


-- UNION : Combines results from multiple SELECT statements and removes duplicate records.


SELECT * FROM employees;

select city
from employees where department='IT'
UNION 
select city
from employees where department='Finance';


-- UNION ALL : Combines results from multiple SELECT statements and keeps duplicate records.

select city
from employees where department='IT'
UNION ALL
select city
from employees where department='Finance';

-- NOTE: FOR UNION BELOW ARE CONDITIONS NEEDS TO FOLLOWED

-- All SELECT statements must return the same number of columns.
-- Corresponding columns must have compatible data types.
-- Columns must be in the same order in all SELECT statements.
-- UNION removes duplicate rows automatically.
-- Use UNION ALL to include duplicates.
-- ORDER BY can be used only once at the end of the combined query.
