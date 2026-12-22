-- Fecha: 21/12/2026
-- Source: jadebono/hundred_sql_exercises (MIT), adapted to the hucha_sql schema.
-- Exercise 20. Statement: List employees sorted by surname and, within equal surnames, by first name.
USE hucha_sql;

-- A second sort key breaks ties left by the first one.
SELECT nombre, apellido FROM empleados ORDER BY apellido, nombre;
