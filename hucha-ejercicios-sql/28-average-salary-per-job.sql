-- Fecha: 21/12/2026
-- Source: jadebono/hundred_sql_exercises (MIT), adapted to the hucha_sql schema.
-- Exercise 28. Statement: Show the average salary of each job, sorted from highest to lowest.
USE hucha_sql;

-- Group by job, average the salary inside each group, then sort the groups.
SELECT trabajo_id, AVG(salario) AS media FROM empleados GROUP BY trabajo_id ORDER BY media DESC;
