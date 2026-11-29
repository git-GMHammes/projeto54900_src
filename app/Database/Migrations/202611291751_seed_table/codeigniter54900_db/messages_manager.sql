/*!40101 SET @OLD_CHARACTER_SET_CLIENT=@@CHARACTER_SET_CLIENT */;
/*!40101 SET NAMES utf8 */;
/*!50503 SET NAMES utf8mb4 */;
/*!40103 SET @OLD_TIME_ZONE=@@TIME_ZONE */;
/*!40103 SET TIME_ZONE='+00:00' */;
/*!40014 SET @OLD_FOREIGN_KEY_CHECKS=@@FOREIGN_KEY_CHECKS, FOREIGN_KEY_CHECKS=0 */;
/*!40101 SET @OLD_SQL_MODE=@@SQL_MODE, SQL_MODE='NO_AUTO_VALUE_ON_ZERO' */;
/*!40111 SET @OLD_SQL_NOTES=@@SQL_NOTES, SQL_NOTES=0 */;

DELETE FROM `messages_manager`;
INSERT INTO `messages_manager` (`id`, `company_id`, `sender_user_manager_id`, `recipient_user_manager_id`, `content`, `status`, `scheduled_at`, `sent_at`, `read_at`, `created_at`, `updated_at`, `deleted_at`) VALUES
	(20, 1, 1, 5, 'ⓘMensagem* ⓘMen   sagem*ⓘM ensagem*ⓘMensagem*ⓘMens agem*ⓘMensagem*ⓘMensage m*ⓘMensagem*ⓘMen sagem*ⓘMensage m*ⓘMensage m*', 'scheduled', '2027-11-06 22:07:00', '2027-11-06 22:07:00', '2027-11-06 22:07:00', '2026-10-06 10:27:05', '2026-10-06 10:27:05', NULL),
	(23, 1, 1, NULL, 'Valor ⓘ Men sagem*Valor ⓘ Mensag em*Valor ⓘ Mensag em*Valor ⓘ Mens  agem*Valor ⓘ Mensa gem*Valor ⓘ Mensagem*Valor ⓘ Mensagem*Valor ⓘ Mens agem*', 'sent', NULL, '2026-10-06 12:27:00', NULL, '2026-10-06 12:27:51', '2026-10-06 14:53:54', NULL),
	(24, 1, 1, NULL, 'Nome do grupo ⓘMensagem* Nome do grupo ⓘMensagem* Nome do grupo ⓘMensagem* Nome do grupo ⓘMensagem* Nome do grupo ⓘMensagem* Nome do grupo ⓘMensagem*', 'sent', NULL, '2026-10-06 12:28:23', NULL, '2026-10-06 12:28:23', '2026-10-06 13:19:48', NULL),
	(31, 1, 1, 4, 'Envia uma mensagem a um usuário, agora ou em data e hora programadas. Envia uma mensagem a um usuário, agora ou em data e hora programadas. Envia uma mensagem a um usuário, agora ou em data e hora programadas.', 'sent', NULL, '2026-10-06 14:48:37', '2026-10-06 16:15:05', '2026-10-06 14:48:37', '2026-10-06 16:15:05', NULL),
	(32, 1, 1, NULL, 'Envia uma mensagem a todos os membros ativos de um grupo, agora ou em data e hora programadas. Você precisa ser membro do grupo. Envia uma mensagem a todos os membros ativos de um grupo, agora ou em data e hora programadas. Você precisa ser membro do grupo.', 'sent', NULL, '2026-10-06 14:56:26', NULL, '2026-10-06 14:56:26', '2026-10-06 14:56:26', NULL),
	(36, 1, 1, 15, 'teste', 'sent', NULL, '2026-10-06 16:09:58', NULL, '2026-10-06 16:09:58', '2026-10-06 16:09:58', NULL),
	(37, 1, 1, 15, 'Qual foi?', 'sent', NULL, '2026-10-06 16:10:07', NULL, '2026-10-06 16:10:07', '2026-10-06 16:10:07', NULL),
	(38, 1, 1, 6, 'Teste', 'sent', NULL, '2026-10-06 16:10:26', NULL, '2026-10-06 16:10:26', '2026-10-06 16:10:26', NULL),
	(39, 1, 4, 1, 'Fala', 'sent', NULL, '2026-10-06 16:15:11', '2026-10-06 16:15:23', '2026-10-06 16:15:11', '2026-10-06 16:15:23', NULL),
	(40, 1, 1, 4, 'E ae????', 'sent', NULL, '2026-10-06 16:15:29', '2026-10-06 16:15:30', '2026-10-06 16:15:29', '2026-10-06 16:15:30', NULL),
	(45, 1, 1, 4, 'Valor', 'sent', NULL, '2026-10-06 17:34:29', '2026-10-06 17:34:53', '2026-10-06 17:34:29', '2026-10-06 17:34:53', NULL),
	(46, 1, 1, 4, 'teste', 'sent', NULL, '2026-10-06 17:34:37', '2026-10-06 17:34:53', '2026-10-06 17:34:37', '2026-10-06 17:34:53', NULL),
	(47, 1, 1, 4, 'Valor', 'sent', NULL, '2026-10-06 17:35:00', '2026-10-06 19:15:15', '2026-10-06 17:35:00', '2026-10-06 19:15:15', NULL),
	(48, 1, 1, 4, 'Dica', 'sent', NULL, '2026-10-06 17:35:05', '2026-10-06 19:15:15', '2026-10-06 17:35:05', '2026-10-06 19:15:15', NULL),
	(51, 1, 4, NULL, 'Ola', 'sent', NULL, '2026-10-06 18:38:46', NULL, '2026-10-06 18:38:46', '2026-10-06 18:38:46', NULL),
	(52, 1, 1, NULL, 'Fala comigo', 'sent', NULL, '2026-10-06 18:39:03', NULL, '2026-10-06 18:39:03', '2026-10-06 18:39:03', NULL),
	(59, 1, 4, NULL, '@Otávio Almeida Ola', 'sent', NULL, '2026-10-06 19:14:16', NULL, '2026-10-06 19:14:16', '2026-10-06 19:14:16', NULL),
	(60, 1, 1, NULL, 'Fala @Gabriela Costa', 'sent', NULL, '2026-10-06 19:14:59', NULL, '2026-10-06 19:14:59', '2026-10-06 19:14:59', NULL),
	(67, 1, 1, 4, 'Fala comigo!!', 'sent', NULL, '2026-10-06 19:27:52', '2026-10-06 19:27:58', '2026-10-06 19:27:52', '2026-10-06 19:27:58', NULL),
	(68, 1, 4, 1, 'Fala!!!!', 'sent', '2026-10-07 07:15:00', '2026-10-07 07:15:00', NULL, '2026-10-06 19:29:35', '2026-10-11 13:41:29', NULL),
	(82, 1, 142, 154, 'Faaaaalaaaaaa comigo!!!!', 'sent', NULL, '2026-10-22 16:16:57', NULL, '2026-10-22 16:16:57', '2026-10-22 16:16:57', NULL),
	(83, 1, 142, 154, 'Localização compartilhada: Colégio La Salle Abel - Ensino Médio, 215, Rua Doutor Paulo César (geo:-22.898200,-43.106900;u=14871)', 'sent', NULL, '2026-10-22 16:17:26', NULL, '2026-10-22 16:17:26', '2026-10-22 16:17:26', NULL),
	(84, 1, 142, 137, 'Ola, teste!!!!', 'sent', NULL, '2026-10-22 16:17:52', NULL, '2026-10-22 16:17:52', '2026-10-22 16:17:52', NULL),
	(85, 1, 142, 137, 'Viu???', 'sent', NULL, '2026-10-22 16:19:10', NULL, '2026-10-22 16:19:10', '2026-10-22 16:19:10', NULL);

/*!40103 SET TIME_ZONE=IFNULL(@OLD_TIME_ZONE, 'system') */;
/*!40101 SET SQL_MODE=IFNULL(@OLD_SQL_MODE, '') */;
/*!40014 SET FOREIGN_KEY_CHECKS=IFNULL(@OLD_FOREIGN_KEY_CHECKS, 1) */;
/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40111 SET SQL_NOTES=IFNULL(@OLD_SQL_NOTES, 1) */;
