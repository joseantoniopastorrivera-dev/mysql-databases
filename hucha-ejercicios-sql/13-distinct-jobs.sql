-- Fecha: 21/12/2026
-- Source: jadebono/hundred_sql_exercises (MIT), adapted to the hucha_sql schema.
-- Exercise 13. Statement: List each job code used by employees once.
USE hucha_sql;

-- DISTINCT removes duplicate values from the result.
SELECT DISTINCT trabajo_id FROM empleados;
