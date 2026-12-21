-- Fecha: 21/12/2026
-- Source: jadebono/hundred_sql_exercises (MIT), adapted to the hucha_sql schema.
-- Exercise 25. Statement: Count how many employees hold each job.
USE hucha_sql;

-- Count the rows inside each job group.
SELECT trabajo_id, COUNT(*) AS n FROM empleados GROUP BY trabajo_id;
