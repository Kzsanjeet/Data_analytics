-- string functions
-- select length('skyfall')

-- select * from Parks_and_Recreation.employee_demographics

-- select first_name, length(first_name) from Parks_and_Recreation.employee_demographics
-- order by 2;

-- upper case

-- select upper('sky');
-- select lower('SKY')

-- select first_name, upper(first_name) from Parks_and_Recreation.employee_demographics;

-- trim
-- select trim('     sky        ');
-- select ltrim('      sky      ');
-- select Rtrim('      sky      ');

-- select first_name, left(first_name,4) from Parks_and_Recreation.employee_demographics;
-- select first_name, right(first_name,4),
-- birth_date,
-- substring(birth_date,6,2) as MM
-- from Parks_and_Recreation.employee_demographics;

-- replace
-- select first_name, replace(first_name, 'a', 'z') from Parks_and_Recreation.employee_demographics;

-- locate ( it tells the position of the letter in word)
-- select locate('x', 'Alexander'); 
-- select first_name, locate('An', first_name) from Parks_and_Recreation.employee_demographics;

-- concat
select first_name, last_name, concat(first_name,' ',last_name) as full_name from Parks_and_Recreation.employee_demographics;
