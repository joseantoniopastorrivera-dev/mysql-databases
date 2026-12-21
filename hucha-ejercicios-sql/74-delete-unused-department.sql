-- Fecha: 21/12/2026
-- Source: jadebono/hundred_sql_exercises (MIT), adapted to the hucha_sql schema.
-- Exercise 74. Statement: Delete the departments that have no employees, check the result, and undo the change.
USE hucha_sql;

-- NOT IN removes every department whose id is not used by an employee; the NOT NULL filter avoids the NULL trap in NOT IN.
START TRANSACTION;
DELETE FROM departamentos
WHERE id NOT IN (SELECT departamento_id FROM empleados WHERE departamento_id IS NOT NULL);
SELECT * FROM departamentos;
ROLLBACK;
