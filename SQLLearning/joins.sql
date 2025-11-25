-- joins
-- select * from Parks_and_Recreation.employee_demographics;

-- select * from Parks_and_Recreation.employee_salary;

-- inner joins(this gives the matching value/id of two tables)
-- select * from Parks_and_Recreation.employee_demographics
-- inner join Parks_and_Recreation.employee_salary on employee_demographics.employee_id = employee_salary.employee_id;

-- select  dem.employee_id, age, occupation from Parks_and_Recreation.employee_demographics as dem
-- inner join Parks_and_Recreation.employee_salary as sal on dem.employee_id = sal.employee_id;

-- outer joins - left and right
-- left
-- select  * from Parks_and_Recreation.employee_demographics as dem
-- left join Parks_and_Recreation.employee_salary as sal on dem.employee_id = sal.employee_id;

-- right
-- elect  * from Parks_and_Recreation.employee_demographics as dem
-- right join Parks_and_Recreation.employee_salary as sal on dem.employee_id = sal.employee_id;

-- self join
-- select * from Parks_and_Recreation.employee_salary as emp1
-- join Parks_and_Recreation.employee_salary as emp2 
-- on emp1.employee_id + 1 = emp2.employee_id;

-- SELECT 
--     emp1.employee_id AS emp_santa,
--     emp1.first_name AS first_name_santa,
--     emp2.employee_id AS emp_emp,
--     emp2.first_name AS first_name_emp
-- FROM Parks_and_Recreation.employee_salary AS emp1
-- JOIN Parks_and_Recreation.employee_salary AS emp2
--     ON emp1.employee_id + 1 = emp2.employee_id;

-- joining multiple tables
USE Parks_and_Recreation;

SELECT *
FROM employee_demographics AS dem
INNER JOIN employee_salary AS sal	
    ON dem.employee_id = sal.employee_id
INNER JOIN departments AS pd
    ON sal.dept_id = pd.department_id;




