-- MySQL dump 10.13  Distrib 8.4.9, for Linux (aarch64)
--
-- Host: localhost    Database: music_app_dump
-- ------------------------------------------------------
-- Server version	8.4.9

/*!40101 SET @OLD_CHARACTER_SET_CLIENT=@@CHARACTER_SET_CLIENT */;
/*!40101 SET @OLD_CHARACTER_SET_RESULTS=@@CHARACTER_SET_RESULTS */;
/*!40101 SET @OLD_COLLATION_CONNECTION=@@COLLATION_CONNECTION */;
/*!50503 SET NAMES utf8mb4 */;
/*!40103 SET @OLD_TIME_ZONE=@@TIME_ZONE */;
/*!40103 SET TIME_ZONE='+00:00' */;
/*!40014 SET @OLD_UNIQUE_CHECKS=@@UNIQUE_CHECKS, UNIQUE_CHECKS=0 */;
/*!40014 SET @OLD_FOREIGN_KEY_CHECKS=@@FOREIGN_KEY_CHECKS, FOREIGN_KEY_CHECKS=0 */;
/*!40101 SET @OLD_SQL_MODE=@@SQL_MODE, SQL_MODE='NO_AUTO_VALUE_ON_ZERO' */;
/*!40111 SET @OLD_SQL_NOTES=@@SQL_NOTES, SQL_NOTES=0 */;

--
-- Table structure for table `api_keys`
--

DROP TABLE IF EXISTS `api_keys`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `api_keys` (
  `id` bigint unsigned NOT NULL AUTO_INCREMENT,
  `uuid` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `user_id` bigint unsigned NOT NULL,
  `name` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `key` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `api_keys_uuid_unique` (`uuid`),
  UNIQUE KEY `api_keys_key_unique` (`key`),
  KEY `api_keys_user_id_foreign` (`user_id`),
  CONSTRAINT `api_keys_user_id_foreign` FOREIGN KEY (`user_id`) REFERENCES `users` (`id`) ON DELETE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `api_keys`
--

LOCK TABLES `api_keys` WRITE;
/*!40000 ALTER TABLE `api_keys` DISABLE KEYS */;
/*!40000 ALTER TABLE `api_keys` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `cache`
--

DROP TABLE IF EXISTS `cache`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `cache` (
  `key` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `value` mediumtext COLLATE utf8mb4_unicode_ci NOT NULL,
  `expiration` bigint NOT NULL,
  PRIMARY KEY (`key`),
  KEY `cache_expiration_index` (`expiration`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `cache`
--

LOCK TABLES `cache` WRITE;
/*!40000 ALTER TABLE `cache` DISABLE KEYS */;
/*!40000 ALTER TABLE `cache` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `cache_locks`
--

DROP TABLE IF EXISTS `cache_locks`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `cache_locks` (
  `key` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `owner` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `expiration` bigint NOT NULL,
  PRIMARY KEY (`key`),
  KEY `cache_locks_expiration_index` (`expiration`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `cache_locks`
--

LOCK TABLES `cache_locks` WRITE;
/*!40000 ALTER TABLE `cache_locks` DISABLE KEYS */;
/*!40000 ALTER TABLE `cache_locks` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `failed_jobs`
--

DROP TABLE IF EXISTS `failed_jobs`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `failed_jobs` (
  `id` bigint unsigned NOT NULL AUTO_INCREMENT,
  `uuid` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `connection` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `queue` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `payload` longtext COLLATE utf8mb4_unicode_ci NOT NULL,
  `exception` longtext COLLATE utf8mb4_unicode_ci NOT NULL,
  `failed_at` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP,
  PRIMARY KEY (`id`),
  UNIQUE KEY `failed_jobs_uuid_unique` (`uuid`),
  KEY `failed_jobs_connection_queue_failed_at_index` (`connection`,`queue`,`failed_at`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `failed_jobs`
--

LOCK TABLES `failed_jobs` WRITE;
/*!40000 ALTER TABLE `failed_jobs` DISABLE KEYS */;
/*!40000 ALTER TABLE `failed_jobs` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `job_batches`
--

DROP TABLE IF EXISTS `job_batches`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `job_batches` (
  `id` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `name` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `total_jobs` int NOT NULL,
  `pending_jobs` int NOT NULL,
  `failed_jobs` int NOT NULL,
  `failed_job_ids` longtext COLLATE utf8mb4_unicode_ci NOT NULL,
  `options` mediumtext COLLATE utf8mb4_unicode_ci,
  `cancelled_at` int DEFAULT NULL,
  `created_at` int NOT NULL,
  `finished_at` int DEFAULT NULL,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `job_batches`
--

LOCK TABLES `job_batches` WRITE;
/*!40000 ALTER TABLE `job_batches` DISABLE KEYS */;
/*!40000 ALTER TABLE `job_batches` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `jobs`
--

DROP TABLE IF EXISTS `jobs`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `jobs` (
  `id` bigint unsigned NOT NULL AUTO_INCREMENT,
  `queue` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `payload` longtext COLLATE utf8mb4_unicode_ci NOT NULL,
  `attempts` smallint unsigned NOT NULL,
  `reserved_at` int unsigned DEFAULT NULL,
  `available_at` int unsigned NOT NULL,
  `created_at` int unsigned NOT NULL,
  PRIMARY KEY (`id`),
  KEY `jobs_queue_index` (`queue`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `jobs`
--

LOCK TABLES `jobs` WRITE;
/*!40000 ALTER TABLE `jobs` DISABLE KEYS */;
/*!40000 ALTER TABLE `jobs` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `migrations`
--

DROP TABLE IF EXISTS `migrations`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `migrations` (
  `id` int unsigned NOT NULL AUTO_INCREMENT,
  `migration` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `batch` int NOT NULL,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=12 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `migrations`
--

LOCK TABLES `migrations` WRITE;
/*!40000 ALTER TABLE `migrations` DISABLE KEYS */;
INSERT INTO `migrations` VALUES (1,'0001_01_01_000000_create_users_table',1),(2,'0001_01_01_000001_create_cache_table',1),(3,'0001_01_01_000002_create_jobs_table',1),(4,'2026_12_07_102004_add_two_factor_columns_to_users_table',1),(5,'2026_12_07_102005_create_passkeys_table',1),(6,'2026_12_07_102035_create_personal_access_tokens_table',1),(7,'2026_12_07_110645_create_tracks_table',1),(8,'2026_12_09_103455_create_playlists_table',1),(9,'2026_12_09_104304_create_playlist_track_table',1),(10,'2026_12_09_131026_add_admin_column_to_users_table',1),(11,'2026_12_13_184846_create_api_keys_table',1);
/*!40000 ALTER TABLE `migrations` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `passkeys`
--

DROP TABLE IF EXISTS `passkeys`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `passkeys` (
  `id` bigint unsigned NOT NULL AUTO_INCREMENT,
  `user_id` bigint unsigned NOT NULL,
  `name` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `credential_id` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `credential` json NOT NULL,
  `last_used_at` timestamp NULL DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `passkeys_credential_id_unique` (`credential_id`),
  KEY `passkeys_user_id_index` (`user_id`),
  CONSTRAINT `passkeys_user_id_foreign` FOREIGN KEY (`user_id`) REFERENCES `users` (`id`) ON DELETE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `passkeys`
--

LOCK TABLES `passkeys` WRITE;
/*!40000 ALTER TABLE `passkeys` DISABLE KEYS */;
/*!40000 ALTER TABLE `passkeys` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `password_reset_tokens`
--

DROP TABLE IF EXISTS `password_reset_tokens`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `password_reset_tokens` (
  `email` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `token` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`email`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `password_reset_tokens`
--

LOCK TABLES `password_reset_tokens` WRITE;
/*!40000 ALTER TABLE `password_reset_tokens` DISABLE KEYS */;
/*!40000 ALTER TABLE `password_reset_tokens` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `personal_access_tokens`
--

DROP TABLE IF EXISTS `personal_access_tokens`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `personal_access_tokens` (
  `id` bigint unsigned NOT NULL AUTO_INCREMENT,
  `tokenable_type` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `tokenable_id` bigint unsigned NOT NULL,
  `name` text COLLATE utf8mb4_unicode_ci NOT NULL,
  `token` varchar(64) COLLATE utf8mb4_unicode_ci NOT NULL,
  `abilities` text COLLATE utf8mb4_unicode_ci,
  `last_used_at` timestamp NULL DEFAULT NULL,
  `expires_at` timestamp NULL DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `personal_access_tokens_token_unique` (`token`),
  KEY `personal_access_tokens_tokenable_type_tokenable_id_index` (`tokenable_type`,`tokenable_id`),
  KEY `personal_access_tokens_expires_at_index` (`expires_at`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `personal_access_tokens`
--

LOCK TABLES `personal_access_tokens` WRITE;
/*!40000 ALTER TABLE `personal_access_tokens` DISABLE KEYS */;
/*!40000 ALTER TABLE `personal_access_tokens` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `playlist_track`
--

DROP TABLE IF EXISTS `playlist_track`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `playlist_track` (
  `id` bigint unsigned NOT NULL AUTO_INCREMENT,
  `playlist_id` bigint unsigned NOT NULL,
  `track_id` bigint unsigned NOT NULL,
  `plays_count` int NOT NULL DEFAULT '0',
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`),
  KEY `playlist_track_playlist_id_foreign` (`playlist_id`),
  KEY `playlist_track_track_id_foreign` (`track_id`),
  CONSTRAINT `playlist_track_playlist_id_foreign` FOREIGN KEY (`playlist_id`) REFERENCES `playlists` (`id`) ON DELETE CASCADE,
  CONSTRAINT `playlist_track_track_id_foreign` FOREIGN KEY (`track_id`) REFERENCES `tracks` (`id`) ON DELETE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `playlist_track`
--

LOCK TABLES `playlist_track` WRITE;
/*!40000 ALTER TABLE `playlist_track` DISABLE KEYS */;
/*!40000 ALTER TABLE `playlist_track` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `playlists`
--

DROP TABLE IF EXISTS `playlists`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `playlists` (
  `id` bigint unsigned NOT NULL AUTO_INCREMENT,
  `uuid` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `user_id` bigint unsigned NOT NULL,
  `title` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `playlists_uuid_unique` (`uuid`),
  KEY `playlists_user_id_foreign` (`user_id`),
  CONSTRAINT `playlists_user_id_foreign` FOREIGN KEY (`user_id`) REFERENCES `users` (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `playlists`
--

LOCK TABLES `playlists` WRITE;
/*!40000 ALTER TABLE `playlists` DISABLE KEYS */;
/*!40000 ALTER TABLE `playlists` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `sessions`
--

DROP TABLE IF EXISTS `sessions`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `sessions` (
  `id` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `user_id` bigint unsigned DEFAULT NULL,
  `ip_address` varchar(45) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `user_agent` text COLLATE utf8mb4_unicode_ci,
  `payload` longtext COLLATE utf8mb4_unicode_ci NOT NULL,
  `last_activity` int NOT NULL,
  PRIMARY KEY (`id`),
  KEY `sessions_user_id_index` (`user_id`),
  KEY `sessions_last_activity_index` (`last_activity`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `sessions`
--

LOCK TABLES `sessions` WRITE;
/*!40000 ALTER TABLE `sessions` DISABLE KEYS */;
/*!40000 ALTER TABLE `sessions` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `tracks`
--

DROP TABLE IF EXISTS `tracks`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `tracks` (
  `id` bigint unsigned NOT NULL AUTO_INCREMENT,
  `uuid` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `title` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `artist` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `music` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `image` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `display` tinyint(1) NOT NULL DEFAULT '1',
  `plays_count` int NOT NULL DEFAULT '0',
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `tracks_uuid_unique` (`uuid`)
) ENGINE=InnoDB AUTO_INCREMENT=51 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `tracks`
--

LOCK TABLES `tracks` WRITE;
/*!40000 ALTER TABLE `tracks` DISABLE KEYS */;
INSERT INTO `tracks` VALUES (1,'trk-fdbee9a0-efb8-4064-9bb2-f07eb15b48fd','Ad non reiciendis.','Mr. Monte Lockman DDS','tracks/musics/test-2.mp3','tracks/images/test-3.jpg',1,621,'2026-12-13 20:07:56','2026-12-13 20:07:56'),(2,'trk-3c604452-4555-45ac-bf3e-9c530e326f03','Ratione quia adipisci omnis.','Carmel Adams','tracks/musics/test-2.mp3','tracks/images/test-4.jpg',1,9780,'2026-12-13 20:07:56','2026-12-13 20:07:56'),(3,'trk-8056d6a1-ee8e-4456-9ec3-6235c329318c','Sit accusamus quas.','Mr. Travis Osinski V','tracks/musics/test-3.mp3','tracks/images/test-4.jpg',1,4219,'2026-12-13 20:07:56','2026-12-13 20:07:56'),(4,'trk-ba2c90a5-e162-43c7-a3c4-883fe39461ec','Est quia.','Terence Deckow','tracks/musics/test-1.mp3','tracks/images/test-4.jpg',1,1383,'2026-12-13 20:07:56','2026-12-13 20:07:56'),(5,'trk-0e7e2b0b-738d-49b0-98f6-3f049e443d24','Eum est ut rerum et.','Prof. Janelle Brekke','tracks/musics/test-2.mp3','tracks/images/test-3.jpg',1,7494,'2026-12-13 20:07:56','2026-12-13 20:07:56'),(6,'trk-92fedd43-b47c-4cd1-b79f-da4becefc5e5','Minima autem possimus optio.','Wayne Murphy','tracks/musics/test-5.mp3','tracks/images/test-3.jpg',1,8207,'2026-12-13 20:07:56','2026-12-13 20:07:56'),(7,'trk-dc6b8f48-0732-4bc0-aaab-cfe00575df62','Omnis tempore nostrum alias.','Mr. Deshawn Hane','tracks/musics/test-1.mp3','tracks/images/test-2.jpg',1,3214,'2026-12-13 20:07:56','2026-12-13 20:07:56'),(8,'trk-5a31b5fa-a0ce-47db-9a57-f4e7ad7d434f','Qui eligendi ut.','Nigel Champlin DVM','tracks/musics/test-4.mp3','tracks/images/test-3.jpg',1,8680,'2026-12-13 20:07:56','2026-12-13 20:07:56'),(9,'trk-98e670f2-8ba6-4a8c-888b-ff717666d364','Inventore asperiores sit.','Jeanie Rippin','tracks/musics/test-1.mp3','tracks/images/test-4.jpg',1,2872,'2026-12-13 20:07:56','2026-12-13 20:07:56'),(10,'trk-cac896a3-10d6-40cb-9a0b-dd67ed684126','Maiores soluta at eveniet.','Kenton Rath','tracks/musics/test-4.mp3','tracks/images/test-1.jpg',1,2742,'2026-12-13 20:07:56','2026-12-13 20:07:56'),(11,'trk-89000cec-7f8f-46de-9ecb-172fd3c13b2d','Unde dolor earum dolores sint.','Ms. Zoe Stiedemann Jr.','tracks/musics/test-5.mp3','tracks/images/test-1.jpg',1,4562,'2026-12-13 20:07:56','2026-12-13 20:07:56'),(12,'trk-40232598-9bee-462b-b79a-787e5672c642','Modi laudantium ut.','Bailee Farrell','tracks/musics/test-1.mp3','tracks/images/test-3.jpg',1,4332,'2026-12-13 20:07:56','2026-12-13 20:07:56'),(13,'trk-0afe01f1-d542-4166-9687-fcd281517547','Quae culpa iure libero.','Jazmyne Lueilwitz','tracks/musics/test-2.mp3','tracks/images/test-2.jpg',1,7512,'2026-12-13 20:07:56','2026-12-13 20:07:56'),(14,'trk-7b4a0566-bf9e-4976-a76a-05fbfa9ec092','Optio ipsum voluptatibus.','Dalton O\'Keefe','tracks/musics/test-5.mp3','tracks/images/test-3.jpg',1,6800,'2026-12-13 20:07:56','2026-12-13 20:07:56'),(15,'trk-288d677a-b906-48e3-8601-97adbc78d140','Ut minus tempore.','Ola Simonis','tracks/musics/test-2.mp3','tracks/images/test-3.jpg',1,5921,'2026-12-13 20:07:56','2026-12-13 20:07:56'),(16,'trk-ee3a1f10-9f19-4cfc-9dac-c727391873d7','Cum sint.','Jany Quigley','tracks/musics/test-1.mp3','tracks/images/test-3.jpg',1,7144,'2026-12-13 20:07:56','2026-12-13 20:07:56'),(17,'trk-3993020f-541a-47f8-8bf9-c0d1455d062c','Quas aut minus enim.','Adriana Hegmann','tracks/musics/test-4.mp3','tracks/images/test-2.jpg',1,289,'2026-12-13 20:07:56','2026-12-13 20:07:56'),(18,'trk-5e4ae54a-0cf9-46a3-b573-5568afa5b31e','Magni commodi qui.','Mrs. Nikita Barton','tracks/musics/test-5.mp3','tracks/images/test-1.jpg',1,2767,'2026-12-13 20:07:56','2026-12-13 20:07:56'),(19,'trk-54e35aab-0a68-46a0-8b2d-bc85abafc996','Aliquam repellendus a tempore.','Ms. Michaela Swift Jr.','tracks/musics/test-3.mp3','tracks/images/test-1.jpg',1,2638,'2026-12-13 20:07:56','2026-12-13 20:07:56'),(20,'trk-dc79c961-576a-4a71-97bb-1424d8de8130','Tempore ut consequatur molestiae dignissimos.','Prof. Jose Hills Sr.','tracks/musics/test-4.mp3','tracks/images/test-2.jpg',0,5607,'2026-12-13 20:07:56','2026-12-13 20:07:56'),(21,'trk-c0d2b113-12c3-41e7-9dc2-bbf9599c67ba','Ipsa laborum iure.','Rosalyn Gislason','tracks/musics/test-2.mp3','tracks/images/test-4.jpg',1,8120,'2026-12-13 20:07:56','2026-12-13 20:07:56'),(22,'trk-1fb7b355-2077-4790-a007-8bb45beed2e3','Cumque fuga fugit quidem.','Mrs. Kelli Schamberger','tracks/musics/test-1.mp3','tracks/images/test-2.jpg',0,2236,'2026-12-13 20:07:56','2026-12-13 20:07:56'),(23,'trk-c58d31a6-d619-4492-87c6-99b4f5f9d725','Veritatis aut eos.','Ron Batz','tracks/musics/test-5.mp3','tracks/images/test-1.jpg',1,541,'2026-12-13 20:07:56','2026-12-13 20:07:56'),(24,'trk-0479787b-7542-46c0-93cf-9dc5e1ae4ffc','Rerum enim dicta fuga.','Marianna Glover','tracks/musics/test-5.mp3','tracks/images/test-2.jpg',1,737,'2026-12-13 20:07:56','2026-12-13 20:07:56'),(25,'trk-e48c97ed-e27c-4a27-af75-3b45baa5d116','Assumenda provident quo expedita porro.','Elisa Runte','tracks/musics/test-5.mp3','tracks/images/test-2.jpg',1,373,'2026-12-13 20:07:56','2026-12-13 20:07:56'),(26,'trk-26dd6446-f9a5-4a42-9e75-82f1bcb083da','Fugiat cupiditate dolorem.','Lamar McLaughlin','tracks/musics/test-5.mp3','tracks/images/test-3.jpg',1,7834,'2026-12-13 20:07:56','2026-12-13 20:07:56'),(27,'trk-f0b6bce9-91cc-45b3-914f-306dd6ef7aa7','Aut aut vitae aut.','Oswaldo Kertzmann','tracks/musics/test-3.mp3','tracks/images/test-5.jpg',1,9177,'2026-12-13 20:07:56','2026-12-13 20:07:56'),(28,'trk-79e56799-ce5d-456b-9c62-6519bc9ce116','Temporibus voluptates tempore mollitia.','Alfonso Batz','tracks/musics/test-1.mp3','tracks/images/test-4.jpg',1,9875,'2026-12-13 20:07:56','2026-12-13 20:07:56'),(29,'trk-803d3c92-e58f-4c75-aea1-90e4b81ba8f0','Dolorem rerum quae atque.','Ms. Wanda Waters','tracks/musics/test-5.mp3','tracks/images/test-4.jpg',1,5482,'2026-12-13 20:07:56','2026-12-13 20:07:56'),(30,'trk-2f68a818-ef3b-4562-a66a-166432c9a996','Officia placeat eum.','Mr. Durward Abernathy MD','tracks/musics/test-2.mp3','tracks/images/test-1.jpg',1,2925,'2026-12-13 20:07:56','2026-12-13 20:07:56'),(31,'trk-86203a82-1fe3-4fac-b0c7-27a3463b33f7','Saepe impedit modi error.','Dr. Kayden Kuhlman','tracks/musics/test-1.mp3','tracks/images/test-3.jpg',1,2585,'2026-12-13 20:07:56','2026-12-13 20:07:56'),(32,'trk-eac88e3f-7055-4e92-b3b9-013242a6b9ce','Cumque ut velit accusantium.','Mrs. Nannie Fahey','tracks/musics/test-5.mp3','tracks/images/test-2.jpg',1,8483,'2026-12-13 20:07:56','2026-12-13 20:07:56'),(33,'trk-bfa47cea-7c6f-43b7-a168-8142949a991b','Autem distinctio ea autem.','Reyna Kuphal','tracks/musics/test-3.mp3','tracks/images/test-1.jpg',1,6727,'2026-12-13 20:07:56','2026-12-13 20:07:56'),(34,'trk-baed0bab-6a18-493c-8a10-ac94dff3d363','Maiores et et.','Germaine Schoen','tracks/musics/test-3.mp3','tracks/images/test-1.jpg',1,7989,'2026-12-13 20:07:56','2026-12-13 20:07:56'),(35,'trk-7d99a10b-b37e-448f-a2b8-e7f578444590','Iure quos sed.','Joesph Ward','tracks/musics/test-2.mp3','tracks/images/test-5.jpg',1,5095,'2026-12-13 20:07:56','2026-12-13 20:07:56'),(36,'trk-5cde3853-ea25-4136-84d0-bd6921481ce4','Voluptate deserunt doloremque.','Beth Collins','tracks/musics/test-4.mp3','tracks/images/test-5.jpg',1,9365,'2026-12-13 20:07:56','2026-12-13 20:07:56'),(37,'trk-9554541b-1a1e-46e5-b274-55a8137965e9','Quod delectus inventore id id.','Raven Ankunding','tracks/musics/test-2.mp3','tracks/images/test-2.jpg',1,1392,'2026-12-13 20:07:56','2026-12-13 20:07:56'),(38,'trk-31d077cc-0843-4d98-8852-d372de040da1','Repellat voluptatum accusantium illum.','Owen Orn DDS','tracks/musics/test-4.mp3','tracks/images/test-5.jpg',1,4622,'2026-12-13 20:07:56','2026-12-13 20:07:56'),(39,'trk-1c1d5c04-1e85-43f4-9203-138d3a3e5539','Consequatur dolores dolores est.','Oscar Dare','tracks/musics/test-5.mp3','tracks/images/test-5.jpg',1,9299,'2026-12-13 20:07:56','2026-12-13 20:07:56'),(40,'trk-ab8ddd97-3821-4d43-8d1a-656c89ba26e7','Quis molestiae omnis.','Dr. Lyda Conn','tracks/musics/test-3.mp3','tracks/images/test-4.jpg',0,4091,'2026-12-13 20:07:56','2026-12-13 20:07:56'),(41,'trk-cad06365-5a7d-4721-8996-bca4c6e59c8e','Omnis totam quod.','Dasia Johns IV','tracks/musics/test-3.mp3','tracks/images/test-2.jpg',1,6326,'2026-12-13 20:07:56','2026-12-13 20:07:56'),(42,'trk-ab3b1823-93cb-4e4b-a0f4-8a77f63fdbbc','Eligendi fuga sed et.','Katherine Smith','tracks/musics/test-2.mp3','tracks/images/test-1.jpg',1,4099,'2026-12-13 20:07:56','2026-12-13 20:07:56'),(43,'trk-88e20cd8-47c1-4011-ba03-94b82faf44fe','Laboriosam assumenda voluptatibus.','Juwan Homenick Sr.','tracks/musics/test-1.mp3','tracks/images/test-4.jpg',1,5866,'2026-12-13 20:07:56','2026-12-13 20:07:56'),(44,'trk-4a1d9592-a764-4ddf-9acb-ced6e55a3837','Minus est voluptatum assumenda.','Winnifred Smith','tracks/musics/test-3.mp3','tracks/images/test-2.jpg',1,9362,'2026-12-13 20:07:56','2026-12-13 20:07:56'),(45,'trk-139b21c3-0b0b-4ed5-8467-94c059412fea','Qui iusto quibusdam.','Mr. Linwood Crooks IV','tracks/musics/test-1.mp3','tracks/images/test-3.jpg',1,9643,'2026-12-13 20:07:56','2026-12-13 20:07:56'),(46,'trk-2afa3838-d1b6-4f5b-819c-7f425e1edf0e','Quo consequatur odit.','Daryl Boehm','tracks/musics/test-1.mp3','tracks/images/test-1.jpg',1,2031,'2026-12-13 20:07:56','2026-12-13 20:07:56'),(47,'trk-a5007e67-306d-4c39-8bf6-c45bbd5a605e','Qui expedita dolor qui.','Karolann Moore V','tracks/musics/test-1.mp3','tracks/images/test-2.jpg',1,2545,'2026-12-13 20:07:56','2026-12-13 20:07:56'),(48,'trk-53f82130-efdd-48af-8d0e-29909d644b40','Eum qui ad.','Alexandre Bruen','tracks/musics/test-4.mp3','tracks/images/test-2.jpg',1,4854,'2026-12-13 20:07:56','2026-12-13 20:07:56'),(49,'trk-4d1922a8-d537-4777-87c1-32885e8ffcb4','Cupiditate dolores enim.','Damaris Nikolaus','tracks/musics/test-1.mp3','tracks/images/test-3.jpg',1,9601,'2026-12-13 20:07:56','2026-12-13 20:07:56'),(50,'trk-5b392bf0-073d-433a-9e2c-993d02a79756','Commodi perferendis non eos.','Felipa Schimmel','tracks/musics/test-4.mp3','tracks/images/test-3.jpg',1,5640,'2026-12-13 20:07:56','2026-12-13 20:07:56');
/*!40000 ALTER TABLE `tracks` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `users`
--

DROP TABLE IF EXISTS `users`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `users` (
  `id` bigint unsigned NOT NULL AUTO_INCREMENT,
  `name` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `email` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `email_verified_at` timestamp NULL DEFAULT NULL,
  `password` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `admin` tinyint(1) NOT NULL DEFAULT '0',
  `two_factor_secret` text COLLATE utf8mb4_unicode_ci,
  `two_factor_recovery_codes` text COLLATE utf8mb4_unicode_ci,
  `two_factor_confirmed_at` timestamp NULL DEFAULT NULL,
  `remember_token` varchar(100) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `current_team_id` bigint unsigned DEFAULT NULL,
  `profile_photo_path` varchar(2048) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `users_email_unique` (`email`)
) ENGINE=InnoDB AUTO_INCREMENT=13 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `users`
--

LOCK TABLES `users` WRITE;
/*!40000 ALTER TABLE `users` DISABLE KEYS */;
INSERT INTO `users` VALUES (1,'Eden Schneider','daugherty.buford@example.net','2026-12-13 20:07:55','$2y$12$SbWGaHlvfoOxvD.YI2UQ9.zotsXkgzmkwmq7MUxrb.jzahhEE5kMK',0,NULL,NULL,NULL,'acEE2QPzS6',NULL,NULL,'2026-12-13 20:07:56','2026-12-13 20:07:56'),(2,'Miss Liana Kunze','vconnelly@example.org','2026-12-13 20:07:56','$2y$12$SbWGaHlvfoOxvD.YI2UQ9.zotsXkgzmkwmq7MUxrb.jzahhEE5kMK',0,NULL,NULL,NULL,'2nGOVIrJ59',NULL,NULL,'2026-12-13 20:07:56','2026-12-13 20:07:56'),(3,'Verner Jerde','antonina89@example.com','2026-12-13 20:07:56','$2y$12$SbWGaHlvfoOxvD.YI2UQ9.zotsXkgzmkwmq7MUxrb.jzahhEE5kMK',0,NULL,NULL,NULL,'rbUbO3B9I3',NULL,NULL,'2026-12-13 20:07:56','2026-12-13 20:07:56'),(4,'Miss Melody Sauer Jr.','conn.ibrahim@example.org','2026-12-13 20:07:56','$2y$12$SbWGaHlvfoOxvD.YI2UQ9.zotsXkgzmkwmq7MUxrb.jzahhEE5kMK',0,NULL,NULL,NULL,'59bfouraG4',NULL,NULL,'2026-12-13 20:07:56','2026-12-13 20:07:56'),(5,'Miss Hosea Medhurst','jamar22@example.net','2026-12-13 20:07:56','$2y$12$SbWGaHlvfoOxvD.YI2UQ9.zotsXkgzmkwmq7MUxrb.jzahhEE5kMK',0,NULL,NULL,NULL,'INofLI4XVz',NULL,NULL,'2026-12-13 20:07:56','2026-12-13 20:07:56'),(6,'Yasmin McGlynn','rahul94@example.com','2026-12-13 20:07:56','$2y$12$SbWGaHlvfoOxvD.YI2UQ9.zotsXkgzmkwmq7MUxrb.jzahhEE5kMK',0,NULL,NULL,NULL,'tBzkC0vjcz',NULL,NULL,'2026-12-13 20:07:56','2026-12-13 20:07:56'),(7,'Mrs. Mae Kassulke DVM','cstiedemann@example.org','2026-12-13 20:07:56','$2y$12$SbWGaHlvfoOxvD.YI2UQ9.zotsXkgzmkwmq7MUxrb.jzahhEE5kMK',0,NULL,NULL,NULL,'IR0nb9qwpZ',NULL,NULL,'2026-12-13 20:07:56','2026-12-13 20:07:56'),(8,'Mrs. Daphnee Mohr I','erich.pfeffer@example.com','2026-12-13 20:07:56','$2y$12$SbWGaHlvfoOxvD.YI2UQ9.zotsXkgzmkwmq7MUxrb.jzahhEE5kMK',0,NULL,NULL,NULL,'qgpqERx8hY',NULL,NULL,'2026-12-13 20:07:56','2026-12-13 20:07:56'),(9,'Jaquan Kovacek','hbailey@example.net','2026-12-13 20:07:56','$2y$12$SbWGaHlvfoOxvD.YI2UQ9.zotsXkgzmkwmq7MUxrb.jzahhEE5kMK',0,NULL,NULL,NULL,'eLP32KaEpU',NULL,NULL,'2026-12-13 20:07:56','2026-12-13 20:07:56'),(10,'Dr. Koby Hand','wilhelm36@example.net','2026-12-13 20:07:56','$2y$12$SbWGaHlvfoOxvD.YI2UQ9.zotsXkgzmkwmq7MUxrb.jzahhEE5kMK',0,NULL,NULL,NULL,'nSUCEsk9rc',NULL,NULL,'2026-12-13 20:07:56','2026-12-13 20:07:56'),(11,'Test User','test@example.com','2026-12-13 20:07:56','$2y$12$SbWGaHlvfoOxvD.YI2UQ9.zotsXkgzmkwmq7MUxrb.jzahhEE5kMK',1,NULL,NULL,NULL,'9DkyJJlBkr',NULL,NULL,'2026-12-13 20:07:56','2026-12-13 20:07:56'),(12,'Admin','admin@example.com','2026-12-13 20:07:56','$2y$12$SbWGaHlvfoOxvD.YI2UQ9.zotsXkgzmkwmq7MUxrb.jzahhEE5kMK',1,NULL,NULL,NULL,'ULOVWUVtJG',NULL,NULL,'2026-12-13 20:07:56','2026-12-13 20:07:56');
/*!40000 ALTER TABLE `users` ENABLE KEYS */;
UNLOCK TABLES;
/*!40103 SET TIME_ZONE=@OLD_TIME_ZONE */;

/*!40101 SET SQL_MODE=@OLD_SQL_MODE */;
/*!40014 SET FOREIGN_KEY_CHECKS=@OLD_FOREIGN_KEY_CHECKS */;
/*!40014 SET UNIQUE_CHECKS=@OLD_UNIQUE_CHECKS */;
/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
/*!40111 SET SQL_NOTES=@OLD_SQL_NOTES */;

-- Dump completed
