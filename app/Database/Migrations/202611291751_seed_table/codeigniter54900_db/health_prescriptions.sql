/*!40101 SET @OLD_CHARACTER_SET_CLIENT=@@CHARACTER_SET_CLIENT */;
/*!40101 SET NAMES utf8 */;
/*!50503 SET NAMES utf8mb4 */;
/*!40103 SET @OLD_TIME_ZONE=@@TIME_ZONE */;
/*!40103 SET TIME_ZONE='+00:00' */;
/*!40014 SET @OLD_FOREIGN_KEY_CHECKS=@@FOREIGN_KEY_CHECKS, FOREIGN_KEY_CHECKS=0 */;
/*!40101 SET @OLD_SQL_MODE=@@SQL_MODE, SQL_MODE='NO_AUTO_VALUE_ON_ZERO' */;
/*!40111 SET @OLD_SQL_NOTES=@@SQL_NOTES, SQL_NOTES=0 */;

DELETE FROM `health_prescriptions`;
INSERT INTO `health_prescriptions` (`id`, `company_id`, `record_id`, `medication`, `dosage`, `frequency`, `duration`, `instructions`, `created_at`, `updated_at`, `deleted_at`) VALUES
	(10, 1, 18, 'Dipirona 500 mg', '1 comprimido', 'A cada 8 horas', '3 dias', 'Tomar se dor (teste)', '2026-11-22 20:32:29', '2026-11-22 20:32:29', NULL),
	(11, 1, 18, 'Paracetamol 750 mg', '1 comprimido', 'A cada 6 horas', '2 dias', 'Após as refeições (teste)', '2026-11-22 20:32:29', '2026-11-22 20:32:29', NULL),
	(12, 1, 19, 'Propranolol 40 mg', '1 comprimido', '2 vezes ao dia', '30 dias', 'Não suspender sem orientação (teste)', '2026-11-22 20:32:29', '2026-11-22 20:32:29', NULL),
	(13, 1, 20, 'Acetilcisteína 600 mg', '1 sachê', '1 vez ao dia', '7 dias', 'Diluir em água (teste)', '2026-11-22 20:32:29', '2026-11-22 20:32:29', NULL),
	(14, 1, 20, 'Amoxicilina 500 mg', '1 cápsula', 'A cada 8 horas', '7 dias', 'Completar o tratamento (teste)', '2026-11-22 20:32:29', '2026-11-22 20:32:29', NULL),
	(15, 1, 23, 'Dipirona 500 mg', '1 comprimido', 'A cada 8 horas', '3 dias', 'Receita de teste', '2026-11-22 21:52:34', '2026-11-22 21:52:34', NULL),
	(16, 1, 23, 'Paracetamol 750 mg', '1 comprimido', 'A cada 6 horas', '2 dias', 'Receita de teste', '2026-11-22 21:52:34', '2026-11-22 21:52:34', NULL),
	(17, 1, 23, 'Ibuprofeno 400 mg', '1 comprimido', 'A cada 8 horas', '3 dias', 'Receita de teste', '2026-11-22 21:52:34', '2026-11-22 21:52:34', NULL),
	(18, 1, 23, 'Omeprazol 20 mg', '1 cápsula', '1 vez ao dia', '14 dias', 'Receita de teste', '2026-11-22 21:52:34', '2026-11-22 21:52:34', NULL),
	(19, 1, 23, 'Losartana 50 mg', '1 comprimido', '1 vez ao dia', '30 dias', 'Receita de teste', '2026-11-22 21:52:34', '2026-11-22 21:52:34', NULL),
	(20, 1, 23, 'Metformina 850 mg', '1 comprimido', '2 vezes ao dia', '30 dias', 'Receita de teste', '2026-11-22 21:52:34', '2026-11-22 21:52:34', NULL),
	(21, 1, 23, 'Sinvastatina 20 mg', '1 comprimido', 'À noite', '30 dias', 'Receita de teste', '2026-11-22 21:52:34', '2026-11-22 21:52:34', NULL),
	(22, 1, 23, 'Loratadina 10 mg', '1 comprimido', '1 vez ao dia', '7 dias', 'Receita de teste', '2026-11-22 21:52:34', '2026-11-22 21:52:34', NULL),
	(23, 1, 23, 'Amoxicilina 500 mg', '1 cápsula', 'A cada 8 horas', '7 dias', 'Receita de teste', '2026-11-22 21:52:34', '2026-11-22 21:52:34', NULL),
	(24, 1, 23, 'Vitamina D 2000 UI', '1 cápsula', '1 vez ao dia', '60 dias', 'Receita de teste', '2026-11-22 21:52:34', '2026-11-22 21:52:34', NULL),
	(25, 1, 24, 'Dipirona 500 mg', '1 comprimido', 'A cada 8 horas', '3 dias', 'Receita de teste', '2026-11-22 21:52:34', '2026-11-22 21:52:34', NULL),
	(26, 1, 24, 'Paracetamol 750 mg', '1 comprimido', 'A cada 6 horas', '2 dias', 'Receita de teste', '2026-11-22 21:52:34', '2026-11-22 21:52:34', NULL),
	(27, 1, 24, 'Ibuprofeno 400 mg', '1 comprimido', 'A cada 8 horas', '3 dias', 'Receita de teste', '2026-11-22 21:52:34', '2026-11-22 21:52:34', NULL),
	(28, 1, 24, 'Omeprazol 20 mg', '1 cápsula', '1 vez ao dia', '14 dias', 'Receita de teste', '2026-11-22 21:52:34', '2026-11-22 21:52:34', NULL),
	(29, 1, 24, 'Losartana 50 mg', '1 comprimido', '1 vez ao dia', '30 dias', 'Receita de teste', '2026-11-22 21:52:34', '2026-11-22 21:52:34', NULL),
	(30, 1, 24, 'Metformina 850 mg', '1 comprimido', '2 vezes ao dia', '30 dias', 'Receita de teste', '2026-11-22 21:52:34', '2026-11-22 21:52:34', NULL),
	(31, 1, 24, 'Sinvastatina 20 mg', '1 comprimido', 'À noite', '30 dias', 'Receita de teste', '2026-11-22 21:52:34', '2026-11-22 21:52:34', NULL),
	(32, 1, 24, 'Loratadina 10 mg', '1 comprimido', '1 vez ao dia', '7 dias', 'Receita de teste', '2026-11-22 21:52:34', '2026-11-22 21:52:34', NULL),
	(33, 1, 24, 'Amoxicilina 500 mg', '1 cápsula', 'A cada 8 horas', '7 dias', 'Receita de teste', '2026-11-22 21:52:34', '2026-11-22 21:52:34', NULL),
	(34, 1, 24, 'Vitamina D 2000 UI', '1 cápsula', '1 vez ao dia', '60 dias', 'Receita de teste', '2026-11-22 21:52:34', '2026-11-22 21:52:34', NULL);

/*!40103 SET TIME_ZONE=IFNULL(@OLD_TIME_ZONE, 'system') */;
/*!40101 SET SQL_MODE=IFNULL(@OLD_SQL_MODE, '') */;
/*!40014 SET FOREIGN_KEY_CHECKS=IFNULL(@OLD_FOREIGN_KEY_CHECKS, 1) */;
/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40111 SET SQL_NOTES=IFNULL(@OLD_SQL_NOTES, 1) */;
