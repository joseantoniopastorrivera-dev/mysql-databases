-- Fecha: 21/12/2026
-- Source: jadebono/hundred_sql_exercises (MIT), adapted to the hucha_sql schema.
-- Exercise 47. Statement: Count how many employees report to each manager.
USE hucha_sql;

-- Self join, then group by the manager (j) and count the employees (e) that point to them.
SELECT j.nombre, j.apellido, COUNT(e.id) AS subordinados
FROM empleados j
JOIN empleados e ON e.jefe_id = j.id
GROUP BY j.id, j.nombre, j.apellido;
