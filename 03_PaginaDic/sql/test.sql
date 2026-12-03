CREATE DATABASE IF NOT EXISTS modelo_relacional;
USE modelo_relacional;

-- 1. TipoUsuario
CREATE TABLE TipoUsuario (
    Id_tUsuario INT AUTO_INCREMENT PRIMARY KEY,
    NombreTipoUsuario VARCHAR(100) NOT NULL,
    Value_3 VARCHAR(100) NULL
);

-- 2. Usuario
CREATE TABLE Usuario (
    Id_Usuario INT AUTO_INCREMENT PRIMARY KEY,
    nombre_Usuario VARCHAR(100) NOT NULL,
    contraseña VARCHAR(255) NOT NULL,
    correo VARCHAR(150) NOT NULL UNIQUE,
    telefono VARCHAR(30) NULL,
    img_Perfil VARCHAR(255) NULL,
    id_tipo_usuario INT NOT NULL,
    CONSTRAINT fk_usuario_tipousuario
        FOREIGN KEY (id_tipo_usuario) REFERENCES TipoUsuario(Id_tUsuario)
);

-- 3. Subtipos de Usuario
CREATE TABLE Moderadores (
    Id_Usuario INT PRIMARY KEY,
    n_moderador VARCHAR(50) NULL,
    Value_3 VARCHAR(100) NULL,
    CONSTRAINT fk_moderadores_usuario
        FOREIGN KEY (Id_Usuario) REFERENCES Usuario(Id_Usuario)
);

CREATE TABLE Administradores (
    Id_Usuario INT PRIMARY KEY,
    n_admin VARCHAR(50) NULL,
    Value_3 VARCHAR(100) NULL,
    CONSTRAINT fk_administradores_usuario
        FOREIGN KEY (Id_Usuario) REFERENCES Usuario(Id_Usuario)
);

CREATE TABLE SuperAdministrador (
    Id_Usuario INT PRIMARY KEY,
    n_sAdmin VARCHAR(50) NULL,
    CONSTRAINT fk_superadmin_usuario
        FOREIGN KEY (Id_Usuario) REFERENCES Usuario(Id_Usuario)
);

-- 4. Estudiantes
CREATE TABLE Estudiantes (
    Id_Estudiantes INT AUTO_INCREMENT PRIMARY KEY,
    Titulo VARCHAR(150) NOT NULL,
    Descripción TEXT NULL
);

-- 5. Comunicación y Gestión de Comunicación
CREATE TABLE Comunicacion (
    Id_tUsuario INT PRIMARY KEY,
    NombreTipoUsuario VARCHAR(100) NULL,
    Value_3 VARCHAR(100) NULL,
    CONSTRAINT fk_comunicacion_tipousuario
        FOREIGN KEY (Id_tUsuario) REFERENCES TipoUsuario(Id_tUsuario)
);

CREATE TABLE Comunicacion_Detalle (
    Id_Comunicacion INT AUTO_INCREMENT PRIMARY KEY,
    Titulo VARCHAR(150) NOT NULL,
    Descripción TEXT NULL,
    n_Redactor VARCHAR(100) NULL,
    id_tUsuarioComunicado INT NULL,
    CONSTRAINT fk_comdetalle_tipousuario
        FOREIGN KEY (id_tUsuarioComunicado) REFERENCES TipoUsuario(Id_tUsuario)
);

CREATE TABLE Gestion_Comunicacion (
    Id_tUsuario INT PRIMARY KEY,
    NombreTipoUsuario VARCHAR(100) NULL,
    Value_3 VARCHAR(100) NULL,
    CONSTRAINT fk_gestioncom_tipousuario
        FOREIGN KEY (Id_tUsuario) REFERENCES TipoUsuario(Id_tUsuario)
);

-- 6. Productos, Servicios y Caja
CREATE TABLE Productos (
    Id_Producto INT AUTO_INCREMENT PRIMARY KEY,
    NombreProducto VARCHAR(120) NOT NULL,
    Value_3 VARCHAR(100) NULL
);

CREATE TABLE Servicios (
    Id_Servicios INT AUTO_INCREMENT PRIMARY KEY,
    NombreServicios VARCHAR(120) NOT NULL,
    Value_3 VARCHAR(100) NULL
);

CREATE TABLE Caja (
    num_Caja INT AUTO_INCREMENT PRIMARY KEY,
    Nombre_Servicio VARCHAR(120) NULL,
    precio DECIMAL(10, 2) NOT NULL DEFAULT 0.00
);

-- 7. Ventas
CREATE TABLE Ventas (
    Id_ventas INT AUTO_INCREMENT PRIMARY KEY,
    NombreTipoUsuario VARCHAR(100) NULL,
    c_Ventas VARCHAR(100) NULL,
    id_tUsuario INT NULL,
    id_Servicio INT NULL,
    id_Producto INT NULL,
    num_Caja INT NULL,
    n_Producto VARCHAR(100) NULL,
    CONSTRAINT fk_ventas_tipousuario
        FOREIGN KEY (id_tUsuario) REFERENCES TipoUsuario(Id_tUsuario),
    CONSTRAINT fk_ventas_servicio
        FOREIGN KEY (id_Servicio) REFERENCES Servicios(Id_Servicios),
    CONSTRAINT fk_ventas_producto
        FOREIGN KEY (id_Producto) REFERENCES Productos(Id_Producto),
    CONSTRAINT fk_ventas_caja
        FOREIGN KEY (num_Caja) REFERENCES Caja(num_Caja)
);

-- ==========================================
-- DATOS DE PRUEBA (5 FILAS POR TABLA)
-- ==========================================

INSERT INTO TipoUsuario (NombreTipoUsuario, Value_3) VALUES
('SuperAdministrador', NULL),
('Administrador', NULL),
('Moderador', NULL),
('Estudiante', NULL),
('Cliente', NULL);

INSERT INTO Usuario (nombre_Usuario, contraseña, correo, telefono, img_Perfil, id_tipo_usuario) VALUES
('ana_sadmin', 'Admin1234!', 'ana.sadmin@ejemplo.com', '600111222', 'ana.png', 1),
('carlos_admin', 'ClaveAdmin2026', 'carlos.admin@ejemplo.com', '600222333', 'carlos.jpg', 2),
('lucia_mod', 'ModPass123', 'lucia.mod@ejemplo.com', '600333444', 'lucia.png', 3),
('mateo_est', 'Estudiar123', 'mateo.est@ejemplo.com', '600444555', NULL, 4),
('sofia_cli', 'Cliente2026', 'sofia.cli@ejemplo.com', '600555666', 'sofia.webp', 5);

INSERT INTO Estudiantes (Titulo, Descripción) VALUES
('Introducción a SQL', 'Curso básico de bases de datos relacionales'),
('Diseño de Sistemas', 'Arquitectura y modelado de datos'),
('Desarrollo Web', 'Fundamentos de aplicaciones web'),
('Seguridad Informática', 'Buenas prácticas y protección de datos'),
('Análisis de Datos', 'Consultas, reportes y métricas');

INSERT INTO Productos (NombreProducto, Value_3) VALUES
('Guía SQL Imprenta', NULL),
('Cuaderno Técnico', NULL),
('Licencia Software', NULL),
('Kit de Estudio', NULL),
('Manual de Referencia', NULL);

INSERT INTO Servicios (NombreServicios, Value_3) VALUES
('Tutoría Individual', NULL),
('Revisión de Proyecto', NULL),
('Soporte Técnico', NULL),
('Taller Práctico', NULL),
('Consultoría Inicial', NULL);

INSERT INTO Caja (Nombre_Servicio, precio) VALUES
('Tutoría Individual', 25.00),
('Revisión de Proyecto', 40.00),
('Soporte Técnico', 30.00),
('Taller Práctico', 50.00),
('Consultoría Inicial', 60.00);

INSERT INTO Ventas (NombreTipoUsuario, c_Ventas, id_tUsuario, id_Servicio, id_Producto, num_Caja, n_Producto) VALUES
('Cliente', 'V-001', 5, 1, 1, 1, 'Guía SQL Imprenta'),
('Estudiante', 'V-002', 4, 2, 2, 2, 'Cuaderno Técnico'),
('Cliente', 'V-003', 5, 3, 3, 3, 'Licencia Software'),
('Estudiante', 'V-004', 4, 4, 4, 4, 'Kit de Estudio'),
('Cliente', 'V-005', 5, 5, 5, 5, 'Manual de Referencia');