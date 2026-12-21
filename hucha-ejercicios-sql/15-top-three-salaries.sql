-- Fecha: 21/12/2026
-- Source: jadebono/hundred_sql_exercises (MIT), adapted to the hucha_sql schema.
-- Exercise 15. Statement: List the names and salaries of the three best-paid employees.
USE hucha_sql;

-- Sort descending, then LIMIT keeps only the first three rows.
SELECT nombre, apellido, salario FROM empleados ORDER BY salario DESC LIMIT 3;
