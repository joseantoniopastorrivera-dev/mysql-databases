-- Fecha: 21/12/2026
-- Source: jadebono/hundred_sql_exercises (MIT), adapted to the hucha_sql schema.
-- Exercise 61. Statement: Combine the department names and the job titles in one column, without duplicates.
USE hucha_sql;

-- UNION combines two result sets and removes duplicate rows.
SELECT nombre AS nombre FROM departamentos
UNION
SELECT titulo FROM trabajos;
