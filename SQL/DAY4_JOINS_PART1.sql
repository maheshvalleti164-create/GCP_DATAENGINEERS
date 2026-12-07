use company_db;

-- 1. SELECT : Used to display specific columns from a table.

SELECT *
FROM employees;


SELECT emp_name, salary
FROM employees;

-- 2. COLUMN ALIAS (AS) : Used to give temporary names to columns in the output. Original column names remain unchanged in the table.

SELECT emp_name as e_name, salary as sal
FROM employees;

-- 3. ORDER BY & LIMIT : ORDER BY sorts records and LIMIT restricts the number of rows returned.

SELECT emp_name, salary
FROM employees order by salary desc
limit 3;


-- 4. DISTINCT : Removes duplicate values and displays only unique records.

SELECT DISTINCT department FROM employees; 

-- ============================================
-- 5. AGGREGATE FUNCTIONS
-- Used to perform calculations on multiple rows.
-- ============================================

-- COUNT() : Counts the total number of rows in a table.

SELECT COUNT(*) AS TOTAL_EMPLOYESS
FROM employees; 

-- SUM() : Returns the total of all values in a column.

SELECT SUM(salary) AS TOTAL_SALARY
FROM employees; 


-- AVG() : Returns the average value of a column.

SELECT AVG(salary) AS TOTAL_AVERAGE
FROM employees; 


-- MIN() : Returns the smallest value from a column.


SELECT MIN(salary) AS TOTAL_MIN
FROM employees; 

-- MAX() : Returns the largest value from a column.

SELECT MAX(salary) AS TOTAL_MAX
FROM employees; 


-- ============================================
-- 6. WHERE, GROUP BY & HAVING
-- WHERE filters rows before grouping.
-- GROUP BY creates groups of rows having the same value.
-- HAVING filters grouped results after grouping.
-- ============================================

-- WHERE : Works on ROWS.
SELECT *
FROM employees
WHERE SALARY > 60000; 

-- GROUP BY & HAVING : Works on GROUPS.

SELECT department, AVG(salary) AS TOTAL_AVERAGE
FROM employees WHERE salary > 40000
GROUP BY department
HAVING  AVG(salary) > 60000;

-- WHERE  -> Before GROUP BY
-- HAVING -> After GROUP BY

-- NOTE: IMP INTERVIEW QUESTION - DIFFERENCE BETWEEN WHERE AND HAVING

-- ============================================
-- 7. STRING FUNCTIONS
-- Used to manipulate character data.
-- ============================================

-- UPPER() : Converts text values into uppercase letters.

SELECT *
FROM employees;


-- ============================================
-- 8. CASE STATEMENT
-- Works like IF-ELSE logic to generate custom output.
-- ============================================
SELECT emp_name,
CASE
WHEN salary >=75000 THEN 'HIGH'
WHEN salary >=50000 THEN 'MEDIUM'
ELSE'LOW'
END AS SALARY_LEVEL
FROM employees;


--- ================================
--- join 
-- ==============================
-- CREATE TABLE A

CREATE TABLE A (
    ID INT
);

-- CREATE TABLE B

CREATE TABLE B (
    ID INT
);

-- INSERT DATA INTO TABLE A

INSERT INTO A VALUES (1);
INSERT INTO A VALUES (2);
INSERT INTO A VALUES (3);
INSERT INTO A VALUES (4);
INSERT INTO A VALUES (5);
INSERT INTO A VALUES (6);
INSERT INTO A VALUES (NULL);
INSERT INTO A VALUES (7);

-- INSERT DATA INTO TABLE B

INSERT INTO B VALUES (1);
INSERT INTO B VALUES (1);
INSERT INTO B VALUES (2);
INSERT INTO B VALUES (6);
INSERT INTO B VALUES (5);
INSERT INTO B VALUES (3);
INSERT INTO B VALUES (3);
INSERT INTO B VALUES (NULL);

-- VERIFY DATA

SELECT * FROM A;

SELECT * FROM B;

-- INNER JOIN : Returns only matching rows from both tables.

SELECT A.ID AS A_TABLE, B.ID AS B_TABLE
FROM A
INNER JOIN B
ON A.ID=B.ID;


-- LEFT JOIN : Returns all rows from the left table (A) and matching rows from the right table (B).

SELECT A.ID AS A_TABLE, B.ID AS B_TABLE
FROM A
LEFT JOIN B
ON A.ID=B.ID;



-- RIGHT JOIN : Returns all rows from the right table (B) and matching rows from the left table (A).

SELECT A.ID AS A_TABLE, B.ID AS B_TABLE
FROM A
RIGHT JOIN B
ON A.ID=B.ID;



-- FULL JOIN : Returns all matching and non-matching rows from both tables.
-- NOTE: FULL JOIN is not supported directly in MySQL.

SELECT A.ID AS A_TABLE, B.ID AS B_TABLE
FROM A
LEFT JOIN B
ON A.ID=B.ID
UNION
SELECT A.ID AS A_TABLE, B.ID AS B_TABLE
FROM A
RIGHT JOIN B
ON A.ID=B.ID;


-- CROSS JOIN : Returns every possible combination of rows from both tables.

SELECT A.ID AS A_TABLE, B.ID AS B_TABLE
FROM A
CROSS JOIN B;
