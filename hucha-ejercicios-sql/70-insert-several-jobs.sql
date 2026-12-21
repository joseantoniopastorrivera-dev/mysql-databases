-- Fecha: 21/12/2026
-- Source: jadebono/hundred_sql_exercises (MIT), adapted to the hucha_sql schema.
-- Exercise 70. Statement: Insert two new jobs in one statement, check them, and undo the change.
USE hucha_sql;

-- One INSERT with several rows of values is faster than one statement per row.
START TRANSACTION;
INSERT INTO trabajos (id, titulo, salario_min, salario_max) VALUES
  ('TEC', 'Técnico', 1500.00, 2500.00),
  ('AUX', 'Auxiliar', 1000.00, 1400.00);
SELECT * FROM trabajos;
ROLLBACK;
