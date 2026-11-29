/*!40101 SET @OLD_CHARACTER_SET_CLIENT=@@CHARACTER_SET_CLIENT */;
/*!40101 SET NAMES utf8 */;
/*!50503 SET NAMES utf8mb4 */;
/*!40103 SET @OLD_TIME_ZONE=@@TIME_ZONE */;
/*!40103 SET TIME_ZONE='+00:00' */;
/*!40014 SET @OLD_FOREIGN_KEY_CHECKS=@@FOREIGN_KEY_CHECKS, FOREIGN_KEY_CHECKS=0 */;
/*!40101 SET @OLD_SQL_MODE=@@SQL_MODE, SQL_MODE='NO_AUTO_VALUE_ON_ZERO' */;
/*!40111 SET @OLD_SQL_NOTES=@@SQL_NOTES, SQL_NOTES=0 */;

DELETE FROM `calendar_event_attendees`;
INSERT INTO `calendar_event_attendees` (`id`, `company_id`, `calendar_event_id`, `user_manager_id`, `email`, `display_name`, `is_organizer`, `is_self`, `is_resource`, `is_optional`, `response_status`, `comment`, `created_at`, `updated_at`, `deleted_at`) VALUES
	(1, 1, 1, 1, 'gustavo.hammes', 'gustavo.hammes', 1, 1, 0, 0, 'accepted', NULL, '2026-10-06 10:27:04', '2026-10-06 10:27:04', NULL),
	(2, 1, 2, 1, 'gustavo.hammes', 'gustavo.hammes', 1, 1, 0, 0, 'accepted', NULL, '2026-10-06 10:27:04', '2026-10-06 10:27:04', NULL),
	(3, 1, 3, 1, 'gustavo.hammes', 'gustavo.hammes', 1, 1, 0, 0, 'accepted', NULL, '2026-10-06 10:27:04', '2026-10-06 10:27:04', NULL),
	(4, 1, 4, 1, 'gustavo.hammes', 'gustavo.hammes', 1, 1, 0, 0, 'accepted', NULL, '2026-10-06 10:27:04', '2026-10-06 10:27:04', NULL),
	(5, 1, 5, 1, 'gustavo.hammes', 'gustavo.hammes', 1, 1, 0, 0, 'accepted', NULL, '2026-10-06 10:27:04', '2026-10-06 10:27:04', NULL),
	(6, 1, 6, 1, 'gustavo.hammes', 'gustavo.hammes', 1, 1, 0, 0, 'accepted', NULL, '2026-10-06 10:27:04', '2026-10-06 10:27:04', NULL),
	(7, 1, 7, 1, 'gustavo.hammes', 'gustavo.hammes', 1, 1, 0, 0, 'accepted', NULL, '2026-10-06 10:27:04', '2026-10-06 10:27:04', NULL),
	(8, 1, 8, 1, 'gustavo.hammes', 'gustavo.hammes', 1, 1, 0, 0, 'accepted', NULL, '2026-10-06 10:27:04', '2026-10-06 10:27:04', NULL),
	(9, 1, 9, 1, 'gustavo.hammes', 'gustavo.hammes', 1, 1, 0, 0, 'accepted', NULL, '2026-10-06 10:27:04', '2026-10-06 10:27:04', NULL),
	(10, 1, 10, 1, 'gustavo.hammes', 'gustavo.hammes', 1, 1, 0, 0, 'accepted', NULL, '2026-10-06 10:27:04', '2026-10-06 10:27:04', NULL),
	(11, 1, 11, 4, 'gustavo.003', 'gustavo.003', 1, 1, 0, 0, 'accepted', NULL, '2026-10-06 10:27:04', '2026-10-06 10:27:04', NULL),
	(12, 1, 12, 4, 'gustavo.003', 'gustavo.003', 1, 1, 0, 0, 'accepted', NULL, '2026-10-06 10:27:04', '2026-10-06 10:27:04', NULL),
	(13, 1, 13, 4, 'gustavo.003', 'gustavo.003', 1, 1, 0, 0, 'accepted', NULL, '2026-10-06 10:27:04', '2026-10-06 10:27:04', NULL),
	(14, 1, 14, 4, 'gustavo.003', 'gustavo.003', 1, 1, 0, 0, 'accepted', NULL, '2026-10-06 10:27:04', '2026-10-06 10:27:04', NULL),
	(15, 1, 15, 4, 'gustavo.003', 'gustavo.003', 1, 1, 0, 0, 'accepted', NULL, '2026-10-06 10:27:04', '2026-10-06 10:27:04', NULL),
	(16, 1, 16, 4, 'gustavo.003', 'gustavo.003', 1, 1, 0, 0, 'accepted', NULL, '2026-10-06 10:27:04', '2026-10-06 10:27:04', NULL),
	(17, 1, 17, 4, 'gustavo.003', 'gustavo.003', 1, 1, 0, 0, 'accepted', NULL, '2026-10-06 10:27:04', '2026-10-06 10:27:04', NULL),
	(18, 1, 18, 4, 'gustavo.003', 'gustavo.003', 1, 1, 0, 0, 'accepted', NULL, '2026-10-06 10:27:04', '2026-10-06 10:27:04', NULL),
	(19, 1, 14, 10, 'larissa.almeida.zf5xl@exemplo.com.br', 'Larissa Almeida', 0, 0, 1, 0, 'accepted', 'Teste', '2026-10-06 10:27:04', '2026-10-06 10:27:04', '2026-09-25 18:32:17'),
	(20, 1, 14, 10, 'larissa.almeida.zf5xl@exemplo.com.br', 'Larissa Almeida', 0, 0, 1, 1, 'accepted', NULL, '2026-10-06 10:27:04', '2026-10-06 10:27:04', NULL),
	(23, 1, 2, 13, 'habilidade.gustavo@gmail.com', 'Guest', 0, 0, 0, 0, 'needsAction', NULL, '2026-10-06 10:27:04', '2026-10-06 10:27:04', NULL),
	(25, 1, 6, 15, 'sistema.gustavo@gmail.com', 'Guest', 0, 0, 0, 0, 'needsAction', NULL, '2026-10-06 10:27:04', '2026-10-06 10:27:04', NULL);

/*!40103 SET TIME_ZONE=IFNULL(@OLD_TIME_ZONE, 'system') */;
/*!40101 SET SQL_MODE=IFNULL(@OLD_SQL_MODE, '') */;
/*!40014 SET FOREIGN_KEY_CHECKS=IFNULL(@OLD_FOREIGN_KEY_CHECKS, 1) */;
/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40111 SET SQL_NOTES=IFNULL(@OLD_SQL_NOTES, 1) */;
