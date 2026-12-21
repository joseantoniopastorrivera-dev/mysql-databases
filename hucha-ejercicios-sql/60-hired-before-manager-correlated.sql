-- Fecha: 21/12/2026
-- Source: jadebono/hundred_sql_exercises (MIT), adapted to the hucha_sql schema.
-- Exercise 60. Statement: List employees hired before their manager, using a correlated subquery.
USE hucha_sql;

-- The subquery depends on the outer row e; employees without a manager give NULL and are excluded.
SELECT e.nombre, e.apellido FROM empleados e
WHERE e.fecha_alta < (SELECT j.fecha_alta FROM empleados j WHERE j.id = e.jefe_id);
