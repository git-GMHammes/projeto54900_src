/*!40101 SET @OLD_CHARACTER_SET_CLIENT=@@CHARACTER_SET_CLIENT */;
/*!40101 SET NAMES utf8 */;
/*!50503 SET NAMES utf8mb4 */;
/*!40103 SET @OLD_TIME_ZONE=@@TIME_ZONE */;
/*!40103 SET TIME_ZONE='+00:00' */;
/*!40014 SET @OLD_FOREIGN_KEY_CHECKS=@@FOREIGN_KEY_CHECKS, FOREIGN_KEY_CHECKS=0 */;
/*!40101 SET @OLD_SQL_MODE=@@SQL_MODE, SQL_MODE='NO_AUTO_VALUE_ON_ZERO' */;
/*!40111 SET @OLD_SQL_NOTES=@@SQL_NOTES, SQL_NOTES=0 */;

DELETE FROM `message_attachments`;
INSERT INTO `message_attachments` (`id`, `company_id`, `messages_manager_id`, `file_key`, `original_name`, `stored_name`, `storage_path`, `file_url`, `mime_type`, `extension`, `file_size`, `checksum_sha256`, `category`, `status`, `created_at`, `updated_at`, `deleted_at`) VALUES
	(7, 1, 31, 'e216ed8fb3f9bc061209a4e4b493b0fb', 'img_001.jpg', 'e216ed8fb3f9bc061209a4e4b493b0fb20261006144837.jpg', 'message_attachments/31/e216ed8fb3f9bc061209a4e4b493b0fb20261006144837.jpg', 'http://localhost:8080/index.php/api/v1/message-attachments/serve/7', 'image/jpeg', 'jpg', 5406, 'bd57541aa44ff333af439770572874dbab3ce15f53e92f40bd60d247d76680a4', 'image', 'active', '2026-10-06 14:48:37', '2026-10-06 14:48:37', NULL),
	(8, 1, 20, '2cc7194f7ce30224f53a80fd70028a25', 'img_005.jpg', '2cc7194f7ce30224f53a80fd70028a2520261006145218.jpg', 'message_attachments/20/2cc7194f7ce30224f53a80fd70028a2520261006145218.jpg', 'http://localhost:8080/index.php/api/v1/message-attachments/serve/8', 'image/jpeg', 'jpg', 8620, '12023464acd26e19b1f220b14c5a12ce51ddbeef6dc6d5fa247f70bc3685835a', 'image', 'active', '2026-10-06 14:52:18', '2026-10-06 14:52:18', NULL),
	(9, 1, 23, 'b84a3866663b0a2f1138cc484f5d517d', 'doc_001.pdf', 'b84a3866663b0a2f1138cc484f5d517d20261006145354.pdf', 'message_attachments/23/b84a3866663b0a2f1138cc484f5d517d20261006145354.pdf', 'http://localhost:8080/index.php/api/v1/message-attachments/serve/9', 'application/pdf', 'pdf', 108738, '40535ab3796012095e90f0a75848cc9bf3de5634da8d039e7500d5ae7fc84126', 'pdf', 'active', '2026-10-06 14:53:54', '2026-10-06 14:53:54', NULL),
	(10, 1, 32, '33ad7c74f5e5ca423990490554e9d26c', 'txt_001.txt', '33ad7c74f5e5ca423990490554e9d26c20261006145627.txt', 'message_attachments/32/33ad7c74f5e5ca423990490554e9d26c20261006145627.txt', 'http://localhost:8080/index.php/api/v1/message-attachments/serve/10', 'text/plain', 'txt', 16338, 'f1c35a49ed1daba8e063bd24cbcf786887f18af82f8a91c8d8781ebd8999e88d', 'document', 'active', '2026-10-06 14:56:27', '2026-10-06 14:56:27', NULL),
	(11, 1, 24, '33ac1308ecc42a6d597506f2cd60eb7c', 'vd_001.mp4', '33ac1308ecc42a6d597506f2cd60eb7c20261006145654.mp4', 'message_attachments/24/33ac1308ecc42a6d597506f2cd60eb7c20261006145654.mp4', 'http://localhost:8080/index.php/api/v1/message-attachments/serve/11', 'video/mp4', 'mp4', 13428429, '4283ec1a8b506fa6bb55e1ff30acd89ebf636a0f31126abb0610ead9ce59ff83', 'video', 'active', '2026-10-06 14:56:55', '2026-10-06 14:56:55', NULL),
	(14, 1, 67, '51d5e74aaa998242deaf773ff90f1a31', 'vd_005.mp4', '51d5e74aaa998242deaf773ff90f1a3120261006192752.mp4', 'message_attachments/67/51d5e74aaa998242deaf773ff90f1a3120261006192752.mp4', 'http://localhost:8080/index.php/api/v1/message-attachments/serve/14', 'video/mp4', 'mp4', 1763976, 'a24b2d361ef45b4a7a26a4ed61e47d2ff595d7755f353a50d79466f1b4cbfc98', 'video', 'active', '2026-10-06 19:27:52', '2026-10-06 19:27:52', NULL),
	(15, 1, 85, '096d06fea60f6674fe272cf609883f8c', 'WhatsApp Video 2026-10-22 at 15.56.54.mp4', '096d06fea60f6674fe272cf609883f8c20261022161910.mp4', 'message_attachments/85/096d06fea60f6674fe272cf609883f8c20261022161910.mp4', 'http://localhost:8080/index.php/api/v1/message-attachments/serve/15', 'video/mp4', 'mp4', 1346283, '6fdf0a90f344c8ab286dc1089fc3ddece86a9e50db36c174ed8ffed37199269a', 'video', 'active', '2026-10-22 16:19:10', '2026-10-22 16:19:10', NULL);

/*!40103 SET TIME_ZONE=IFNULL(@OLD_TIME_ZONE, 'system') */;
/*!40101 SET SQL_MODE=IFNULL(@OLD_SQL_MODE, '') */;
/*!40014 SET FOREIGN_KEY_CHECKS=IFNULL(@OLD_FOREIGN_KEY_CHECKS, 1) */;
/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40111 SET SQL_NOTES=IFNULL(@OLD_SQL_NOTES, 1) */;
