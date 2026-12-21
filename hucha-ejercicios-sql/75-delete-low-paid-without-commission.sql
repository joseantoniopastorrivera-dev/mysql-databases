-- Fecha: 21/12/2026
-- Source: jadebono/hundred_sql_exercises (MIT), adapted to the hucha_sql schema.
-- Exercise 75. Statement: Delete employees with no commission and a salary below 1300, check the result, and undo the change.
USE hucha_sql;

-- Two conditions in one WHERE; nothing references the row deleted here, so the foreign keys allow it.
START TRANSACTION;
DELETE FROM empleados WHERE comision IS NULL AND salario < 1300;
SELECT COUNT(*) AS restantes FROM empleados;
ROLLBACK;
