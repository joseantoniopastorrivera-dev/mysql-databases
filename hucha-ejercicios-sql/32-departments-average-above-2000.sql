-- Fecha: 21/12/2026
-- Source: jadebono/hundred_sql_exercises (MIT), adapted to the hucha_sql schema.
-- Exercise 32. Statement: List the departments whose average salary is greater than 2000.
USE hucha_sql;

-- The average is computed per group, then HAVING keeps the groups above the limit.
SELECT departamento_id, AVG(salario) AS media FROM empleados GROUP BY departamento_id HAVING AVG(salario) > 2000;
