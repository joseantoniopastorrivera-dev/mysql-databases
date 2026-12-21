-- Fecha: 21/12/2026
-- Source: jadebono/hundred_sql_exercises (MIT), adapted to the hucha_sql schema.
-- Exercise 68. Statement: Use the view v_empleados_departamento to compute the average salary of each department name.
USE hucha_sql;

-- Query the view as if it were a table; the NULL department forms its own group.
SELECT departamento, AVG(salario) AS media
FROM v_empleados_departamento
GROUP BY departamento;
