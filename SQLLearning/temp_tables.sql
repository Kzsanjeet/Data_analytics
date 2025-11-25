-- temporary tables (temp tables)
-- USE Parks_and_Recreation;

-- CREATE TEMPORARY TABLE temp_table (
--     first_name VARCHAR(50),
--     last_name VARCHAR(50),
--     favorite_movie VARCHAR(100)
-- );

-- INSERT INTO temp_table
-- VALUES 
-- ('John', 'Smith', 'Inception'),
-- ('Emma', 'Brown', 'Interstellar');

-- SELECT * FROM temp_table;

-- select * from Parks_and_Recreation.employee_salary;

CREATE TEMPORARY TABLE salary_over_50k AS
SELECT *
FROM Parks_and_Recreation.employee_salary
WHERE salary >= 50000;

select * from salary_over_50k;





