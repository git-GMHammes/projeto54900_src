/*!40101 SET @OLD_CHARACTER_SET_CLIENT=@@CHARACTER_SET_CLIENT */;
/*!40101 SET NAMES utf8 */;
/*!50503 SET NAMES utf8mb4 */;
/*!40103 SET @OLD_TIME_ZONE=@@TIME_ZONE */;
/*!40103 SET TIME_ZONE='+00:00' */;
/*!40014 SET @OLD_FOREIGN_KEY_CHECKS=@@FOREIGN_KEY_CHECKS, FOREIGN_KEY_CHECKS=0 */;
/*!40101 SET @OLD_SQL_MODE=@@SQL_MODE, SQL_MODE='NO_AUTO_VALUE_ON_ZERO' */;
/*!40111 SET @OLD_SQL_NOTES=@@SQL_NOTES, SQL_NOTES=0 */;

DELETE FROM `service_manager`;
INSERT INTO `service_manager` (`id`, `company_id`, `roles`, `parent_id`, `code`, `name`, `description`, `type`, `provider_type`, `provider_document`, `billing_unit`, `price`, `currency`, `duration`, `duration_unit`, `lead_time`, `lead_time_unit`, `status`, `sort_order`, `created_at`, `updated_at`, `deleted_at`) VALUES
	(24, 1, '["user", "admin"]', NULL, 'SRV-001', 'Esteriliza', 'Esteriliza', 'esterilizacao', 'company', '12345678000190', 'kit', 85.00, 'BRL', 2.00, 'h', 1.00, 'd', 'active', 10, '2026-10-21 19:48:22', '2026-10-21 19:48:22', NULL),
	(25, 1, '["user", "admin"]', NULL, 'SRV-002', 'Manuten', 'Revis', 'manutencao', 'company', '12345678000190', 'equipamento', 450.00, 'BRL', 3.00, 'h', 3.00, 'd', 'active', 20, '2026-10-21 19:48:22', '2026-10-21 19:48:22', NULL),
	(26, 1, '["user", "admin"]', NULL, 'SRV-003', 'Calibra', 'Calibra', 'calibracao', 'company', '98765432000110', 'equipamento', 620.00, 'BRL', 4.00, 'h', 5.00, 'd', 'active', 30, '2026-10-21 19:48:22', '2026-10-21 19:48:22', NULL),
	(27, 1, '["user", "admin"]', NULL, 'SRV-004', 'Limpeza terminal de centro cir', 'Limpeza e desinfec', 'limpeza', 'company', '11222333000144', 'sala', 380.00, 'BRL', 4.00, 'h', 1.00, 'd', 'active', 40, '2026-10-21 19:48:22', '2026-10-21 19:48:22', NULL),
	(28, 1, '["user", "admin"]', NULL, 'SRV-005', 'Coleta de res', 'Coleta, transporte e destina', 'residuos', 'company', '11222333000144', 'kg', 7.50, 'BRL', 1.00, 'h', 2.00, 'd', 'active', 50, '2026-10-21 19:48:22', '2026-10-21 19:48:22', NULL),
	(29, 1, '["user", "admin"]', NULL, 'SRV-006', 'Dedetiza', 'Controle integrado de pragas em ', 'controle_pragas', 'mei', '44555666000177', 'm2', 3.20, 'BRL', 2.00, 'h', 7.00, 'd', 'active', 60, '2026-10-21 19:48:22', '2026-10-21 19:48:22', NULL),
	(30, 1, '["user", "admin"]', NULL, 'SRV-007', 'Transporte de amostras laboratoriais', 'Transporte refrigerado de amostras com rastreio e cadeia de cust', 'transporte', 'biscate', '12345678901', 'viagem', 65.00, 'BRL', 1.50, 'h', 4.00, 'h', 'active', 70, '2026-10-21 19:48:22', '2026-10-21 19:48:22', NULL),
	(31, 1, '["user", "admin"]', NULL, 'SRV-008', 'Lavanderia hospitalar', 'Higieniza', 'lavanderia', 'company', '55666777000188', 'kg', 9.80, 'BRL', 1.00, 'd', 1.00, 'd', 'active', 80, '2026-10-21 19:48:22', '2026-10-21 19:48:22', NULL),
	(32, 1, '["user", "admin"]', NULL, 'SRV-009', 'Manuten', 'Limpeza de filtros HEPA, troca de correias e teste de vaz', 'manutencao', 'company', '98765432000110', 'equipamento', 540.00, 'BRL', 5.00, 'h', 5.00, 'd', 'active', 90, '2026-10-21 19:48:22', '2026-10-21 19:48:22', NULL),
	(33, 1, '["user", "admin"]', NULL, 'SRV-010', 'Teste de seguran', 'Medi', 'inspecao', 'mei', '44555666000177', 'equipamento', 140.00, 'BRL', 1.00, 'h', 3.00, 'd', 'active', 100, '2026-10-21 19:48:22', '2026-10-21 19:48:22', NULL),
	(34, 1, '["user", "admin"]', NULL, 'SRV-011', 'Treinamento de biosseguran', 'Treinamento para equipes assistenciais sobre EPIs e precau', 'treinamento', 'biscate', '98765432100', 'turma', 1200.00, 'BRL', 4.00, 'h', 14.00, 'd', 'active', 110, '2026-10-21 19:48:22', '2026-10-21 19:48:22', NULL),
	(35, 1, '["user", "admin"]', NULL, 'SRV-012', 'Consultoria em acredita', 'Diagn', 'consultoria', 'company', '66777888000199', 'hora', 280.00, 'BRL', 8.00, 'h', 10.00, 'd', 'active', 120, '2026-10-21 19:48:22', '2026-10-21 19:48:22', NULL),
	(36, 1, '["user", "admin"]', NULL, 'SRV-013', 'Instala', 'Instala', 'instalacao', 'company', '66777888000199', 'ponto', 950.00, 'BRL', 6.00, 'h', 15.00, 'd', 'draft', 130, '2026-10-21 19:48:22', '2026-10-21 19:48:22', NULL),
	(37, 1, '["user", "admin"]', NULL, 'SRV-014', 'Reparo de macas e camas hospitalares', 'Troca de rod', 'manutencao', 'biscate', '11122233344', 'equipamento', 210.00, 'BRL', 2.50, 'h', 2.00, 'd', 'inactive', 140, '2026-10-21 19:48:22', '2026-10-21 19:48:22', NULL),
	(38, 1, '["user", "admin"]', NULL, 'SRV-015', 'Descarte de res', 'Coleta e destina', 'residuos', 'company', '11222333000144', 'kg', 18.00, 'BRL', 1.00, 'h', 3.00, 'd', 'discontinued', 150, '2026-10-21 19:48:22', '2026-10-21 19:48:22', NULL);

/*!40103 SET TIME_ZONE=IFNULL(@OLD_TIME_ZONE, 'system') */;
/*!40101 SET SQL_MODE=IFNULL(@OLD_SQL_MODE, '') */;
/*!40014 SET FOREIGN_KEY_CHECKS=IFNULL(@OLD_FOREIGN_KEY_CHECKS, 1) */;
/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40111 SET SQL_NOTES=IFNULL(@OLD_SQL_NOTES, 1) */;
