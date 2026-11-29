/*!40101 SET @OLD_CHARACTER_SET_CLIENT=@@CHARACTER_SET_CLIENT */;
/*!40101 SET NAMES utf8 */;
/*!50503 SET NAMES utf8mb4 */;
/*!40103 SET @OLD_TIME_ZONE=@@TIME_ZONE */;
/*!40103 SET TIME_ZONE='+00:00' */;
/*!40014 SET @OLD_FOREIGN_KEY_CHECKS=@@FOREIGN_KEY_CHECKS, FOREIGN_KEY_CHECKS=0 */;
/*!40101 SET @OLD_SQL_MODE=@@SQL_MODE, SQL_MODE='NO_AUTO_VALUE_ON_ZERO' */;
/*!40111 SET @OLD_SQL_NOTES=@@SQL_NOTES, SQL_NOTES=0 */;

DELETE FROM `temp_nav`;
INSERT INTO `temp_nav` (`id`, `company_manager`, `title`, `image`, `message_icon`, `system_version`, `status`, `created_at`, `updated_at`, `deleted_at`) VALUES
	(1, '["default", "tryikads", "drsergiopsicologo", "menezes22001", "helcio-angelo-70222", "paes55", "isquierdo22077", "jcfroes", "salvino-oliveira"]', 'Menu', NULL, NULL, 'v1', 'active', '2026-10-06 10:27:05', '2026-11-29 15:45:07', NULL),
	(2, '["default", "tryikads", "drsergiopsicologo", "menezes22001", "helcio-angelo-70222", "paes55", "isquierdo22077", "jcfroes", "salvino-oliveira"]', 'Nav', NULL, NULL, '1.0.0', 'draft', '2026-10-06 10:27:05', '2026-11-29 15:45:07', NULL);

/*!40103 SET TIME_ZONE=IFNULL(@OLD_TIME_ZONE, 'system') */;
/*!40101 SET SQL_MODE=IFNULL(@OLD_SQL_MODE, '') */;
/*!40014 SET FOREIGN_KEY_CHECKS=IFNULL(@OLD_FOREIGN_KEY_CHECKS, 1) */;
/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40111 SET SQL_NOTES=IFNULL(@OLD_SQL_NOTES, 1) */;
