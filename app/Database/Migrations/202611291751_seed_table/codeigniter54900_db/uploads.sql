/*!40101 SET @OLD_CHARACTER_SET_CLIENT=@@CHARACTER_SET_CLIENT */;
/*!40101 SET NAMES utf8 */;
/*!50503 SET NAMES utf8mb4 */;
/*!40103 SET @OLD_TIME_ZONE=@@TIME_ZONE */;
/*!40103 SET TIME_ZONE='+00:00' */;
/*!40014 SET @OLD_FOREIGN_KEY_CHECKS=@@FOREIGN_KEY_CHECKS, FOREIGN_KEY_CHECKS=0 */;
/*!40101 SET @OLD_SQL_MODE=@@SQL_MODE, SQL_MODE='NO_AUTO_VALUE_ON_ZERO' */;
/*!40111 SET @OLD_SQL_NOTES=@@SQL_NOTES, SQL_NOTES=0 */;

DELETE FROM `uploads`;
INSERT INTO `uploads` (`id`, `company_id`, `module`, `reference_id`, `collection`, `file_key`, `original_name`, `stored_name`, `storage_path`, `file_url`, `mime_type`, `extension`, `file_size`, `checksum_sha256`, `category`, `title`, `description`, `status`, `created_at`, `updated_at`, `deleted_at`) VALUES
	(5, 1, 'calendar_events', 2, 'attachments', '0da408587a365e6ccb33ba1af6feb924', 'mascote1.png', '0da408587a365e6ccb33ba1af6feb92420260924173540.png', 'calendar_events/2/0da408587a365e6ccb33ba1af6feb92420260924173540.png', 'http://localhost:8080/index.php/api/v1/upload-manager/serve/5', 'image/png', 'png', 770407, '1eeaa789de44d3da9e6268d89f58f76c5bef78899703f07befe35cce300b340c', 'image', NULL, NULL, 'active', '2026-10-06 10:27:06', '2026-10-06 10:27:06', '2026-09-24 17:39:49');

/*!40103 SET TIME_ZONE=IFNULL(@OLD_TIME_ZONE, 'system') */;
/*!40101 SET SQL_MODE=IFNULL(@OLD_SQL_MODE, '') */;
/*!40014 SET FOREIGN_KEY_CHECKS=IFNULL(@OLD_FOREIGN_KEY_CHECKS, 1) */;
/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40111 SET SQL_NOTES=IFNULL(@OLD_SQL_NOTES, 1) */;
