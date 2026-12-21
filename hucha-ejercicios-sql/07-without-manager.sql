-- Fecha: 21/12/2026
-- Source: jadebono/hundred_sql_exercises (MIT), adapted to the hucha_sql schema.
-- Exercise 07. Statement: List employees that have no manager (jefe_id is NULL).
USE hucha_sql;

-- The top of the hierarchy has no jefe_id, so test for NULL with IS NULL.
SELECT nombre, apellido FROM empleados WHERE jefe_id IS NULL;
