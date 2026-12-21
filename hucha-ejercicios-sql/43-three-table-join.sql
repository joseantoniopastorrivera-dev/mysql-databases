-- Fecha: 21/12/2026
-- Source: jadebono/hundred_sql_exercises (MIT), adapted to the hucha_sql schema.
-- Exercise 43. Statement: List each employee with the title of their job and the name of their department.
USE hucha_sql;

-- Chain two joins: employees to trabajos, and employees to departamentos.
SELECT e.nombre, e.apellido, t.titulo, d.nombre AS departamento
FROM empleados e
JOIN trabajos t ON t.id = e.trabajo_id
JOIN departamentos d ON d.id = e.departamento_id;
