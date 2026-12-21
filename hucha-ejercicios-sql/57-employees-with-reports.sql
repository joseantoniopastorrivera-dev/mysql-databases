-- Fecha: 21/12/2026
-- Source: jadebono/hundred_sql_exercises (MIT), adapted to the hucha_sql schema.
-- Exercise 57. Statement: List the employees who manage at least one other employee.
USE hucha_sql;

-- A correlated EXISTS checks, for each employee, whether someone reports to them.
SELECT e.nombre, e.apellido FROM empleados e
WHERE EXISTS (SELECT 1 FROM empleados s WHERE s.jefe_id = e.id);
