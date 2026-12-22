-- Fecha: 21/12/2026
-- Source: jadebono/hundred_sql_exercises (MIT), adapted to the hucha_sql schema.
-- Exercise 31. Statement: Show how many employees have a commission and how many there are in total.
USE hucha_sql;

-- COUNT(column) ignores NULL, while COUNT(*) counts every row.
SELECT COUNT(comision) AS con_comision, COUNT(*) AS total FROM empleados;
