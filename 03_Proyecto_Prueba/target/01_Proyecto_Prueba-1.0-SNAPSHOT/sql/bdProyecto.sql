-- --------------------------------------------------------
-- Host:                         127.0.0.1
-- Versión del servidor:         10.4.32-MariaDB - mariadb.org binary distribution
-- SO del servidor:              Win64
-- HeidiSQL Versión:             12.22.0.7382
-- --------------------------------------------------------

/*!40101 SET @OLD_CHARACTER_SET_CLIENT=@@CHARACTER_SET_CLIENT */;
/*!40101 SET NAMES utf8 */;
/*!50503 SET NAMES utf8mb4 */;
/*!40103 SET @OLD_TIME_ZONE=@@TIME_ZONE */;
/*!40103 SET TIME_ZONE='+00:00' */;
/*!40014 SET @OLD_FOREIGN_KEY_CHECKS=@@FOREIGN_KEY_CHECKS, FOREIGN_KEY_CHECKS=0 */;
/*!40101 SET @OLD_SQL_MODE=@@SQL_MODE, SQL_MODE='NO_AUTO_VALUE_ON_ZERO' */;
/*!40111 SET @OLD_SQL_NOTES=@@SQL_NOTES, SQL_NOTES=0 */;

-- Volcando estructura para tabla proyectotfc.administradores
CREATE TABLE IF NOT EXISTS `administradores` (
  `Id_Usuario` int(11) NOT NULL,
  `n_admin` varchar(50) DEFAULT NULL,
  `Value_3` varchar(100) DEFAULT NULL,
  PRIMARY KEY (`Id_Usuario`),
  CONSTRAINT `fk_administradores_usuario` FOREIGN KEY (`Id_Usuario`) REFERENCES `usuario` (`Id_Usuario`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8 COLLATE=utf8_spanish_ci;

-- La exportación de datos fue deseleccionada.

-- Volcando estructura para tabla proyectotfc.caja
CREATE TABLE IF NOT EXISTS `caja` (
  `num_Caja` int(11) NOT NULL AUTO_INCREMENT,
  `Nombre_Servicio` varchar(120) DEFAULT NULL,
  `precio` decimal(10,2) NOT NULL DEFAULT 0.00,
  PRIMARY KEY (`num_Caja`)
) ENGINE=InnoDB AUTO_INCREMENT=6 DEFAULT CHARSET=utf8 COLLATE=utf8_spanish_ci;

-- La exportación de datos fue deseleccionada.

-- Volcando estructura para tabla proyectotfc.comunicacion
CREATE TABLE IF NOT EXISTS `comunicacion` (
  `Id_tUsuario` int(11) NOT NULL,
  `NombreTipoUsuario` varchar(100) DEFAULT NULL,
  `Value_3` varchar(100) DEFAULT NULL,
  PRIMARY KEY (`Id_tUsuario`),
  CONSTRAINT `fk_comunicacion_tipousuario` FOREIGN KEY (`Id_tUsuario`) REFERENCES `tipousuario` (`Id_tUsuario`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8 COLLATE=utf8_spanish_ci;

-- La exportación de datos fue deseleccionada.

-- Volcando estructura para tabla proyectotfc.comunicacion_detalle
CREATE TABLE IF NOT EXISTS `comunicacion_detalle` (
  `Id_Comunicacion` int(11) NOT NULL AUTO_INCREMENT,
  `Titulo` varchar(150) NOT NULL,
  `Descripción` text DEFAULT NULL,
  `n_Redactor` varchar(100) DEFAULT NULL,
  `id_tUsuarioComunicado` int(11) DEFAULT NULL,
  PRIMARY KEY (`Id_Comunicacion`),
  KEY `fk_comdetalle_tipousuario` (`id_tUsuarioComunicado`),
  CONSTRAINT `fk_comdetalle_tipousuario` FOREIGN KEY (`id_tUsuarioComunicado`) REFERENCES `tipousuario` (`Id_tUsuario`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8 COLLATE=utf8_spanish_ci;

-- La exportación de datos fue deseleccionada.

-- Volcando estructura para tabla proyectotfc.estudiantes
CREATE TABLE IF NOT EXISTS `estudiantes` (
  `Id_Estudiantes` int(11) NOT NULL AUTO_INCREMENT,
  `Titulo` varchar(150) NOT NULL,
  `Descripción` text DEFAULT NULL,
  PRIMARY KEY (`Id_Estudiantes`)
) ENGINE=InnoDB AUTO_INCREMENT=6 DEFAULT CHARSET=utf8 COLLATE=utf8_spanish_ci;

-- La exportación de datos fue deseleccionada.

-- Volcando estructura para tabla proyectotfc.gestion_comunicacion
CREATE TABLE IF NOT EXISTS `gestion_comunicacion` (
  `Id_tUsuario` int(11) NOT NULL,
  `NombreTipoUsuario` varchar(100) DEFAULT NULL,
  `Value_3` varchar(100) DEFAULT NULL,
  PRIMARY KEY (`Id_tUsuario`),
  CONSTRAINT `fk_gestioncom_tipousuario` FOREIGN KEY (`Id_tUsuario`) REFERENCES `tipousuario` (`Id_tUsuario`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8 COLLATE=utf8_spanish_ci;

-- La exportación de datos fue deseleccionada.

-- Volcando estructura para tabla proyectotfc.moderadores
CREATE TABLE IF NOT EXISTS `moderadores` (
  `Id_Usuario` int(11) NOT NULL,
  `n_moderador` varchar(50) DEFAULT NULL,
  `Value_3` varchar(100) DEFAULT NULL,
  PRIMARY KEY (`Id_Usuario`),
  CONSTRAINT `fk_moderadores_usuario` FOREIGN KEY (`Id_Usuario`) REFERENCES `usuario` (`Id_Usuario`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8 COLLATE=utf8_spanish_ci;

-- La exportación de datos fue deseleccionada.

-- Volcando estructura para tabla proyectotfc.productos
CREATE TABLE IF NOT EXISTS `productos` (
  `Id_Producto` int(11) NOT NULL AUTO_INCREMENT,
  `NombreProducto` varchar(120) NOT NULL,
  `Value_3` varchar(100) DEFAULT NULL,
  PRIMARY KEY (`Id_Producto`)
) ENGINE=InnoDB AUTO_INCREMENT=6 DEFAULT CHARSET=utf8 COLLATE=utf8_spanish_ci;

-- La exportación de datos fue deseleccionada.

-- Volcando estructura para tabla proyectotfc.servicios
CREATE TABLE IF NOT EXISTS `servicios` (
  `Id_Servicios` int(11) NOT NULL AUTO_INCREMENT,
  `NombreServicios` varchar(120) NOT NULL,
  `Value_3` varchar(100) DEFAULT NULL,
  PRIMARY KEY (`Id_Servicios`)
) ENGINE=InnoDB AUTO_INCREMENT=6 DEFAULT CHARSET=utf8 COLLATE=utf8_spanish_ci;

-- La exportación de datos fue deseleccionada.

-- Volcando estructura para tabla proyectotfc.superadministrador
CREATE TABLE IF NOT EXISTS `superadministrador` (
  `Id_Usuario` int(11) NOT NULL,
  `n_sAdmin` varchar(50) DEFAULT NULL,
  PRIMARY KEY (`Id_Usuario`),
  CONSTRAINT `fk_superadmin_usuario` FOREIGN KEY (`Id_Usuario`) REFERENCES `usuario` (`Id_Usuario`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8 COLLATE=utf8_spanish_ci;

-- La exportación de datos fue deseleccionada.

-- Volcando estructura para tabla proyectotfc.tipousuario
CREATE TABLE IF NOT EXISTS `tipousuario` (
  `Id_tUsuario` int(11) NOT NULL AUTO_INCREMENT,
  `NombreTipoUsuario` varchar(100) NOT NULL,
  `Value_3` varchar(100) DEFAULT NULL,
  PRIMARY KEY (`Id_tUsuario`)
) ENGINE=InnoDB AUTO_INCREMENT=6 DEFAULT CHARSET=utf8 COLLATE=utf8_spanish_ci;

-- La exportación de datos fue deseleccionada.

-- Volcando estructura para tabla proyectotfc.usuario
CREATE TABLE IF NOT EXISTS `usuario` (
  `Id_Usuario` int(11) NOT NULL AUTO_INCREMENT,
  `nombre_Usuario` varchar(100) NOT NULL,
  `contraseña` varchar(255) NOT NULL,
  `correo` varchar(150) NOT NULL,
  `telefono` varchar(30) DEFAULT NULL,
  `img_Perfil` varchar(255) DEFAULT NULL,
  `id_tipo_usuario` int(11) NOT NULL,
  PRIMARY KEY (`Id_Usuario`),
  UNIQUE KEY `correo` (`correo`),
  KEY `fk_usuario_tipousuario` (`id_tipo_usuario`),
  CONSTRAINT `fk_usuario_tipousuario` FOREIGN KEY (`id_tipo_usuario`) REFERENCES `tipousuario` (`Id_tUsuario`)
) ENGINE=InnoDB AUTO_INCREMENT=6 DEFAULT CHARSET=utf8 COLLATE=utf8_spanish_ci;

-- La exportación de datos fue deseleccionada.

-- Volcando estructura para tabla proyectotfc.ventas
CREATE TABLE IF NOT EXISTS `ventas` (
  `Id_ventas` int(11) NOT NULL AUTO_INCREMENT,
  `NombreTipoUsuario` varchar(100) DEFAULT NULL,
  `c_Ventas` varchar(100) DEFAULT NULL,
  `id_tUsuario` int(11) DEFAULT NULL,
  `id_Servicio` int(11) DEFAULT NULL,
  `id_Producto` int(11) DEFAULT NULL,
  `num_Caja` int(11) DEFAULT NULL,
  `n_Producto` varchar(100) DEFAULT NULL,
  PRIMARY KEY (`Id_ventas`),
  KEY `fk_ventas_tipousuario` (`id_tUsuario`),
  KEY `fk_ventas_servicio` (`id_Servicio`),
  KEY `fk_ventas_producto` (`id_Producto`),
  KEY `fk_ventas_caja` (`num_Caja`),
  CONSTRAINT `fk_ventas_caja` FOREIGN KEY (`num_Caja`) REFERENCES `caja` (`num_Caja`),
  CONSTRAINT `fk_ventas_producto` FOREIGN KEY (`id_Producto`) REFERENCES `productos` (`Id_Producto`),
  CONSTRAINT `fk_ventas_servicio` FOREIGN KEY (`id_Servicio`) REFERENCES `servicios` (`Id_Servicios`),
  CONSTRAINT `fk_ventas_tipousuario` FOREIGN KEY (`id_tUsuario`) REFERENCES `tipousuario` (`Id_tUsuario`)
) ENGINE=InnoDB AUTO_INCREMENT=6 DEFAULT CHARSET=utf8 COLLATE=utf8_spanish_ci;

-- La exportación de datos fue deseleccionada.

/*!40103 SET TIME_ZONE=IFNULL(@OLD_TIME_ZONE, 'system') */;
/*!40101 SET SQL_MODE=IFNULL(@OLD_SQL_MODE, '') */;
/*!40014 SET FOREIGN_KEY_CHECKS=IFNULL(@OLD_FOREIGN_KEY_CHECKS, 1) */;
/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40111 SET SQL_NOTES=IFNULL(@OLD_SQL_NOTES, 1) */;
