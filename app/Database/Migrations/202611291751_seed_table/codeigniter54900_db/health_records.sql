/*!40101 SET @OLD_CHARACTER_SET_CLIENT=@@CHARACTER_SET_CLIENT */;
/*!40101 SET NAMES utf8 */;
/*!50503 SET NAMES utf8mb4 */;
/*!40103 SET @OLD_TIME_ZONE=@@TIME_ZONE */;
/*!40103 SET TIME_ZONE='+00:00' */;
/*!40014 SET @OLD_FOREIGN_KEY_CHECKS=@@FOREIGN_KEY_CHECKS, FOREIGN_KEY_CHECKS=0 */;
/*!40101 SET @OLD_SQL_MODE=@@SQL_MODE, SQL_MODE='NO_AUTO_VALUE_ON_ZERO' */;
/*!40111 SET @OLD_SQL_NOTES=@@SQL_NOTES, SQL_NOTES=0 */;

DELETE FROM `health_records`;
INSERT INTO `health_records` (`id`, `company_id`, `patient_id`, `professional_id`, `service_order_id`, `complaint`, `anamnesis`, `diagnosis`, `cid10`, `conduct`, `notes`, `status`, `signed_at`, `created_at`, `updated_at`, `deleted_at`) VALUES
	(18, 1, 29, 21, NULL, 'Dor de cabeça há 3 dias', 'Sem febre; histórico de enxaqueca.', 'Cefaleia tensional', 'G44.2', 'Hidratação e analgésico se necessário.', 'Prontuário de teste', 'draft', NULL, '2026-11-22 20:32:29', '2026-11-22 21:07:30', NULL),
	(19, 1, 29, 16, NULL, 'Palpitações ocasionais', 'Episódios após esforço.', 'Taquicardia sinusal', 'R00.0', 'Solicitar ECG e holter.', 'Prontuário de teste', 'draft', NULL, '2026-11-22 20:32:29', '2026-11-22 21:07:30', NULL),
	(20, 1, 26, 17, NULL, 'Tosse persistente', 'Duas semanas, sem febre.', 'Bronquite aguda', 'J20.9', 'Repouso e observação.', 'Prontuário de teste', 'draft', NULL, '2026-11-22 20:32:29', '2026-11-22 21:07:30', NULL),
	(21, 1, 27, 18, NULL, 'Ansiedade', 'Insônia e irritabilidade.', 'Transtorno de ansiedade', 'F41.1', 'Acompanhamento semanal.', 'Prontuário de teste', 'signed', '2026-11-22 20:32:29', '2026-11-22 20:32:29', '2026-11-22 21:07:30', NULL),
	(22, 1, 30, 21, NULL, 'Orientação alimentar', 'Ganho de peso no último ano.', 'Sobrepeso', 'E66.3', 'Plano alimentar e retorno em 30 dias.', 'Prontuário de teste', 'cancelled', NULL, '2026-11-22 20:32:29', '2026-11-22 21:07:30', NULL),
	(23, 1, 28, 21, NULL, 'Acompanhamento de sinais vitais', 'Aferições de rotina (teste).', 'Acompanhamento', NULL, NULL, 'Prontuário de teste', 'draft', NULL, '2026-11-22 21:21:57', '2026-11-22 21:21:57', NULL),
	(24, 1, 26, 17, NULL, 'Acompanhamento de sinais vitais', 'Aferições de rotina (teste).', 'Acompanhamento', NULL, NULL, 'Prontuário de teste', 'draft', NULL, '2026-11-22 21:21:57', '2026-11-22 21:21:57', NULL);

/*!40103 SET TIME_ZONE=IFNULL(@OLD_TIME_ZONE, 'system') */;
/*!40101 SET SQL_MODE=IFNULL(@OLD_SQL_MODE, '') */;
/*!40014 SET FOREIGN_KEY_CHECKS=IFNULL(@OLD_FOREIGN_KEY_CHECKS, 1) */;
/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40111 SET SQL_NOTES=IFNULL(@OLD_SQL_NOTES, 1) */;
