-- stored procedures

-- normal sql to compare with stored procedures
-- select * from Parks_and_Recreation.employee_salary
-- where salary >= 50000;

-- creating stored procedures
-- DELIMITER $$

-- CREATE PROCEDURE Parks_and_Recreation.large_salaries() -- Procedure created in Parks_and_Recreation database
-- BEGIN
--     SELECT *
--     FROM Parks_and_Recreation.employee_salary
--     WHERE salary >= 50000;
-- END $$

-- DELIMITER ;

-- DELIMITER $$

-- CREATE PROCEDURE Parks_and_Recreation.large_salaries1()
-- BEGIN
--     SELECT *
--     FROM Parks_and_Recreation.employee_salary
--     WHERE salary >= 50000;
--     SELECT *
--     FROM Parks_and_Recreation.employee_salary
--     WHERE salary >= 10000;
-- END $$

-- DELIMITER ;

-- Once the above executes successfully, try calling it again:
-- CALL Parks_and_Recreation.large_salaries1();

DELIMITER $$

CREATE PROCEDURE Parks_and_Recreation.large_salaries2(p_employee_id int)
BEGIN
    SELECT salary
    FROM Parks_and_Recreation.employee_salary
    WHERE employee_id = p_employee_id;
END $$

DELIMITER ;

call Parks_and_Recreation.large_salaries2(1);