-- triggers and events

select * from Parks_and_Recreation.employee_demographics;

select * from Parks_and_Recreation.employee_salary;

-- DELIMITER $$
--  create trigger Parks_and_Recreation.employee_insert
-- 	after insert on Parks_and_Recreation.employee_salary
--     for each row 
-- BEGIN
-- 	insert into Parks_and_Recreation.employee_demographics (employee_id,
--     first_name, last_name) values (new.employee_id, new.first_name,
--     new.last_name);
-- END $$
-- DELIMITER ;

insert into Parks_and_Recreation.employee_salary(employee_id, 
first_name,
last_name, occupation, salary, dept_id
) values (13, "Sanjeet", "smith", "analyst", 700000, null);

-- events
DELIMITER $$
create event Parks_and_Recreation.delete_retirees
on schedule every 30 second
do 
BEGIN
	delete from Parks_and_Recreation.employee_demographics
    where age >= 60;
END $$
DELIMITER ;

SHOW variables like 'event%';
