-- Fecha: 21/12/2026
-- Source: jadebono/hundred_sql_exercises (MIT), adapted to the hucha_sql schema.
-- Exercise 14. Statement: List the names of departments located in Madrid.
USE hucha_sql;

-- Filter the departments table on its location column.
SELECT nombre FROM departamentos WHERE localidad = 'Madrid';
