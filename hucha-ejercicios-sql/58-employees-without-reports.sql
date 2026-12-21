-- Fecha: 21/12/2026
-- Source: jadebono/hundred_sql_exercises (MIT), adapted to the hucha_sql schema.
-- Exercise 58. Statement: List the employees who manage nobody.
USE hucha_sql;

-- The same test as exercise 57, negated with NOT EXISTS.
SELECT e.nombre, e.apellido FROM empleados e
WHERE NOT EXISTS (SELECT 1 FROM empleados s WHERE s.jefe_id = e.id);
