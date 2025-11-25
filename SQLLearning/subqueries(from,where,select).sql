-- subqueries
USE Parks_and_Recreation;
-- select * from Parks_and_Recreation.employee_demographics;
-- select * from Parks_and_Recreation.employee_salary;

-- where sub queries
-- SELECT *
-- FROM employee_demographics
-- WHERE employee_id IN (
--   SELECT employee_id
--   FROM employee_salary
--   WHERE dept_id = 1
-- );

-- example of group by;
-- select first_name, salary, avg(salary) from employee_salary 
-- group by first_name, salary;

-- select subqueries
-- select first_name, salary,
-- (select avg(salary)
-- from employee_salary
-- )
-- from employee_salary ;

-- group by age
-- select gender, avg(age), max(age), min(age), count(age)
-- from employee_demographics group by gender;

-- from subqueries
SELECT 
  AVG(max_age) AS avg_of_max_age,
  AVG(min_age) AS avg_of_min_age
FROM (
  SELECT 
    gender, 
    MAX(age) AS max_age, 
    MIN(age) AS min_age
  FROM employee_demographics
  GROUP BY gender
) AS agg_table;

