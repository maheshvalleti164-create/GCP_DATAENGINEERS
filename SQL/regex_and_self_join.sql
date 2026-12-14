-- ============================================
-- REGULAR EXPRESSIONS (REGEXP)
-- Used to search data using patterns.
-- ============================================

-- ^      -> Starts With

-- $      -> Ends With

-- .      -> Any Single Character

-- *      -> Zero or More Occurrences

-- +      -> One or More Occurrences

-- [ABC]  -> A or B or C

-- [^ABC] -> Not A or B or C

-- [a-z]  -> Lowercase Letters

-- [A-Z]  -> Uppercase Letters

-- [0-9]  -> Digits

-- [A-Za-z] -> Alphabets

INSERT INTO employees VALUES
(15,'Kiran5','IT','Developer',62000,NULL,'Bangalore','2023-01-05',1),
(16,'Meena6','HR','Executive',41000,1000,'Chennai','2023-04-18',4),
(17,'Rahul7','Sales','Executive',47000,2000,'Mumbai','2022-07-25',6),
(18,'siva','Sales','Executive',100000,2000,'Mumbai','2022-07-25',6);

select * from employees;

-- REGEXP : Finds names starting with 'R'.

select emp_name
from employees
where emp_name regexp '^R';

-- REGEXP : Finds names ending with 'a'.

select emp_name
from employees
where emp_name regexp 'a$';


-- REGEXP : Finds names containing 'vi'.

select emp_name
from employees
where emp_name regexp 'vi';


-- REGEXP : Finds names with exactly 5 characters.

select emp_name
from employees
where emp_name regexp '^.....$';


-- REGEXP : Finds names starting with A, P, or R.

select emp_name
from employees
where emp_name regexp '^[APR]';

-- REGEXP : Finds names not starting with A, P, or R.

select emp_name
from employees
where emp_name regexp '^[^APR]';



-- REGEXP : Finds employee names containing a digit.

SELECT * FROM employees;

select emp_name
from employees
where emp_name regexp '[0-9]';


-- REGEXP : Finds employee names containing only alphabets.

select emp_name
from employees
where emp_name regexp '^[A-Za-z]+$';


-- REGEXP : i want to remove numbers in the names

select emp_name,
regexp_replace(emp_name,'[0-9]','') as names_without_numbers
from employees;



-- self join: imp for interview

select * from employees;


desc employees;
-- find employess and their managers

select e.emp_name as employee_name,
m.emp_name as manager_name
from employees e
left join employees m
on e.manager_id=m.emp_id;

delete from employees
where emp_id between 11 and 18;


-- employees who earn more than their manager

select e.emp_name as employee_name,e.salary as emp_salary,
m.emp_name as manager_name,m.salary as manager_salary
from employees e
inner join employees m
on e.manager_id=m.emp_id
where e.salary > m.salary;

select * from employees order by department ;
