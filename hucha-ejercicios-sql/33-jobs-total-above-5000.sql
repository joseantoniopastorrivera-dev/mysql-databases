-- Fecha: 21/12/2026
-- Source: jadebono/hundred_sql_exercises (MIT), adapted to the hucha_sql schema.
-- Exercise 33. Statement: List the jobs whose employees earn more than 5000 in total.
USE hucha_sql;

-- SUM per job, filtered with HAVING.
SELECT trabajo_id, SUM(salario) AS total FROM empleados GROUP BY trabajo_id HAVING SUM(salario) > 5000;
