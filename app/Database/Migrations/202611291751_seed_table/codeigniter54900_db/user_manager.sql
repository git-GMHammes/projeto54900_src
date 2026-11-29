/*!40101 SET @OLD_CHARACTER_SET_CLIENT=@@CHARACTER_SET_CLIENT */;
/*!40101 SET NAMES utf8 */;
/*!50503 SET NAMES utf8mb4 */;
/*!40103 SET @OLD_TIME_ZONE=@@TIME_ZONE */;
/*!40103 SET TIME_ZONE='+00:00' */;
/*!40014 SET @OLD_FOREIGN_KEY_CHECKS=@@FOREIGN_KEY_CHECKS, FOREIGN_KEY_CHECKS=0 */;
/*!40101 SET @OLD_SQL_MODE=@@SQL_MODE, SQL_MODE='NO_AUTO_VALUE_ON_ZERO' */;
/*!40111 SET @OLD_SQL_NOTES=@@SQL_NOTES, SQL_NOTES=0 */;

DELETE FROM `user_manager`;
INSERT INTO `user_manager` (`id`, `username`, `password_hash`, `token`, `token_prev`, `token_prev_until`, `status`, `user_role_id`, `company_ids`, `temp_manager_id`, `last_login_at`, `created_at`, `updated_at`, `deleted_at`) VALUES
	(1, 'gustavo.hammes', '$2b$10$SfHtXPutM.qIFHVCgazmCObQmARqRWy5w2cXDG2mKPhAwOsluNGya', NULL, NULL, NULL, 'active', 6, '[1, 2, 3, 4, 5, 6, 7, 8, 10]', NULL, '2026-11-22 18:34:49', '2026-10-06 10:27:06', '2026-11-29 15:45:07', NULL),
	(2, 'gustavo.001', '$2b$10$dwUAzGSyu.smYsSyARN6sum3CSNlsh0xCrIpHZRdbxEhtwU4KJh8q', '2b3f5dc1856e49c358992f8111ad1d428620e5eb6174fc8a22be8904ea2caf8d', NULL, NULL, 'active', 2, '[1, 3, 4, 5, 6, 7, 8, 10]', NULL, '2026-10-04 03:22:21', '2026-10-06 10:27:06', '2026-11-29 15:45:07', NULL),
	(3, 'gustavo.002', '$2b$10$/GTDpXuiFug/ZVVkC3hOw.j6H9JDaKkYUtSX1I9QkFJcoVYBwEixO', 'cbde88b04e6bf17cd9a838950dcc3bcb1baf7677cfec0ecb44222819ccaa8fe9', NULL, NULL, 'active', 2, '[1, 3, 4, 5, 6, 7, 8, 10]', NULL, NULL, '2026-10-06 10:27:06', '2026-11-29 15:45:07', NULL),
	(4, 'gustavo.003', '$2y$10$kFsbxjsmpFRbJ1xWYcSbuOQ/iA.0PnvLnuXOb0iP4Emq/zdazANHS', 'afdcf508d91d67e7ebbf7697ed804b6e37aa5d659da340e4a3e89bbb2d23a323', NULL, NULL, 'active', 2, '[1, 3, 4, 5, 6, 7, 8, 10]', NULL, '2026-10-06 16:14:44', '2026-10-06 10:27:06', '2026-11-29 15:45:07', NULL),
	(5, 'gustavo.004', '$2b$10$/GTDpXuiFug/ZVVkC3hOw.j6H9JDaKkYUtSX1I9QkFJcoVYBwEixO', 'cbde88b04e6bf17cd9a838950dcc3bcb1baf7677cfec0ecb44222819ccaa8fe9', NULL, NULL, 'active', 2, '[1, 3, 4, 5, 6, 7, 8, 10]', NULL, NULL, '2026-10-06 10:27:06', '2026-11-29 15:45:07', NULL),
	(6, 'gustavo.005', '$2y$10$qpxUQgRwheFSt7CGxpL7WeFBAth8UIpeKn.7q5OkatxuF8Yk/vLMW', '41069b8fbcc9c653825d4af3d5b1b11a33c9926cd7f115dcebfc15949ccdd321', NULL, NULL, 'active', 1, '[1, 3, 4, 5, 6, 7, 8, 10]', NULL, '2026-10-04 02:37:11', '2026-10-06 10:27:06', '2026-11-29 15:45:07', NULL),
	(7, 'guest', '$2y$10$OuOH67gx7Qe01rgXbEDxQOW7ImOkfJUnAzYIdLHXp7AwwDWYn2R5C', 'cbde88b04e6bf17cd9a838950dcc3bcb1baf7677cfec0ecb44222819ccaa8fe9', NULL, NULL, 'blocked', 3, '[1]', NULL, NULL, '2026-10-06 10:27:06', '2026-10-11 16:56:50', NULL),
	(8, 'unknown', '$2y$10$inRycNRQKkITJDJs0hik6uUj6/hLNSYde2hIrpJPZYJJRuIzWSlk.', 'cbde88b04e6bf17cd9a838950dcc3bcb1baf7677cfec0ecb44222819ccaa8fe9', NULL, NULL, 'blocked', 2, '[1]', NULL, NULL, '2026-10-06 10:27:06', '2026-10-11 16:56:50', NULL),
	(9, 'teste.001', '$2y$10$aaYrSi.yo7NXvPcjPk9k3O.YjQLWE0aPkRl4bPr1pS5TnhzQqQgU6', 'cbde88b04e6bf17cd9a838950dcc3bcb1baf7677cfec0ecb44222819ccaa8fe9', NULL, NULL, 'active', 2, '[1]', NULL, '2026-09-24 15:00:00', '2026-10-06 10:27:06', '2026-10-11 16:56:50', NULL),
	(10, 'teste.002', '$2y$10$epiYiopIB8jO5TezzhJFMOnNjcQlCMWbk7d7LDJ0wwnS2Usb9f.zW', 'db9c2865d88edaccd9e3be640f8c3437a84118b4f5516f5852670f8a378903ac', NULL, NULL, 'active', 2, '[1]', NULL, '2026-09-28 13:42:04', '2026-10-06 10:27:06', '2026-10-11 16:56:50', NULL),
	(11, 'teste.003', '$2y$10$Q57gb0OSwn8kFEvRVgGtzukarMfq1KpwQxcHKkb.5bi8W90u02Kye', 'ff6cd074d30c71745a667407039076b0ea14fc0e83a4e7ea72112ae7019d8b2c', NULL, NULL, 'active', 2, '[1]', NULL, '2026-09-28 13:29:51', '2026-10-06 10:27:06', '2026-10-11 16:56:50', NULL),
	(13, 'habilidade.gustavo', '$2y$10$tO0M2mqxjy2yUgbPZElxruJ5EwXeIZFBHxF5PtW6YYgmVkI9DYj66', NULL, NULL, NULL, 'active', 2, '[1, 3]', NULL, '2026-09-26 18:13:57', '2026-10-06 10:27:06', '2026-10-28 20:00:02', NULL),
	(15, 'sistema.gustavo', '$2y$10$bTDrtIZ/Txil7kauKu96ze6Oa4gdBQZh/wnlZp.x.U/ePrb0idKv2', NULL, NULL, NULL, 'active', 3, '[1, 3]', NULL, '2026-09-26 18:29:59', '2026-10-06 10:27:06', '2026-10-28 20:00:02', NULL),
	(22, 'sistema.gustavo.001', '$2y$10$.O3b9aUFAbUB2NEdTELNcu84FTXsNl605a3JvZITficuA9hshPSPC', NULL, NULL, NULL, 'active', 2, '[1, 3]', NULL, '2026-10-12 15:35:58', '2026-10-12 15:35:03', '2026-10-28 20:00:02', NULL),
	(87, 'suporte.gustavo.001', '$2y$10$pwUIaQOUy.F9OqC7EsoWwORjatp9Cxe6kZziospv8z4LO0y54FDYa', 'ff13e685b10ca99d9035e64a3e644926765c99fb0e3500681d5ef58a6ccf40c9', NULL, NULL, 'active', 2, '[43, 3]', NULL, '2026-10-12 18:01:43', '2026-10-12 17:56:04', '2026-10-28 20:00:02', NULL),
	(136, 'sergio.admin', '$2y$10$uCCYPvZgp9ZoJMn6yf98X.2cUpqzu4NQw7RYt8B6ZGHnWwhGGBAa2', 'f018ddc89822b5edf294995d4e0dc41cd0ef70673dba3f150185e341c8cab562', 'fed0df891a5d1ecd55236a89db381ec933cb5abb84b8f1365854c1831731862a', '2026-10-22 14:02:21', 'active', 1, '[1, 3]', NULL, '2026-10-22 14:01:50', '2026-10-21 20:17:55', '2026-10-28 20:00:02', NULL),
	(137, 'sergio.user', '$2y$10$VThlMxoTRPG6kc/ZVoe6Ku.jixGxx3HeNcGmKG7ibz9iGNfwc4B9G', NULL, NULL, NULL, 'active', 2, '[1, 3]', NULL, NULL, '2026-10-21 20:17:55', '2026-10-28 20:00:02', NULL),
	(138, 'sergio.guest', '$2y$10$2eZXr.dY7jvL2i69e8OHE.k/AQ5/GftwSpXugyeXr/y7tOHRQT6U6', '699a3357965c7de0399970cad3cf8662e87ff2d27ac2287aa596ae5535a66320', '45356320b465ebebe2a1f70faf721a2f8fde3d2264c39cb33275ba9bedc9aad1', '2026-11-22 19:19:59', 'active', 3, '[1, 3]', NULL, '2026-11-22 19:05:23', '2026-10-21 20:17:55', '2026-11-22 22:19:29', NULL),
	(139, 'fatima.admin', '$2y$10$ogGYrLieogWqTN9ZEvCX9.evjXWBTZO2E7D8PTbmwTFqst9yrNGBK', NULL, NULL, NULL, 'active', 1, '[1]', NULL, NULL, '2026-10-21 20:17:55', '2026-10-21 20:17:55', NULL),
	(140, 'fatima.user', '$2y$10$6Q7o3SPnf.lIScx1Qw9ykeuuS1ocgf1pzaJ7jNbek4UOJot08OO8C', NULL, NULL, NULL, 'active', 2, '[1]', NULL, NULL, '2026-10-21 20:17:55', '2026-10-21 20:17:55', NULL),
	(141, 'fatima.guest', '$2y$10$CEMBHrWhkbN94TEQdVwiiue7Awx9OWAe5TKxOD.g1V7GncuyUQ0QG', NULL, NULL, NULL, 'active', 3, '[1]', NULL, NULL, '2026-10-21 20:17:55', '2026-10-21 20:17:55', NULL),
	(142, 'gustavo.admin', '$2y$10$VEDtRCtDproVR2I.xTyf/ektZ/frWs2liU7lPO7h5XEURkFf9iji6', '5d8e4eca67bf50a073759a14ec719cbab2289e3ec1e9cb824bd285b67b751928', 'b435afb3a80f8489279aa35a5a70ef3d6e27583262b9f0fded9d51f5679335a1', '2026-11-04 20:33:24', 'active', 1, '[1, 3, 4, 5, 6, 7, 8, 10]', NULL, '2026-11-04 17:45:35', '2026-10-21 20:17:55', '2026-11-29 15:45:07', NULL),
	(143, 'gustavo.user', '$2y$10$BenWsdpwcoYYW1y3oZCc.uMjlQT8aL3CWGIlU1W5/HaZgG.fHp.9C', NULL, NULL, NULL, 'active', 2, '[1, 3, 4, 5, 6, 7, 8, 10]', NULL, NULL, '2026-10-21 20:17:55', '2026-11-29 15:45:07', NULL),
	(144, 'gustavo.guest', '$2y$10$TczUBsCb8HEK5PIs5/C62OdCIGniDXnzgnOW4nSI9iqq/fKoCJZLK', '42e64c3794fe44c88145a575595bb89d579a0f19a00f795b110ff1cf27f62b1c', NULL, NULL, 'active', 3, '[1, 3, 4, 5, 6, 7, 8, 10]', NULL, '2026-11-22 18:54:22', '2026-10-21 20:17:55', '2026-11-29 15:45:07', NULL),
	(145, 'lorena.admin', '$2y$10$0Z6XwZhLg1E3H7UjDm0f7.zqi/E6/cFe1kWBCeBtPlGoLbP43tQ2O', NULL, NULL, NULL, 'active', 1, '[1, 4, 5, 6, 7, 8, 10]', NULL, NULL, '2026-10-21 20:25:05', '2026-11-29 15:45:07', NULL),
	(146, 'lorena.user', '$2y$10$9Ba2KmvM7xrNoxhxBi6gKukZpGz.1ZhOEUGj6Q/J/EnX9qbEG0zYO', NULL, NULL, NULL, 'active', 2, '[1, 4, 5, 6, 7, 8, 10]', NULL, NULL, '2026-10-21 20:25:05', '2026-11-29 15:45:07', NULL),
	(147, 'lorena.guest', '$2y$10$dQuhof6iBFUAI.1jM.9YSegAUvtfsNscedYZB7i.ASz.OldThME3a', NULL, NULL, NULL, 'active', 3, '[1, 4, 5, 6, 7, 8, 10]', NULL, NULL, '2026-10-21 20:25:05', '2026-11-29 15:45:07', NULL),
	(148, 'henrique.admin', '$2y$10$CeiWej0jr9gC4vpAbI.8UeRVxarME4UjunNFcrTLufheVyCngYFJ.', NULL, NULL, NULL, 'active', 1, '[1]', NULL, NULL, '2026-10-21 20:25:05', '2026-10-21 20:25:05', NULL),
	(149, 'henrique.user', '$2y$10$YRxNS7MaR4CTaXf5Vci/guFDog/nSMHevdfHUx1RMOm8nju.vSAPm', NULL, NULL, NULL, 'active', 2, '[1]', NULL, NULL, '2026-10-21 20:25:05', '2026-10-21 20:25:05', NULL),
	(150, 'henrique.guest', '$2y$10$O3mUe1XnDEisP1lNlFGOhOm7vf6to2XJCN6GlTEZX9hGBSGahSQpy', NULL, NULL, NULL, 'active', 3, '[1]', NULL, NULL, '2026-10-21 20:25:05', '2026-10-21 20:25:05', NULL),
	(151, 'cel.menezes.admin', '$2y$10$8YevNCRixO1/dpXgqzpqremYIXToU06y36EO3gAhJxzA3uyCh1qES', '84c83b9593c328b860569d1ee3a4b5fe53dad67b76de52a38ab22fb8e38ea262', 'fb7ddb40809105d90295d1eaa2543c59b8535da5b94afcdf64f1077c89e5e124', '2026-11-07 19:34:52', 'active', 1, '[1, 4]', NULL, '2026-11-07 18:29:31', '2026-10-21 20:25:05', '2026-11-07 22:34:22', NULL),
	(152, 'cel.menezes.user', '$2y$10$/Rd8OtgzE73aitCf1WuUzeGzkWso5fXWTKsQ4EicW2AZH4ZP9RdVa', NULL, NULL, NULL, 'active', 2, '[1, 4]', NULL, NULL, '2026-10-21 20:25:05', '2026-11-04 18:58:46', NULL),
	(153, 'cel.menezes.guest', '$2y$10$0FCt//Zvdk7MWq.UiMx9Ie5pfXy50mLmObJOJo3Gzx7FIt8mLicPG', NULL, NULL, NULL, 'active', 3, '[1, 4]', NULL, NULL, '2026-10-21 20:25:05', '2026-11-04 18:58:46', NULL),
	(154, 'sergio.vasgestian', '$2y$10$vsvWw3Rj9eIwp3VWwUCH2eMLjOXddfANkILdYW3hKxutAB68zC/8O', NULL, NULL, NULL, 'active', 6, '[1, 3]', NULL, '2026-10-22 15:14:01', '2026-10-22 12:41:11', '2026-10-28 20:00:02', NULL),
	(155, 'ha.admin', '$2y$10$og1Zs0yFpFo81QBdKP3vHuvGv8u4s2BNB3mtEkG3oblFqJv/tJxKO', NULL, NULL, NULL, 'active', 1, '[5]', NULL, '2026-11-08 13:04:42', '2026-11-08 01:11:29', '2026-11-08 17:01:44', NULL),
	(156, 'ha.user', '$2y$10$DqhIwsuAIM4OUm9p9ij.jeyXAIlgZKM1otJrsQC6ZCh6S5XECMKuO', NULL, NULL, NULL, 'active', 2, '[5]', NULL, NULL, '2026-11-08 01:11:29', '2026-11-08 01:16:40', NULL),
	(157, 'ha.guest', '$2y$10$TuqQgxXQYqBKQYBJkV8xq.oljqeoCkQMMgdHq6gUGP75He7yE5cea', NULL, NULL, NULL, 'active', 3, '[5]', NULL, NULL, '2026-11-08 01:11:29', '2026-11-08 01:16:40', NULL),
	(158, 'paes.admin', '$2y$10$17rESDXu5fynfYLJZiIvk.O0nQ2jSA8UCb3jnRZGqZGx9j6W5C6vG', 'f2f283a7a03e466b64e2173ab0cbf6c493a8fc1329f7345c73f39f4f91cccd38', '22d85e425618a81240dc9451b3abc2baf2bd4e4261743f424d8c1503b3a5868b', '2026-11-28 17:52:29', 'active', 1, '[6]', NULL, '2026-11-28 14:49:17', '2026-11-08 15:57:54', '2026-11-28 20:51:59', NULL),
	(159, 'paes.user', '$2y$10$xpLOCml9BVXYZaqWr4nUZOQKzmM7GKfifiZ6UJgcskT46fdNMQSVi', 'af103751c162822292848ae5808aac732c57897d0cbe3b6dae92b986874c3e71', NULL, NULL, 'active', 2, '[6]', NULL, '2026-11-08 13:36:10', '2026-11-08 15:57:54', '2026-11-08 16:36:10', NULL),
	(160, 'paes.guest', '$2y$10$7RgImY5LIASBhL9G/1p6mO/7oBFpdUDTQLS.LTmihaxmu/F6St2.u', 'd36a83b38c962628ae15f1c078bba361d10566d384aafbe35baa169ddb9d0221', NULL, NULL, 'active', 3, '[6]', NULL, '2026-11-08 13:36:14', '2026-11-08 15:57:54', '2026-11-08 16:36:14', NULL),
	(161, 'isquierdo.admin', '$2y$10$cO9yqSkVARLCOhQr2iIx/.f7GvM.YGcAUXlQos5fV6xawE2oyhWBa', '695682243c5c6f4a1707478cc178f5eb13132fc2c150f4165fe6b340d1697317', 'ca11eb8f3838a36ca10f78780baec49867474fdcf4961a93456dbe47352905e5', '2026-11-08 17:53:22', 'active', 1, '[7]', NULL, '2026-11-08 17:15:35', '2026-11-08 18:47:44', '2026-11-08 20:52:52', NULL),
	(162, 'isquierdo.user', '$2y$10$xHeff.q910lxVr3I6.Yz1e.7Pb.qRSn2n9cchTi5vV9w7bWRaTz7.', NULL, NULL, NULL, 'active', 2, '[7]', NULL, NULL, '2026-11-08 18:47:44', '2026-11-08 18:47:44', NULL),
	(163, 'isquierdo.guest', '$2y$10$lkPdPjvbxLC7vbEgVemE2uYWjqAWDg3apyl6agmomFRUJUq.Rzs7a', NULL, NULL, NULL, 'active', 3, '[7]', NULL, NULL, '2026-11-08 18:47:44', '2026-11-08 18:47:44', NULL),
	(164, 'jcfroes.admin', '$2y$10$gvD5OJDRfs3nsaL9xZGqQu9AbqX82mmStGY3QnpNZRyJuuLXRpKzC', 'a65fde1d63f07b829a91e215550413c7cbc494f8b26b37093e3f292d5a447845', 'e25d8347f950a2b2b3ed9ec10a794a66ba50a8598745a3d4618716761ff666cc', '2026-11-08 21:36:33', 'active', 1, '[8]', NULL, '2026-11-08 20:55:40', '2026-11-08 23:19:34', '2026-11-09 00:36:03', NULL),
	(165, 'jcfroes.user', '$2y$10$RtTet82NcyePq6G.rizgae9i8tCJYTLCpT2tDKcHZEm23PdZV9nLq', NULL, NULL, NULL, 'active', 2, '[8]', NULL, NULL, '2026-11-08 23:19:34', '2026-11-08 23:19:34', NULL),
	(166, 'jcfroes.guest', '$2y$10$JXbRg7OXHGQ4NfSdr..Xn.lRRW76w5W7bOp0dytgOkCwp0jSYtQD.', NULL, NULL, NULL, 'active', 3, '[8]', NULL, NULL, '2026-11-08 23:19:34', '2026-11-08 23:19:34', NULL),
	(170, 'salvino.admin', '$2y$10$hyPPb4ESbouoCr9G1ft/POIrzsGEFXwXXcUjhfG7CcOwZPFGSm/7y', '23a30fa965822ea5cd31dae318522343203e2eb07403233f9478a4eb549e0e24', 'bb4c2e3dd215618dad3223957053367c6d72c9a9161d6cb1bcb07863b52f493b', '2026-11-29 18:05:47', 'active', 1, '[10]', NULL, '2026-11-29 13:05:17', '2026-11-29 15:45:07', '2026-11-29 21:05:17', NULL),
	(171, 'salvino.user', '$2y$10$r86YtzdhGDqYCziEBQ5n0.7y.qFAcO9m.SLdfQotwB9k5Z1sDmjRe', NULL, NULL, NULL, 'active', 2, '[10]', NULL, NULL, '2026-11-29 15:45:07', '2026-11-29 15:45:07', NULL),
	(172, 'salvino.guest', '$2y$10$JJOA.rx22NfHksycEb2Xc.yOGaWXKIQOfYwboPfPLvv4LUzgfhBeG', NULL, NULL, NULL, 'active', 3, '[10]', NULL, NULL, '2026-11-29 15:45:07', '2026-11-29 15:45:07', NULL);

/*!40103 SET TIME_ZONE=IFNULL(@OLD_TIME_ZONE, 'system') */;
/*!40101 SET SQL_MODE=IFNULL(@OLD_SQL_MODE, '') */;
/*!40014 SET FOREIGN_KEY_CHECKS=IFNULL(@OLD_FOREIGN_KEY_CHECKS, 1) */;
/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40111 SET SQL_NOTES=IFNULL(@OLD_SQL_NOTES, 1) */;
