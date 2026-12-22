-- Fecha: 21/12/2026
-- Source: jadebono/hundred_sql_exercises (MIT), adapted to the hucha_sql schema.
-- Exercise 03. Statement: List employees who earn more than 2500.
USE hucha_sql;

-- Keep only the rows whose salary is greater than 2500.
SELECT nombre, apellido, salario FROM empleados WHERE salario > 2500;
