-- Fecha: 21/12/2026
-- Source: jadebono/hundred_sql_exercises (MIT), adapted to the hucha_sql schema.
-- Exercise 65. Statement: List the departments whose average salary is above the average of all employees.
USE hucha_sql;

-- The derived table t computes one average per department; the outer WHERE compares it with the global average.
SELECT t.departamento_id, t.media
FROM (
  SELECT departamento_id, AVG(salario) AS media
  FROM empleados
  GROUP BY departamento_id
) AS t
WHERE t.media > (SELECT AVG(salario) FROM empleados);
