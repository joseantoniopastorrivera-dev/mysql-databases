-- Fecha: 21/12/2026
-- Source: jadebono/hundred_sql_exercises (MIT), adapted to the hucha_sql schema.
-- Exercise 69. Statement: Insert the department Calidad (id 50) in Sevilla, check it, and undo the change.
USE hucha_sql;

-- The transaction is undone at the end, so the sample data does not change.
START TRANSACTION;
INSERT INTO departamentos (id, nombre, localidad) VALUES (50, 'Calidad', 'Sevilla');
SELECT * FROM departamentos WHERE id = 50;
ROLLBACK;
