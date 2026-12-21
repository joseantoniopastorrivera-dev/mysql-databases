-- Fecha: 21/12/2026
-- Source: jadebono/hundred_sql_exercises (MIT), adapted to the hucha_sql schema.
-- Exercise 18. Statement: List employees that have no department assigned.
USE hucha_sql;

-- A NULL foreign key means the employee is not linked to any department.
SELECT nombre, apellido FROM empleados WHERE departamento_id IS NULL;
