-- Fecha: 21/12/2026
-- Source: jadebono/hundred_sql_exercises (MIT), adapted to the hucha_sql schema.
-- Exercise 17. Statement: List employees whose surname contains the letters ez.
USE hucha_sql;

-- The % wildcard on both sides matches the letters anywhere in the surname.
SELECT nombre, apellido FROM empleados WHERE apellido LIKE '%ez%';
