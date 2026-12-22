-- Fecha: 21/12/2026
-- Source: jadebono/hundred_sql_exercises (MIT), adapted to the hucha_sql schema.
-- Exercise 39. Statement: Show every department with its number of employees, including zero.
USE hucha_sql;

-- COUNT(e.id) counts only matched employees, so an empty department gets 0.
SELECT d.nombre, COUNT(e.id) AS empleados
FROM departamentos d
LEFT JOIN empleados e ON e.departamento_id = d.id
GROUP BY d.id, d.nombre;
