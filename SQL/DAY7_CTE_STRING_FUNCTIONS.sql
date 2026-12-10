
-- ============================================
-- COMMON TABLE EXPRESSIONS (CTE)
-- A CTE is a temporary result set that exists only for the execution of a single SQL statement.
-- CTEs improve readability and simplify complex queries.
-- ============================================

-- Find employees earning more than their department average salary.

SELECT *
FROM employees;

with dept_avg as(
select department,
avg(salary) as avg_sal
from employees
group by 1
)
select e.emp_name,e.department,e.salary  
from employees e
join dept_avg d
on e.department=d.department
 where e.salary > d.avg_sal;



-- ============================================
-- MULTIPLE CTEs
-- Multiple CTEs can be created by separating them with commas.
-- Find the second highest salary in each department.
-- ============================================

with ranked as (
select emp_name,department,salary, 
dense_rank() over(partition by department order by salary desc ) as rnk
from employees
),
second_best as (
select * from ranked
where rnk=2
)
select emp_name,department,salary
from second_best;



-- ============================================
-- RECURSIVE CTE
-- A Recursive CTE references itself.
-- It consists of:
-- 1. Anchor Query    -> Starting rows
-- 2. Recursive Query -> Repeats on previous result
-- 3. UNION ALL       -> Combines both parts
-- Stops automatically when no new rows are generated.
-- ============================================

with RECURSIVE nums as(
select 1 as n
union all
-- recusive
select n+1
from nums 
where n < 5
)
select n from nums;


-- ========================================
-- TEMP TABLE 
-- temporary table exists only for the current session and is automatically dropped when the session ends.

CREATE TEMPORARY TABLE EmployeeTemp1 (
EmployeeID INT,
EmployeeName VARCHAR(100)
);

INSERT INTO EmployeeTemp1 (EmployeeID, EmployeeName)
VALUES
(1, 'Mahesh'),
(2, 'Ravi'),
(3, 'Kiran');

SELECT * FROM EmployeeTemp1;

show tables;

-- note:
-- CTE = One Query, One Time
-- Temp Table = Temporary Storage, Many Times

-- ============================================
-- STRING FUNCTIONS
-- Used to manipulate and format text values.
-- ============================================

-- ============================================
-- TRIM AND PAD FUNCTIONS
-- ============================================
-- LTRIM() : Removes spaces from the left side of a string.

select concat('[',LTRIM(' RAVI '),']') AS LEFT_TRIMMED_TXT;

-- RTRIM() : Removes spaces from the right side of a string.
select concat('[',RTRIM(' RAVI '),']') AS RIGHT_TRIMMED_TXT;


-- TRIM() : Removes spaces from both sides of a string.

select concat('[',TRIM(' RAVI '),']') AS FULL_TRIMMED_TXT;

-- TRIM() : Removes a specific character from both sides.

select concat('[',TRIM(BOTH 'X' FROM 'XXRAVIXX'),']') AS CHAR_TRIMMED_TXT;

-- LPAD() : Adds characters to the left side of a string to reach a specified length.

-- 
SELECT LPAD('7','5','0') LEFT_PADDED_TXT;


-- RPAD() : Adds characters to the right side of a string to reach a specified length.

SELECT RPAD('7','5','0') LEFT_PADDED_TXT;


-- UPPER() : Converts text to uppercase.

SELECT UPPER('ravi') as upper_txt;


-- LOWER() : Converts text to lowercase.

SELECT LOWER('RAVI') as LOWER_txt;


-- LENGTH() : Returns string length in bytes.

SELECT LENGTH('RAVI') as LENGTH_txt;


-- CHAR_LENGTH() : Returns string length in characters.




-- CONCAT() : Joins multiple strings into one string.

SELECT CONCAT('RAVI','','IT') as CONCAT_txt;


-- CONCAT_WS() : Joins strings using a separator.

SELECT CONCAT_WS('-','RAVI','','IT') as JOIN_txt;

-- LEFT() : Returns characters from the left side of a string.

SELECT LEFT('HYDERABAD',4) AS LEFT_CHAR;


-- RIGHT() : Returns characters from the right side of a string.

SELECT RIGHT('HYDERABAD',4) AS RIGHT_CHAR;

-- SUBSTRING() : Returns a portion of a string.

SELECT SUBSTRING('HYDERABAD',1,10) AS SUBSTRING_CHAR;


-- SUBSTRING_INDEX() : Returns text before the specified delimiter.

SELECT SUBSTRING_INDEX('RAVI@X.COM','@',1) AS TEXT_CHAR;


-- INSTR() : Returns the position of a substring.

SELECT INSTR('HYDERABAD','B') AS INSTR_CHAR;


-- LOCATE() : Returns the position of a substring.

SELECT LOCATE('av',"ravi") as locate_position;

-- REPLACE() : Replaces a string with another string.

SELECT REPLACE('IT TEAM','IT','HR') as REPLACE_STRING;


-- REVERSE() : Reverses the characters in a string.

SELECT REVERSE('RAVI') AS REVERSEVED_STRING; 
