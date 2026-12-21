-- Fecha: 21/12/2026
-- Source: jadebono/hundred_sql_exercises (MIT), adapted to the hucha_sql schema.
-- Exercise 64. Statement: List the names of employees who earn more than 3000 or have a commission, without duplicates.
USE hucha_sql;

-- Each SELECT filters one condition; UNION merges the two results.
SELECT nombre, apellido FROM empleados WHERE salario > 3000
UNION
SELECT nombre, apellido FROM empleados WHERE comision IS NOT NULL;
