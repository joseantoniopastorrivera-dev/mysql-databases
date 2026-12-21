-- Fecha: 21/12/2026
-- Source: jadebono/hundred_sql_exercises (MIT), adapted to the hucha_sql schema.
-- Exercise 72. Statement: Raise the salary of every VEN employee by 5 percent, check the result, and undo the change.
USE hucha_sql;

-- The UPDATE changes only the rows that match WHERE; ROUND keeps two decimals.
START TRANSACTION;
UPDATE empleados SET salario = ROUND(salario * 1.05, 2) WHERE trabajo_id = 'VEN';
SELECT nombre, apellido, salario FROM empleados WHERE trabajo_id = 'VEN';
ROLLBACK;
