-- Fecha: 21/12/2026
-- Source: jadebono/hundred_sql_exercises (MIT), adapted to the hucha_sql schema.
-- Exercise 73. Statement: Set department 10 for every employee whose department is NULL, check the result, and undo the change.
USE hucha_sql;

-- The value comes from a subquery on another table, found by name.
START TRANSACTION;
UPDATE empleados
SET departamento_id = (SELECT id FROM departamentos WHERE nombre = 'Administración')
WHERE departamento_id IS NULL;
SELECT nombre, apellido, departamento_id FROM empleados WHERE nombre = 'Diego';
ROLLBACK;
