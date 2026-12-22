-- Fecha: 21/12/2026
-- Source: jadebono/hundred_sql_exercises (MIT), adapted to the hucha_sql schema.
-- Exercise 46. Statement: Show the average salary of each department by its name.
USE hucha_sql;

-- Group by the department name after the join; employees without a department are excluded by the inner join.
SELECT d.nombre, AVG(e.salario) AS media
FROM empleados e
JOIN departamentos d ON d.id = e.departamento_id
GROUP BY d.nombre;
