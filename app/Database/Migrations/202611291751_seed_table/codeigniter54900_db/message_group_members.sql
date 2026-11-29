/*!40101 SET @OLD_CHARACTER_SET_CLIENT=@@CHARACTER_SET_CLIENT */;
/*!40101 SET NAMES utf8 */;
/*!50503 SET NAMES utf8mb4 */;
/*!40103 SET @OLD_TIME_ZONE=@@TIME_ZONE */;
/*!40103 SET TIME_ZONE='+00:00' */;
/*!40014 SET @OLD_FOREIGN_KEY_CHECKS=@@FOREIGN_KEY_CHECKS, FOREIGN_KEY_CHECKS=0 */;
/*!40101 SET @OLD_SQL_MODE=@@SQL_MODE, SQL_MODE='NO_AUTO_VALUE_ON_ZERO' */;
/*!40111 SET @OLD_SQL_NOTES=@@SQL_NOTES, SQL_NOTES=0 */;

DELETE FROM `message_group_members`;
INSERT INTO `message_group_members` (`id`, `company_id`, `message_groups_manager_id`, `user_manager_id`, `role`, `status`, `created_at`, `updated_at`, `deleted_at`) VALUES
	(10, 1, 6, 1, 'owner', 'active', '2026-10-06 10:27:05', '2026-10-06 10:27:05', NULL),
	(16, 1, 6, 4, 'member', 'active', '2026-10-06 12:10:32', '2026-10-06 12:11:01', NULL),
	(17, 1, 6, 5, 'member', 'removed', '2026-10-06 12:10:32', '2026-10-06 12:10:50', NULL),
	(18, 1, 6, 6, 'member', 'active', '2026-10-06 12:11:01', '2026-10-06 12:11:01', NULL),
	(19, 1, 6, 13, 'member', 'active', '2026-10-06 12:11:01', '2026-10-06 12:11:01', NULL),
	(20, 1, 6, 15, 'member', 'active', '2026-10-06 12:11:01', '2026-10-06 12:11:01', NULL),
	(21, 1, 8, 1, 'owner', 'active', '2026-10-06 12:12:11', '2026-10-06 12:12:11', NULL),
	(22, 1, 8, 4, 'member', 'active', '2026-10-06 12:12:27', '2026-10-06 12:12:27', NULL),
	(23, 1, 8, 13, 'member', 'active', '2026-10-06 12:12:27', '2026-10-06 12:12:27', NULL),
	(24, 1, 8, 5, 'member', 'active', '2026-10-06 12:12:27', '2026-10-06 12:12:27', NULL);

/*!40103 SET TIME_ZONE=IFNULL(@OLD_TIME_ZONE, 'system') */;
/*!40101 SET SQL_MODE=IFNULL(@OLD_SQL_MODE, '') */;
/*!40014 SET FOREIGN_KEY_CHECKS=IFNULL(@OLD_FOREIGN_KEY_CHECKS, 1) */;
/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40111 SET SQL_NOTES=IFNULL(@OLD_SQL_NOTES, 1) */;
