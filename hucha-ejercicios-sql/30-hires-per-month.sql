-- Fecha: 21/12/2026
-- Source: jadebono/hundred_sql_exercises (MIT), adapted to the hucha_sql schema.
-- Exercise 30. Statement: Count how many employees were hired in each calendar month.
USE hucha_sql;

-- MONTH() gives 1 to 12, whatever the year.
SELECT MONTH(fecha_alta) AS mes, COUNT(*) AS contrataciones FROM empleados GROUP BY MONTH(fecha_alta) ORDER BY mes;
