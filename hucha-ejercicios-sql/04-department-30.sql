-- Fecha: 21/12/2026
-- Source: jadebono/hundred_sql_exercises (MIT), adapted to the hucha_sql schema.
-- Exercise 04. Statement: List the employees that belong to department 30.
USE hucha_sql;

-- Filter on the foreign key that points to departamentos.
SELECT nombre, apellido FROM empleados WHERE departamento_id = 30;
