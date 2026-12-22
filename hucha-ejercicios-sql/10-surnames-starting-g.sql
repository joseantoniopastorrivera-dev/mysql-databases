-- Fecha: 21/12/2026
-- Source: jadebono/hundred_sql_exercises (MIT), adapted to the hucha_sql schema.
-- Exercise 10. Statement: List employees whose surname starts with the letter G.
USE hucha_sql;

-- The % wildcard matches any text after the G.
SELECT nombre, apellido FROM empleados WHERE apellido LIKE 'G%';
