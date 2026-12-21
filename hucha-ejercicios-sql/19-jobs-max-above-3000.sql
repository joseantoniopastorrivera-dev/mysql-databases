-- Fecha: 21/12/2026
-- Source: jadebono/hundred_sql_exercises (MIT), adapted to the hucha_sql schema.
-- Exercise 19. Statement: List the jobs whose maximum salary is above 3000.
USE hucha_sql;

-- Filter the job ranges and show only the title.
SELECT titulo FROM trabajos WHERE salario_max > 3000;
