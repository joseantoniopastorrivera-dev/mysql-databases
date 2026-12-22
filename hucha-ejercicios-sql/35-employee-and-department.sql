-- Fecha: 21/12/2026
-- Source: jadebono/hundred_sql_exercises (MIT), adapted to the hucha_sql schema.
-- Exercise 35. Statement: List each employee with the name of the department they belong to.
USE hucha_sql;

-- INNER JOIN keeps only the rows that match on both sides.
SELECT e.nombre, e.apellido, d.nombre AS departamento
FROM empleados e
INNER JOIN departamentos d ON d.id = e.departamento_id;
