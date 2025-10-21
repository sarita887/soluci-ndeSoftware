-- 1️⃣ CREACIÓN DE LA BASE DE DATOS
CREATE DATABASE IF NOT EXISTS techsolutions;
USE techsolutions;

-- Tabla: Departamentos
CREATE TABLE IF NOT EXISTS Departamentos (
    id_departamento INT AUTO_INCREMENT PRIMARY KEY,
    nombre VARCHAR(100) NOT NULL,
    ubicacion VARCHAR(100)
);

-- Tabla: Cargos
CREATE TABLE IF NOT EXISTS Cargos (
    id_cargo INT AUTO_INCREMENT PRIMARY KEY,
    nombre VARCHAR(100) NOT NULL,
    salario_base DECIMAL(10,2) NOT NULL,
    descripcion TEXT
);

-- Tabla: Empleados
CREATE TABLE IF NOT EXISTS Empleados (
    id_empleado INT AUTO_INCREMENT PRIMARY KEY,
    nombres VARCHAR(100) NOT NULL,
    apellidos VARCHAR(100) NOT NULL,
    genero ENUM('M','F','Otro') NOT NULL,
    fecha_nacimiento DATE NOT NULL,
    correo VARCHAR(150) UNIQUE,
    fecha_contratacion DATE NOT NULL,
    id_departamento INT,
    id_cargo INT,
    FOREIGN KEY (id_departamento) REFERENCES Departamentos(id_departamento),
    FOREIGN KEY (id_cargo) REFERENCES Cargos(id_cargo)
);

-- Tabla: Proyectos
CREATE TABLE IF NOT EXISTS Proyectos (
    id_proyecto INT AUTO_INCREMENT PRIMARY KEY,
    nombre VARCHAR(100) NOT NULL,
    descripcion TEXT,
    fecha_inicio DATE,
    fecha_fin DATE
);

-- Tabla intermedia: Empleado_Proyecto (relación N:M)
CREATE TABLE IF NOT EXISTS Empleado_Proyecto (
    id_empleado INT,
    id_proyecto INT,
    fecha_asignacion DATE,
    PRIMARY KEY (id_empleado, id_proyecto),
    FOREIGN KEY (id_empleado) REFERENCES Empleados(id_empleado),
    FOREIGN KEY (id_proyecto) REFERENCES Proyectos(id_proyecto)
);

-- Tabla: Pagos (mensuales)
CREATE TABLE IF NOT EXISTS Pagos (
    id_pago INT AUTO_INCREMENT PRIMARY KEY,
    id_empleado INT,
    año YEAR(4),
    periodo VARCHAR(15),
    salario DECIMAL(10,2),
    fecha_pago DATE,
    FOREIGN KEY (id_empleado) REFERENCES Empleados(id_empleado)
);

-- Departamentos
INSERT INTO Departamentos (nombre, ubicacion) VALUES
('TI', 'Bogotá'),
('Marketing', 'Medellín'),
('Recursos Humanos', 'Cali'),
('Finanzas', 'Barranquilla'),
('Operaciones', 'Bucaramanga');

-- Cargos
INSERT INTO Cargos (nombre, salario_base, descripcion) VALUES
('Desarrollador', 5000, 'Programador Backend'),
('Diseñador UX', 4500, 'Diseño de interfaces'),
('Gerente', 8000, 'Lidera el equipo de trabajo'),
('Analista', 4800, 'Analiza requerimientos de sistemas'),
('Asistente', 3000, 'Apoyo administrativo');

-- Empleados
INSERT INTO Empleados (nombres, apellidos, genero, fecha_nacimiento, correo, fecha_contratacion, id_departamento, id_cargo) VALUES
('Laura', 'Martinez', 'F', '1995-04-12', 'laura@techsolutions.com', '2021-05-10', 1, 1),
('Carlos', 'Mendez', 'M', '1988-02-20', 'carlos@techsolutions.com', '2019-07-15', 2, 2),
('Valentina', 'Morales', 'F', '1992-11-08', 'valentina@techsolutions.com', '2020-03-01', 1, 3),
('Santiago', 'Lopez', 'M', '1990-09-30', 'santiago@techsolutions.com', '2022-01-20', 3, 4),
('Maria', 'Mora', 'F', '1999-06-25', 'maria@techsolutions.com', '2023-08-05', 4, 5);

-- Proyectos
INSERT INTO Proyectos (nombre, descripcion, fecha_inicio, fecha_fin) VALUES
('Sistema ERP', 'Desarrollo de sistema interno', '2023-01-01', '2023-12-31'),
('App Movil', 'Aplicación Android e iOS', '2023-03-01', '2023-09-30'),
('Portal Web', 'Rediseño del sitio institucional', '2024-01-10', '2024-07-10');

-- Relación Empleado_Proyecto
INSERT INTO Empleado_Proyecto (id_empleado, id_proyecto, fecha_asignacion) VALUES
(1,1,'2023-01-10'),
(2,2,'2023-03-05'),
(3,1,'2023-02-15'),
(4,3,'2024-01-12'),
(5,2,'2023-05-01');

-- Pagos mensuales
INSERT INTO Pagos (id_empleado, año, periodo, salario, fecha_pago) VALUES
(1, 2024, 'Enero', 5000, '2024-01-31'),
(1, 2024, 'Febrero', 5000, '2024-02-29'),
(2, 2024, 'Enero', 4500, '2024-01-31'),
(3, 2024, 'Febrero', 8000, '2024-02-29'),
(4, 2024, 'Marzo', 4800, '2024-03-30'),
(5, 2024, 'Abril', 3000, '2024-04-30');


-- 1. Listar todos los empleados
SELECT * FROM Empleados;

-- 2. Mostrar nombres y correos de empleados
SELECT nombres, correo FROM Empleados;

-- 3. WHERE con igualdad: Empleados del departamento de TI (id=1)
SELECT * FROM Empleados WHERE id_departamento = 1;

-- 4. WHERE con AND: Empleadas mujeres del departamento de TI
SELECT * FROM Empleados WHERE genero='F' AND id_departamento=1;

-- 5. WHERE con OR: Empleados de TI o Marketing
SELECT * FROM Empleados WHERE id_departamento = 1 OR id_departamento = 2;

-- 6. LIKE con %: Empleados cuyo apellido empieza con 'M'
SELECT * FROM Empleados WHERE apellidos LIKE 'M%';

-- 7. BETWEEN: Empleados contratados entre 2020 y 2022
SELECT * FROM Empleados WHERE fecha_contratacion BETWEEN '2020-01-01' AND '2022-12-31';

-- 8. Mayor que: Cargos con salario base mayor a 4000
SELECT * FROM Cargos WHERE salario_base > 4000;

-- 9. Menor que: Empleados nacidos después de 1990
SELECT * FROM Empleados WHERE fecha_nacimiento > '1990-01-01';

-- 10. Combinación de condiciones: Empleados con LIKE y AND
SELECT * FROM Empleados WHERE apellidos LIKE '%M%' AND id_departamento=1;

