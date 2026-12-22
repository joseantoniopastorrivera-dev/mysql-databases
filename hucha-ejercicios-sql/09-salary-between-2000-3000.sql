-- Fecha: 21/12/2026
-- Source: jadebono/hundred_sql_exercises (MIT), adapted to the hucha_sql schema.
-- Exercise 09. Statement: List employees whose salary is between 2000 and 3000, both included.
USE hucha_sql;

-- BETWEEN includes both bounds.
SELECT nombre, apellido, salario FROM empleados WHERE salario BETWEEN 2000 AND 3000;
