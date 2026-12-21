-- Fecha: 21/12/2026
-- Source: jadebono/hundred_sql_exercises (MIT), adapted to the hucha_sql schema.
-- Exercise 38. Statement: List the departments that have no employees.
USE hucha_sql;

-- LEFT JOIN keeps every department; a NULL on the employee side means no match.
SELECT d.nombre
FROM departamentos d
LEFT JOIN empleados e ON e.departamento_id = d.id
WHERE e.id IS NULL;
