-- Fecha: 21/12/2026
-- Source: jadebono/hundred_sql_exercises (MIT), adapted to the hucha_sql schema.
-- Exercise 53. Statement: List the employees that work in the same department as Ana García.
USE hucha_sql;

-- The subquery finds Ana's department id; the outer query matches it.
SELECT nombre, apellido FROM empleados
WHERE departamento_id = (
  SELECT departamento_id FROM empleados
  WHERE nombre = 'Ana' AND apellido = 'García'
);
