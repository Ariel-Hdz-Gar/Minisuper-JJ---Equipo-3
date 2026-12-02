-- --------------------------------------------------------
-- Host:                         127.0.0.1
-- Versión del servidor:         11.8.3-MariaDB - mariadb.org binary distribution
-- SO del servidor:              Win64
-- HeidiSQL Versión:             12.11.0.7065
-- --------------------------------------------------------

/*!40101 SET @OLD_CHARACTER_SET_CLIENT=@@CHARACTER_SET_CLIENT */;
/*!40101 SET NAMES utf8 */;
/*!50503 SET NAMES utf8mb4 */;
/*!40103 SET @OLD_TIME_ZONE=@@TIME_ZONE */;
/*!40103 SET TIME_ZONE='+00:00' */;
/*!40014 SET @OLD_FOREIGN_KEY_CHECKS=@@FOREIGN_KEY_CHECKS, FOREIGN_KEY_CHECKS=0 */;
/*!40101 SET @OLD_SQL_MODE=@@SQL_MODE, SQL_MODE='NO_AUTO_VALUE_ON_ZERO' */;
/*!40111 SET @OLD_SQL_NOTES=@@SQL_NOTES, SQL_NOTES=0 */;


-- Volcando estructura de base de datos para isw_db
CREATE DATABASE IF NOT EXISTS `isw_db` /*!40100 DEFAULT CHARACTER SET utf8mb4 COLLATE utf8mb4_uca1400_ai_ci */;
USE `isw_db`;

-- Volcando estructura para tabla isw_db.adeudos
CREATE TABLE IF NOT EXISTS `adeudos` (
  `Id_Adeudo` int(10) unsigned NOT NULL AUTO_INCREMENT,
  `Id_Ven` int(10) unsigned NOT NULL,
  `Id_Cli` int(10) unsigned NOT NULL,
  `Monto_Ad` int(10) unsigned DEFAULT NULL,
  `Fecha_Limite` date DEFAULT NULL,
  `Dias_Atraso` int(10) unsigned DEFAULT NULL,
  PRIMARY KEY (`Id_Adeudo`)
) ENGINE=InnoDB AUTO_INCREMENT=11 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_uca1400_ai_ci;

-- Volcando datos para la tabla isw_db.adeudos: ~2 rows (aproximadamente)
INSERT INTO `adeudos` (`Id_Adeudo`, `Id_Ven`, `Id_Cli`, `Monto_Ad`, `Fecha_Limite`, `Dias_Atraso`) VALUES
	(9, 31, 2, 60, '2026-05-31', 7),
	(10, 36, 6, 100, '2026-06-01', 0);

-- Volcando estructura para tabla isw_db.clientes
CREATE TABLE IF NOT EXISTS `clientes` (
  `Id_clientes` int(10) unsigned NOT NULL AUTO_INCREMENT,
  `Nombre_cliente` varchar(30) DEFAULT NULL,
  `Telefono_cliente` int(10) unsigned DEFAULT NULL,
  PRIMARY KEY (`Id_clientes`)
) ENGINE=InnoDB AUTO_INCREMENT=7 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_uca1400_ai_ci;

-- Volcando datos para la tabla isw_db.clientes: ~4 rows (aproximadamente)
INSERT INTO `clientes` (`Id_clientes`, `Nombre_cliente`, `Telefono_cliente`) VALUES
	(2, 'Juan', 1234567890),
	(4, 'Fel', 1234567890),
	(5, 'Vanessa', 3445667889),
	(6, 'Raul', 8661616);

-- Volcando estructura para tabla isw_db.detalle_ventas
CREATE TABLE IF NOT EXISTS `detalle_ventas` (
  `Id_detalles` int(10) unsigned NOT NULL AUTO_INCREMENT,
  `ID_Ventas` int(10) unsigned NOT NULL,
  `ID_Productos` int(10) unsigned NOT NULL,
  `Cantidad` int(10) unsigned DEFAULT NULL,
  `Precio_unitario` decimal(10,0) DEFAULT NULL,
  PRIMARY KEY (`Id_detalles`,`ID_Ventas`,`ID_Productos`)
) ENGINE=InnoDB AUTO_INCREMENT=63 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_uca1400_ai_ci;

-- Volcando datos para la tabla isw_db.detalle_ventas: ~8 rows (aproximadamente)
INSERT INTO `detalle_ventas` (`Id_detalles`, `ID_Ventas`, `ID_Productos`, `Cantidad`, `Precio_unitario`) VALUES
	(55, 31, 3, 1, 120),
	(56, 32, 3, 1, 120),
	(57, 33, 3, 1, 120),
	(58, 34, 2, 1, 100),
	(59, 35, 7, 1, 200),
	(60, 36, 3, 1, 120),
	(61, 37, 3, 1, 120),
	(62, 38, 7, 1, 200);

-- Volcando estructura para tabla isw_db.pago_clientes
CREATE TABLE IF NOT EXISTS `pago_clientes` (
  `Id_pago` int(10) unsigned NOT NULL AUTO_INCREMENT,
  `ID_ClientesP` int(10) unsigned NOT NULL,
  `Monto_Pagado` decimal(10,0) DEFAULT NULL,
  `Fecha_pago` date DEFAULT NULL,
  `Hora_pago` time DEFAULT NULL,
  PRIMARY KEY (`Id_pago`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_uca1400_ai_ci;

-- Volcando datos para la tabla isw_db.pago_clientes: ~0 rows (aproximadamente)

-- Volcando estructura para tabla isw_db.productos
CREATE TABLE IF NOT EXISTS `productos` (
  `Id_Productos` int(10) unsigned NOT NULL AUTO_INCREMENT,
  `ID_Proveedores` int(10) unsigned NOT NULL,
  `Nombre_Producto` varchar(30) DEFAULT NULL,
  `Precio_Compra` decimal(10,0) DEFAULT NULL,
  `Precio_Venta` decimal(10,0) DEFAULT NULL,
  `Stock` int(10) unsigned DEFAULT NULL,
  `Stock_Minimo` int(10) unsigned DEFAULT NULL,
  PRIMARY KEY (`Id_Productos`)
) ENGINE=InnoDB AUTO_INCREMENT=33 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_uca1400_ai_ci;

-- Volcando datos para la tabla isw_db.productos: ~3 rows (aproximadamente)
INSERT INTO `productos` (`Id_Productos`, `ID_Proveedores`, `Nombre_Producto`, `Precio_Compra`, `Precio_Venta`, `Stock`, `Stock_Minimo`) VALUES
	(1, 1, 'TestP', 100, 150, 7, 10),
	(2, 3, 'E', 100, 100, 11, 10),
	(3, 1, 'full', 100, 120, 26, 10),
	(7, 1, 'Foor', 100, 200, 18, 10);

-- Volcando estructura para tabla isw_db.proveedores
CREATE TABLE IF NOT EXISTS `proveedores` (
  `Id_proveedores` int(10) unsigned NOT NULL AUTO_INCREMENT,
  `Nombre_proveedor` varchar(20) DEFAULT NULL,
  PRIMARY KEY (`Id_proveedores`)
) ENGINE=InnoDB AUTO_INCREMENT=4 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_uca1400_ai_ci;

-- Volcando datos para la tabla isw_db.proveedores: ~2 rows (aproximadamente)
INSERT INTO `proveedores` (`Id_proveedores`, `Nombre_proveedor`) VALUES
	(1, 'Coca_Cola'),
	(2, 'Pepsi'),
	(3, 'Nvidia');

-- Volcando estructura para tabla isw_db.roles
CREATE TABLE IF NOT EXISTS `roles` (
  `Id_roles` int(10) unsigned NOT NULL AUTO_INCREMENT,
  `Nombre_Rol` varchar(20) DEFAULT NULL,
  PRIMARY KEY (`Id_roles`)
) ENGINE=InnoDB AUTO_INCREMENT=3 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_uca1400_ai_ci;

-- Volcando datos para la tabla isw_db.roles: ~2 rows (aproximadamente)
INSERT INTO `roles` (`Id_roles`, `Nombre_Rol`) VALUES
	(1, 'Dueño'),
	(2, 'Encargado');

-- Volcando estructura para tabla isw_db.usuarios
CREATE TABLE IF NOT EXISTS `usuarios` (
  `Id_Usuarios` int(11) NOT NULL AUTO_INCREMENT,
  `ID_Roles` int(10) unsigned NOT NULL,
  `Nombre_Completo` varchar(20) DEFAULT NULL,
  `Contraseña` varchar(10) DEFAULT NULL,
  PRIMARY KEY (`Id_Usuarios`)
) ENGINE=InnoDB AUTO_INCREMENT=19 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_uca1400_ai_ci;

-- Volcando datos para la tabla isw_db.usuarios: ~3 rows (aproximadamente)
INSERT INTO `usuarios` (`Id_Usuarios`, `ID_Roles`, `Nombre_Completo`, `Contraseña`) VALUES
	(1, 1, 'Test1', '123456'),
	(2, 2, 'Test2', '123456'),
	(17, 2, 'Test3', '123456'),
	(18, 2, 'Test4', '123456');

-- Volcando estructura para tabla isw_db.ventas
CREATE TABLE IF NOT EXISTS `ventas` (
  `Id_ventas` int(10) unsigned NOT NULL AUTO_INCREMENT,
  `ID_Clientes` int(10) unsigned NOT NULL,
  `Fecha_venta` date DEFAULT NULL,
  `Hora_venta` time DEFAULT NULL,
  `Metodo_pago` varchar(10) DEFAULT NULL,
  `Subtotal` decimal(10,0) DEFAULT NULL,
  `Total` decimal(10,0) DEFAULT NULL,
  `Monto_Recibido` decimal(10,0) DEFAULT NULL,
  `Cambio` decimal(10,0) DEFAULT NULL,
  `Tarjeta_ultimos4` int(4) DEFAULT NULL,
  PRIMARY KEY (`Id_ventas`)
) ENGINE=InnoDB AUTO_INCREMENT=39 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_uca1400_ai_ci;

-- Volcando datos para la tabla isw_db.ventas: ~6 rows (aproximadamente)
INSERT INTO `ventas` (`Id_ventas`, `ID_Clientes`, `Fecha_venta`, `Hora_venta`, `Metodo_pago`, `Subtotal`, `Total`, `Monto_Recibido`, `Cambio`, `Tarjeta_ultimos4`) VALUES
	(31, 2, '2024-12-03', '22:10:55', 'Credito', 120, 120, 60, 0, NULL),
	(34, 4, '2026-05-27', '11:29:31', 'Efectivo', 100, 100, 200, 100, NULL),
	(35, 2, '2026-05-27', '11:29:48', 'Tarjeta', 200, 200, 200, 0, NULL),
	(36, 6, '2026-05-27', '11:30:53', 'Credito', 120, 120, 20, 0, NULL),
	(37, 1, '2026-09-29', '10:30:23', 'Tarjeta', 120, 120, 120, 0, 3456),
	(38, 1, '2026-09-29', '11:28:38', 'Tarjeta', 200, 200, 200, 0, 4566);

/*!40103 SET TIME_ZONE=IFNULL(@OLD_TIME_ZONE, 'system') */;
/*!40101 SET SQL_MODE=IFNULL(@OLD_SQL_MODE, '') */;
/*!40014 SET FOREIGN_KEY_CHECKS=IFNULL(@OLD_FOREIGN_KEY_CHECKS, 1) */;
/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40111 SET SQL_NOTES=IFNULL(@OLD_SQL_NOTES, 1) */;
