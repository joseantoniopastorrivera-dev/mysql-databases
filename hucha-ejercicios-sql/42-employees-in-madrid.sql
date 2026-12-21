-- Fecha: 21/12/2026
-- Source: jadebono/hundred_sql_exercises (MIT), adapted to the hucha_sql schema.
-- Exercise 42. Statement: List employees whose department is located in Madrid.
USE hucha_sql;

-- Join to departamentos, then filter on the location column.
SELECT e.nombre, e.apellido, d.nombre AS departamento
FROM empleados e
JOIN departamentos d ON d.id = e.departamento_id
WHERE d.localidad = 'Madrid';
