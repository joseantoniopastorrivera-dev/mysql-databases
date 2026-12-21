-- Fecha: 21/12/2026
-- Source: jadebono/hundred_sql_exercises (MIT), adapted to the hucha_sql schema.
-- Exercise 67. Statement: Create the view v_empleados_departamento, which lists each employee with the name of their department.
USE hucha_sql;

-- A view stores the query, not the data; the LEFT JOIN keeps employees without a department.
CREATE OR REPLACE VIEW v_empleados_departamento AS
SELECT e.id, e.nombre, e.apellido, e.salario, d.nombre AS departamento
FROM empleados e
LEFT JOIN departamentos d ON d.id = e.departamento_id;
