-- Fecha: 21/12/2026
-- Source: jadebono/hundred_sql_exercises (MIT), adapted to the hucha_sql schema.
-- Exercise 78. Statement: Add 100 to the salary of every employee whose department is in Madrid, check the result, and undo the change.
USE hucha_sql;

-- A multi-table UPDATE joins the tables, then changes the rows that match the filter.
START TRANSACTION;
UPDATE empleados e
JOIN departamentos d ON d.id = e.departamento_id
SET e.salario = e.salario + 100
WHERE d.localidad = 'Madrid';
SELECT e.nombre, e.apellido, e.salario FROM empleados e JOIN departamentos d ON d.id = e.departamento_id WHERE d.localidad = 'Madrid';
ROLLBACK;
