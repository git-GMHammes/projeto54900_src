/*!40101 SET @OLD_CHARACTER_SET_CLIENT=@@CHARACTER_SET_CLIENT */;
/*!40101 SET NAMES utf8 */;
/*!50503 SET NAMES utf8mb4 */;
/*!40103 SET @OLD_TIME_ZONE=@@TIME_ZONE */;
/*!40103 SET TIME_ZONE='+00:00' */;
/*!40014 SET @OLD_FOREIGN_KEY_CHECKS=@@FOREIGN_KEY_CHECKS, FOREIGN_KEY_CHECKS=0 */;
/*!40101 SET @OLD_SQL_MODE=@@SQL_MODE, SQL_MODE='NO_AUTO_VALUE_ON_ZERO' */;
/*!40111 SET @OLD_SQL_NOTES=@@SQL_NOTES, SQL_NOTES=0 */;

DELETE FROM `map_icons`;
INSERT INTO `map_icons` (`id`, `name`, `icon_type`, `icon_class`, `upload_id`, `color`, `size_w`, `size_h`, `anchor_x`, `anchor_y`, `status`, `created_at`, `updated_at`, `deleted_at`) VALUES
	(3, 'Ícone 32y6j', 'bootstrap-icon', 'bi-shop', NULL, '#e032a1', 32, 32, 16, 32, 'active', '2026-10-11 18:13:22', '2026-10-17 22:55:09', '2026-10-17 22:55:09'),
	(4, 'Engenho Icone', 'bootstrap-icon', 'bi-flag-fill', NULL, '#DC143C', 32, 32, 16, 32, 'active', '2026-10-17 22:54:55', '2026-10-17 22:54:55', NULL);

/*!40103 SET TIME_ZONE=IFNULL(@OLD_TIME_ZONE, 'system') */;
/*!40101 SET SQL_MODE=IFNULL(@OLD_SQL_MODE, '') */;
/*!40014 SET FOREIGN_KEY_CHECKS=IFNULL(@OLD_FOREIGN_KEY_CHECKS, 1) */;
/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40111 SET SQL_NOTES=IFNULL(@OLD_SQL_NOTES, 1) */;
