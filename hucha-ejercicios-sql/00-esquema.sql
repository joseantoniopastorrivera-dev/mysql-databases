-- Fecha: 21/12/2026
-- Fuente: jadebono/hundred_sql_exercises (MIT), adaptado a un esquema propio.
-- Ejercicio 00. Crea el esquema y los datos de ejemplo de la hucha SQL.
-- Ejecutar: mysql -u root -p < 00-esquema.sql
DROP DATABASE IF EXISTS hucha_sql;
CREATE DATABASE hucha_sql CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci;
USE hucha_sql;

-- Departamentos de la empresa. Un departamento puede no tener empleados.
CREATE TABLE departamentos (
  id INT PRIMARY KEY,
  nombre VARCHAR(50) NOT NULL,
  localidad VARCHAR(50) NOT NULL
);

-- Puestos de trabajo con su rango salarial.
CREATE TABLE trabajos (
  id VARCHAR(10) PRIMARY KEY,
  titulo VARCHAR(50) NOT NULL,
  salario_min DECIMAL(8,2) NOT NULL,
  salario_max DECIMAL(8,2) NOT NULL
);

-- Empleados. jefe_id apunta a otro empleado (relación reflexiva).
CREATE TABLE empleados (
  id INT PRIMARY KEY,
  nombre VARCHAR(50) NOT NULL,
  apellido VARCHAR(50) NOT NULL,
  email VARCHAR(80) NOT NULL UNIQUE,
  fecha_alta DATE NOT NULL,
  trabajo_id VARCHAR(10) NOT NULL,
  salario DECIMAL(8,2) NOT NULL,
  comision DECIMAL(4,2) NULL,
  jefe_id INT NULL,
  departamento_id INT NULL,
  CONSTRAINT fk_empleados_trabajo FOREIGN KEY (trabajo_id) REFERENCES trabajos(id),
  CONSTRAINT fk_empleados_departamento FOREIGN KEY (departamento_id) REFERENCES departamentos(id),
  CONSTRAINT fk_empleados_jefe FOREIGN KEY (jefe_id) REFERENCES empleados(id)
);

INSERT INTO departamentos (id, nombre, localidad) VALUES
  (10, 'Administración', 'Madrid'),
  (20, 'Ventas', 'Alcalá de Henares'),
  (30, 'Informática', 'Madrid'),
  (40, 'Recursos Humanos', 'Barcelona');

INSERT INTO trabajos (id, titulo, salario_min, salario_max) VALUES
  ('DIR', 'Director', 9000.00, 15000.00),
  ('DEV', 'Desarrollador', 1800.00, 3500.00),
  ('VEN', 'Vendedor', 1200.00, 2800.00),
  ('ADM', 'Administrativo', 1100.00, 2200.00);

INSERT INTO empleados (id, nombre, apellido, email, fecha_alta, trabajo_id, salario, comision, jefe_id, departamento_id) VALUES
  (1, 'Ana', 'García', 'ana.garcia@hucha.es', '2015-03-01', 'DIR', 12000.00, NULL, NULL, 10),
  (2, 'Luis', 'Pérez', 'luis.perez@hucha.es', '2017-06-15', 'DEV', 3200.00, NULL, 1, 30),
  (3, 'Marta', 'López', 'marta.lopez@hucha.es', '2018-01-10', 'DEV', 2900.00, NULL, 2, 30),
  (4, 'Pablo', 'Ruiz', 'pablo.ruiz@hucha.es', '2019-09-02', 'VEN', 2100.00, 0.10, 1, 20),
  (5, 'Lucía', 'Sanz', 'lucia.sanz@hucha.es', '2020-02-20', 'VEN', 1900.00, 0.15, 4, 20),
  (6, 'Jorge', 'Díaz', 'jorge.diaz@hucha.es', '2021-07-01', 'ADM', 1500.00, NULL, 1, 10),
  (7, 'Elena', 'Gil', 'elena.gil@hucha.es', '2022-04-11', 'ADM', 1350.00, NULL, 6, 10),
  (8, 'Raúl', 'Torres', 'raul.torres@hucha.es', '2023-10-30', 'DEV', 2600.00, NULL, 2, 30),
  (9, 'Sofía', 'Navarro', 'sofia.navarro@hucha.es', '2024-05-05', 'VEN', 2400.00, 0.05, 4, 20),
  (10, 'Diego', 'Molina', 'diego.molina@hucha.es', '2025-01-15', 'ADM', 1250.00, NULL, 6, NULL);
