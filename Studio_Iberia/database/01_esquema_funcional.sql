-- Studio Iberia - esquema mínimo funcional para una instalación limpia.
-- Ejecutar en MySQL/MariaDB antes de importar el temario Java.
CREATE DATABASE IF NOT EXISTS proyectotfc COLLATE utf8_spanish_ci;
USE proyectotfc;

CREATE TABLE IF NOT EXISTS tipousuario (
    Id_tUsuario INT NOT NULL AUTO_INCREMENT PRIMARY KEY,
    NombreTipoUsuario VARCHAR(100) NOT NULL UNIQUE
);

INSERT INTO tipousuario (Id_tUsuario, NombreTipoUsuario) VALUES
(1, 'SuperAdministrador'), (2, 'Administrador'), (3, 'Moderador'),
(4, 'Estudiante'), (5, 'Cliente')
ON DUPLICATE KEY UPDATE NombreTipoUsuario = VALUES(NombreTipoUsuario);

CREATE TABLE IF NOT EXISTS usuario (
    Id_Usuario INT NOT NULL AUTO_INCREMENT PRIMARY KEY,
    nombre_Usuario VARCHAR(100) NOT NULL,
    contraseña VARCHAR(255) NOT NULL,
    correo VARCHAR(150) NOT NULL UNIQUE,
    telefono VARCHAR(30) NULL,
    img_Perfil VARCHAR(255) NULL,
    id_tipo_usuario INT NOT NULL,
    fecha_registro DATETIME NOT NULL DEFAULT CURRENT_TIMESTAMP,
    CONSTRAINT fk_usuario_tipousuario FOREIGN KEY (id_tipo_usuario) REFERENCES tipousuario (Id_tUsuario)
);

CREATE TABLE IF NOT EXISTS formacion (
    Id_Formacion INT NOT NULL AUTO_INCREMENT PRIMARY KEY,
    Nombre VARCHAR(120) NOT NULL,
    Descripcion TEXT NULL,
    Estado TINYINT(1) NOT NULL DEFAULT 1
);

CREATE TABLE IF NOT EXISTS ciclo (
    Id_Ciclo INT NOT NULL AUTO_INCREMENT PRIMARY KEY,
    Id_Formacion INT NOT NULL,
    Nombre VARCHAR(150) NOT NULL,
    Siglas VARCHAR(20) NOT NULL,
    Descripcion TEXT NULL,
    Estado TINYINT(1) NOT NULL DEFAULT 1,
    CONSTRAINT fk_ciclo_formacion FOREIGN KEY (Id_Formacion) REFERENCES formacion (Id_Formacion)
);

CREATE TABLE IF NOT EXISTS curso_academico (
    Id_CursoAcademico INT NOT NULL AUTO_INCREMENT PRIMARY KEY,
    Id_Ciclo INT NOT NULL,
    Nombre VARCHAR(20) NOT NULL,
    Fecha_Inicio DATE NULL,
    Fecha_Fin DATE NULL,
    Activo TINYINT(1) NOT NULL DEFAULT 0,
    UNIQUE KEY uk_curso_ciclo_nombre (Id_Ciclo, Nombre),
    CONSTRAINT fk_curso_ciclo FOREIGN KEY (Id_Ciclo) REFERENCES ciclo (Id_Ciclo)
);

CREATE TABLE IF NOT EXISTS modulo (
    Id_Modulo INT NOT NULL AUTO_INCREMENT PRIMARY KEY,
    Id_Ciclo INT NOT NULL,
    Nombre VARCHAR(150) NOT NULL,
    Descripcion TEXT NULL,
    Orden INT NOT NULL DEFAULT 0,
    Estado TINYINT(1) NOT NULL DEFAULT 1,
    CONSTRAINT fk_modulo_ciclo FOREIGN KEY (Id_Ciclo) REFERENCES ciclo (Id_Ciclo)
);

CREATE TABLE IF NOT EXISTS tipocontenido (
    Id_TipoContenido INT NOT NULL AUTO_INCREMENT PRIMARY KEY,
    Nombre VARCHAR(80) NOT NULL,
    Descripcion VARCHAR(255) NULL
);

CREATE TABLE IF NOT EXISTS contenido (
    Id_Contenido INT NOT NULL AUTO_INCREMENT PRIMARY KEY,
    Id_Modulo INT NOT NULL,
    Id_CursoAcademico INT NOT NULL,
    Id_TipoContenido INT NOT NULL,
    Titulo VARCHAR(180) NOT NULL,
    Descripcion TEXT NULL,
    Cuerpo LONGTEXT NULL,
    Orden INT NOT NULL DEFAULT 0,
    Publicado TINYINT(1) NOT NULL DEFAULT 0,
    Fecha_Creacion TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP,
    KEY idx_contenido_modulo_curso (Id_Modulo, Id_CursoAcademico, Publicado),
    CONSTRAINT fk_contenido_modulo FOREIGN KEY (Id_Modulo) REFERENCES modulo (Id_Modulo),
    CONSTRAINT fk_contenido_curso FOREIGN KEY (Id_CursoAcademico) REFERENCES curso_academico (Id_CursoAcademico),
    CONSTRAINT fk_contenido_tipo FOREIGN KEY (Id_TipoContenido) REFERENCES tipocontenido (Id_TipoContenido)
);

CREATE TABLE IF NOT EXISTS matriculas (
    Id_Matricula INT NOT NULL AUTO_INCREMENT PRIMARY KEY,
    Id_Usuario INT NOT NULL,
    Id_CursoAcademico INT NOT NULL,
    Fecha_Matricula DATETIME NOT NULL DEFAULT CURRENT_TIMESTAMP,
    Estado TINYINT(1) NOT NULL DEFAULT 1,
    UNIQUE KEY uk_usuario_curso (Id_Usuario, Id_CursoAcademico),
    CONSTRAINT fk_matricula_usuario FOREIGN KEY (Id_Usuario) REFERENCES usuario (Id_Usuario),
    CONSTRAINT fk_matricula_curso FOREIGN KEY (Id_CursoAcademico) REFERENCES curso_academico (Id_CursoAcademico)
);

CREATE TABLE IF NOT EXISTS progreso (
    Id_Progreso INT NOT NULL AUTO_INCREMENT PRIMARY KEY,
    Id_Usuario INT NOT NULL,
    Id_Contenido INT NOT NULL,
    Estado TINYINT(1) NOT NULL DEFAULT 0,
    Fecha_Inicio DATETIME NULL,
    Fecha_Completado DATETIME NULL,
    UNIQUE KEY uk_usuario_contenido (Id_Usuario, Id_Contenido),
    KEY idx_progreso_usuario (Id_Usuario),
    CONSTRAINT fk_progreso_usuario FOREIGN KEY (Id_Usuario) REFERENCES usuario (Id_Usuario),
    CONSTRAINT fk_progreso_contenido FOREIGN KEY (Id_Contenido) REFERENCES contenido (Id_Contenido)
);

INSERT INTO formacion (Nombre, Descripcion)
SELECT 'Formación', 'Área educativa de Studio Iberia.'
WHERE NOT EXISTS (SELECT 1 FROM formacion WHERE Nombre = 'Formación');

INSERT INTO ciclo (Id_Formacion, Nombre, Siglas, Descripcion)
SELECT f.Id_Formacion, 'Desarrollo de Aplicaciones Web', 'DAW', 'Ciclo formativo de grado superior.'
FROM formacion f WHERE f.Nombre = 'Formación'
AND NOT EXISTS (SELECT 1 FROM ciclo WHERE Siglas = 'DAW');

INSERT INTO curso_academico (Id_Ciclo, Nombre, Fecha_Inicio, Fecha_Fin, Activo)
SELECT c.Id_Ciclo, '2026-2027', '2026-09-01', '2027-06-30', 1
FROM ciclo c WHERE c.Siglas = 'DAW'
AND NOT EXISTS (SELECT 1 FROM curso_academico ca WHERE ca.Id_Ciclo = c.Id_Ciclo AND ca.Nombre = '2026-2027');

INSERT INTO modulo (Id_Ciclo, Nombre, Descripcion, Orden, Estado)
SELECT c.Id_Ciclo, 'Programación', 'Programación y desarrollo con Java.', 1, 1
FROM ciclo c WHERE c.Siglas = 'DAW'
AND NOT EXISTS (SELECT 1 FROM modulo m WHERE m.Id_Ciclo = c.Id_Ciclo AND m.Nombre = 'Programación');

INSERT INTO tipocontenido (Nombre, Descripcion)
SELECT 'Teoría', 'Apuntes y material teórico.'
WHERE NOT EXISTS (SELECT 1 FROM tipocontenido WHERE Nombre = 'Teoría');
INSERT INTO tipocontenido (Nombre, Descripcion)
SELECT 'Ejercicios', 'Actividades prácticas.'
WHERE NOT EXISTS (SELECT 1 FROM tipocontenido WHERE Nombre = 'Ejercicios');
INSERT INTO tipocontenido (Nombre, Descripcion)
SELECT 'Código', 'Ejemplos de código.'
WHERE NOT EXISTS (SELECT 1 FROM tipocontenido WHERE Nombre = 'Código');
INSERT INTO tipocontenido (Nombre, Descripcion)
SELECT 'Recursos', 'Documentación y recursos complementarios.'
WHERE NOT EXISTS (SELECT 1 FROM tipocontenido WHERE Nombre = 'Recursos');
