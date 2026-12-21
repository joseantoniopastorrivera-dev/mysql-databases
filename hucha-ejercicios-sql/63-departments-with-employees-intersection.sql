-- Fecha: 21/12/2026
-- Source: jadebono/hundred_sql_exercises (MIT), adapted to the hucha_sql schema.
-- Exercise 63. Statement: List the department ids that appear both in departamentos and in empleados.
USE hucha_sql;

-- Written with IN, which is the portable way to get an intersection in MySQL 8.0.
SELECT id FROM departamentos
WHERE id IN (SELECT departamento_id FROM empleados WHERE departamento_id IS NOT NULL);
