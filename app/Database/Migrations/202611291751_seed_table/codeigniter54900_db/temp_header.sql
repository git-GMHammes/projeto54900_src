/*!40101 SET @OLD_CHARACTER_SET_CLIENT=@@CHARACTER_SET_CLIENT */;
/*!40101 SET NAMES utf8 */;
/*!50503 SET NAMES utf8mb4 */;
/*!40103 SET @OLD_TIME_ZONE=@@TIME_ZONE */;
/*!40103 SET TIME_ZONE='+00:00' */;
/*!40014 SET @OLD_FOREIGN_KEY_CHECKS=@@FOREIGN_KEY_CHECKS, FOREIGN_KEY_CHECKS=0 */;
/*!40101 SET @OLD_SQL_MODE=@@SQL_MODE, SQL_MODE='NO_AUTO_VALUE_ON_ZERO' */;
/*!40111 SET @OLD_SQL_NOTES=@@SQL_NOTES, SQL_NOTES=0 */;

DELETE FROM `temp_header`;
INSERT INTO `temp_header` (`id`, `company_manager`, `name`, `sort_order`, `background_image`, `background_alt`, `logo_left_text`, `logo_left_image`, `logo_left_alt`, `logo_center_text`, `logo_center_image`, `logo_center_alt`, `logo_right_text`, `logo_right_image`, `logo_right_alt`, `company_name`, `status`, `created_at`, `updated_at`, `deleted_at`) VALUES
	(1, '["default"]', 'Cabeçalho Template 1', 1, 'img/template001/header_background.png', 'Imagem de fundo do cabeçalho', NULL, NULL, 'LOGOMARCA', 'LOGOMARCA', NULL, 'Logomarca da empresa', NULL, NULL, 'LOGOMARCA', 'FORÇA . HONRA . SERVIÇO', 'active', '2026-10-28 15:14:01', '2026-11-08 02:23:18', NULL),
	(2, '["tryikads"]', 'Cabeçalho Template 2', 2, 'img/tryikads/header_background.jpeg', 'Imagem de fundo do cabeçalho', NULL, NULL, 'LOGOMARCA', 'LOGOMARCA', 'img/tryikads/logo.png', 'Logomarca da empresa', NULL, NULL, 'LOGOMARCA', 'PUBLICIDADE DIGITAL EM MOVIMENTO', 'active', '2026-10-28 15:15:18', '2026-11-05 21:20:46', NULL),
	(3, '["drsergiopsicologo"]', 'Cabeçalho Template 3', 3, 'img/template003/header_background.svg', 'Imagem de fundo do cabeçalho', NULL, NULL, 'LOGOMARCA', 'LOGOMARCA', NULL, 'Logomarca da empresa', NULL, NULL, 'LOGOMARCA', 'NOME SOCIAL DA EMPRESA', 'active', '2026-10-28 15:18:16', '2026-11-05 21:20:46', NULL),
	(4, '[]', 'Cabeçalho Template 4', 4, 'img/template004/header_background.svg', 'Imagem de fundo do cabeçalho', NULL, NULL, 'LOGOMARCA', 'LOGOMARCA', NULL, 'Logomarca da empresa', NULL, NULL, 'LOGOMARCA', NULL, 'inactive', '2026-11-04 20:38:58', '2026-11-05 21:20:46', NULL),
	(5, '["menezes22001"]', 'Cabeçalho Menezes 22001', 5, 'img/menezes22001/header_background.jpg', 'Imagem de fundo do cabeçalho', NULL, 'img/menezes22001/logo2.png', 'LOGOMARCA', 'LOGOMARCA', 'img/menezes22001/logo_centro_transparente.gif', 'Logomarca da empresa', NULL, 'img/menezes22001/logo1.png', 'LOGOMARCA', 'FORÇA . HONRA . SERVIÇO', 'active', '2026-11-05 22:07:39', '2026-11-08 02:34:34', NULL),
	(6, '["helcio-angelo-70222"]', 'Cabeçalho Helcio 70222', 6, 'img/ha_70222/header_background.png', 'Imagem de fundo do cabeçalho', NULL, 'img/ha_70222/logo1_sem_fundo.png', 'LOGOMARCA', 'LOGOMARCA', 'img/ha_70222/ha_70222_sem_fundo.png', 'Logomarca da empresa', NULL, 'img/ha_70222/logo2_sem_fundo.png', 'LOGOMARCA', 'DISCIPLINA . ESPORTE . SUCESSO', 'active', '2026-11-08 02:23:18', '2026-11-08 02:41:26', NULL),
	(7, '["paes55"]', 'Cabecalho Paes 55', 7, 'img/paes55/header_background.jpg', 'Imagem de fundo do cabeçalho', NULL, 'img/paes55/header_logo_left.png', 'Logomarca Eduardo Paes 55', 'LOGOMARCA', 'img/paes55/header_logo_center.png', 'Eduardo Paes', NULL, 'img/paes55/header_logo_right.png', 'LOGOMARCA', 'EDUARDO PAES - PREFEITO', 'active', '2026-11-08 15:57:55', '2026-11-08 19:07:47', NULL),
	(8, '["isquierdo22077"]', 'Cabecalho Isquierdo 22077', 8, 'img/isquierdo22077/header_background.jpg', 'Imagem de fundo do cabeçalho', NULL, 'img/isquierdo22077/logo1.png', 'Logo Alexandre Isquierdo', 'LOGOMARCA', 'img/isquierdo22077/header_logo_center.png', 'Alexandre Isquierdo 22077', NULL, 'img/isquierdo22077/logo2.png', 'ALERJ - Assembleia Legislativa do Rio de Janeiro', 'PROJETOS E RESULTADOS CONCRETOS', 'active', '2026-10-28 15:14:01', '2026-11-08 20:13:48', NULL),
	(9, '["jcfroes"]', 'Cabecalho JC Froes', 9, 'img/jcfroes/header_background.jpg', 'Imagem de fundo do cabeçalho', NULL, 'img/jcfroes/logo1.png', 'Brasao do Estado do Rio de Janeiro', 'LOGOMARCA', 'img/jcfroes/header_logo_center.png', 'Douglas Ruas 22', NULL, 'img/jcfroes/logo2.png', 'Policia Mirim do ERJ', 'SEGURANÇA . SAÚDE . EDUCAÇÃO', 'active', '2026-11-08 23:19:34', '2026-11-09 00:23:52', NULL),
	(10, '["salvino-oliveira"]', 'Cabecalho Salvino Oliveira', 10, 'img/salvino/header_background.jpg', 'Fundo do cabecalho Salvino Oliveira', NULL, 'img/salvino/logo001.png', 'Brasao Salvino, Justitia et Aequitas', NULL, 'img/salvino-oliveira/salvino_oliveira.png', 'Salvino Oliveira', NULL, 'img/salvino/logo002.png', 'Brasao Defesa da Crianca, Protecao e Amor', 'SALVINO OLIVEIRA', 'active', '2026-11-29 15:45:07', '2026-11-29 20:50:03', NULL);

/*!40103 SET TIME_ZONE=IFNULL(@OLD_TIME_ZONE, 'system') */;
/*!40101 SET SQL_MODE=IFNULL(@OLD_SQL_MODE, '') */;
/*!40014 SET FOREIGN_KEY_CHECKS=IFNULL(@OLD_FOREIGN_KEY_CHECKS, 1) */;
/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40111 SET SQL_NOTES=IFNULL(@OLD_SQL_NOTES, 1) */;
