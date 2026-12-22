-- Fecha: 21/12/2026
-- Source: jadebono/hundred_sql_exercises (MIT), adapted to the hucha_sql schema.
-- Exercise 52. Statement: List the employee or employees with the highest salary.
USE hucha_sql;

-- A scalar subquery returns the maximum; equality keeps every row that has it.
SELECT nombre, apellido, salario FROM empleados
WHERE salario = (SELECT MAX(salario) FROM empleados);
