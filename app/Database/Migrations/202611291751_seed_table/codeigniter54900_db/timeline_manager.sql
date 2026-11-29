/*!40101 SET @OLD_CHARACTER_SET_CLIENT=@@CHARACTER_SET_CLIENT */;
/*!40101 SET NAMES utf8 */;
/*!50503 SET NAMES utf8mb4 */;
/*!40103 SET @OLD_TIME_ZONE=@@TIME_ZONE */;
/*!40103 SET TIME_ZONE='+00:00' */;
/*!40014 SET @OLD_FOREIGN_KEY_CHECKS=@@FOREIGN_KEY_CHECKS, FOREIGN_KEY_CHECKS=0 */;
/*!40101 SET @OLD_SQL_MODE=@@SQL_MODE, SQL_MODE='NO_AUTO_VALUE_ON_ZERO' */;
/*!40111 SET @OLD_SQL_NOTES=@@SQL_NOTES, SQL_NOTES=0 */;

DELETE FROM `timeline_manager`;
INSERT INTO `timeline_manager` (`id`, `company_id`, `user_manager_id`, `slug`, `title`, `description`, `cover_image_url`, `status`, `version`, `created_at`, `updated_at`, `deleted_at`) VALUES
	(1, 1, 1, 'timeline-do-gustavo-teste-etapa-d-1', 'Timeline do gustavo (teste Etapa D)', 'Timeline ajustada pelo teste automatizado.', NULL, 'active', 1, '2026-10-06 10:27:05', '2026-10-06 10:27:05', NULL),
	(2, 1, 6, 'gustavo-005', 'gustavo.005', NULL, NULL, 'active', 1, '2026-10-06 10:27:05', '2026-10-06 10:27:05', NULL),
	(3, 1, 11, 'teste-003', 'teste.003', NULL, NULL, 'active', 1, '2026-10-06 10:27:05', '2026-10-06 10:27:05', NULL),
	(4, 1, 10, 'teste-002', 'teste.002', NULL, NULL, 'active', 1, '2026-10-06 10:27:05', '2026-10-06 10:27:05', NULL),
	(5, 1, 2, 'gustavo-001', 'gustavo.001', NULL, NULL, 'active', 1, '2026-10-06 10:27:05', '2026-10-06 10:27:05', NULL),
	(18, 2, 1, 'gustavo-hammes', 'gustavo.hammes', NULL, NULL, 'active', 1, '2026-10-29 14:21:54', '2026-10-29 14:21:54', NULL);

/*!40103 SET TIME_ZONE=IFNULL(@OLD_TIME_ZONE, 'system') */;
/*!40101 SET SQL_MODE=IFNULL(@OLD_SQL_MODE, '') */;
/*!40014 SET FOREIGN_KEY_CHECKS=IFNULL(@OLD_FOREIGN_KEY_CHECKS, 1) */;
/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40111 SET SQL_NOTES=IFNULL(@OLD_SQL_NOTES, 1) */;
