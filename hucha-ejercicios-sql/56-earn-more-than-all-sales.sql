-- Fecha: 21/12/2026
-- Source: jadebono/hundred_sql_exercises (MIT), adapted to the hucha_sql schema.
-- Exercise 56. Statement: List employees who earn more than all employees whose job is VEN.
USE hucha_sql;

-- > ALL means the salary must be greater than each value the subquery returns.
SELECT nombre, apellido, salario FROM empleados
WHERE salario > ALL (SELECT salario FROM empleados WHERE trabajo_id = 'VEN');
