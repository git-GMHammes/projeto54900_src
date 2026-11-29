/*!40101 SET @OLD_CHARACTER_SET_CLIENT=@@CHARACTER_SET_CLIENT */;
/*!40101 SET NAMES utf8 */;
/*!50503 SET NAMES utf8mb4 */;
/*!40103 SET @OLD_TIME_ZONE=@@TIME_ZONE */;
/*!40103 SET TIME_ZONE='+00:00' */;
/*!40014 SET @OLD_FOREIGN_KEY_CHECKS=@@FOREIGN_KEY_CHECKS, FOREIGN_KEY_CHECKS=0 */;
/*!40101 SET @OLD_SQL_MODE=@@SQL_MODE, SQL_MODE='NO_AUTO_VALUE_ON_ZERO' */;
/*!40111 SET @OLD_SQL_NOTES=@@SQL_NOTES, SQL_NOTES=0 */;

DELETE FROM `map_manager`;
INSERT INTO `map_manager` (`id`, `company_id`, `user_manager_id`, `slug`, `title`, `description`, `center_lat`, `center_lng`, `zoom`, `min_zoom`, `max_zoom`, `tile_url`, `attribution`, `roles`, `status`, `version`, `created_at`, `updated_at`, `deleted_at`) VALUES
	(20, 1, 1, 'mapa-salvador-yzik_20261011174641', 'Mapa Salvador yzik', 'Centro apoio atendimento apoio logístico atendimento', -12.9714000, -38.5014000, 13, 1, 19, 'https://tile.openstreetmap.org/{z}/{x}/{y}.png', '&copy; OpenStreetMap contributors', '["user", "admin"]', 'active', 1, '2026-10-11 17:47:15', '2026-10-17 21:43:08', '2026-10-17 21:43:08'),
	(21, 1, 1, 'mapa-salvador-r55h_20261011174727', 'Mapa Salvador r55h', 'Entrega apoio rota logístico apoio apoio', -12.9714000, -38.5014000, 13, 1, 19, 'https://tile.openstreetmap.org/{z}/{x}/{y}.png', '&copy; OpenStreetMap contributors', '["user", "admin"]', 'active', 1, '2026-10-11 17:47:36', '2026-10-17 21:43:15', '2026-10-17 21:43:15'),
	(29, 1, 1, 'engenho-novo_20261017215249', 'Engenho Novo', 'Teste de novo mapa', -22.9107810, -43.2738260, 13, 1, 19, 'https://tile.openstreetmap.org/{z}/{x}/{y}.png', '&copy; OpenStreetMap contributors', '["user", "admin"]', 'active', 1, '2026-10-17 21:53:11', '2026-10-17 21:53:11', NULL);

/*!40103 SET TIME_ZONE=IFNULL(@OLD_TIME_ZONE, 'system') */;
/*!40101 SET SQL_MODE=IFNULL(@OLD_SQL_MODE, '') */;
/*!40014 SET FOREIGN_KEY_CHECKS=IFNULL(@OLD_FOREIGN_KEY_CHECKS, 1) */;
/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40111 SET SQL_NOTES=IFNULL(@OLD_SQL_NOTES, 1) */;
