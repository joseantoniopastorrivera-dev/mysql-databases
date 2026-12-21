-- Fecha: 21/12/2026
-- Source: jadebono/hundred_sql_exercises (MIT), adapted to the hucha_sql schema.
-- Exercise 11. Statement: Show the first name as Nombre and the yearly salary as salario_anual.
USE hucha_sql;

-- AS gives a readable name to an expression; here the salary is multiplied by 12 months.
SELECT nombre AS Nombre, salario * 12 AS salario_anual FROM empleados;
