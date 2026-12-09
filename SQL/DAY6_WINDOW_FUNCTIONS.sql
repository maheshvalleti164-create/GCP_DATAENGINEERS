

-- ============================================
-- RANKING WINDOW FUNCTIONS
-- Used to assign ranks or row numbers.
-- ============================================
select * from employees;

-- ROW_NUMBER() : Assigns a unique sequential number to each row.

-- syntax: window_function() over(partition by col order by col desc or asc) as aliasing name 

select *,
 ROW_NUMBER() over(order by salary desc) as row_num
 from employees;


 select *,
 ROW_NUMBER() over(partition by department order by salary desc) as row_num
 from employees;


-- RANK() :  when there is tie, it will skips the next rank.

SELECT *,
RANK() OVER (order by salary desc) AS EMP_RANK
FROM employees;

-- DENSE_RANK() : when there is tie, it will not Skip the next rank

SELECT *,
DENSE_RANK() OVER (order by salary desc) AS EMP_RANK_DENSE
FROM employees;


-- ============================================
-- AGGREGATE WINDOW FUNCTIONS
-- Aggregate functions with OVER() clause.
-- ============================================

-- SUM() OVER() : Calculates the running total salary.

select *,
SUM(SALARY) OVER(ORDER BY emp_id) as runninng_total
from employees;

-- SUM() OVER(PARTITION BY) : Calculates total salary for each department.

select *,
SUM(SALARY) OVER(partition by department) as dep_total_salary
from  employees order by emp_id;

-- AVG() OVER(PARTITION BY) : Calculates average salary for each department.

select *,
avg(SALARY) OVER(partition by department) as dep_total_salary
from  employees order by emp_id;


-- MIN() OVER(PARTITION BY) : Finds the minimum salary in each department.

select *,
MIN(SALARY) OVER(partition by department) as dep_total_salary
from  employees order by emp_id;

-- MAX() OVER(PARTITION BY) : Finds the maximum salary in each department.

select *,
MAX(SALARY) OVER(partition by department) as dep_total_salary
from  employees order by emp_id;


-- COUNT() OVER(PARTITION BY) : Counts employees in each department.

select *,
COUNT(*) OVER(partition by department) as dep_emp_count
from  employees order by emp_id;


-- ============================================
-- VALUE WINDOW FUNCTIONS
-- Used to access values from other rows.
-- ============================================

-- LAG() : Returns the previous row value.

SELECT *,
LAG(SALARY) OVER(ORDER BY SALARY) AS PREVIOUS_SAL
FROM employees; -- ORDER BY EMP_ID;

-- 30
-- 32 30 --2 DEGRES

-- LEAD() : Returns the next row value.

SELECT *,
LEAD(SALARY) OVER(ORDER BY SALARY) AS NEXT_SAL
FROM  employees;

-- FIRST_VALUE() : Returns the first value in the window.

SELECT *,
FIRST_VALUE(SALARY) OVER(ORDER BY SALARY DESC) AS HIGHEST_SAL
FROM employees;

-- LAST_VALUE() : Returns the last value in the window.

SELECT *,
LAST_VALUE(SALARY) OVER(ORDER BY SALARY DESC
ROWS BETWEEN unbounded preceding
AND unbounded following) AS HIGHEST_SAL
FROM employees;

-- ============================================
-- INTERVIEW QUESTION
-- Difference Between RANK(), DENSE_RANK(), and ROW_NUMBER()
-- ============================================

/*
ROW_NUMBER() -> Always unique
RANK() -> when there is tie, it will Skip the next rank
DENSE_RANK() -> when there is tie, it will not Skip the next rank
*/
