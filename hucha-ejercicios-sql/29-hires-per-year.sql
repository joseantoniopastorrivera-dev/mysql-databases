-- Fecha: 21/12/2026
-- Source: jadebono/hundred_sql_exercises (MIT), adapted to the hucha_sql schema.
-- Exercise 29. Statement: Count how many employees were hired in each year, in order.
USE hucha_sql;

-- YEAR() extracts the year from the date; the same expression goes in GROUP BY.
SELECT YEAR(fecha_alta) AS anio, COUNT(*) AS contrataciones FROM empleados GROUP BY YEAR(fecha_alta) ORDER BY anio;
