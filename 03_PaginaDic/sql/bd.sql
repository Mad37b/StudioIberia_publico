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