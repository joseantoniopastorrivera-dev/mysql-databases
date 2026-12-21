-- Fecha: 21/12/2026
-- Source: jadebono/hundred_sql_exercises (MIT), adapted to the hucha_sql schema.
-- Exercise 48. Statement: List employees with a commission, with the name of their department.
USE hucha_sql;

-- Filter on the commission column after the join.
SELECT e.nombre, e.apellido, e.comision, d.nombre AS departamento
FROM empleados e
JOIN departamentos d ON d.id = e.departamento_id
WHERE e.comision IS NOT NULL;
