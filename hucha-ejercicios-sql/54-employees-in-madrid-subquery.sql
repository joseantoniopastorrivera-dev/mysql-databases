-- Fecha: 21/12/2026
-- Source: jadebono/hundred_sql_exercises (MIT), adapted to the hucha_sql schema.
-- Exercise 54. Statement: List employees whose department is located in Madrid, using a subquery.
USE hucha_sql;

-- IN accepts the list of department ids returned by the subquery.
SELECT nombre, apellido FROM empleados
WHERE departamento_id IN (SELECT id FROM departamentos WHERE localidad = 'Madrid');
