/*!40101 SET @OLD_CHARACTER_SET_CLIENT=@@CHARACTER_SET_CLIENT */;
/*!40101 SET NAMES utf8 */;
/*!50503 SET NAMES utf8mb4 */;
/*!40103 SET @OLD_TIME_ZONE=@@TIME_ZONE */;
/*!40103 SET TIME_ZONE='+00:00' */;
/*!40014 SET @OLD_FOREIGN_KEY_CHECKS=@@FOREIGN_KEY_CHECKS, FOREIGN_KEY_CHECKS=0 */;
/*!40101 SET @OLD_SQL_MODE=@@SQL_MODE, SQL_MODE='NO_AUTO_VALUE_ON_ZERO' */;
/*!40111 SET @OLD_SQL_NOTES=@@SQL_NOTES, SQL_NOTES=0 */;

DELETE FROM `temp_manager`;
INSERT INTO `temp_manager` (`id`, `company_manager`, `code`, `name`, `description`, `status`, `created_at`, `updated_at`, `deleted_at`) VALUES
	(1, '["default"]', 'template001', 'Template 001', 'Bordas arredondadas 3D.', 'active', '2026-10-28 18:30:33', '2026-10-28 18:30:33', NULL),
	(2, '["tryikads"]', 'template002', 'Template 002', 'Ausência de bordas.', 'active', '2026-10-28 18:30:33', '2026-11-05 20:31:50', NULL),
	(3, '["menezes22001", "helcio-angelo-70222", "paes55", "isquierdo22077", "jcfroes", "salvino-oliveira"]', 'template003', 'Template 003', 'Menu lateral em Offcanvas, aberto pelo botão dos quadradinhos no nav.', 'active', '2026-10-28 18:30:33', '2026-11-29 15:45:07', NULL),
	(4, '[]', 'template004', 'Template 004', 'Copia do Template 002 (sem bordas) para a empresa menezes22001.', 'inactive', '2026-11-04 20:38:58', '2026-11-04 20:43:51', NULL);

/*!40103 SET TIME_ZONE=IFNULL(@OLD_TIME_ZONE, 'system') */;
/*!40101 SET SQL_MODE=IFNULL(@OLD_SQL_MODE, '') */;
/*!40014 SET FOREIGN_KEY_CHECKS=IFNULL(@OLD_FOREIGN_KEY_CHECKS, 1) */;
/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40111 SET SQL_NOTES=IFNULL(@OLD_SQL_NOTES, 1) */;
