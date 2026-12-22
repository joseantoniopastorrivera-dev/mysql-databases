-- Fecha: 21/12/2026
-- Source: jadebono/hundred_sql_exercises (MIT), adapted to the hucha_sql schema.
-- Exercise 76. Statement: Try to delete the job ADM, which employees still use, and observe the error.
USE hucha_sql;

-- The DELETE fails with error 1451 (cannot delete a parent row) because employees still reference ADM.
START TRANSACTION;
DELETE FROM trabajos WHERE id = 'ADM';
ROLLBACK;
