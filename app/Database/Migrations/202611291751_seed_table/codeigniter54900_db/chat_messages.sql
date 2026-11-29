/*!40101 SET @OLD_CHARACTER_SET_CLIENT=@@CHARACTER_SET_CLIENT */;
/*!40101 SET NAMES utf8 */;
/*!50503 SET NAMES utf8mb4 */;
/*!40103 SET @OLD_TIME_ZONE=@@TIME_ZONE */;
/*!40103 SET TIME_ZONE='+00:00' */;
/*!40014 SET @OLD_FOREIGN_KEY_CHECKS=@@FOREIGN_KEY_CHECKS, FOREIGN_KEY_CHECKS=0 */;
/*!40101 SET @OLD_SQL_MODE=@@SQL_MODE, SQL_MODE='NO_AUTO_VALUE_ON_ZERO' */;
/*!40111 SET @OLD_SQL_NOTES=@@SQL_NOTES, SQL_NOTES=0 */;

DELETE FROM `chat_messages`;
INSERT INTO `chat_messages` (`id`, `company_id`, `chat_rooms_manager_id`, `user_manager_id`, `content`, `status`, `created_at`, `updated_at`, `deleted_at`) VALUES
	(1, 1, 1, 1, 'Mensagem* Mensagem* Mensagem* Mensagem* Mensagem* Mensagem* Mensagem* Mensagem* Mensagem*', 'sent', '2026-10-06 10:27:04', '2026-10-06 10:27:04', NULL),
	(2, 1, 1, 6, 'Teste', 'sent', '2026-10-06 10:27:04', '2026-10-06 10:27:04', NULL),
	(3, 1, 1, 6, 'Arquivo: vd001.mp4', 'sent', '2026-10-06 10:27:04', '2026-10-06 10:27:04', NULL),
	(4, 1, 1, 2, 'Valor 1', 'sent', '2026-10-06 10:27:04', '2026-10-06 10:27:04', NULL),
	(5, 1, 1, 4, 'Teste 2', 'sent', '2026-10-06 10:27:04', '2026-10-06 10:27:04', NULL),
	(6, 1, 1, 6, 'Receba 3', 'sent', '2026-10-06 10:27:04', '2026-10-06 10:27:04', NULL),
	(7, 1, 1, 1, 'Analisando 4', 'sent', '2026-10-06 10:27:04', '2026-10-06 10:27:04', NULL),
	(8, 1, 1, 2, 'Valor 18', 'sent', '2026-10-06 10:27:04', '2026-10-06 10:27:04', NULL),
	(9, 1, 1, 2, 'Valor 18', 'sent', '2026-10-06 10:27:04', '2026-10-06 10:27:04', NULL),
	(10, 1, 1, 4, 'Arquivo: vd005.mp4', 'sent', '2026-10-06 10:27:04', '2026-10-06 10:27:04', NULL),
	(11, 1, 1, 4, 'Value', 'sent', '2026-10-06 10:27:04', '2026-10-06 10:27:04', NULL),
	(12, 1, 1, 6, 'Arquivo: vd004.mp4', 'sent', '2026-10-06 10:27:04', '2026-10-06 10:27:04', NULL),
	(13, 1, 1, 6, 'Teste Valor', 'sent', '2026-10-06 10:27:04', '2026-10-06 10:27:04', NULL),
	(14, 1, 1, 1, 'Digitando', 'sent', '2026-10-06 10:27:04', '2026-10-06 10:27:04', NULL),
	(15, 1, 1, 2, 'Arquivo: img_001.jpg', 'sent', '2026-10-06 10:27:04', '2026-10-06 10:27:04', NULL),
	(16, 1, 1, 4, 'Arquivo: img_002.webp', 'sent', '2026-10-06 10:27:04', '2026-10-06 10:27:04', NULL),
	(17, 1, 1, 1, 'Arquivo: img_003.jpg', 'sent', '2026-10-06 10:27:04', '2026-10-06 10:27:04', NULL),
	(18, 1, 1, 2, 'Ola', 'sent', '2026-10-06 10:27:04', '2026-10-06 10:27:04', NULL),
	(19, 1, 1, 6, 'Ola', 'sent', '2026-10-06 10:27:04', '2026-10-06 10:27:04', NULL),
	(20, 1, 1, 1, 'Ola', 'sent', '2026-10-06 10:27:04', '2026-10-06 10:27:04', NULL),
	(21, 1, 1, 6, '@Isabela Araújo Fala Comigo.', 'sent', '2026-10-06 10:27:04', '2026-10-06 10:27:04', NULL),
	(22, 1, 1, 1, '@Gabriela Costa Olá!!!', 'sent', '2026-10-06 10:27:04', '2026-10-06 10:27:04', NULL),
	(23, 1, 1, 2, '@Henrique Pereira Fala ae!!', 'sent', '2026-10-06 10:27:04', '2026-10-06 10:27:04', NULL),
	(24, 1, 1, 4, '@Otávio Almeida Diga Algo', 'sent', '2026-10-06 10:27:04', '2026-10-06 10:27:04', NULL),
	(25, 1, 1, 2, '@Gabriela Costa', 'sent', '2026-10-06 10:27:04', '2026-10-06 10:27:04', NULL),
	(26, 1, 1, 4, '@Isabela Araújo Ola', 'sent', '2026-10-06 10:27:04', '2026-10-06 10:27:04', NULL),
	(27, 1, 1, 6, '@Otávio Almeida Valor mensagem', 'sent', '2026-10-06 10:27:04', '2026-10-06 10:27:04', NULL),
	(28, 1, 1, 1, '@Isabela Araújo Teste 3', 'sent', '2026-10-06 10:27:04', '2026-10-06 10:27:04', NULL),
	(29, 1, 1, 6, '@Otávio Almeida Teste 2', 'sent', '2026-10-06 10:27:04', '2026-10-06 10:27:04', NULL),
	(30, 1, 1, 2, 'Vai tomar no custo', 'sent', '2026-10-06 10:27:04', '2026-10-06 10:27:04', NULL),
	(31, 1, 1, 2, 'Putaralho', 'sent', '2026-10-06 10:27:04', '2026-10-06 10:27:04', NULL),
	(32, 1, 1, 6, 'Vai bater com o cutuvelo', 'sent', '2026-10-06 10:27:04', '2026-10-06 10:27:04', NULL);

/*!40103 SET TIME_ZONE=IFNULL(@OLD_TIME_ZONE, 'system') */;
/*!40101 SET SQL_MODE=IFNULL(@OLD_SQL_MODE, '') */;
/*!40014 SET FOREIGN_KEY_CHECKS=IFNULL(@OLD_FOREIGN_KEY_CHECKS, 1) */;
/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40111 SET SQL_NOTES=IFNULL(@OLD_SQL_NOTES, 1) */;
