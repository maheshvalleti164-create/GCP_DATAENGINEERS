
1. Display the names, job titles, and cities of all employees working in either Hyderabad or Pune.

==>QUERY:
SELECT emp_name, job_title, city
FROM employees
WHERE city = 'Hyderabad'
OR city = 'Pune';

2. Find the total bonus paid in each department and display departments where the total bonus is greater than 10,000.
==>QUERY:
SELECT department, SUM(bonus) AS total_bonus
FROM employees
GROUP BY department
HAVING SUM(bonus) > 10000;

3. Display the employee names and hire dates of employees who joined the company after January 1, 2020.

==>QUERY:
  SELECT emp_name, hire_date
FROM employees
WHERE hire_date > '2020-01-01';

4. Using a CASE statement, classify employees based on bonus:

==>QUERY:
Bonus ≥ 8000 → 'Excellent'
Bonus between 3000 and 7999 → 'Good'
No Bonus or Bonus < 3000 → 'Needs Improvement'
==>QUERY:
SELECT
    emp_name,
    bonus,
    CASE
        WHEN bonus >= 8000 THEN 'Excellent'
        WHEN bonus BETWEEN 3000 AND 7999 THEN 'Good'
        ELSE 'Needs Improvement'
    END AS bonus_category
FROM employees;

5. Find the city that has the highest number of employees and display the employee count.

==>Query:
SELECT city, COUNT(*) AS employee_count
FROM employees
GROUP BY city
ORDER BY employee_count DESC
LIMIT 1;


