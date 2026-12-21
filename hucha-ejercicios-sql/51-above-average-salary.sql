-- Fecha: 21/12/2026
-- Source: jadebono/hundred_sql_exercises (MIT), adapted to the hucha_sql schema.
-- Exercise 51. Statement: List employees who earn more than the average salary.
USE hucha_sql;

-- The inner SELECT runs once and returns one value that the outer WHERE compares with.
SELECT nombre, apellido, salario FROM empleados
WHERE salario > (SELECT AVG(salario) FROM empleados);
