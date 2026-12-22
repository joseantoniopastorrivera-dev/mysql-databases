-- Fecha: 21/12/2026
-- Source: jadebono/hundred_sql_exercises (MIT), adapted to the hucha_sql schema.
-- Exercise 44. Statement: List employees whose salary is within the minimum and maximum of their job.
USE hucha_sql;

-- The join brings in the salary range of each employee's job; BETWEEN checks it.
SELECT e.nombre, e.apellido, e.salario, t.titulo
FROM empleados e
JOIN trabajos t ON t.id = e.trabajo_id
WHERE e.salario BETWEEN t.salario_min AND t.salario_max;
