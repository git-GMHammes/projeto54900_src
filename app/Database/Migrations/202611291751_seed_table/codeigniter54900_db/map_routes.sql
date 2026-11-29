/*!40101 SET @OLD_CHARACTER_SET_CLIENT=@@CHARACTER_SET_CLIENT */;
/*!40101 SET NAMES utf8 */;
/*!50503 SET NAMES utf8mb4 */;
/*!40103 SET @OLD_TIME_ZONE=@@TIME_ZONE */;
/*!40103 SET TIME_ZONE='+00:00' */;
/*!40014 SET @OLD_FOREIGN_KEY_CHECKS=@@FOREIGN_KEY_CHECKS, FOREIGN_KEY_CHECKS=0 */;
/*!40101 SET @OLD_SQL_MODE=@@SQL_MODE, SQL_MODE='NO_AUTO_VALUE_ON_ZERO' */;
/*!40111 SET @OLD_SQL_NOTES=@@SQL_NOTES, SQL_NOTES=0 */;

DELETE FROM `map_routes`;
INSERT INTO `map_routes` (`id`, `company_id`, `map_manager_id`, `user_manager_id`, `name`, `profile`, `distance_m`, `duration_s`, `geometry`, `bbox`, `provider`, `options_json`, `calculated_at`, `status`, `created_at`, `updated_at`, `deleted_at`) VALUES
	(13, 1, 21, 1, 'Novo trajeto', 'driving-car', 311, 75, '{"type":"LineString","coordinates":[[-38.490194,-12.948704],[-38.489897,-12.948783],[-38.489274,-12.948876],[-38.489196,-12.948871],[-38.489144,-12.948848],[-38.489125,-12.948764],[-38.48921,-12.948358],[-38.488738,-12.948262],[-38.4883,-12.948152],[-38.488215,-12.948439]]}', '[-38.490194, -12.948876, -38.488215, -12.948152]', 'ors', NULL, '2026-10-11 18:06:13', 'active', '2026-10-11 18:06:13', '2026-10-17 22:44:21', '2026-10-17 22:44:21');

/*!40103 SET TIME_ZONE=IFNULL(@OLD_TIME_ZONE, 'system') */;
/*!40101 SET SQL_MODE=IFNULL(@OLD_SQL_MODE, '') */;
/*!40014 SET FOREIGN_KEY_CHECKS=IFNULL(@OLD_FOREIGN_KEY_CHECKS, 1) */;
/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40111 SET SQL_NOTES=IFNULL(@OLD_SQL_NOTES, 1) */;
