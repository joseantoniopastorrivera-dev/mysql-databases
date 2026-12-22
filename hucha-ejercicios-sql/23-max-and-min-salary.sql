-- Fecha: 21/12/2026
-- Source: jadebono/hundred_sql_exercises (MIT), adapted to the hucha_sql schema.
-- Exercise 23. Statement: Show the highest and the lowest salary in one row.
USE hucha_sql;

-- Two aggregate functions in one SELECT return a single row.
SELECT MAX(salario) AS maximo, MIN(salario) AS minimo FROM empleados;
