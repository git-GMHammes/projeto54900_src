/*!40101 SET @OLD_CHARACTER_SET_CLIENT=@@CHARACTER_SET_CLIENT */;
/*!40101 SET NAMES utf8 */;
/*!50503 SET NAMES utf8mb4 */;
/*!40103 SET @OLD_TIME_ZONE=@@TIME_ZONE */;
/*!40103 SET TIME_ZONE='+00:00' */;
/*!40014 SET @OLD_FOREIGN_KEY_CHECKS=@@FOREIGN_KEY_CHECKS, FOREIGN_KEY_CHECKS=0 */;
/*!40101 SET @OLD_SQL_MODE=@@SQL_MODE, SQL_MODE='NO_AUTO_VALUE_ON_ZERO' */;
/*!40111 SET @OLD_SQL_NOTES=@@SQL_NOTES, SQL_NOTES=0 */;

DELETE FROM `location_types`;
INSERT INTO `location_types` (`id`, `code`, `name`, `icon`, `sort_order`, `status`, `created_at`, `updated_at`, `deleted_at`) VALUES
	(1, 'galaxy', 'Galáxia', NULL, 10, 'active', '2026-10-18 02:22:06', '2026-10-18 02:22:06', NULL),
	(2, 'planet', 'Planeta', NULL, 20, 'active', '2026-10-18 02:22:06', '2026-10-18 02:22:06', NULL),
	(3, 'continent', 'Continente', NULL, 30, 'active', '2026-10-18 02:37:37', '2026-10-18 02:37:37', NULL),
	(4, 'country', 'País', NULL, 40, 'active', '2026-10-18 02:22:06', '2026-10-18 02:37:37', NULL),
	(5, 'state', 'Estado', NULL, 50, 'active', '2026-10-18 02:22:06', '2026-10-18 02:37:37', NULL),
	(6, 'city', 'Município', NULL, 60, 'active', '2026-10-18 02:22:06', '2026-10-18 02:37:37', NULL),
	(7, 'district', 'Bairro', NULL, 70, 'active', '2026-10-18 02:22:06', '2026-10-18 02:37:37', NULL),
	(8, 'street', 'Rua', NULL, 80, 'active', '2026-10-18 02:22:06', '2026-10-18 02:37:37', NULL),
	(9, 'number', 'Número', NULL, 90, 'active', '2026-10-18 02:22:06', '2026-10-18 02:37:37', NULL),
	(10, 'condominium', 'Condomínio', NULL, 100, 'active', '2026-10-18 02:37:37', '2026-10-18 02:37:37', NULL),
	(11, 'building', 'Prédio', NULL, 110, 'active', '2026-10-18 02:22:06', '2026-10-18 02:37:37', NULL),
	(12, 'warehouse', 'Galpão', NULL, 120, 'active', '2026-10-18 02:22:06', '2026-10-18 02:37:37', NULL),
	(13, 'garage', 'Garagem', NULL, 130, 'active', '2026-10-18 02:22:06', '2026-10-18 02:37:37', NULL),
	(14, 'floor', 'Andar', NULL, 140, 'active', '2026-10-18 02:22:06', '2026-10-18 02:37:37', NULL),
	(15, 'aisle', 'Corredor', NULL, 150, 'active', '2026-10-18 02:22:06', '2026-10-18 02:37:37', NULL),
	(16, 'room', 'Cômodo', NULL, 160, 'active', '2026-10-18 02:22:06', '2026-10-18 02:37:37', NULL),
	(17, 'vehicle', 'Veículo', NULL, 170, 'active', '2026-10-18 02:37:37', '2026-10-18 02:37:37', NULL),
	(18, 'cabinet', 'Armário', NULL, 180, 'active', '2026-10-18 02:37:37', '2026-10-18 02:37:37', NULL),
	(19, 'shelf', 'Prateleira', NULL, 190, 'active', '2026-10-18 02:22:06', '2026-10-18 02:37:37', NULL),
	(20, 'pallet', 'Palete', NULL, 200, 'active', '2026-10-18 02:37:37', '2026-10-18 02:37:37', NULL),
	(21, 'tank', 'Tanque', NULL, 210, 'active', '2026-10-18 02:37:37', '2026-10-18 02:37:37', NULL),
	(22, 'barrel', 'Barril', NULL, 220, 'active', '2026-10-18 02:37:37', '2026-10-18 02:37:37', NULL),
	(23, 'drawer', 'Gaveta', NULL, 230, 'active', '2026-10-18 02:37:37', '2026-10-18 02:37:37', NULL),
	(24, 'crate', 'Caixote', NULL, 240, 'active', '2026-10-18 02:37:37', '2026-10-18 02:37:37', NULL),
	(25, 'bag', 'Saco', NULL, 250, 'active', '2026-10-18 02:37:37', '2026-10-18 02:37:37', NULL),
	(26, 'box', 'Caixa', NULL, 260, 'active', '2026-10-18 02:22:06', '2026-10-18 02:37:37', NULL),
	(27, 'folder', 'Pasta', NULL, 270, 'active', '2026-10-18 02:22:06', '2026-10-18 02:37:37', NULL),
	(28, 'envelope', 'Envelope', NULL, 280, 'active', '2026-10-18 02:37:37', '2026-10-18 02:37:37', NULL),
	(29, 'bottle', 'Garrafa', NULL, 290, 'active', '2026-10-18 02:37:37', '2026-10-18 02:37:37', NULL),
	(30, 'can', 'Lata', NULL, 300, 'active', '2026-10-18 02:37:37', '2026-10-18 02:37:37', NULL),
	(31, 'jar', 'Pote', NULL, 310, 'active', '2026-10-18 02:37:37', '2026-10-18 02:37:37', NULL),
	(32, 'flask', 'Frasco', NULL, 320, 'active', '2026-10-18 02:37:37', '2026-10-18 02:37:37', NULL);

/*!40103 SET TIME_ZONE=IFNULL(@OLD_TIME_ZONE, 'system') */;
/*!40101 SET SQL_MODE=IFNULL(@OLD_SQL_MODE, '') */;
/*!40014 SET FOREIGN_KEY_CHECKS=IFNULL(@OLD_FOREIGN_KEY_CHECKS, 1) */;
/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40111 SET SQL_NOTES=IFNULL(@OLD_SQL_NOTES, 1) */;
