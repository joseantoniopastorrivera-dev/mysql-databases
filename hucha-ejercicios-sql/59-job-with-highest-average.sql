-- Fecha: 21/12/2026
-- Source: jadebono/hundred_sql_exercises (MIT), adapted to the hucha_sql schema.
-- Exercise 59. Statement: Find the job whose average salary is the highest.
USE hucha_sql;

-- A derived table computes the average per job; the outer query keeps the job with the maximum.
SELECT trabajo_id FROM empleados
GROUP BY trabajo_id
HAVING AVG(salario) = (
  SELECT MAX(media) FROM (
    SELECT AVG(salario) AS media FROM empleados GROUP BY trabajo_id
  ) AS medias
);
