/*!40101 SET @OLD_CHARACTER_SET_CLIENT=@@CHARACTER_SET_CLIENT */;
/*!40101 SET NAMES utf8 */;
/*!50503 SET NAMES utf8mb4 */;
/*!40103 SET @OLD_TIME_ZONE=@@TIME_ZONE */;
/*!40103 SET TIME_ZONE='+00:00' */;
/*!40014 SET @OLD_FOREIGN_KEY_CHECKS=@@FOREIGN_KEY_CHECKS, FOREIGN_KEY_CHECKS=0 */;
/*!40101 SET @OLD_SQL_MODE=@@SQL_MODE, SQL_MODE='NO_AUTO_VALUE_ON_ZERO' */;
/*!40111 SET @OLD_SQL_NOTES=@@SQL_NOTES, SQL_NOTES=0 */;

DELETE FROM `health_allergies`;
INSERT INTO `health_allergies` (`id`, `company_id`, `patient_id`, `substance`, `reaction`, `severity`, `notes`, `created_at`, `updated_at`, `deleted_at`) VALUES
	(13, 1, 29, 'Penicilina', 'Urticária', 'moderate', 'Alergia de teste', '2026-11-22 20:32:29', '2026-11-22 21:07:30', NULL),
	(14, 1, 30, 'Dipirona', 'Falta de ar', 'severe', 'Alergia de teste', '2026-11-22 20:32:29', '2026-11-22 21:07:30', NULL),
	(15, 1, 31, 'Poeira doméstica', 'Espirros e coriza', 'mild', 'Alergia de teste', '2026-11-22 20:32:29', '2026-11-22 21:07:30', NULL),
	(16, 1, 28, 'Amendoim', 'Inchaço nos lábios', 'severe', 'Alergia de teste', '2026-11-22 20:32:29', '2026-11-22 21:07:30', NULL),
	(17, 1, 29, 'Látex', 'Vermelhidão na pele', 'mild', 'Alergia de teste', '2026-11-22 20:32:29', '2026-11-22 21:07:30', NULL);

/*!40103 SET TIME_ZONE=IFNULL(@OLD_TIME_ZONE, 'system') */;
/*!40101 SET SQL_MODE=IFNULL(@OLD_SQL_MODE, '') */;
/*!40014 SET FOREIGN_KEY_CHECKS=IFNULL(@OLD_FOREIGN_KEY_CHECKS, 1) */;
/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40111 SET SQL_NOTES=IFNULL(@OLD_SQL_NOTES, 1) */;
