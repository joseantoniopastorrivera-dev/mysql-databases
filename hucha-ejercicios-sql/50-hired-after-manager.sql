-- Fecha: 21/12/2026
-- Source: jadebono/hundred_sql_exercises (MIT), adapted to the hucha_sql schema.
-- Exercise 50. Statement: List employees who were hired after their manager.
USE hucha_sql;

-- Compare a column of the employee with the same column of the manager in the self join.
SELECT e.nombre AS empleado, e.fecha_alta, j.nombre AS jefe, j.fecha_alta AS fecha_jefe
FROM empleados e
JOIN empleados j ON j.id = e.jefe_id
WHERE e.fecha_alta > j.fecha_alta;
