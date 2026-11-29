/*!40101 SET @OLD_CHARACTER_SET_CLIENT=@@CHARACTER_SET_CLIENT */;
/*!40101 SET NAMES utf8 */;
/*!50503 SET NAMES utf8mb4 */;
/*!40103 SET @OLD_TIME_ZONE=@@TIME_ZONE */;
/*!40103 SET TIME_ZONE='+00:00' */;
/*!40014 SET @OLD_FOREIGN_KEY_CHECKS=@@FOREIGN_KEY_CHECKS, FOREIGN_KEY_CHECKS=0 */;
/*!40101 SET @OLD_SQL_MODE=@@SQL_MODE, SQL_MODE='NO_AUTO_VALUE_ON_ZERO' */;
/*!40111 SET @OLD_SQL_NOTES=@@SQL_NOTES, SQL_NOTES=0 */;

DELETE FROM `product_manager`;
INSERT INTO `product_manager` (`id`, `company_id`, `parent_id`, `location_id`, `code`, `name`, `description`, `type`, `status`, `stock_min`, `stock_max`, `sort_order`, `roles`, `created_at`, `updated_at`, `deleted_at`) VALUES
	(27, 1, NULL, 27, 'CIR-DOTYUK', 'Luva cirúrgica estéril de látex, tamanho 7,5 (par)', 'Luva cirúrgica de látex natural, estéril, com pó bioabsorvível, par em envelope individual.', 'material_cirurgico', 'active', 100.000, 1200.000, 0, '["user", "admin"]', '2026-10-18 20:30:26', '2026-10-18 20:55:34', NULL),
	(28, 1, NULL, 27, 'CIR-SAM66N', 'Avental cirúrgico estéril descartável, manga longa, tamanho G', 'Avental cirúrgico descartável em SMS, manga longa com punho de malha, reforço impermeável, esterilizado em óxido de etileno.', 'material_cirurgico', 'active', 60.000, 600.000, 0, '["user", "admin"]', '2026-10-18 20:30:39', '2026-10-18 20:56:50', NULL),
	(29, 1, NULL, NULL, 'CIR-V04LSA', 'Máscara cirúrgica descartável tripla camada com elástico (caixa com 50)', 'Máscara cirúrgica descartável, três camadas, clipe nasal, elástico retroauricular, filtragem bacteriana mínima de 98%.', 'material_cirurgico', 'active', 200.000, 4000.000, 0, '["guest", "user", "admin"]', '2026-10-18 20:30:51', '2026-10-18 20:30:51', NULL),
	(30, 1, NULL, 25, 'CIR-OBPPCX', 'Gorro cirúrgico descartável com elástico (pacote com 100)', 'Gorro descartável em TNT com elástico, para cobrir todo o cabelo da equipe cirúrgica.', 'material_cirurgico', 'active', 100.000, 2000.000, 0, '["user", "admin"]', '2026-10-18 20:31:03', '2026-10-18 20:55:55', NULL),
	(31, 1, NULL, 27, 'CIR-GILFLN', 'Seringa descartável 10 mL, bico luer lock, sem agulha', 'Seringa de três corpos, êmbolo com borracha de silicone, graduação em 0,2 mL, estéril, uso único.', 'material_cirurgico', 'active', 50.000, 800.000, 0, '["user", "admin"]', '2026-10-18 20:31:18', '2026-10-18 20:58:58', NULL),
	(32, 1, NULL, 26, 'CIR-NQ1YX2', 'Agulha hipodérmica 25 x 7 mm (22G), caixa com 100', 'Agulha hipodérmica descartável, bisel trifacetado, canhão em polipropileno, protetor rígido, estéril.', 'material_cirurgico', 'active', 20.000, 300.000, 0, '["user", "admin"]', '2026-10-18 20:31:31', '2026-10-18 20:57:17', NULL),
	(33, 1, NULL, 26, 'CIR-BUJ5JQ', 'Cateter venoso periférico 20G com dispositivo de segurança', 'Cateter intravenoso periférico de poliuretano radiopaco, com asas e câmara de refluxo, agulha com proteção passiva.', 'material_cirurgico', 'active', 20.000, 400.000, 0, '["user", "admin"]', '2026-10-18 20:31:46', '2026-10-18 20:56:20', NULL),
	(34, 1, NULL, 26, 'CIR-E11LH5', 'Tesoura cirúrgica Metzenbaum curva 18 cm, aço inoxidável', 'Tesoura de dissecção para tecidos delicados, lâminas curvas e pontas arredondadas, reutilizável e autoclavável.', 'material_cirurgico', 'active', 3.000, 25.000, 0, '["user", "admin"]', '2026-10-18 20:31:58', '2026-10-18 20:59:44', NULL),
	(35, 1, NULL, 27, 'CIR-9T30GG', 'Porta-agulha Mayo-Hegar 16 cm, aço inoxidável', 'Porta-agulha com inserto de carbeto de tungstênio e cremalheira, para sutura de planos profundos, reutilizável.', 'material_cirurgico', 'active', 3.000, 25.000, 0, '["user", "admin"]', '2026-10-18 20:32:11', '2026-10-18 20:58:16', NULL),
	(36, 1, NULL, 25, 'CIR-3NRND9', 'Solução degermante de clorexidina 2%, frasco de 1 litro', 'Antisséptico degermante com digluconato de clorexidina 2% e tensoativos, para degermação cirúrgica das mãos e do campo operatório.', 'material_cirurgico', 'active', 6.000, 80.000, 0, '["user", "admin"]', '2026-10-18 20:32:25', '2026-10-18 20:59:21', NULL);

/*!40103 SET TIME_ZONE=IFNULL(@OLD_TIME_ZONE, 'system') */;
/*!40101 SET SQL_MODE=IFNULL(@OLD_SQL_MODE, '') */;
/*!40014 SET FOREIGN_KEY_CHECKS=IFNULL(@OLD_FOREIGN_KEY_CHECKS, 1) */;
/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40111 SET SQL_NOTES=IFNULL(@OLD_SQL_NOTES, 1) */;
