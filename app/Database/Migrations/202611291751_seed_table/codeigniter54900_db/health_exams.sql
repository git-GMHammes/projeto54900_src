/*!40101 SET @OLD_CHARACTER_SET_CLIENT=@@CHARACTER_SET_CLIENT */;
/*!40101 SET NAMES utf8 */;
/*!50503 SET NAMES utf8mb4 */;
/*!40103 SET @OLD_TIME_ZONE=@@TIME_ZONE */;
/*!40103 SET TIME_ZONE='+00:00' */;
/*!40014 SET @OLD_FOREIGN_KEY_CHECKS=@@FOREIGN_KEY_CHECKS, FOREIGN_KEY_CHECKS=0 */;
/*!40101 SET @OLD_SQL_MODE=@@SQL_MODE, SQL_MODE='NO_AUTO_VALUE_ON_ZERO' */;
/*!40111 SET @OLD_SQL_NOTES=@@SQL_NOTES, SQL_NOTES=0 */;

DELETE FROM `health_exams`;
INSERT INTO `health_exams` (`id`, `company_id`, `record_id`, `name`, `requested_at`, `result_at`, `result_text`, `status`, `created_at`, `updated_at`, `deleted_at`) VALUES
	(8, 1, 18, 'Hemograma completo', '2026-11-22 20:32:29', '2026-11-22 20:32:29', 'Dentro dos valores de referência (teste)', 'done', '2026-11-22 20:32:29', '2026-11-22 20:32:29', NULL),
	(9, 1, 19, 'Eletrocardiograma', '2026-11-22 20:32:29', NULL, NULL, 'requested', '2026-11-22 20:32:29', '2026-11-22 20:32:29', NULL),
	(10, 1, 19, 'Holter 24 horas', '2026-11-22 20:32:29', NULL, NULL, 'requested', '2026-11-22 20:32:29', '2026-11-22 20:32:29', NULL),
	(11, 1, 20, 'Radiografia de tórax', '2026-11-22 20:32:29', '2026-11-22 20:32:29', 'Sem alterações (teste)', 'done', '2026-11-22 20:32:29', '2026-11-22 20:32:29', NULL),
	(12, 1, 20, 'Cultura de escarro', '2026-11-22 20:32:29', NULL, NULL, 'cancelled', '2026-11-22 20:32:29', '2026-11-22 20:32:29', NULL),
	(13, 1, 23, 'Hemograma completo', '2026-11-20 21:52:34', '2026-11-21 21:52:34', 'Resultado dentro do esperado (teste)', 'done', '2026-11-22 21:52:34', '2026-11-22 21:52:34', NULL),
	(14, 1, 23, 'Glicemia de jejum', '2026-11-19 21:52:34', '2026-11-20 21:52:34', 'Resultado dentro do esperado (teste)', 'done', '2026-11-22 21:52:34', '2026-11-22 21:52:34', NULL),
	(15, 1, 23, 'Colesterol total e frações', '2026-11-18 21:52:34', '2026-11-19 21:52:34', 'Resultado dentro do esperado (teste)', 'done', '2026-11-22 21:52:34', '2026-11-22 21:52:34', NULL),
	(16, 1, 23, 'Triglicerídeos', '2026-11-17 21:52:34', '2026-11-18 21:52:34', 'Resultado dentro do esperado (teste)', 'done', '2026-11-22 21:52:34', '2026-11-22 21:52:34', NULL),
	(17, 1, 23, 'Ácido úrico', '2026-11-16 21:52:34', NULL, NULL, 'requested', '2026-11-22 21:52:34', '2026-11-22 21:52:34', NULL),
	(18, 1, 23, 'Ureia e creatinina', '2026-11-15 21:52:34', '2026-11-16 21:52:34', 'Resultado dentro do esperado (teste)', 'done', '2026-11-22 21:52:34', '2026-11-22 21:52:34', NULL),
	(19, 1, 23, 'TSH', '2026-11-14 21:52:34', NULL, NULL, 'requested', '2026-11-22 21:52:34', '2026-11-22 21:52:34', NULL),
	(20, 1, 23, 'Urina tipo 1', '2026-11-13 21:52:34', '2026-11-14 21:52:34', 'Resultado dentro do esperado (teste)', 'done', '2026-11-22 21:52:34', '2026-11-22 21:52:34', NULL),
	(21, 1, 23, 'Eletrocardiograma', '2026-11-12 21:52:34', NULL, NULL, 'requested', '2026-11-22 21:52:34', '2026-11-22 21:52:34', NULL),
	(22, 1, 23, 'Ultrassom abdominal', '2026-11-11 21:52:34', NULL, NULL, 'cancelled', '2026-11-22 21:52:34', '2026-11-22 21:52:34', NULL),
	(23, 1, 24, 'Hemograma completo', '2026-11-20 21:52:34', '2026-11-21 21:52:34', 'Resultado dentro do esperado (teste)', 'done', '2026-11-22 21:52:34', '2026-11-22 21:52:34', NULL),
	(24, 1, 24, 'Glicemia de jejum', '2026-11-19 21:52:34', '2026-11-20 21:52:34', 'Resultado dentro do esperado (teste)', 'done', '2026-11-22 21:52:34', '2026-11-22 21:52:34', NULL),
	(25, 1, 24, 'Colesterol total e frações', '2026-11-18 21:52:34', '2026-11-19 21:52:34', 'Resultado dentro do esperado (teste)', 'done', '2026-11-22 21:52:34', '2026-11-22 21:52:34', NULL),
	(26, 1, 24, 'Triglicerídeos', '2026-11-17 21:52:34', '2026-11-18 21:52:34', 'Resultado dentro do esperado (teste)', 'done', '2026-11-22 21:52:34', '2026-11-22 21:52:34', NULL),
	(27, 1, 24, 'Ácido úrico', '2026-11-16 21:52:34', NULL, NULL, 'requested', '2026-11-22 21:52:34', '2026-11-22 21:52:34', NULL),
	(28, 1, 24, 'Ureia e creatinina', '2026-11-15 21:52:34', '2026-11-16 21:52:34', 'Resultado dentro do esperado (teste)', 'done', '2026-11-22 21:52:34', '2026-11-22 21:52:34', NULL),
	(29, 1, 24, 'TSH', '2026-11-14 21:52:34', NULL, NULL, 'requested', '2026-11-22 21:52:34', '2026-11-22 21:52:34', NULL),
	(30, 1, 24, 'Urina tipo 1', '2026-11-13 21:52:34', '2026-11-14 21:52:34', 'Resultado dentro do esperado (teste)', 'done', '2026-11-22 21:52:34', '2026-11-22 21:52:34', NULL),
	(31, 1, 24, 'Eletrocardiograma', '2026-11-12 21:52:34', NULL, NULL, 'requested', '2026-11-22 21:52:34', '2026-11-22 21:52:34', NULL),
	(32, 1, 24, 'Ultrassom abdominal', '2026-11-11 21:52:34', NULL, NULL, 'cancelled', '2026-11-22 21:52:34', '2026-11-22 21:52:34', NULL);

/*!40103 SET TIME_ZONE=IFNULL(@OLD_TIME_ZONE, 'system') */;
/*!40101 SET SQL_MODE=IFNULL(@OLD_SQL_MODE, '') */;
/*!40014 SET FOREIGN_KEY_CHECKS=IFNULL(@OLD_FOREIGN_KEY_CHECKS, 1) */;
/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40111 SET SQL_NOTES=IFNULL(@OLD_SQL_NOTES, 1) */;
