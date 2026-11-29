/*!40101 SET @OLD_CHARACTER_SET_CLIENT=@@CHARACTER_SET_CLIENT */;
/*!40101 SET NAMES utf8 */;
/*!50503 SET NAMES utf8mb4 */;
/*!40103 SET @OLD_TIME_ZONE=@@TIME_ZONE */;
/*!40103 SET TIME_ZONE='+00:00' */;
/*!40014 SET @OLD_FOREIGN_KEY_CHECKS=@@FOREIGN_KEY_CHECKS, FOREIGN_KEY_CHECKS=0 */;
/*!40101 SET @OLD_SQL_MODE=@@SQL_MODE, SQL_MODE='NO_AUTO_VALUE_ON_ZERO' */;
/*!40111 SET @OLD_SQL_NOTES=@@SQL_NOTES, SQL_NOTES=0 */;

DELETE FROM `health_registrations`;
INSERT INTO `health_registrations` (`id`, `company_id`, `subject_type`, `user_id`, `council`, `registration_number`, `state`, `specialty`, `rqe`, `valid_until`, `status`, `notes`, `created_at`, `updated_at`, `deleted_at`) VALUES
	(16, 1, 'user', 137, 'CRM', '200001', 'RJ', 'Cardiologia', NULL, '2030-12-31', 'active', 'Cadastro de teste', '2026-11-22 21:07:30', '2026-11-22 21:07:30', NULL),
	(17, 1, 'user', 140, 'CRM', '200002', 'RJ', 'Pediatria', NULL, '2030-12-31', 'active', 'Cadastro de teste', '2026-11-22 21:07:30', '2026-11-22 21:07:30', NULL),
	(18, 1, 'user', 143, 'CRM', '200003', 'RJ', 'Dermatologia', NULL, '2030-12-31', 'active', 'Cadastro de teste', '2026-11-22 21:07:30', '2026-11-22 21:07:30', NULL),
	(19, 1, 'user', 146, 'CRM', '200004', 'RJ', 'Ortopedia', NULL, '2030-12-31', 'active', 'Cadastro de teste', '2026-11-22 21:07:30', '2026-11-22 21:07:30', NULL),
	(20, 1, 'user', 149, 'CRM', '200005', 'RJ', 'Clínica geral', NULL, '2030-12-31', 'active', 'Cadastro de teste', '2026-11-22 21:07:30', '2026-11-22 21:07:30', NULL),
	(21, 1, 'user', 152, 'CRM', '200006', 'RJ', 'Cardiologia', NULL, '2030-12-31', 'active', 'Cadastro de teste', '2026-11-22 21:07:30', '2026-11-22 21:07:30', NULL),
	(22, 5, 'user', 156, 'CRM', '200007', 'RJ', 'Pediatria', NULL, '2030-12-31', 'active', 'Cadastro de teste', '2026-11-22 21:07:30', '2026-11-22 21:07:30', NULL),
	(23, 6, 'user', 159, 'CRM', '200008', 'RJ', 'Dermatologia', NULL, '2030-12-31', 'active', 'Cadastro de teste', '2026-11-22 21:07:30', '2026-11-22 21:07:30', NULL),
	(24, 7, 'user', 162, 'CRM', '200009', 'RJ', 'Ortopedia', NULL, '2030-12-31', 'active', 'Cadastro de teste', '2026-11-22 21:07:30', '2026-11-22 21:07:30', NULL),
	(25, 8, 'user', 165, 'CRM', '200010', 'RJ', 'Clínica geral', NULL, '2030-12-31', 'active', 'Cadastro de teste', '2026-11-22 21:07:30', '2026-11-22 21:07:30', NULL);

/*!40103 SET TIME_ZONE=IFNULL(@OLD_TIME_ZONE, 'system') */;
/*!40101 SET SQL_MODE=IFNULL(@OLD_SQL_MODE, '') */;
/*!40014 SET FOREIGN_KEY_CHECKS=IFNULL(@OLD_FOREIGN_KEY_CHECKS, 1) */;
/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40111 SET SQL_NOTES=IFNULL(@OLD_SQL_NOTES, 1) */;
