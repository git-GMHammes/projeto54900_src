/*!40101 SET @OLD_CHARACTER_SET_CLIENT=@@CHARACTER_SET_CLIENT */;
/*!40101 SET NAMES utf8 */;
/*!50503 SET NAMES utf8mb4 */;
/*!40103 SET @OLD_TIME_ZONE=@@TIME_ZONE */;
/*!40103 SET TIME_ZONE='+00:00' */;
/*!40014 SET @OLD_FOREIGN_KEY_CHECKS=@@FOREIGN_KEY_CHECKS, FOREIGN_KEY_CHECKS=0 */;
/*!40101 SET @OLD_SQL_MODE=@@SQL_MODE, SQL_MODE='NO_AUTO_VALUE_ON_ZERO' */;
/*!40111 SET @OLD_SQL_NOTES=@@SQL_NOTES, SQL_NOTES=0 */;

DELETE FROM `timeline_post_reports`;
INSERT INTO `timeline_post_reports` (`id`, `company_id`, `timeline_post_id`, `user_manager_id`, `reason`, `description`, `status`, `reviewed_by`, `reviewed_at`, `review_note`, `created_at`, `updated_at`, `deleted_at`) VALUES
	(2, 1, 33, 6, 'abuse', 'Tom agressivo com um colega. Linguagem desrespeitosa no texto.', 'pending', NULL, NULL, NULL, '2026-10-06 10:27:06', '2026-10-06 10:27:06', NULL),
	(3, 1, 13, 10, 'other', 'Conteúdo pessoal que deveria estar em mensagem privada. Publicação fora do tema da timeline.', 'pending', NULL, NULL, NULL, '2026-10-06 10:27:06', '2026-10-06 10:27:06', NULL),
	(4, 1, 6, 10, 'abuse', 'Tom agressivo com um colega.', 'pending', NULL, NULL, NULL, '2026-10-06 10:27:06', '2026-10-06 10:27:06', NULL),
	(5, 1, 32, 10, 'abuse', 'Comentário ofensivo direcionado a uma pessoa. Tom agressivo com um colega.', 'pending', NULL, NULL, NULL, '2026-10-06 10:27:06', '2026-10-06 10:27:06', NULL);

/*!40103 SET TIME_ZONE=IFNULL(@OLD_TIME_ZONE, 'system') */;
/*!40101 SET SQL_MODE=IFNULL(@OLD_SQL_MODE, '') */;
/*!40014 SET FOREIGN_KEY_CHECKS=IFNULL(@OLD_FOREIGN_KEY_CHECKS, 1) */;
/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40111 SET SQL_NOTES=IFNULL(@OLD_SQL_NOTES, 1) */;
