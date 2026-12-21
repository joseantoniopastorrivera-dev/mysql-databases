-- Fecha: 21/12/2026
-- Source: jadebono/hundred_sql_exercises (MIT), adapted to the hucha_sql schema.
-- Exercise 45. Statement: List employees who earn more than the maximum salary of their job.
USE hucha_sql;

-- With the sample data this returns no rows, which is a valid result.
SELECT e.nombre, e.apellido, e.salario, t.salario_max
FROM empleados e
JOIN trabajos t ON t.id = e.trabajo_id
WHERE e.salario > t.salario_max;
