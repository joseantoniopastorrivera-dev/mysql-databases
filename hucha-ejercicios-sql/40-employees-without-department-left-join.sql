-- Fecha: 21/12/2026
-- Source: jadebono/hundred_sql_exercises (MIT), adapted to the hucha_sql schema.
-- Exercise 40. Statement: List the employees whose department does not exist, using a LEFT JOIN.
USE hucha_sql;

-- The employee side is kept by LEFT JOIN; a NULL department id leaves the right side empty.
SELECT e.nombre, e.apellido
FROM empleados e
LEFT JOIN departamentos d ON d.id = e.departamento_id
WHERE d.id IS NULL;
