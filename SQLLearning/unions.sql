-- unions
-- select age, gender from Parks_and_Recreation.employee_demographics as demo
-- union
-- select first_name, last_name from Parks_and_Recreation.employee_salary as sal;

-- select first_name, last_name from Parks_and_Recreation.employee_demographics as demo
-- union distinct
-- select first_name, last_name from Parks_and_Recreation.employee_salary as sal;

-- select first_name, last_name from Parks_and_Recreation.employee_demographics as demo
-- union all
-- select first_name, last_name from Parks_and_Recreation.employee_salary as sal;

select first_name, last_name, "Old Man" as lebel from Parks_and_Recreation.employee_demographics as demo
where age > 40 and gender = "Male"
union
select first_name, last_name, "Old Lady" as lebel from Parks_and_Recreation.employee_demographics as demo
where age > 40 and gender = "Female"
union
select first_name, last_name, "Highly paid" as label from Parks_and_Recreation.employee_salary as sal
where salary > 70000
order by first_name, last_name;