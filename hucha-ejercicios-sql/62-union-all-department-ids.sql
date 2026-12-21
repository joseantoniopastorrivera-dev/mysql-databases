-- Fecha: 21/12/2026
-- Source: jadebono/hundred_sql_exercises (MIT), adapted to the hucha_sql schema.
-- Exercise 62. Statement: List every department id used by employees, followed by every department id, keeping duplicates.
USE hucha_sql;

-- UNION ALL keeps duplicates, so it is faster than UNION when duplicates are not a problem.
SELECT departamento_id AS id FROM empleados
UNION ALL
SELECT id FROM departamentos;
