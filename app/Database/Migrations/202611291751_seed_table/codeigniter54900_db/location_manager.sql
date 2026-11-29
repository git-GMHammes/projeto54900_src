/*!40101 SET @OLD_CHARACTER_SET_CLIENT=@@CHARACTER_SET_CLIENT */;
/*!40101 SET NAMES utf8 */;
/*!50503 SET NAMES utf8mb4 */;
/*!40103 SET @OLD_TIME_ZONE=@@TIME_ZONE */;
/*!40103 SET TIME_ZONE='+00:00' */;
/*!40014 SET @OLD_FOREIGN_KEY_CHECKS=@@FOREIGN_KEY_CHECKS, FOREIGN_KEY_CHECKS=0 */;
/*!40101 SET @OLD_SQL_MODE=@@SQL_MODE, SQL_MODE='NO_AUTO_VALUE_ON_ZERO' */;
/*!40111 SET @OLD_SQL_NOTES=@@SQL_NOTES, SQL_NOTES=0 */;

DELETE FROM `location_manager`;
INSERT INTO `location_manager` (`id`, `company_id`, `parent_id`, `location_type_id`, `name`, `code`, `description`, `latitude`, `longitude`, `sort_order`, `roles`, `status`, `created_at`, `updated_at`, `deleted_at`) VALUES
	(13, 1, NULL, 3, 'America do Sul', 'america-do-sul-YB75', NULL, NULL, NULL, 1, '["guest", "user", "admin"]', 'active', '2026-10-18 11:54:11', '2026-10-18 11:54:11', NULL),
	(14, 1, 13, 4, 'Brasil', 'brasil-IL89', NULL, NULL, NULL, 2, '["guest", "user", "admin"]', 'active', '2026-10-18 11:54:41', '2026-10-18 11:54:41', NULL),
	(15, 1, 14, 5, 'Rio de Janeiro - RJ', 'rio-de-janeiro-rj-ZN82', NULL, NULL, NULL, 3, '["guest", "user", "admin"]', 'active', '2026-10-18 11:56:01', '2026-10-18 11:56:01', NULL),
	(16, 1, 15, 6, 'Rio de Janeiro - Capital', 'rio-de-janeiro-capital-ZK70', NULL, NULL, NULL, 4, '["guest", "user", "admin"]', 'active', '2026-10-18 11:58:07', '2026-10-18 11:58:07', NULL),
	(17, 1, 16, 8, 'Rua Soldado Deniz de Matos', 'rua-soldado-deniz-de-matos-ON87', NULL, -22.8737280, -43.5601440, 5, '["guest", "user", "admin"]', 'active', '2026-10-18 12:01:37', '2026-10-18 12:01:37', NULL),
	(18, 1, 16, 8, 'Rua Torotama', 'rua-torotama-UL91', NULL, -22.8886350, -43.3620890, 5, '["guest", "user", "admin"]', 'active', '2026-10-18 12:19:09', '2026-10-18 12:19:09', NULL),
	(19, 1, 16, 8, 'Rua Conselheiro Galvão', 'rua-conselheiro-galvao-RL15', NULL, -22.8643160, -43.3433250, 5, '["guest", "user", "admin"]', 'active', '2026-10-18 12:34:01', '2026-10-18 12:34:01', NULL),
	(20, 1, 17, 11, 'Consultório 1', 'consultorio-1-JK27', NULL, -22.8737280, -43.5601440, 6, '["guest", "user", "admin"]', 'active', '2026-10-18 12:46:52', '2026-10-18 12:46:52', NULL),
	(21, 1, 20, 18, 'Armario', 'armario-YE26', NULL, NULL, NULL, 7, '["guest", "user", "admin"]', 'active', '2026-10-18 12:47:56', '2026-10-18 12:47:56', NULL),
	(22, 1, 21, 19, 'Prateleira', 'prateleira-IR38', NULL, NULL, NULL, 8, '["guest", "user", "admin"]', 'active', '2026-10-18 12:55:54', '2026-10-18 12:55:54', NULL),
	(23, 1, 21, 19, 'Prateleira', 'prateleira-YM20', NULL, NULL, NULL, 8, '["guest", "user", "admin"]', 'active', '2026-10-18 12:58:56', '2026-10-18 12:58:56', NULL),
	(24, 1, 21, 19, 'Prateleira', 'prateleira-TH61', NULL, NULL, NULL, 8, '["guest", "user", "admin"]', 'active', '2026-10-18 12:59:51', '2026-10-18 12:59:51', NULL),
	(25, 1, 22, 26, 'Caixa vermelha', 'caixa-OZ01', NULL, NULL, NULL, 9, '["guest", "user", "admin"]', 'active', '2026-10-18 13:00:45', '2026-10-18 13:05:32', NULL),
	(26, 1, 22, 26, 'Caixa', 'caixa-FJ07', NULL, NULL, NULL, 9, '["guest", "user", "admin"]', 'active', '2026-10-18 13:02:20', '2026-10-18 13:02:20', NULL),
	(27, 1, 22, 26, 'Caixa verde', 'caixa-verde-VW64', NULL, NULL, NULL, 9, '["guest", "user", "admin"]', 'active', '2026-10-18 13:05:03', '2026-10-18 13:05:03', NULL);

/*!40103 SET TIME_ZONE=IFNULL(@OLD_TIME_ZONE, 'system') */;
/*!40101 SET SQL_MODE=IFNULL(@OLD_SQL_MODE, '') */;
/*!40014 SET FOREIGN_KEY_CHECKS=IFNULL(@OLD_FOREIGN_KEY_CHECKS, 1) */;
/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40111 SET SQL_NOTES=IFNULL(@OLD_SQL_NOTES, 1) */;
