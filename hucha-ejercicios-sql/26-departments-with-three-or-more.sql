-- Fecha: 21/12/2026
-- Source: jadebono/hundred_sql_exercises (MIT), adapted to the hucha_sql schema.
-- Exercise 26. Statement: List the departments that have at least three employees.
USE hucha_sql;

-- HAVING filters groups after GROUP BY; WHERE cannot test COUNT(*).
SELECT departamento_id, COUNT(*) AS n FROM empleados GROUP BY departamento_id HAVING COUNT(*) >= 3;
