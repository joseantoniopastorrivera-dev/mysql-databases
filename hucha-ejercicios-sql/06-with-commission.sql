-- Fecha: 21/12/2026
-- Source: jadebono/hundred_sql_exercises (MIT), adapted to the hucha_sql schema.
-- Exercise 06. Statement: List employees that have a commission (not NULL).
USE hucha_sql;

-- NULL is not equal to anything, so the test uses IS NOT NULL instead of != NULL.
SELECT nombre, apellido, comision FROM empleados WHERE comision IS NOT NULL;
