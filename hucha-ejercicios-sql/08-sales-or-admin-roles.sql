-- Fecha: 21/12/2026
-- Source: jadebono/hundred_sql_exercises (MIT), adapted to the hucha_sql schema.
-- Exercise 08. Statement: List employees whose job is VEN or ADM.
USE hucha_sql;

-- IN compares the column with a list of values.
SELECT nombre, apellido, trabajo_id FROM empleados WHERE trabajo_id IN ('VEN', 'ADM');
