/*!40101 SET @OLD_CHARACTER_SET_CLIENT=@@CHARACTER_SET_CLIENT */;
/*!40101 SET NAMES utf8 */;
/*!50503 SET NAMES utf8mb4 */;
/*!40103 SET @OLD_TIME_ZONE=@@TIME_ZONE */;
/*!40103 SET TIME_ZONE='+00:00' */;
/*!40014 SET @OLD_FOREIGN_KEY_CHECKS=@@FOREIGN_KEY_CHECKS, FOREIGN_KEY_CHECKS=0 */;
/*!40101 SET @OLD_SQL_MODE=@@SQL_MODE, SQL_MODE='NO_AUTO_VALUE_ON_ZERO' */;
/*!40111 SET @OLD_SQL_NOTES=@@SQL_NOTES, SQL_NOTES=0 */;

DELETE FROM `chat_room_attachments`;
INSERT INTO `chat_room_attachments` (`id`, `company_id`, `chat_message_id`, `file_key`, `original_name`, `stored_name`, `storage_path`, `file_url`, `mime_type`, `extension`, `file_size`, `checksum_sha256`, `category`, `status`, `created_at`, `updated_at`, `deleted_at`) VALUES
	(1, 1, 1, '0f9080b0baf9f183d056b57fec75e01e', 'vd_003.mp4', '0f9080b0baf9f183d056b57fec75e01e20261003234748.mp4', 'chat_messages/1/0f9080b0baf9f183d056b57fec75e01e20261003234748.mp4', 'http://localhost:8080/index.php/api/v1/chat-room-attachments/serve/1', 'video/mp4', 'mp4', 1980837, 'd534fa867150c8686f13a05fba3ca72445f765719330cf386d2c35ae6c0eb043', 'video', 'blocked', '2026-10-06 10:27:04', '2026-10-06 10:27:04', NULL),
	(2, 1, 3, 'e6fd442026289f6bb9a356884f1b8794', 'vd001.mp4', 'e6fd442026289f6bb9a356884f1b879420261004022841.mp4', 'chat_messages/3/e6fd442026289f6bb9a356884f1b879420261004022841.mp4', 'http://localhost:8080/index.php/api/v1/chat-room-attachments/serve/2', 'video/mp4', 'mp4', 2184244, '4c180a581ee65c3306fa07522abe6e6c64b16d100a86c7aa4a2ec1863786eac3', 'video', 'active', '2026-10-06 10:27:04', '2026-10-06 10:27:04', NULL),
	(3, 1, 8, 'e33529d8a641264537db6dbb2db0b384', 'vd006.mp4', 'e33529d8a641264537db6dbb2db0b38420261004025550.mp4', 'chat_messages/8/e33529d8a641264537db6dbb2db0b38420261004025550.mp4', 'http://localhost:8080/index.php/api/v1/chat-room-attachments/serve/3', 'video/mp4', 'mp4', 2153690, 'ead5e3dd542bfe07685a93de71e458e4b09da1942369fc849e19931ecbc844f5', 'video', 'blocked', '2026-10-06 10:27:04', '2026-10-06 10:27:04', NULL),
	(4, 1, 10, 'f17f5daea4e89c16a4849e4c908b659a', 'vd005.mp4', 'f17f5daea4e89c16a4849e4c908b659a20261004025608.mp4', 'chat_messages/10/f17f5daea4e89c16a4849e4c908b659a20261004025608.mp4', 'http://localhost:8080/index.php/api/v1/chat-room-attachments/serve/4', 'video/mp4', 'mp4', 2433860, '6d998ec7ea04782c0e435bedf8f7fc39e00559d060d9c73ba390c07f363a32a8', 'video', 'active', '2026-10-06 10:27:04', '2026-10-06 10:27:04', NULL),
	(5, 1, 12, 'c73e85be5acc3a6e28d51fe4cff3a316', 'vd004.mp4', 'c73e85be5acc3a6e28d51fe4cff3a31620261004025639.mp4', 'chat_messages/12/c73e85be5acc3a6e28d51fe4cff3a31620261004025639.mp4', 'http://localhost:8080/index.php/api/v1/chat-room-attachments/serve/5', 'video/mp4', 'mp4', 1730722, '31e372dddfe3fac1f1ac9cdcdf52705546c6517d187f43b93c47798112f00cbf', 'video', 'active', '2026-10-06 10:27:04', '2026-10-06 10:27:04', NULL),
	(6, 1, 14, 'c7e146b7ace9bb52ce7167212a7e6c65', 'vd002.mp4', 'c7e146b7ace9bb52ce7167212a7e6c6520261004025705.mp4', 'chat_messages/14/c7e146b7ace9bb52ce7167212a7e6c6520261004025705.mp4', 'http://localhost:8080/index.php/api/v1/chat-room-attachments/serve/6', 'video/mp4', 'mp4', 386276, '819dea2ef28d4486e876da49c738dd9e851c16763ddc37676eed0bd5c268f07d', 'video', 'active', '2026-10-06 10:27:04', '2026-10-06 10:27:04', NULL),
	(7, 1, 15, '8f4759d1328b8d5684b137529effd750', 'img_001.jpg', '8f4759d1328b8d5684b137529effd75020261004031757.jpg', 'chat_messages/15/8f4759d1328b8d5684b137529effd75020261004031757.jpg', 'http://localhost:8080/index.php/api/v1/chat-room-attachments/serve/7', 'image/jpeg', 'jpg', 4534, 'fe267b245c93dea3e5f503cbe21b950d5897c788532f6809fc1a31a1ebcee10b', 'image', 'active', '2026-10-06 10:27:04', '2026-10-06 10:27:04', NULL),
	(8, 1, 16, 'e8401aa9e14c32c844f171d1d7a35dce', 'img_002.webp', 'e8401aa9e14c32c844f171d1d7a35dce20261004031818.webp', 'chat_messages/16/e8401aa9e14c32c844f171d1d7a35dce20261004031818.webp', 'http://localhost:8080/index.php/api/v1/chat-room-attachments/serve/8', 'image/webp', 'webp', 136360, 'd9d8e2389748e335d05d2788ed50c4d21bb45d2a1dddef36c0c5ac1e962034b3', 'image', 'blocked', '2026-10-06 10:27:04', '2026-10-06 10:27:04', NULL),
	(9, 1, 17, '6e3ed6773b68603bedd5dce1ec8f3e8c', 'img_003.jpg', '6e3ed6773b68603bedd5dce1ec8f3e8c20261004031907.jpg', 'chat_messages/17/6e3ed6773b68603bedd5dce1ec8f3e8c20261004031907.jpg', 'http://localhost:8080/index.php/api/v1/chat-room-attachments/serve/9', 'image/jpeg', 'jpg', 51641, 'b96f49bacd553910ad92769f8797039736cad9d3c979f704844bebd9f5a7f5d3', 'image', 'active', '2026-10-06 10:27:04', '2026-10-06 10:27:04', NULL);

/*!40103 SET TIME_ZONE=IFNULL(@OLD_TIME_ZONE, 'system') */;
/*!40101 SET SQL_MODE=IFNULL(@OLD_SQL_MODE, '') */;
/*!40014 SET FOREIGN_KEY_CHECKS=IFNULL(@OLD_FOREIGN_KEY_CHECKS, 1) */;
/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40111 SET SQL_NOTES=IFNULL(@OLD_SQL_NOTES, 1) */;
