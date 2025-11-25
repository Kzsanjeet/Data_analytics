-- limit and aliasing
-- select * from Parks_and_Recreation.employee_demographics limit 3;

-- select * from Parks_and_Recreation.employee_demographics 
-- order by age desc
-- limit 3;

-- select * from Parks_and_Recreation.employee_demographics 
-- order by age desc
-- limit 3,1;
-- it gives the 4th num if there is top 4 in the limit

-- aliasing
-- here we used as to use avg_age for the avg columns so that we do not have to do
-- avg(age) instead we used avg_age 
-- select gender, avg(age) as avg_age from Parks_and_Recreation.employee_demographics
-- group by gender
-- having avg_age > 40;
