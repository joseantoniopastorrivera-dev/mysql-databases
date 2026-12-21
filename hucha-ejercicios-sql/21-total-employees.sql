-- Fecha: 21/12/2026
-- Source: jadebono/hundred_sql_exercises (MIT), adapted to the hucha_sql schema.
-- Exercise 21. Statement: Count all employees.
USE hucha_sql;

-- COUNT(*) counts every row, including rows with NULL columns.
SELECT COUNT(*) AS total_empleados FROM empleados;
