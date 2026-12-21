-- Fecha: 21/12/2026
-- Source: jadebono/hundred_sql_exercises (MIT), adapted to the hucha_sql schema.
-- Exercise 16. Statement: Find the employee whose first name is Lucía.
USE hucha_sql;

-- An exact text match; accents are significant in this data, so the value is written exactly.
SELECT nombre, apellido FROM empleados WHERE nombre = 'Lucía';
