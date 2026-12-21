-- Fecha: 21/12/2026
-- Source: jadebono/hundred_sql_exercises (MIT), adapted to the hucha_sql schema.
-- Exercise 55. Statement: List the departments that have no employees, using NOT EXISTS.
USE hucha_sql;

-- NOT EXISTS keeps a department only when no employee points to it.
SELECT d.nombre FROM departamentos d
WHERE NOT EXISTS (
  SELECT 1 FROM empleados e WHERE e.departamento_id = d.id
);
