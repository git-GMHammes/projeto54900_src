/*!40101 SET @OLD_CHARACTER_SET_CLIENT=@@CHARACTER_SET_CLIENT */;
/*!40101 SET NAMES utf8 */;
/*!50503 SET NAMES utf8mb4 */;
/*!40103 SET @OLD_TIME_ZONE=@@TIME_ZONE */;
/*!40103 SET TIME_ZONE='+00:00' */;
/*!40014 SET @OLD_FOREIGN_KEY_CHECKS=@@FOREIGN_KEY_CHECKS, FOREIGN_KEY_CHECKS=0 */;
/*!40101 SET @OLD_SQL_MODE=@@SQL_MODE, SQL_MODE='NO_AUTO_VALUE_ON_ZERO' */;
/*!40111 SET @OLD_SQL_NOTES=@@SQL_NOTES, SQL_NOTES=0 */;

DELETE FROM `company_manager`;
INSERT INTO `company_manager` (`id`, `name`, `slug`, `document`, `color_theme`, `status`, `created_at`, `updated_at`, `deleted_at`) VALUES
	(1, 'DEFAULT', 'default', NULL, 'White', 'active', '2026-10-11 16:56:50', '2026-10-28 20:18:22', NULL),
	(2, 'Tryik ADS', 'tryikads', NULL, 'Purple_dark', 'active', '2026-10-28 16:12:26', '2026-10-28 20:18:28', NULL),
	(3, 'Dr Sérgio Psicologo', 'drsergiopsicologo', NULL, 'Purple_white', 'active', '2026-10-28 19:58:26', '2026-10-28 20:18:55', NULL),
	(4, 'Menezes 22001', 'menezes22001', NULL, 'Dark', 'active', '2026-11-04 18:58:46', '2026-11-05 19:25:36', NULL),
	(5, 'Hélcio Ângelo', 'helcio-angelo-70222', NULL, 'Dark', 'active', '2026-11-08 00:51:55', '2026-11-08 00:51:55', NULL),
	(6, 'Eduardo Paes', 'paes55', NULL, 'Dark', 'active', '2026-11-08 15:57:54', '2026-11-08 15:57:54', NULL),
	(7, 'Alexandre Isquierdo 22077', 'isquierdo22077', NULL, 'Dark', 'active', '2026-11-08 18:47:44', '2026-11-08 18:47:44', NULL),
	(8, 'João Claudio E Foes', 'jcfroes', NULL, 'Dark', 'active', '2026-11-08 23:19:34', '2026-11-08 23:19:34', NULL),
	(10, 'SALVINO OLIVEIRA', 'salvino-oliveira', NULL, 'Dark', 'active', '2026-11-29 15:45:07', '2026-11-29 15:45:07', NULL);

/*!40103 SET TIME_ZONE=IFNULL(@OLD_TIME_ZONE, 'system') */;
/*!40101 SET SQL_MODE=IFNULL(@OLD_SQL_MODE, '') */;
/*!40014 SET FOREIGN_KEY_CHECKS=IFNULL(@OLD_FOREIGN_KEY_CHECKS, 1) */;
/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40111 SET SQL_NOTES=IFNULL(@OLD_SQL_NOTES, 1) */;
