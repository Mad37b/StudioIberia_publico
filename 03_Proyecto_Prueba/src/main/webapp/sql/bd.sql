Table tipousuario {
  Id_tUsuario int [pk, increment]
  NombreTipoUsuario varchar(100) [not null]
  Value_3 varchar(100)
}

Table usuario {
  Id_Usuario int [pk, increment]
  nombre_Usuario varchar(100) [not null]
  "contraseña" varchar(255) [not null]
  correo varchar(150) [not null, unique]
  telefono varchar(30)
  img_Perfil varchar(255)
  id_tipo_usuario int [not null, ref: > tipousuario.Id_tUsuario]
}

Table administradores {
  Id_Usuario int [pk, ref: > usuario.Id_Usuario]
  n_admin varchar(50)
  Value_3 varchar(100)
}

Table moderadores {
  Id_Usuario int [pk, ref: > usuario.Id_Usuario]
  n_moderador varchar(50)
  Value_3 varchar(100)
}

Table superadministrador {
  Id_Usuario int [pk, ref: > usuario.Id_Usuario]
  n_sAdmin varchar(50)
}

Table caja {
  num_Caja int [pk, increment]
  Nombre_Servicio varchar(120)
  precio decimal(10,2) [not null, default: 0.00]
}

Table productos {
  Id_Producto int [pk, increment]
  NombreProducto varchar(120) [not null]
  Value_3 varchar(100)
}

Table servicios {
  Id_Servicios int [pk, increment]
  NombreServicios varchar(120) [not null]
  Value_3 varchar(100)
}

Table comunicacion {
  Id_tUsuario int [pk, ref: > tipousuario.Id_tUsuario]
  NombreTipoUsuario varchar(100)
  Value_3 varchar(100)
}

Table comunicacion_detalle {
  Id_Comunicacion int [pk, increment]
  Titulo varchar(150) [not null]
  "Descripción" text
  n_Redactor varchar(100)
  id_tUsuarioComunicado int [ref: > tipousuario.Id_tUsuario]
}

Table estudiantes {
  Id_Estudiantes int [pk, increment]
  Titulo varchar(150) [not null]
  "Descripción" text
}

Table gestion_comunicacion {
  Id_tUsuario int [pk, ref: > tipousuario.Id_tUsuario]
  NombreTipoUsuario varchar(100)
  Value_3 varchar(100)
}

Table ventas {
  Id_ventas int [pk, increment]
  NombreTipoUsuario varchar(100)
  c_Ventas varchar(100)
  id_tUsuario int [ref: > tipousuario.Id_tUsuario]
  id_Servicio int [ref: > servicios.Id_Servicios]
  id_Producto int [ref: > productos.Id_Producto]
  num_Caja int [ref: > caja.num_Caja]
  n_Producto varchar(100)
}

/** Nuevo **/

CREATE TABLE formacion (
    Id_Formacion INT AUTO_INCREMENT PRIMARY KEY,
    Nombre VARCHAR(120) NOT NULL,
    Descripcion TEXT,
    Estado TINYINT(1) NOT NULL DEFAULT 1
);

CREATE TABLE ciclo (
    Id_Ciclo INT AUTO_INCREMENT PRIMARY KEY,
    Id_Formacion INT NOT NULL,
    Nombre VARCHAR(150) NOT NULL,
    Siglas VARCHAR(20) NOT NULL,
    Descripcion TEXT,
    Estado TINYINT(1) NOT NULL DEFAULT 1,
    FOREIGN KEY (Id_Formacion) REFERENCES formacion(Id_Formacion)
);

CREATE TABLE curso_academico (
    Id_CursoAcademico INT AUTO_INCREMENT PRIMARY KEY,
    Id_Ciclo INT NOT NULL,
    Nombre VARCHAR(20) NOT NULL,
    Fecha_Inicio DATE,
    Fecha_Fin DATE,
    Activo TINYINT(1) NOT NULL DEFAULT 0,
    FOREIGN KEY (Id_Ciclo) REFERENCES ciclo(Id_Ciclo),
    UNIQUE (Id_Ciclo, Nombre)
);

CREATE TABLE modulo (
    Id_Modulo INT AUTO_INCREMENT PRIMARY KEY,
    Id_Ciclo INT NOT NULL,
    Nombre VARCHAR(150) NOT NULL,
    Descripcion TEXT,
    Orden INT NOT NULL DEFAULT 0,
    Estado TINYINT(1) NOT NULL DEFAULT 1,
    FOREIGN KEY (Id_Ciclo) REFERENCES ciclo(Id_Ciclo)
);

CREATE TABLE tipocontenido (
    Id_TipoContenido INT AUTO_INCREMENT PRIMARY KEY,
    Nombre VARCHAR(80) NOT NULL,
    Descripcion VARCHAR(255)
);

CREATE TABLE contenido (
    Id_Contenido INT AUTO_INCREMENT PRIMARY KEY,
    Id_Modulo INT NOT NULL,
    Id_CursoAcademico INT NOT NULL,
    Id_TipoContenido INT NOT NULL,
    Titulo VARCHAR(180) NOT NULL,
    Descripcion TEXT,
    Cuerpo LONGTEXT,
    Orden INT NOT NULL DEFAULT 0,
    Publicado TINYINT(1) NOT NULL DEFAULT 0,
    Fecha_Creacion TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    FOREIGN KEY (Id_Modulo) REFERENCES modulo(Id_Modulo),
    FOREIGN KEY (Id_CursoAcademico) REFERENCES curso_academico(Id_CursoAcademico),
    FOREIGN KEY (Id_TipoContenido) REFERENCES tipocontenido(Id_TipoContenido)
);

/** Insertar datos **/

INSERT INTO formacion (Nombre, Descripcion)
VALUES (
    'Formación',
    'Área educativa de Studio Iberia dedicada al aprendizaje y refuerzo de formación profesional.'
);

INSERT INTO ciclo (Id_Formacion, Nombre, Siglas, Descripcion)
VALUES (
    1,
    'Desarrollo de Aplicaciones Web',
    'DAW',
    'Ciclo formativo de grado superior orientado al desarrollo de aplicaciones web.'
);

INSERT INTO curso_academico (Id_Ciclo, Nombre, Fecha_Inicio, Fecha_Fin, Activo)
VALUES (
    1,
    '2026-2027',
    '2026-09-01',
    '2027-06-30',
    1
);

INSERT INTO modulo (Id_Ciclo, Nombre, Descripcion, Orden)
VALUES (
    1,
    'Programación',
    'Aprendizaje de programación y desarrollo de aplicaciones utilizando Java.',
    1
);

INSERT INTO tipocontenido (Nombre, Descripcion)
VALUES
('Teoría', 'Explicaciones y apuntes sobre Java.'),
('Ejercicios', 'Ejercicios prácticos de programación Java.'),
('Código', 'Ejemplos y fragmentos de código Java.'),
('Recursos', 'Documentación y recursos complementarios de Java.');

