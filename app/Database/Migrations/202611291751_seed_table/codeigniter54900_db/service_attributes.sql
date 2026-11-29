/*!40101 SET @OLD_CHARACTER_SET_CLIENT=@@CHARACTER_SET_CLIENT */;
/*!40101 SET NAMES utf8 */;
/*!50503 SET NAMES utf8mb4 */;
/*!40103 SET @OLD_TIME_ZONE=@@TIME_ZONE */;
/*!40103 SET TIME_ZONE='+00:00' */;
/*!40014 SET @OLD_FOREIGN_KEY_CHECKS=@@FOREIGN_KEY_CHECKS, FOREIGN_KEY_CHECKS=0 */;
/*!40101 SET @OLD_SQL_MODE=@@SQL_MODE, SQL_MODE='NO_AUTO_VALUE_ON_ZERO' */;
/*!40111 SET @OLD_SQL_NOTES=@@SQL_NOTES, SQL_NOTES=0 */;

DELETE FROM `service_attributes`;
INSERT INTO `service_attributes` (`id`, `company_id`, `service_id`, `group_code`, `field_code`, `label`, `value`, `unit`, `sort_order`, `created_at`, `updated_at`, `deleted_at`) VALUES
	(540, 1, 24, 'tecnico', 'metodo', 'M', 'Autoclave a vapor saturado', NULL, 10, '2026-10-21 19:48:22', '2026-10-21 19:48:22', NULL),
	(541, 1, 25, 'tecnico', 'periodicidade', 'Periodicidade', '6', 'meses', 10, '2026-10-21 19:48:22', '2026-10-21 19:48:22', NULL),
	(542, 1, 26, 'tecnico', 'norma', 'Norma de refer', 'ABNT NBR IEC 60601-1', NULL, 10, '2026-10-21 19:48:22', '2026-10-21 19:48:22', NULL),
	(543, 1, 27, 'tecnico', 'produto', 'Saneante utilizado', 'Quatern', NULL, 10, '2026-10-21 19:48:22', '2026-10-21 19:48:22', NULL),
	(544, 1, 28, 'legal', 'licenca', 'Licen', 'LO-2026-0451', NULL, 10, '2026-10-21 19:48:22', '2026-10-21 19:48:22', NULL),
	(545, 1, 29, 'legal', 'certificado', 'Validade do certificado', '90', 'dias', 10, '2026-10-21 19:48:22', '2026-10-21 19:48:22', NULL),
	(546, 1, 30, 'tecnico', 'temperatura', 'Temperatura de transporte', '4', '', 10, '2026-10-21 19:48:22', '2026-10-21 19:48:22', NULL),
	(547, 1, 31, 'tecnico', 'ciclo', 'Ciclo de lavagem', 'T', NULL, 10, '2026-10-21 19:48:22', '2026-10-21 19:48:22', NULL),
	(548, 1, 32, 'tecnico', 'filtro', 'Classe do filtro', 'HEPA H13', NULL, 10, '2026-10-21 19:48:22', '2026-10-21 19:48:22', NULL),
	(549, 1, 33, 'legal', 'laudo', 'Emite laudo', 'sim', NULL, 10, '2026-10-21 19:48:22', '2026-10-21 19:48:22', NULL),
	(550, 1, 34, 'comercial', 'carga_horaria', 'Carga hor', '4', 'h', 10, '2026-10-21 19:48:22', '2026-10-21 19:48:22', NULL),
	(551, 1, 35, 'comercial', 'modalidade', 'Modalidade', 'Presencial', NULL, 10, '2026-10-21 19:48:22', '2026-10-21 19:48:22', NULL),
	(552, 1, 36, 'tecnico', 'pressao', 'Press', '10', 'bar', 10, '2026-10-21 19:48:22', '2026-10-21 19:48:22', NULL),
	(553, 1, 37, 'comercial', 'garantia', 'Garantia do reparo', '90', 'dias', 10, '2026-10-21 19:48:22', '2026-10-21 19:48:22', NULL),
	(554, 1, 38, 'legal', 'classe', 'Classe do res', 'Grupo B', NULL, 10, '2026-10-21 19:48:22', '2026-10-21 19:48:22', NULL);

/*!40103 SET TIME_ZONE=IFNULL(@OLD_TIME_ZONE, 'system') */;
/*!40101 SET SQL_MODE=IFNULL(@OLD_SQL_MODE, '') */;
/*!40014 SET FOREIGN_KEY_CHECKS=IFNULL(@OLD_FOREIGN_KEY_CHECKS, 1) */;
/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40111 SET SQL_NOTES=IFNULL(@OLD_SQL_NOTES, 1) */;
