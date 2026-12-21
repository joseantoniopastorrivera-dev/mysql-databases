-- Fecha: 21/12/2026
-- Source: jadebono/hundred_sql_exercises (MIT), adapted to the hucha_sql schema.
-- Exercise 36. Statement: List each employee with the title of their job.
USE hucha_sql;

-- Join the employees to the jobs table through trabajo_id.
SELECT e.nombre, e.apellido, t.titulo
FROM empleados e
JOIN trabajos t ON t.id = e.trabajo_id;
