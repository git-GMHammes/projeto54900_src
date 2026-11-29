/*!40101 SET @OLD_CHARACTER_SET_CLIENT=@@CHARACTER_SET_CLIENT */;
/*!40101 SET NAMES utf8 */;
/*!50503 SET NAMES utf8mb4 */;
/*!40103 SET @OLD_TIME_ZONE=@@TIME_ZONE */;
/*!40103 SET TIME_ZONE='+00:00' */;
/*!40014 SET @OLD_FOREIGN_KEY_CHECKS=@@FOREIGN_KEY_CHECKS, FOREIGN_KEY_CHECKS=0 */;
/*!40101 SET @OLD_SQL_MODE=@@SQL_MODE, SQL_MODE='NO_AUTO_VALUE_ON_ZERO' */;
/*!40111 SET @OLD_SQL_NOTES=@@SQL_NOTES, SQL_NOTES=0 */;

DELETE FROM `health_patients`;
INSERT INTO `health_patients` (`id`, `company_id`, `user_id`, `birth_date`, `sex`, `blood_type`, `insurance_name`, `insurance_number`, `emergency_contact_name`, `emergency_contact_phone`, `notes`, `status`, `created_at`, `updated_at`, `deleted_at`) VALUES
	(26, 1, 138, '1963-04-15', 'male', 'A-', 'Amil', '7000001', 'Contato Teste 1', '21999990001', 'Cadastro de teste', 'active', '2026-11-22 21:07:30', '2026-11-22 21:07:30', NULL),
	(27, 1, 141, '1966-07-28', 'other', 'B+', 'Bradesco Saúde', '7000002', 'Contato Teste 2', '21999990002', 'Cadastro de teste', 'active', '2026-11-22 21:07:30', '2026-11-22 21:07:30', NULL),
	(28, 1, 144, '1969-11-09', 'female', 'B-', 'SulAmérica', '7000003', 'Contato Teste 3', '21999990003', 'Cadastro de teste', 'active', '2026-11-22 21:07:30', '2026-11-22 21:07:30', NULL),
	(29, 1, 147, '1973-02-21', 'male', 'AB+', 'Unimed', '7000004', 'Contato Teste 4', '21999990004', 'Cadastro de teste', 'active', '2026-11-22 21:07:30', '2026-11-22 21:07:30', NULL),
	(30, 1, 150, '1976-06-05', 'other', 'AB-', 'Amil', '7000005', 'Contato Teste 5', '21999990005', 'Cadastro de teste', 'active', '2026-11-22 21:07:30', '2026-11-22 21:07:30', NULL),
	(31, 1, 153, '1979-09-18', 'female', 'O+', 'Bradesco Saúde', '7000006', 'Contato Teste 6', '21999990006', 'Cadastro de teste', 'active', '2026-11-22 21:07:30', '2026-11-22 21:07:30', NULL),
	(32, 5, 157, '1982-12-31', 'male', 'O-', 'SulAmérica', '7000007', 'Contato Teste 7', '21999990007', 'Cadastro de teste', 'active', '2026-11-22 21:07:30', '2026-11-22 21:07:30', NULL),
	(33, 6, 160, '1986-04-14', 'other', 'A+', 'Unimed', '7000008', 'Contato Teste 8', '21999990008', 'Cadastro de teste', 'active', '2026-11-22 21:07:30', '2026-11-22 21:07:30', NULL),
	(34, 7, 163, '1989-07-27', 'female', 'A-', 'Amil', '7000009', 'Contato Teste 9', '21999990009', 'Cadastro de teste', 'active', '2026-11-22 21:07:30', '2026-11-22 21:07:30', NULL),
	(35, 8, 166, '1992-11-08', 'male', 'B+', 'Bradesco Saúde', '7000010', 'Contato Teste 10', '21999990010', 'Cadastro de teste', 'active', '2026-11-22 21:07:30', '2026-11-22 21:07:30', NULL);

/*!40103 SET TIME_ZONE=IFNULL(@OLD_TIME_ZONE, 'system') */;
/*!40101 SET SQL_MODE=IFNULL(@OLD_SQL_MODE, '') */;
/*!40014 SET FOREIGN_KEY_CHECKS=IFNULL(@OLD_FOREIGN_KEY_CHECKS, 1) */;
/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40111 SET SQL_NOTES=IFNULL(@OLD_SQL_NOTES, 1) */;
