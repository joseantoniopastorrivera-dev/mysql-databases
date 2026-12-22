-- Fecha: 21/12/2026
-- Source: jadebono/hundred_sql_exercises (MIT), adapted to the hucha_sql schema.
-- Exercise 02. Statement: Show only the first and last name of each employee.
USE hucha_sql;

-- Select two columns instead of the whole row.
SELECT nombre, apellido FROM empleados;
