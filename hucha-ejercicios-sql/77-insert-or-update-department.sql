-- Fecha: 21/12/2026
-- Source: jadebono/hundred_sql_exercises (MIT), adapted to the hucha_sql schema.
-- Exercise 77. Statement: Insert department 10 with a new location, or update it if it already exists.
USE hucha_sql;

-- ON DUPLICATE KEY UPDATE runs only when the primary key already exists; the AS alias is the MySQL 8.0.19+ syntax.
START TRANSACTION;
INSERT INTO departamentos (id, nombre, localidad) VALUES (10, 'Administración', 'Barcelona') AS nuevo
ON DUPLICATE KEY UPDATE localidad = nuevo.localidad;
SELECT * FROM departamentos WHERE id = 10;
ROLLBACK;
