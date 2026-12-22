-- Fecha: 21/12/2026
-- Source: jadebono/hundred_sql_exercises (MIT), adapted to the hucha_sql schema.
-- Exercise 27. Statement: Add up all commissions paid.
USE hucha_sql;

-- SUM skips NULL values, so only the employees with a commission contribute.
SELECT SUM(comision) AS total_comisiones FROM empleados;
