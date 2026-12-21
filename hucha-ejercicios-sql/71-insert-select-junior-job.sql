-- Fecha: 21/12/2026
-- Source: jadebono/hundred_sql_exercises (MIT), adapted to the hucha_sql schema.
-- Exercise 71. Statement: Create a junior version of the developer job by copying its row with INSERT ... SELECT, check it, and undo the change.
USE hucha_sql;

-- INSERT ... SELECT copies rows that a query returns; CONCAT builds the new id and title.
START TRANSACTION;
INSERT INTO trabajos (id, titulo, salario_min, salario_max)
SELECT CONCAT(id, '2'), CONCAT(titulo, ' junior'), salario_min, salario_min
FROM trabajos
WHERE id = 'DEV';
SELECT * FROM trabajos WHERE id = 'DEV2';
ROLLBACK;
