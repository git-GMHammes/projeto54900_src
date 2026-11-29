/*!40101 SET @OLD_CHARACTER_SET_CLIENT=@@CHARACTER_SET_CLIENT */;
/*!40101 SET NAMES utf8 */;
/*!50503 SET NAMES utf8mb4 */;
/*!40103 SET @OLD_TIME_ZONE=@@TIME_ZONE */;
/*!40103 SET TIME_ZONE='+00:00' */;
/*!40014 SET @OLD_FOREIGN_KEY_CHECKS=@@FOREIGN_KEY_CHECKS, FOREIGN_KEY_CHECKS=0 */;
/*!40101 SET @OLD_SQL_MODE=@@SQL_MODE, SQL_MODE='NO_AUTO_VALUE_ON_ZERO' */;
/*!40111 SET @OLD_SQL_NOTES=@@SQL_NOTES, SQL_NOTES=0 */;

DELETE FROM `user_roles`;
INSERT INTO `user_roles` (`id`, `name`, `slug`, `description`, `permissions`, `status`, `created_at`, `updated_at`, `deleted_at`) VALUES
	(1, 'Admin', 'admin', 'Acesso total ao sistema.', '["*"]', 1, '2026-10-06 10:27:06', '2026-10-06 10:27:06', NULL),
	(2, 'User', 'user', 'Usuario autenticado padrao.', '["forms.read", "forms.submit", "profile.read", "profile.update"]', 1, '2026-10-06 10:27:06', '2026-10-06 10:27:06', NULL),
	(3, 'Guest', 'guest', 'Acesso publico, somente leitura.', '["forms.read"]', 1, '2026-10-06 10:27:06', '2026-10-06 10:27:06', NULL),
	(5, 'Teste QA', 'teste-qa', 'Atualizado via teste', '["ping"]', 1, '2026-10-06 10:27:06', '2026-10-06 10:27:06', '2026-09-20 20:45:31'),
	(6, 'Superuser', 'superuser', 'Acima de admin. Exclusivo do modulo Empresa; oculto nos controles de perfil.', '["*"]', 1, '2026-10-22 15:30:00', '2026-10-22 15:30:00', NULL);

/*!40103 SET TIME_ZONE=IFNULL(@OLD_TIME_ZONE, 'system') */;
/*!40101 SET SQL_MODE=IFNULL(@OLD_SQL_MODE, '') */;
/*!40014 SET FOREIGN_KEY_CHECKS=IFNULL(@OLD_FOREIGN_KEY_CHECKS, 1) */;
/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40111 SET SQL_NOTES=IFNULL(@OLD_SQL_NOTES, 1) */;
