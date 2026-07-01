-- --------------------------------------------------------
-- Host:                         127.0.0.1
-- Versión del servidor:         11.4.5-MariaDB - mariadb.org binary distribution
-- SO del servidor:              Win64
-- HeidiSQL Versión:             12.10.0.7000
-- --------------------------------------------------------

/*!40101 SET @OLD_CHARACTER_SET_CLIENT=@@CHARACTER_SET_CLIENT */;
/*!40101 SET NAMES utf8 */;
/*!50503 SET NAMES utf8mb4 */;
/*!40103 SET @OLD_TIME_ZONE=@@TIME_ZONE */;
/*!40103 SET TIME_ZONE='+00:00' */;
/*!40014 SET @OLD_FOREIGN_KEY_CHECKS=@@FOREIGN_KEY_CHECKS, FOREIGN_KEY_CHECKS=0 */;
/*!40101 SET @OLD_SQL_MODE=@@SQL_MODE, SQL_MODE='NO_AUTO_VALUE_ON_ZERO' */;
/*!40111 SET @OLD_SQL_NOTES=@@SQL_NOTES, SQL_NOTES=0 */;

-- Volcando datos para la tabla daw.categorias: ~2 rows (aproximadamente)
INSERT INTO `categorias` (`codigo`, `descripcion`) VALUES
	(1, 'Collares'),
	(2, 'Pulseras'),
	(3, 'Charms');

-- Volcando datos para la tabla daw.detalle: ~7 rows (aproximadamente)
INSERT INTO `detalle` (`codigo_pedido`, `codigo_producto`, `unidades`, `precio_unitario`) VALUES
	(9, 1, 1, 20.00),
	(9, 2, 1, 15.00),
	(10, 1, 2, 20.00),
	(10, 3, 1, 10.00),
	(10, 4, 1, 18.00),
	(10, 5, 1, 25.00),
	(11, 5, 1, 25.00);

-- Volcando datos para la tabla daw.estados: ~4 rows (aproximadamente)
INSERT INTO `estados` (`codigo`, `descripcion`) VALUES
	(1, 'Pendiente'),
	(2, 'Enviado'),
	(3, 'Entregado'),
	(4, 'Cancelado');

-- Volcando datos para la tabla daw.pedidos: ~3 rows (aproximadamente)
INSERT INTO `pedidos` (`codigo`, `persona`, `fecha`, `importe`, `estado`) VALUES
	(9, 2, '2025-05-02', 37.50, 1),
	(10, 2, '2025-05-02', 95.50, 4),
	(11, 2, '2025-05-03', 27.50, 1);

-- Volcando datos para la tabla daw.productos: ~16 rows (aproximadamente)
INSERT INTO `productos` (`codigo`, `descripcion`, `precio`, `existencias`, `imagen`, `categoria`) VALUES
	(1, 'Collar loop', 20.00, 27, 'Collar1.png', 1),
	(2, 'Pulsera Eslabones ', 15.00, 19, 'Pulsera1.png', 2),
	(3, 'Charm Corazon', 10.00, 14, 'CharmCorazon.png', 3),
	(4, 'Pulsera de perlas y eslabones', 18.00, 17, 'Pulsera2.png', 2),
	(5, 'Collar dots', 25.00, 0, 'Collar2.png', 1),
	(6, 'Charm letra XL ', 14.00, 11, 'CharmLetra.png', 3),
	(7, 'Charm flor', 12.00, 15, 'CharmFlor.png', 3),
	(8, 'Collar Perlas', 25.00, 20, 'CollarPerla.png', 1),
	(9, 'Collar Plano', 20.00, 20, 'CollarPlano.png', 1),
	(10, 'Collar Plateado', 20.00, 20, 'Collarplateado.png', 1),
	(11, 'Pulsera Plana', 15.00, 20, 'PulseraPlana.png', 2),
	(12, 'Pulsera Dots', 15.00, 20, 'PulseraDots.png', 2),
	(13, 'Charm Perro', 12.00, 20, 'CharmPerro.png', 3),
	(14, 'Charm Chili', 12.00, 20, 'CharmChili.png', 3),
	(15, 'Charm Arbol Plateado', 14.00, 20, 'CharmArbol.png', 3),
	(16, 'Charm Pascua', 14.00, 20, 'CharmPascua.png', 3);

-- Volcando datos para la tabla daw.tarjetas: ~9 rows (aproximadamente)
INSERT INTO `tarjetas` (`id`, `codigo_usuario`, `numero_tarjeta`, `nombre_titular`) VALUES
	(1, 2, '123456789123', 'shanaya'),
	(2, 2, '123456789123', 'shanaya'),
	(3, 2, '123456789123', 'shanaya'),
	(4, 2, '123456789123', 'shanaya'),
	(5, 2, '123456789123', 'shanaya'),
	(6, 2, '123456789123', 'shanaya'),
	(7, 2, '123456789123', 'shanaya'),
	(8, 2, '123456789123', 'shanaya'),
	(9, 2, '123456789123', 'shanaya'),
	(10, 2, '123456789123', 'shanaya'),
	(11, 2, '4584156854142363', 'shanaya');

-- Volcando datos para la tabla daw.usuarios: ~2 rows (aproximadamente)
INSERT INTO `usuarios` (`codigo`, `usuario`, `clave`, `activo`, `admin`, `nombre`, `apellidos`, `domicilio`, `poblacion`, `provincia`, `cp`, `telefono`) VALUES
	(1, 'shanaya', '1234', 1, 0, 'Shanaya', 'Mohanani', NULL, 'Puerto de la Cruz', 'Santa Cruz de Tenerife', '38400', '662533697'),
	(2, 'shana', '0000', 1, 0, 'shanaya', 'Mohanani Lalchandani', 'Avenida Tarongers', 'Valencia', 'Valencia', '46022', '662533697'),
	(3, 'msonso', '0000', 1, 0, 'Maria', 'Gonzalez', '', '', '', '', '');

/*!40103 SET TIME_ZONE=IFNULL(@OLD_TIME_ZONE, 'system') */;
/*!40101 SET SQL_MODE=IFNULL(@OLD_SQL_MODE, '') */;
/*!40014 SET FOREIGN_KEY_CHECKS=IFNULL(@OLD_FOREIGN_KEY_CHECKS, 1) */;
/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40111 SET SQL_NOTES=IFNULL(@OLD_SQL_NOTES, 1) */;
