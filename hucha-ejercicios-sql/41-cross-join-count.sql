-- Fecha: 21/12/2026
-- Source: jadebono/hundred_sql_exercises (MIT), adapted to the hucha_sql schema.
-- Exercise 41. Statement: Count the combinations of every department with every job.
USE hucha_sql;

-- CROSS JOIN pairs each row of the first table with each row of the second: 4 x 4 = 16.
SELECT COUNT(*) AS combinaciones
FROM departamentos
CROSS JOIN trabajos;
