-- Fecha: 21/12/2026
-- Source: jadebono/hundred_sql_exercises (MIT), adapted to the hucha_sql schema.
-- Exercise 24. Statement: Sum the salaries of each department.
USE hucha_sql;

-- GROUP BY creates one group per department; the NULL department forms its own group.
SELECT departamento_id, SUM(salario) AS total_salarios FROM empleados GROUP BY departamento_id;
