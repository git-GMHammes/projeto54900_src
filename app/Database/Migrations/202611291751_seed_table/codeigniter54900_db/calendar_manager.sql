/*!40101 SET @OLD_CHARACTER_SET_CLIENT=@@CHARACTER_SET_CLIENT */;
/*!40101 SET NAMES utf8 */;
/*!50503 SET NAMES utf8mb4 */;
/*!40103 SET @OLD_TIME_ZONE=@@TIME_ZONE */;
/*!40103 SET TIME_ZONE='+00:00' */;
/*!40014 SET @OLD_FOREIGN_KEY_CHECKS=@@FOREIGN_KEY_CHECKS, FOREIGN_KEY_CHECKS=0 */;
/*!40101 SET @OLD_SQL_MODE=@@SQL_MODE, SQL_MODE='NO_AUTO_VALUE_ON_ZERO' */;
/*!40111 SET @OLD_SQL_NOTES=@@SQL_NOTES, SQL_NOTES=0 */;

DELETE FROM `calendar_manager`;
INSERT INTO `calendar_manager` (`id`, `company_id`, `google_calendar_id`, `user_manager_id`, `document_manager_id`, `summary`, `description`, `time_zone`, `location`, `background_color`, `foreground_color`, `access_role`, `is_primary`, `status`, `sort_order`, `map_manager_id`, `networking_manager_id`, `created_at`, `updated_at`, `deleted_at`) VALUES
	(1, 1, 'teste-3cwkw7ep@group.calendar.google.com', 1, NULL, 'Reunião de Sprint equipe', 'Sprint financeiro diretoria alinhamento suporte sprint diretoria planejamento diretoria suporte suporte', 'America/Bahia', 'Sede', '#008080', '#000000', 'writer', 0, 'active', 1, NULL, NULL, '2026-10-06 10:27:04', '2026-10-06 10:27:04', NULL),
	(2, 1, 'teste-88ivpdm0@group.calendar.google.com', 4, NULL, 'Reunião de Planejamento projeto', 'Planejamento suporte produto sprint planejamento diretoria planejamento', 'Europe/London', 'Sala 2', '#2E8B57', '#000000', 'owner', 0, 'active', 4, NULL, NULL, '2026-10-06 10:27:04', '2026-10-06 10:27:04', NULL),
	(3, 1, 'teste-iq90iapo@group.calendar.google.com', 1, NULL, 'Reunião de Kickoff produto', 'Equipe produto cliente planejamento financeiro diretoria', 'America/New_York', 'Auditório', '#1E90FF', '#000000', 'reader', 0, 'active', 2, NULL, NULL, '2026-10-06 10:27:04', '2026-10-06 10:27:04', NULL),
	(4, 1, 'teste-dufyht37@group.calendar.google.com', 4, NULL, 'Reunião de Alinhamento cliente', 'Financeiro financeiro diretoria alinhamento kickoff revisão financeiro revisão', 'America/Sao_Paulo', 'Sala 2', '#6A5ACD', '#000000', 'writer', 0, 'active', 5, NULL, NULL, '2026-10-06 10:27:04', '2026-10-06 10:27:04', NULL),
	(5, 1, 'teste-ifayu1km@group.calendar.google.com', 1, NULL, 'Reunião de Planejamento suporte', 'Planejamento equipe suporte suporte suporte financeiro kickoff equipe alinhamento produto financeiro', 'America/Sao_Paulo', 'Sala 1', '#4169E1', '#000000', 'writer', 0, 'active', 3, NULL, NULL, '2026-10-06 10:27:04', '2026-10-06 10:27:04', NULL),
	(6, 1, 'teste-a4bqa5mx@group.calendar.google.com', 4, NULL, 'Reunião de Produto planejamento', 'Financeiro suporte diretoria equipe financeiro alinhamento diretoria revisão revisão', 'America/Sao_Paulo', 'Remoto', '#2E8B57', '#000000', 'freeBusyReader', 0, 'active', 6, NULL, NULL, '2026-10-06 10:27:04', '2026-10-06 10:27:04', NULL);

/*!40103 SET TIME_ZONE=IFNULL(@OLD_TIME_ZONE, 'system') */;
/*!40101 SET SQL_MODE=IFNULL(@OLD_SQL_MODE, '') */;
/*!40014 SET FOREIGN_KEY_CHECKS=IFNULL(@OLD_FOREIGN_KEY_CHECKS, 1) */;
/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40111 SET SQL_NOTES=IFNULL(@OLD_SQL_NOTES, 1) */;
