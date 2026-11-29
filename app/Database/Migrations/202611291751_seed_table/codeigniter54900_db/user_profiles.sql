/*!40101 SET @OLD_CHARACTER_SET_CLIENT=@@CHARACTER_SET_CLIENT */;
/*!40101 SET NAMES utf8 */;
/*!50503 SET NAMES utf8mb4 */;
/*!40103 SET @OLD_TIME_ZONE=@@TIME_ZONE */;
/*!40103 SET TIME_ZONE='+00:00' */;
/*!40014 SET @OLD_FOREIGN_KEY_CHECKS=@@FOREIGN_KEY_CHECKS, FOREIGN_KEY_CHECKS=0 */;
/*!40101 SET @OLD_SQL_MODE=@@SQL_MODE, SQL_MODE='NO_AUTO_VALUE_ON_ZERO' */;
/*!40111 SET @OLD_SQL_NOTES=@@SQL_NOTES, SQL_NOTES=0 */;

DELETE FROM `user_profiles`;
INSERT INTO `user_profiles` (`id`, `user_manager_id`, `uuid`, `name`, `phone`, `whatsapp`, `email`, `cpf`, `cep`, `address`, `created_at`, `updated_at`, `deleted_at`) VALUES
	(3, 3, NULL, 'Usuario Teste Wizard', '33333333333', '33333333333', 'ddddddddd@sssssssss.com', '33333333333', '33333333', 'rrrrrrrrrrrrrrrrrrrrrrrrrrrrrrr', '2026-10-06 10:27:06', '2026-10-06 10:27:06', NULL),
	(4, 5, NULL, 'Usuario Teste via UI', '22222222222', '22222222222', 'dddddddd@aaaaaa.com', '22222222222', '22222222', 'ffffffffffffffffffff', '2026-10-06 10:27:06', '2026-10-06 10:27:06', NULL),
	(5, 6, NULL, 'Fluxo Novo Teste', '55555555555', '55555555555', 'ccccc@sssssssss.com', '55555555555', '55555555', 'cccccccccccc', '2026-10-06 10:27:06', '2026-10-06 10:27:06', NULL),
	(6, 9, NULL, 'Rafael Nascimento', '3158500451', '41962080752', 'rafael.nascimento.daswf@exemplo.com.br', '12420604644', '22010000', 'Avenida Atlântica, Copacabana, Rio de Janeiro/RJ, 1511', '2026-10-06 10:27:06', '2026-10-06 10:27:06', NULL),
	(7, 10, '06596d63-9fc8-4643-8cd1-555f45b606a7', 'Larissa Almeida', '2454425403', '71923737693', 'larissa.almeida.zf5xl@exemplo.com.br', '27454790836', '30130010', 'Praça Sete de Setembro, Centro, Belo Horizonte/MG, 1885', '2026-10-06 10:27:06', '2026-10-06 10:27:06', NULL),
	(8, 11, '0d5ada1c-f797-4d16-b75e-e16b1eb00d80', 'Henrique Pereira', '19981904039', '24909446834', 'henrique.pereira.xq9e9@exemplo.com.br', '74180073706', '22010000', 'Avenida Atlântica, Copacabana, Rio de Janeiro/RJ, 1621', '2026-10-06 10:27:06', '2026-10-06 10:27:06', NULL),
	(9, 1, '0639c4cc-ed59-43d7-a368-ffae45c0a176', 'Otávio Almeida', '4859840847', '51948299890', 'otavio.almeida.emxt7@exemplo.com.br', '11169656749', '20040002', 'Avenida Rio Branco, Centro, Rio de Janeiro/RJ, 505', '2026-10-06 10:27:06', '2026-10-06 10:27:06', NULL),
	(10, 2, '12d7c1ff-b40d-48e1-a547-55421d813f47', 'Isabela Araújo', '51927566686', '48911857368', 'isabela.araujo.usdya@exemplo.com.br', '29510932094', '60060120', 'Rua Vinte e Cinco de Março, Centro, Fortaleza/CE, 1315', '2026-10-06 10:27:06', '2026-10-06 10:27:06', NULL),
	(11, 7, '6f90fc38-2b96-442d-b076-93393aa7ac5c', 'Natália Costa', '1142609730', '27977539707', 'natalia.costa.i6h8l@exemplo.com.br', '16020354822', '60060120', 'Rua Vinte e Cinco de Março, Centro, Fortaleza/CE, 1955', '2026-10-06 10:27:06', '2026-10-06 10:27:06', NULL),
	(12, 4, '09251db0-326c-4644-8245-d40f898ef853', 'Gabriela Costa', '1954816592', '19927874548', 'gabriela.costa.9c39g@exemplo.com.br', '58898576730', '30130010', 'Praça Sete de Setembro, Centro, Belo Horizonte/MG, 1928', '2026-10-06 10:27:06', '2026-10-06 10:27:06', NULL),
	(13, 8, '3efcc933-c06d-4046-83a3-ae41a88832b4', 'Ana Souza', '1144781770', '48900832888', 'ana.souza.y9nx8@exemplo.com.br', '88411267873', '20040002', 'Avenida Rio Branco, Centro, Rio de Janeiro/RJ, 573', '2026-10-06 10:27:06', '2026-10-06 10:27:06', NULL),
	(15, 13, NULL, 'Guest', NULL, NULL, 'habilidade.gustavo@gmail.com', NULL, NULL, NULL, '2026-10-06 10:27:06', '2026-10-06 10:27:06', NULL),
	(17, 15, NULL, 'Guest', NULL, NULL, 'sistema.gustavo@gmail.com', NULL, NULL, NULL, '2026-10-06 10:27:06', '2026-10-06 10:27:06', NULL),
	(18, 22, 'c498ec66-9c33-43d4-94ff-104a8fa6a41c', 'Diego Souza', '8135683759', '11962234696', 'diego.souza.bqwfm@exemplo.com.br', '09504712401', '20040002', 'Avenida Rio Branco, Centro, Rio de Janeiro, RJ, 611', '2026-10-12 15:35:45', '2026-10-12 15:35:45', NULL),
	(19, 87, '0892a1ff-725b-40fe-9bd1-1c444c5e4928', 'Henrique Gomes', '4135542203', '71990382165', 'henrique.gomes.mdc07@exemplo.com.br', '62772690709', '20040002', 'Avenida Rio Branco, Centro, Rio de Janeiro, RJ, 1038', '2026-10-12 17:56:18', '2026-10-12 17:56:18', NULL),
	(20, 136, '80057dcf-cd8c-11f1-b3ef-5e3f159196b2', 'Sergio Admin', NULL, NULL, 'sergio.admin@exemplo.com.br', NULL, NULL, NULL, '2026-10-21 20:17:55', '2026-10-21 20:17:55', NULL),
	(21, 137, '800cd11b-cd8c-11f1-b3ef-5e3f159196b2', 'Sergio User', NULL, NULL, 'sergio.user@exemplo.com.br', NULL, NULL, NULL, '2026-10-21 20:17:55', '2026-10-21 20:17:55', NULL),
	(22, 138, '8014a0ec-cd8c-11f1-b3ef-5e3f159196b2', 'Sergio Guest', NULL, NULL, 'sergio.guest@exemplo.com.br', NULL, NULL, NULL, '2026-10-21 20:17:55', '2026-10-21 20:17:55', NULL),
	(23, 139, '801d3bdc-cd8c-11f1-b3ef-5e3f159196b2', 'Fatima Admin', NULL, NULL, 'fatima.admin@exemplo.com.br', NULL, NULL, NULL, '2026-10-21 20:17:55', '2026-10-21 20:17:55', NULL),
	(24, 140, '80240b09-cd8c-11f1-b3ef-5e3f159196b2', 'Fatima User', NULL, NULL, 'fatima.user@exemplo.com.br', NULL, NULL, NULL, '2026-10-21 20:17:55', '2026-10-21 20:17:55', NULL),
	(25, 141, '802a4c47-cd8c-11f1-b3ef-5e3f159196b2', 'Fatima Guest', NULL, NULL, 'fatima.guest@exemplo.com.br', NULL, NULL, NULL, '2026-10-21 20:17:55', '2026-10-21 20:17:55', NULL),
	(26, 142, '803178ca-cd8c-11f1-b3ef-5e3f159196b2', 'Gustavo Admin', NULL, NULL, 'gustavo.admin@exemplo.com.br', NULL, NULL, NULL, '2026-10-21 20:17:55', '2026-10-21 20:17:55', NULL),
	(27, 143, '8039eb3b-cd8c-11f1-b3ef-5e3f159196b2', 'Gustavo User', NULL, NULL, 'gustavo.user@exemplo.com.br', NULL, NULL, NULL, '2026-10-21 20:17:55', '2026-10-21 20:17:55', NULL),
	(28, 144, '80426c93-cd8c-11f1-b3ef-5e3f159196b2', 'Gustavo Guest', NULL, NULL, 'gustavo.guest@exemplo.com.br', NULL, NULL, NULL, '2026-10-21 20:17:55', '2026-10-21 20:17:55', NULL),
	(29, 145, '804e8237-cd8d-11f1-b3ef-5e3f159196b2', 'Lorena Admin', NULL, NULL, 'lorena.admin@exemplo.com.br', NULL, NULL, NULL, '2026-10-21 20:25:05', '2026-10-21 20:25:05', NULL),
	(30, 146, '80576bf2-cd8d-11f1-b3ef-5e3f159196b2', 'Lorena User', NULL, NULL, 'lorena.user@exemplo.com.br', NULL, NULL, NULL, '2026-10-21 20:25:05', '2026-10-21 20:25:05', NULL),
	(31, 147, '805dc3ea-cd8d-11f1-b3ef-5e3f159196b2', 'Lorena Guest', NULL, NULL, 'lorena.guest@exemplo.com.br', NULL, NULL, NULL, '2026-10-21 20:25:05', '2026-10-21 20:25:05', NULL),
	(32, 148, '80642c17-cd8d-11f1-b3ef-5e3f159196b2', 'Henrique Admin', NULL, NULL, 'henrique.admin@exemplo.com.br', NULL, NULL, NULL, '2026-10-21 20:25:05', '2026-10-21 20:25:05', NULL),
	(33, 149, '806c0861-cd8d-11f1-b3ef-5e3f159196b2', 'Henrique User', NULL, NULL, 'henrique.user@exemplo.com.br', NULL, NULL, NULL, '2026-10-21 20:25:05', '2026-10-21 20:25:05', NULL),
	(34, 150, '8073e1de-cd8d-11f1-b3ef-5e3f159196b2', 'Henrique Guest', NULL, NULL, 'henrique.guest@exemplo.com.br', NULL, NULL, NULL, '2026-10-21 20:25:05', '2026-10-21 20:25:05', NULL),
	(35, 151, '807b7565-cd8d-11f1-b3ef-5e3f159196b2', 'Cel Menezes Admin', NULL, NULL, 'cel.menezes.admin@exemplo.com.br', NULL, NULL, NULL, '2026-10-21 20:25:05', '2026-10-21 20:25:05', NULL),
	(36, 152, '8081e568-cd8d-11f1-b3ef-5e3f159196b2', 'Cel Menezes User', NULL, NULL, 'cel.menezes.user@exemplo.com.br', NULL, NULL, NULL, '2026-10-21 20:25:05', '2026-10-21 20:25:05', NULL),
	(37, 153, '8088c329-cd8d-11f1-b3ef-5e3f159196b2', 'Cel Menezes Guest', NULL, NULL, 'cel.menezes.guest@exemplo.com.br', NULL, NULL, NULL, '2026-10-21 20:25:05', '2026-10-21 20:25:05', NULL),
	(38, 155, NULL, 'HA Admin', NULL, NULL, 'ha.admin@exemplo.com.br', NULL, NULL, NULL, '2026-11-08 01:11:29', '2026-11-08 01:11:29', NULL),
	(39, 156, NULL, 'HA User', NULL, NULL, 'ha.user@exemplo.com.br', NULL, NULL, NULL, '2026-11-08 01:11:29', '2026-11-08 01:11:29', NULL),
	(40, 157, NULL, 'HA Guest', NULL, NULL, 'ha.guest@exemplo.com.br', NULL, NULL, NULL, '2026-11-08 01:11:29', '2026-11-08 01:11:29', NULL),
	(41, 158, NULL, 'Paes Admin', NULL, NULL, 'paes.admin@exemplo.com.br', NULL, NULL, NULL, '2026-11-08 15:57:54', '2026-11-08 16:35:48', NULL),
	(42, 160, NULL, 'Paes Guest', NULL, NULL, 'paes.guest@exemplo.com.br', NULL, NULL, NULL, '2026-11-08 15:57:54', '2026-11-08 16:35:48', NULL),
	(43, 159, NULL, 'Paes User', NULL, NULL, 'paes.user@exemplo.com.br', NULL, NULL, NULL, '2026-11-08 15:57:54', '2026-11-08 16:35:48', NULL),
	(44, 161, NULL, 'Isquierdo admin', NULL, NULL, 'isquierdo.admin@exemplo.com.br', NULL, NULL, NULL, '2026-11-08 18:47:44', '2026-11-08 18:47:44', NULL),
	(45, 163, NULL, 'Isquierdo guest', NULL, NULL, 'isquierdo.guest@exemplo.com.br', NULL, NULL, NULL, '2026-11-08 18:47:44', '2026-11-08 18:47:44', NULL),
	(46, 162, NULL, 'Isquierdo user', NULL, NULL, 'isquierdo.user@exemplo.com.br', NULL, NULL, NULL, '2026-11-08 18:47:44', '2026-11-08 18:47:44', NULL),
	(47, 164, NULL, 'JC Froes admin', NULL, NULL, 'jcfroes.admin@exemplo.com.br', NULL, NULL, NULL, '2026-11-08 23:19:34', '2026-11-08 23:19:34', NULL),
	(48, 166, NULL, 'JC Froes guest', NULL, NULL, 'jcfroes.guest@exemplo.com.br', NULL, NULL, NULL, '2026-11-08 23:19:34', '2026-11-08 23:19:34', NULL),
	(49, 165, NULL, 'JC Froes user', NULL, NULL, 'jcfroes.user@exemplo.com.br', NULL, NULL, NULL, '2026-11-08 23:19:34', '2026-11-08 23:19:34', NULL),
	(53, 170, NULL, 'Salvino Admin', NULL, NULL, 'salvino.admin@exemplo.com.br', NULL, NULL, NULL, '2026-11-29 15:45:07', '2026-11-29 15:45:07', NULL),
	(54, 172, NULL, 'Salvino Guest', NULL, NULL, 'salvino.guest@exemplo.com.br', NULL, NULL, NULL, '2026-11-29 15:45:07', '2026-11-29 15:45:07', NULL),
	(55, 171, NULL, 'Salvino User', NULL, NULL, 'salvino.user@exemplo.com.br', NULL, NULL, NULL, '2026-11-29 15:45:07', '2026-11-29 15:45:07', NULL);

/*!40103 SET TIME_ZONE=IFNULL(@OLD_TIME_ZONE, 'system') */;
/*!40101 SET SQL_MODE=IFNULL(@OLD_SQL_MODE, '') */;
/*!40014 SET FOREIGN_KEY_CHECKS=IFNULL(@OLD_FOREIGN_KEY_CHECKS, 1) */;
/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40111 SET SQL_NOTES=IFNULL(@OLD_SQL_NOTES, 1) */;
