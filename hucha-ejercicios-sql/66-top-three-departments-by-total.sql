-- Fecha: 21/12/2026
-- Source: jadebono/hundred_sql_exercises (MIT), adapted to the hucha_sql schema.
-- Exercise 66. Statement: List the three departments with the highest total salary.
USE hucha_sql;

-- The derived table computes the totals; ORDER BY and LIMIT keep the top three.
SELECT t.departamento_id, t.total
FROM (
  SELECT departamento_id, SUM(salario) AS total
  FROM empleados
  GROUP BY departamento_id
) AS t
ORDER BY t.total DESC
LIMIT 3;
