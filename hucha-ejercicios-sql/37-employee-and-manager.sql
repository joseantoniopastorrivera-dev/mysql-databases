-- Fecha: 21/12/2026
-- Source: jadebono/hundred_sql_exercises (MIT), adapted to the hucha_sql schema.
-- Exercise 37. Statement: List each employee with the name of their manager.
USE hucha_sql;

-- Self join: the same table appears twice, once as the employee (e) and once as the manager (j).
SELECT e.nombre AS empleado, j.nombre AS jefe
FROM empleados e
JOIN empleados j ON j.id = e.jefe_id;
