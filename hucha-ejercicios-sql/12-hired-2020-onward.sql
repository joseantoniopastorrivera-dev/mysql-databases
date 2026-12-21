-- Fecha: 21/12/2026
-- Source: jadebono/hundred_sql_exercises (MIT), adapted to the hucha_sql schema.
-- Exercise 12. Statement: List employees whose hire date is 1 January 2020 or later.
USE hucha_sql;

-- Dates in ISO format (YYYY-MM-DD) compare correctly as strings and as dates.
SELECT nombre, apellido, fecha_alta FROM empleados WHERE fecha_alta >= '2020-01-01';
