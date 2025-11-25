-- window functions

-- groupby example to compare with over funtion
-- select gender, avg(salary) from Parks_and_Recreation.employee_demographics as dem
-- join Parks_and_Recreation.employee_salary as sal
-- on dem.employee_id = sal.employee_id
-- group by gender;

-- used over() function
-- select gender, avg(salary) over()from Parks_and_Recreation.employee_demographics as dem
-- join Parks_and_Recreation.employee_salary as sal
-- on dem.employee_id = sal.employee_id;

-- using partition
-- select gender, avg(salary) over(Partition by gender)from Parks_and_Recreation.employee_demographics as dem
-- join Parks_and_Recreation.employee_salary as sal
-- on dem.employee_id = sal.employee_id;

-- we use over so that it will be useful to add addtional information
-- select dem.first_name, dem.last_name, gender, avg(salary) over(Partition by gender)from Parks_and_Recreation.employee_demographics as dem
-- join Parks_and_Recreation.employee_salary as sal
-- on dem.employee_id = sal.employee_id;

-- oderby emp_id adds the salary based on emp id like 75k + 25K = 100K
-- select dem.first_name, dem.last_name, gender, salary, sum(salary)
-- over(Partition by gender order by dem.employee_id) as rolling_total from Parks_and_Recreation.employee_demographics as dem
-- join Parks_and_Recreation.employee_salary as sal
-- on dem.employee_id = sal.employee_id;

-- row number
-- select dem.employee_id, dem.first_name, dem.last_name, gender, salary, 
-- ROW_NUMBER() OVER()
-- from Parks_and_Recreation.employee_demographics as dem
-- join Parks_and_Recreation.employee_salary as sal
-- on dem.employee_id = sal.employee_id;

-- row number partition by gender
select dem.employee_id, dem.first_name, dem.last_name, gender, salary, 
ROW_NUMBER() OVER(partition by gender order by salary desc) as row_num,
RANK() OVER(partition by gender order by salary desc) as rank_num,
DENSE_RANK() OVER(partition by gender order by salary desc) as dens_rank_num
from Parks_and_Recreation.employee_demographics as dem
join Parks_and_Recreation.employee_salary as sal
on dem.employee_id = sal.employee_id;
