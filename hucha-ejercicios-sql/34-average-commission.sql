-- Fecha: 21/12/2026
-- Source: jadebono/hundred_sql_exercises (MIT), adapted to the hucha_sql schema.
-- Exercise 34. Statement: Compute the average commission among employees who have one.
USE hucha_sql;

-- AVG ignores NULL, so employees without commission do not pull the average down.
SELECT AVG(comision) AS comision_media FROM empleados;
