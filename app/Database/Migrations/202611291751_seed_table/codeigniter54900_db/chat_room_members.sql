/*!40101 SET @OLD_CHARACTER_SET_CLIENT=@@CHARACTER_SET_CLIENT */;
/*!40101 SET NAMES utf8 */;
/*!50503 SET NAMES utf8mb4 */;
/*!40103 SET @OLD_TIME_ZONE=@@TIME_ZONE */;
/*!40103 SET TIME_ZONE='+00:00' */;
/*!40014 SET @OLD_FOREIGN_KEY_CHECKS=@@FOREIGN_KEY_CHECKS, FOREIGN_KEY_CHECKS=0 */;
/*!40101 SET @OLD_SQL_MODE=@@SQL_MODE, SQL_MODE='NO_AUTO_VALUE_ON_ZERO' */;
/*!40111 SET @OLD_SQL_NOTES=@@SQL_NOTES, SQL_NOTES=0 */;

DELETE FROM `chat_room_members`;
INSERT INTO `chat_room_members` (`id`, `company_id`, `chat_rooms_manager_id`, `user_manager_id`, `role`, `status`, `blocked_reason`, `blocked_at`, `created_at`, `updated_at`, `deleted_at`) VALUES
	(1, 1, 1, 11, 'member', 'active', NULL, NULL, '2026-10-06 10:27:04', '2026-10-06 10:27:04', NULL),
	(2, 1, 1, 6, 'member', 'active', NULL, NULL, '2026-10-06 10:27:04', '2026-10-06 10:27:04', NULL),
	(4, 1, 1, 2, 'member', 'active', NULL, NULL, '2026-10-06 10:27:04', '2026-10-06 10:27:04', NULL),
	(6, 1, 1, 4, 'member', 'active', NULL, NULL, '2026-10-06 10:27:04', '2026-10-06 10:27:04', NULL),
	(8, 1, 1, 1, 'member', 'active', NULL, NULL, '2026-10-06 10:27:04', '2026-10-06 10:27:04', NULL);

/*!40103 SET TIME_ZONE=IFNULL(@OLD_TIME_ZONE, 'system') */;
/*!40101 SET SQL_MODE=IFNULL(@OLD_SQL_MODE, '') */;
/*!40014 SET FOREIGN_KEY_CHECKS=IFNULL(@OLD_FOREIGN_KEY_CHECKS, 1) */;
/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40111 SET SQL_NOTES=IFNULL(@OLD_SQL_NOTES, 1) */;
