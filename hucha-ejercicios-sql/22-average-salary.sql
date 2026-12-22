-- Fecha: 21/12/2026
-- Source: jadebono/hundred_sql_exercises (MIT), adapted to the hucha_sql schema.
-- Exercise 22. Statement: Compute the average salary of all employees.
USE hucha_sql;

-- AVG ignores NULL values; here no salary is NULL.
SELECT AVG(salario) AS salario_medio FROM empleados;
