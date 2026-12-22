-- Fecha: 21/12/2026
-- Source: jadebono/hundred_sql_exercises (MIT), adapted to the hucha_sql schema.
-- Exercise 49. Statement: List sales employees with the name of their manager.
USE hucha_sql;

-- Self join plus a filter on the job code VEN.
SELECT e.nombre AS vendedor, j.nombre AS jefe
FROM empleados e
JOIN empleados j ON j.id = e.jefe_id
WHERE e.trabajo_id = 'VEN';
