-- Fecha: 21/12/2026
-- Source: jadebono/hundred_sql_exercises (MIT), adapted to the hucha_sql schema.
-- Exercise 05. Statement: List employees sorted by salary, from highest to lowest.
USE hucha_sql;

-- DESC reverses the default ascending order.
SELECT nombre, apellido, salario FROM empleados ORDER BY salario DESC;
