/*
Navicat MariaDB Data Transfer

Source Server         : localhost
Source Server Version : 110802
Source Host           : localhost:3306
Source Database       : rezerv

Target Server Type    : MariaDB
Target Server Version : 110802
File Encoding         : 65001

Date: 2025-12-07 20:35:10
*/

SET FOREIGN_KEY_CHECKS=0;

-- ----------------------------
-- Table structure for bookings
-- ----------------------------
DROP TABLE IF EXISTS `bookings`;
CREATE TABLE `bookings` (
  `id` bigint(20) unsigned NOT NULL AUTO_INCREMENT,
  `workspace_id` bigint(20) DEFAULT NULL,
  `customer_id` bigint(20) DEFAULT NULL,
  `staff_id` bigint(20) DEFAULT NULL,
  `service_name` varchar(255) DEFAULT '',
  `start_time` timestamp NULL DEFAULT NULL,
  `end_time` timestamp NULL DEFAULT NULL,
  `status` enum('pending','confirmed','cancelled','done') DEFAULT 'confirmed',
  `price` decimal(20,2) DEFAULT NULL,
  `notes` text DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `users_email_unique` (`start_time`)
) ENGINE=InnoDB AUTO_INCREMENT=34 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- ----------------------------
-- Records of bookings
-- ----------------------------
INSERT INTO `bookings` VALUES ('1', null, null, null, 'jsj', '2025-10-23 21:02:00', '2025-10-23 22:03:00', 'confirmed', null, null, '2025-10-23 12:37:07', '2025-10-23 12:37:07');
INSERT INTO `bookings` VALUES ('2', null, null, null, 'chgc', '2025-10-23 22:12:00', '2025-10-23 23:13:00', 'confirmed', null, null, '2025-10-23 12:37:39', '2025-10-23 12:37:39');
INSERT INTO `bookings` VALUES ('3', null, null, null, 'fdhdh', '2025-10-26 13:27:00', '2025-10-26 14:28:00', 'confirmed', null, null, '2025-10-26 18:53:52', '2025-10-26 18:53:52');
INSERT INTO `bookings` VALUES ('4', null, null, null, 'sdkfjhsdkjf', '2025-10-26 14:33:00', '2025-10-26 14:33:00', 'confirmed', null, null, '2025-10-26 18:59:30', '2025-10-26 18:59:30');
INSERT INTO `bookings` VALUES ('5', null, null, null, '234234', '2025-10-27 14:45:00', '2025-10-27 16:47:00', 'confirmed', null, null, '2025-10-26 19:12:04', '2025-10-26 19:12:04');
INSERT INTO `bookings` VALUES ('8', null, null, null, 'dsfsdf', '2025-10-26 17:19:00', '2025-10-26 18:19:00', 'confirmed', null, null, '2025-10-26 19:43:33', '2025-10-26 19:43:33');
INSERT INTO `bookings` VALUES ('10', null, null, null, 'mlmlkl', '2025-10-28 14:53:00', '2025-10-28 16:54:00', 'confirmed', null, null, '2025-10-28 19:18:19', '2025-10-28 21:22:43');
INSERT INTO `bookings` VALUES ('11', null, null, null, 'fdgfdfgd', '2025-10-30 21:30:00', '2025-10-30 22:30:00', 'confirmed', null, null, '2025-10-28 20:33:36', '2025-10-28 20:33:36');
INSERT INTO `bookings` VALUES ('13', null, null, null, 'hbkj', '2025-10-31 05:00:00', '2025-10-31 06:00:00', 'confirmed', null, null, '2025-10-28 20:35:18', '2025-10-28 20:35:18');
INSERT INTO `bookings` VALUES ('20', null, null, null, 'تحویل', '2025-11-06 07:30:00', '2025-11-06 08:30:00', 'confirmed', null, null, '2025-11-03 19:37:26', '2025-11-03 19:37:26');
INSERT INTO `bookings` VALUES ('21', null, null, null, 'آرایش', '2025-11-06 08:30:00', '2025-11-06 09:30:00', 'confirmed', null, null, '2025-11-03 20:54:32', '2025-11-03 20:54:32');
INSERT INTO `bookings` VALUES ('22', null, null, null, 'آرایش', '2025-11-06 11:00:00', '2025-11-06 12:00:00', 'confirmed', null, null, '2025-11-04 20:40:04', '2025-11-04 20:40:04');
INSERT INTO `bookings` VALUES ('23', null, null, null, 'رنگ و مش', '2025-11-07 09:00:00', '2025-11-07 10:00:00', 'confirmed', null, null, '2025-11-04 20:44:45', '2025-11-04 20:44:45');
INSERT INTO `bookings` VALUES ('24', '2', null, null, 'گریم', '2025-11-06 09:00:00', '2025-11-06 10:00:00', 'confirmed', null, null, '2025-11-04 20:45:47', '2025-11-04 20:45:47');
INSERT INTO `bookings` VALUES ('25', null, null, null, 'ناننتان', '2025-11-02 10:40:00', '2025-11-02 12:30:00', 'confirmed', null, null, '2025-11-05 23:17:49', '2025-11-05 23:17:49');
INSERT INTO `bookings` VALUES ('26', null, null, '1', '231', '2025-11-18 09:00:00', '2025-11-18 10:00:00', 'confirmed', null, null, '2025-11-15 21:13:39', '2025-11-15 21:13:39');
INSERT INTO `bookings` VALUES ('28', null, null, '1', 'hvhjhv', '2025-11-20 08:00:00', '2025-11-20 09:00:00', 'confirmed', null, null, '2025-11-15 21:16:05', '2025-11-15 21:16:05');
INSERT INTO `bookings` VALUES ('29', null, null, '1', '23423', '2025-11-19 06:30:00', '2025-11-19 07:30:00', 'confirmed', null, null, '2025-11-15 21:19:31', '2025-11-15 21:19:31');
INSERT INTO `bookings` VALUES ('30', null, null, '1', 'dyhcht', '2025-11-20 16:00:00', '2025-11-20 17:00:00', 'confirmed', null, null, '2025-11-15 21:20:34', '2025-11-15 21:20:34');
INSERT INTO `bookings` VALUES ('31', null, null, '1', 'jgvjgvgj', '2025-11-19 08:00:00', '2025-11-19 09:00:00', 'confirmed', null, null, '2025-11-15 21:24:52', '2025-11-15 21:24:52');
INSERT INTO `bookings` VALUES ('32', null, '6', '1', 'rwer', '2025-11-19 11:30:00', '2025-11-19 12:30:00', 'confirmed', null, null, '2025-11-15 21:39:47', '2025-11-15 21:39:47');
INSERT INTO `bookings` VALUES ('33', null, '3', '1', 'گریم', '2025-11-20 11:00:00', '2025-11-20 12:00:00', 'confirmed', null, null, '2025-11-15 21:39:57', '2025-11-15 21:39:57');

-- ----------------------------
-- Table structure for cache
-- ----------------------------
DROP TABLE IF EXISTS `cache`;
CREATE TABLE `cache` (
  `key` varchar(255) NOT NULL,
  `value` mediumtext NOT NULL,
  `expiration` int(11) NOT NULL,
  PRIMARY KEY (`key`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- ----------------------------
-- Records of cache
-- ----------------------------
INSERT INTO `cache` VALUES ('laravel_cache_356a192b7913b04c54574d18c28d46e6395428ab', 'i:1;', '1761079510');
INSERT INTO `cache` VALUES ('laravel_cache_356a192b7913b04c54574d18c28d46e6395428ab:timer', 'i:1761079510;', '1761079510');
INSERT INTO `cache` VALUES ('laravel_cache_58a529729abdfedf1f6a0f17c1ebdaf4', 'i:1;', '1760893375');
INSERT INTO `cache` VALUES ('laravel_cache_58a529729abdfedf1f6a0f17c1ebdaf4:timer', 'i:1760893375;', '1760893375');
INSERT INTO `cache` VALUES ('laravel_cache_fortify.2fa_codes.8bd7b0506c85ecde1302c7a3162e597c', 'i:58696442;', '1760893330');
INSERT INTO `cache` VALUES ('laravel_cache_fortify.2fa_codes.e2b2d2cd4e2337715aa97deb1d51b5f8', 'i:58696443;', '1760893375');

-- ----------------------------
-- Table structure for cache_locks
-- ----------------------------
DROP TABLE IF EXISTS `cache_locks`;
CREATE TABLE `cache_locks` (
  `key` varchar(255) NOT NULL,
  `owner` varchar(255) NOT NULL,
  `expiration` int(11) NOT NULL,
  PRIMARY KEY (`key`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- ----------------------------
-- Records of cache_locks
-- ----------------------------

-- ----------------------------
-- Table structure for customers
-- ----------------------------
DROP TABLE IF EXISTS `customers`;
CREATE TABLE `customers` (
  `id` bigint(20) unsigned NOT NULL AUTO_INCREMENT,
  `workspace_id` bigint(20) DEFAULT NULL,
  `name` varchar(255) NOT NULL,
  `phone` varchar(255) DEFAULT '',
  `email` varchar(255) DEFAULT '',
  `notes` text DEFAULT NULL,
  `allow_send_notification` int(11) DEFAULT 0,
  `total_visits` bigint(20) DEFAULT 0,
  `total_spent` decimal(20,2) DEFAULT 0.00,
  `profile_image` varchar(255) DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=8 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- ----------------------------
-- Records of customers
-- ----------------------------
INSERT INTO `customers` VALUES ('1', null, 'sdfsdf', '09158270654', '', 'sdfsfdsdf', null, '0', '0.00', 'assets/images/no-image.jfif', '2025-11-06 13:07:07', '2025-11-06 13:07:08');
INSERT INTO `customers` VALUES ('3', null, '2342342', '09158270654', '', null, null, '0', '0.00', 'assets/images/no-image.jfif', '2025-11-06 13:08:22', '2025-11-06 13:08:22');
INSERT INTO `customers` VALUES ('4', null, 'hghgf', '09158270654', '', '12313', null, '0', '0.00', 'assets/images/no-image.jfif', '2025-11-06 13:24:23', '2025-11-06 13:24:23');
INSERT INTO `customers` VALUES ('5', null, ',dmnfsd', '09158270654', '', '23424', null, '0', '0.00', 'assets/images/no-image.jfif', '2025-11-06 17:22:08', '2025-11-06 17:22:08');
INSERT INTO `customers` VALUES ('6', null, '111111111111', '09158844848', '', null, '1', '0', '0.00', 'assets/images/no-image.jfif', '2025-11-06 17:38:14', '2025-11-07 11:24:19');
INSERT INTO `customers` VALUES ('7', null, 'الترتر', '09158270654', '', null, null, '0', '0.00', 'assets/images/no-image.jfif', '2025-11-06 18:42:18', '2025-11-06 18:42:18');

-- ----------------------------
-- Table structure for discounts
-- ----------------------------
DROP TABLE IF EXISTS `discounts`;
CREATE TABLE `discounts` (
  `id` bigint(20) unsigned NOT NULL AUTO_INCREMENT,
  `code` varchar(255) DEFAULT '',
  `type` enum('percentage','fixed') DEFAULT NULL,
  `amount` decimal(20,2) DEFAULT NULL,
  `max_uses` int(11) DEFAULT 1,
  `used_count` int(11) DEFAULT 0,
  `expires_at` timestamp NULL DEFAULT NULL,
  `workspace_id` bigint(20) DEFAULT NULL,
  `created_by` bigint(20) DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `users_email_unique` (`used_count`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- ----------------------------
-- Records of discounts
-- ----------------------------

-- ----------------------------
-- Table structure for failed_jobs
-- ----------------------------
DROP TABLE IF EXISTS `failed_jobs`;
CREATE TABLE `failed_jobs` (
  `id` bigint(20) unsigned NOT NULL AUTO_INCREMENT,
  `uuid` varchar(255) NOT NULL,
  `connection` text NOT NULL,
  `queue` text NOT NULL,
  `payload` longtext NOT NULL,
  `exception` longtext NOT NULL,
  `failed_at` timestamp NOT NULL DEFAULT current_timestamp(),
  PRIMARY KEY (`id`),
  UNIQUE KEY `failed_jobs_uuid_unique` (`uuid`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- ----------------------------
-- Records of failed_jobs
-- ----------------------------

-- ----------------------------
-- Table structure for invoices
-- ----------------------------
DROP TABLE IF EXISTS `invoices`;
CREATE TABLE `invoices` (
  `id` bigint(20) unsigned NOT NULL AUTO_INCREMENT,
  `workspace_id` bigint(20) DEFAULT NULL,
  `customer_id` bigint(20) DEFAULT NULL,
  `booking_id` bigint(20) DEFAULT NULL,
  `total_amount` decimal(20,2) DEFAULT NULL,
  `discount_amount` decimal(20,2) DEFAULT NULL,
  `final_amount` decimal(20,2) DEFAULT NULL,
  `discount_id` bigint(20) DEFAULT NULL,
  `status` enum('unpaid','paid','cancelled') DEFAULT 'unpaid',
  `paid_at` timestamp NULL DEFAULT NULL,
  `notes` text DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `users_email_unique` (`paid_at`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- ----------------------------
-- Records of invoices
-- ----------------------------

-- ----------------------------
-- Table structure for jobs
-- ----------------------------
DROP TABLE IF EXISTS `jobs`;
CREATE TABLE `jobs` (
  `id` bigint(20) unsigned NOT NULL AUTO_INCREMENT,
  `queue` varchar(255) NOT NULL,
  `payload` longtext NOT NULL,
  `attempts` tinyint(3) unsigned NOT NULL,
  `reserved_at` int(10) unsigned DEFAULT NULL,
  `available_at` int(10) unsigned NOT NULL,
  `created_at` int(10) unsigned NOT NULL,
  PRIMARY KEY (`id`),
  KEY `jobs_queue_index` (`queue`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- ----------------------------
-- Records of jobs
-- ----------------------------

-- ----------------------------
-- Table structure for job_batches
-- ----------------------------
DROP TABLE IF EXISTS `job_batches`;
CREATE TABLE `job_batches` (
  `id` varchar(255) NOT NULL,
  `name` varchar(255) NOT NULL,
  `total_jobs` int(11) NOT NULL,
  `pending_jobs` int(11) NOT NULL,
  `failed_jobs` int(11) NOT NULL,
  `failed_job_ids` longtext NOT NULL,
  `options` mediumtext DEFAULT NULL,
  `cancelled_at` int(11) DEFAULT NULL,
  `created_at` int(11) NOT NULL,
  `finished_at` int(11) DEFAULT NULL,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- ----------------------------
-- Records of job_batches
-- ----------------------------

-- ----------------------------
-- Table structure for migrations
-- ----------------------------
DROP TABLE IF EXISTS `migrations`;
CREATE TABLE `migrations` (
  `id` int(10) unsigned NOT NULL AUTO_INCREMENT,
  `migration` varchar(255) NOT NULL,
  `batch` int(11) NOT NULL,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=5 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- ----------------------------
-- Records of migrations
-- ----------------------------
INSERT INTO `migrations` VALUES ('1', '0001_01_01_000000_create_users_table', '1');
INSERT INTO `migrations` VALUES ('2', '0001_01_01_000001_create_cache_table', '1');
INSERT INTO `migrations` VALUES ('3', '0001_01_01_000002_create_jobs_table', '1');
INSERT INTO `migrations` VALUES ('4', '2025_08_14_170933_add_two_factor_columns_to_users_table', '1');

-- ----------------------------
-- Table structure for notifications
-- ----------------------------
DROP TABLE IF EXISTS `notifications`;
CREATE TABLE `notifications` (
  `id` bigint(20) unsigned NOT NULL AUTO_INCREMENT,
  `workspace_id` bigint(20) DEFAULT NULL,
  `booking_id` bigint(20) DEFAULT NULL,
  `customer_id` bigint(20) DEFAULT NULL,
  `type` enum('sms','email') DEFAULT NULL,
  `content` text DEFAULT NULL,
  `sent_at` timestamp NULL DEFAULT NULL,
  `status` enum('pending','sent','failed') DEFAULT 'pending',
  `paid_at` timestamp NULL DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `users_email_unique` (`paid_at`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- ----------------------------
-- Records of notifications
-- ----------------------------

-- ----------------------------
-- Table structure for password_reset_tokens
-- ----------------------------
DROP TABLE IF EXISTS `password_reset_tokens`;
CREATE TABLE `password_reset_tokens` (
  `email` varchar(255) NOT NULL,
  `token` varchar(255) NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`email`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- ----------------------------
-- Records of password_reset_tokens
-- ----------------------------

-- ----------------------------
-- Table structure for referral_rewards
-- ----------------------------
DROP TABLE IF EXISTS `referral_rewards`;
CREATE TABLE `referral_rewards` (
  `id` bigint(20) unsigned NOT NULL AUTO_INCREMENT,
  `referrer_id` bigint(20) DEFAULT NULL,
  `referred_id` bigint(20) DEFAULT NULL,
  `type` enum('signup','payment') DEFAULT NULL,
  `reward_amount` decimal(20,2) DEFAULT NULL,
  `reward_status` enum('pending','approved','paid') DEFAULT 'pending',
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `users_email_unique` (`reward_status`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- ----------------------------
-- Records of referral_rewards
-- ----------------------------

-- ----------------------------
-- Table structure for sessions
-- ----------------------------
DROP TABLE IF EXISTS `sessions`;
CREATE TABLE `sessions` (
  `id` varchar(255) NOT NULL,
  `user_id` bigint(20) unsigned DEFAULT NULL,
  `ip_address` varchar(45) DEFAULT NULL,
  `user_agent` text DEFAULT NULL,
  `payload` longtext NOT NULL,
  `last_activity` int(11) NOT NULL,
  PRIMARY KEY (`id`),
  KEY `sessions_user_id_index` (`user_id`),
  KEY `sessions_last_activity_index` (`last_activity`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- ----------------------------
-- Records of sessions
-- ----------------------------
INSERT INTO `sessions` VALUES ('1eaRQFisVIwdbhpwsCiSACEf7PHPjsFQKmRBDuws', '1', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/142.0.0.0 Safari/537.36', 'YTo0OntzOjY6Il90b2tlbiI7czo0MDoiZmpyT1BpcjhibnVMR1M5QlVEbk9tcHc3Y0dYRGpEV3h5SmRUaUtpMiI7czo5OiJfcHJldmlvdXMiO2E6MTp7czozOiJ1cmwiO3M6MzE6Imh0dHA6Ly9yZXplcnYudGVzdC9hcGkvYm9va2luZ3MiO31zOjY6Il9mbGFzaCI7YToyOntzOjM6Im9sZCI7YTowOnt9czozOiJuZXciO2E6MDp7fX1zOjUwOiJsb2dpbl93ZWJfNTliYTM2YWRkYzJiMmY5NDAxNTgwZjAxNGM3ZjU4ZWE0ZTMwOTg5ZCI7aToxO30=', '1764184257');
INSERT INTO `sessions` VALUES ('1UwzfBKARopL3zhQurJQdlOgdFktfDz0YjGPBX5I', null, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/142.0.0.0 Safari/537.36', 'YToyOntzOjY6Il90b2tlbiI7czo0MDoidndtbWlSVGl5SE16clNkVU0yREtmRnVQSnNvMjVUdzZEMng1bFR0NiI7czo2OiJfZmxhc2giO2E6Mjp7czozOiJvbGQiO2E6MDp7fXM6MzoibmV3IjthOjA6e319fQ==', '1763412421');
INSERT INTO `sessions` VALUES ('52tpFJrbqdowc3xV1O4JB2ofOcz1MzvveCDKNwqN', '1', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/142.0.0.0 Safari/537.36', 'YTo0OntzOjY6Il90b2tlbiI7czo0MDoibzNvN0lyeW15OElwNWJacnFqTlIzYTVhQTd2Y3lPb0dsWnczR3p2YiI7czo5OiJfcHJldmlvdXMiO2E6MTp7czozOiJ1cmwiO3M6MzA6Imh0dHA6Ly9hbHBoYS50ZXN0L2FwaS9ib29raW5ncyI7fXM6NjoiX2ZsYXNoIjthOjI6e3M6Mzoib2xkIjthOjA6e31zOjM6Im5ldyI7YTowOnt9fXM6NTA6ImxvZ2luX3dlYl81OWJhMzZhZGRjMmIyZjk0MDE1ODBmMDE0YzdmNThlYTRlMzA5ODlkIjtpOjE7fQ==', '1765125135');
INSERT INTO `sessions` VALUES ('5Z9Gxmbu4fqDNbuVlMzHCkGG1XaYXmVy9A0msY6F', null, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Herd/1.21.1 Chrome/120.0.6099.291 Electron/28.2.5 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoib2NkV3BQc2pVY3NsOW01cjNUc1BFdkNRQmROWlNpZ29LU0JVdEphSiI7czo5OiJfcHJldmlvdXMiO2E6MTp7czozOiJ1cmwiO3M6MjQ6Imh0dHA6Ly9yZXplcnYudGVzdC9sb2dpbiI7fXM6NjoiX2ZsYXNoIjthOjI6e3M6Mzoib2xkIjthOjA6e31zOjM6Im5ldyI7YTowOnt9fX0=', '1763242728');
INSERT INTO `sessions` VALUES ('6FWPwgh4idTwod3NxSCyVh7pazQhxzhOPx4M8nD1', null, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Herd/1.21.1 Chrome/120.0.6099.291 Electron/28.2.5 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiQjlHbnAxUVBmOXJYR1BpVTZxUEttTko4OHg0N3FxT05WUDVTNWlocSI7czo5OiJfcHJldmlvdXMiO2E6MTp7czozOiJ1cmwiO3M6MjM6Imh0dHA6Ly9hbHBoYS50ZXN0L2xvZ2luIjt9czo2OiJfZmxhc2giO2E6Mjp7czozOiJvbGQiO2E6MDp7fXM6MzoibmV3IjthOjA6e319fQ==', '1765124689');
INSERT INTO `sessions` VALUES ('6ROAHr87YJ0F5b82C3SIytLT5wPfyGxyoKkQxioa', null, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Herd/1.21.1 Chrome/120.0.6099.291 Electron/28.2.5 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiTHFZNjJSZVJUMldUc0dWeGlWSzhIQVFYU3RKN0RwM004amZlVUJKMSI7czo5OiJfcHJldmlvdXMiO2E6MTp7czozOiJ1cmwiO3M6MjQ6Imh0dHA6Ly9yZXplcnYudGVzdC9sb2dpbiI7fXM6NjoiX2ZsYXNoIjthOjI6e3M6Mzoib2xkIjthOjA6e31zOjM6Im5ldyI7YTowOnt9fX0=', '1763242612');
INSERT INTO `sessions` VALUES ('89tkrIpFf5a13C7lgULnRJHVwk70E8Gbi1DH4Mho', null, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/142.0.0.0 Safari/537.36', 'YTo0OntzOjY6Il90b2tlbiI7czo0MDoia1huQjZmMWphVG1BMm1kTzBuYW9vSTlTUWFwdTFpTjF5UldWZjV3aiI7czozOiJ1cmwiO2E6MTp7czo4OiJpbnRlbmRlZCI7czoyNzoiaHR0cDovL3JlemVydi50ZXN0L2Jvb2tpbmdzIjt9czo5OiJfcHJldmlvdXMiO2E6MTp7czozOiJ1cmwiO3M6MjQ6Imh0dHA6Ly9yZXplcnYudGVzdC9sb2dpbiI7fXM6NjoiX2ZsYXNoIjthOjI6e3M6Mzoib2xkIjthOjA6e31zOjM6Im5ldyI7YTowOnt9fX0=', '1764276704');
INSERT INTO `sessions` VALUES ('apCq5BcaRPfwWXxbTh7u5FLpfJmJI1oftDqvVvzn', null, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Herd/1.21.1 Chrome/120.0.6099.291 Electron/28.2.5 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiMnFKc0pyakp1TzZUdm9JTkxHMFhZMHh0MkEyQUtxeld4b1VUTEN5QiI7czo5OiJfcHJldmlvdXMiO2E6MTp7czozOiJ1cmwiO3M6MjQ6Imh0dHA6Ly9yZXplcnYudGVzdC9sb2dpbiI7fXM6NjoiX2ZsYXNoIjthOjI6e3M6Mzoib2xkIjthOjA6e31zOjM6Im5ldyI7YTowOnt9fX0=', '1763242630');
INSERT INTO `sessions` VALUES ('aWmTFrTkTJaZZP4eIthqi1140RpudFYjMM2PvxQy', '1', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/142.0.0.0 Safari/537.36', 'YTo1OntzOjY6Il90b2tlbiI7czo0MDoiSHJabTI1aUtodHFVZkdLVmx5OEx6bFRsbDNwY1ZCMk45eVp2TXdXUyI7czozOiJ1cmwiO2E6MDp7fXM6OToiX3ByZXZpb3VzIjthOjE6e3M6MzoidXJsIjtzOjI4OiJodHRwOi8vcmV6ZXJ2LnRlc3QvY3VzdG9tZXJzIjt9czo2OiJfZmxhc2giO2E6Mjp7czozOiJvbGQiO2E6MDp7fXM6MzoibmV3IjthOjA6e319czo1MDoibG9naW5fd2ViXzU5YmEzNmFkZGMyYjJmOTQwMTU4MGYwMTRjN2Y1OGVhNGUzMDk4OWQiO2k6MTt9', '1763400840');
INSERT INTO `sessions` VALUES ('b7AxI75Lm02O4QIzWyL4d1tK3WzNsiXDqaYQidjS', null, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Herd/1.21.1 Chrome/120.0.6099.291 Electron/28.2.5 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoid0xUSUNaSG5Kbm9Xeml3VjdtYnF1SW10a0pvQmpnb3hKSnZQZzQ3dyI7czo5OiJfcHJldmlvdXMiO2E6MTp7czozOiJ1cmwiO3M6MjQ6Imh0dHA6Ly9yZXplcnYudGVzdC9sb2dpbiI7fXM6NjoiX2ZsYXNoIjthOjI6e3M6Mzoib2xkIjthOjA6e31zOjM6Im5ldyI7YTowOnt9fX0=', '1763242743');
INSERT INTO `sessions` VALUES ('BK1Mg2U8zSqXATcvW45KWgwcvHPKrGoiPzfDeIXc', '1', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/142.0.0.0 Safari/537.36', 'YTo0OntzOjY6Il90b2tlbiI7czo0MDoidWZMVFl2aGZ1ZEJvcjFhZ0JCTEFWeHd4dTc2V2hweFRVOGlUbGY5bSI7czo2OiJfZmxhc2giO2E6Mjp7czozOiJvbGQiO2E6MDp7fXM6MzoibmV3IjthOjA6e319czo5OiJfcHJldmlvdXMiO2E6MTp7czozOiJ1cmwiO3M6MzE6Imh0dHA6Ly9yZXplcnYudGVzdC9hcGkvYm9va2luZ3MiO31zOjUwOiJsb2dpbl93ZWJfNTliYTM2YWRkYzJiMmY5NDAxNTgwZjAxNGM3ZjU4ZWE0ZTMwOTg5ZCI7aToxO30=', '1763330171');
INSERT INTO `sessions` VALUES ('BQUtfaaY358NuQ9kzH87DoKXrXUnV6yTOf12T0u9', null, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/142.0.0.0 Safari/537.36', 'YToyOntzOjY6Il90b2tlbiI7czo0MDoiRFVVQlp4cmdha0psRWxNSVZPclNSS0VNOGxJUmM2ZTJrODhqZ0Z4NiI7czo2OiJfZmxhc2giO2E6Mjp7czozOiJvbGQiO2E6MDp7fXM6MzoibmV3IjthOjA6e319fQ==', '1763412420');
INSERT INTO `sessions` VALUES ('c8VGoplMsNMgMy7lwRZhHxYli2e0FQL5LEBgm40S', null, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Herd/1.21.1 Chrome/120.0.6099.291 Electron/28.2.5 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoicmhsZ0htMmE0ZkZ6dEN0RWZQcjJva1VmTUJlRjZFcHZZdHd5RU40NyI7czo5OiJfcHJldmlvdXMiO2E6MTp7czozOiJ1cmwiO3M6MjQ6Imh0dHA6Ly9yZXplcnYudGVzdC9sb2dpbiI7fXM6NjoiX2ZsYXNoIjthOjI6e3M6Mzoib2xkIjthOjA6e31zOjM6Im5ldyI7YTowOnt9fX0=', '1764183859');
INSERT INTO `sessions` VALUES ('CplFZYKH9kPJsbDedfOf0DnxcDnYW8H8tRpRPVbN', null, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Herd/1.21.1 Chrome/120.0.6099.291 Electron/28.2.5 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiYjNTUjAzQkdIRTNneHFSc1luZDJvdDRRREpSTUtxYkJLSDFFbGxjSyI7czo5OiJfcHJldmlvdXMiO2E6MTp7czozOiJ1cmwiO3M6MjQ6Imh0dHA6Ly9yZXplcnYudGVzdC9sb2dpbiI7fXM6NjoiX2ZsYXNoIjthOjI6e3M6Mzoib2xkIjthOjA6e31zOjM6Im5ldyI7YTowOnt9fX0=', '1763242612');
INSERT INTO `sessions` VALUES ('dEyNxE1mrgzOL6RmJnPmjBGMJGYLUN5wW2WDwwmR', null, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Herd/1.21.1 Chrome/120.0.6099.291 Electron/28.2.5 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoid3FVM0F3RkRnMDNBZVdaOVBzT2lLWVVOeU8xQjFtdFl2VHA2V3E5OSI7czo5OiJfcHJldmlvdXMiO2E6MTp7czozOiJ1cmwiO3M6MjQ6Imh0dHA6Ly9yZXplcnYudGVzdC9sb2dpbiI7fXM6NjoiX2ZsYXNoIjthOjI6e3M6Mzoib2xkIjthOjA6e31zOjM6Im5ldyI7YTowOnt9fX0=', '1763242676');
INSERT INTO `sessions` VALUES ('e3ZEXuTacuOmYGULF4DKvZMgefDcqCwnbS1xJdVh', null, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Herd/1.21.1 Chrome/120.0.6099.291 Electron/28.2.5 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoid3NMVXd2MTVtclpHbUxuNkNVQVZpMmhaMVNxak90TmNFZlpKSjZTMiI7czo5OiJfcHJldmlvdXMiO2E6MTp7czozOiJ1cmwiO3M6MjQ6Imh0dHA6Ly9yZXplcnYudGVzdC9sb2dpbiI7fXM6NjoiX2ZsYXNoIjthOjI6e3M6Mzoib2xkIjthOjA6e31zOjM6Im5ldyI7YTowOnt9fX0=', '1763242634');
INSERT INTO `sessions` VALUES ('HC0cDdhhMqKG6CaaAHcHPBLZciReCf2mxGFYAQdT', null, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Herd/1.21.1 Chrome/120.0.6099.291 Electron/28.2.5 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiamN2aXBjUHI3djVxaWlJakhMM21EQUxjdXdjcElHdzNQT3BRSTZhcSI7czo5OiJfcHJldmlvdXMiO2E6MTp7czozOiJ1cmwiO3M6MjQ6Imh0dHA6Ly9yZXplcnYudGVzdC9sb2dpbiI7fXM6NjoiX2ZsYXNoIjthOjI6e3M6Mzoib2xkIjthOjA6e31zOjM6Im5ldyI7YTowOnt9fX0=', '1763242656');
INSERT INTO `sessions` VALUES ('hTNVGkOAWFUWnrb3R0A1GBP3s9DqY60iPZJ9sjn1', null, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Herd/1.21.1 Chrome/120.0.6099.291 Electron/28.2.5 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoieVZrbjJCMzlGck5VckVLUXBHU2laREV6WldiQ3d1WUZHWmMyajlpbiI7czo5OiJfcHJldmlvdXMiO2E6MTp7czozOiJ1cmwiO3M6MzE6Imh0dHA6Ly9hbHBoYS50ZXN0Lz9oZXJkPXByZXZpZXciO31zOjY6Il9mbGFzaCI7YToyOntzOjM6Im9sZCI7YTowOnt9czozOiJuZXciO2E6MDp7fX19', '1765124686');
INSERT INTO `sessions` VALUES ('kfagqZynsNPjafQ5Rm6iIB2KrZlRDKf7lbVFSaXz', null, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Herd/1.21.1 Chrome/120.0.6099.291 Electron/28.2.5 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiTmN1RjFFWEozSUo4enVqalRod0sxWjFaS3ozZlc3UW53SENIYTJ6RSI7czo5OiJfcHJldmlvdXMiO2E6MTp7czozOiJ1cmwiO3M6MjM6Imh0dHA6Ly9hbHBoYS50ZXN0L2xvZ2luIjt9czo2OiJfZmxhc2giO2E6Mjp7czozOiJvbGQiO2E6MDp7fXM6MzoibmV3IjthOjA6e319fQ==', '1764274249');
INSERT INTO `sessions` VALUES ('lp5PSjTpIkfPyIUNsorBXIxhetZn4MU6szQTXNLt', null, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Herd/1.21.1 Chrome/120.0.6099.291 Electron/28.2.5 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoid3hBY2Z5ZWNVNHZNeDdnU1ZPbUVrb2Q0TTN6NjZCUkZaWUtMUGkxUiI7czo5OiJfcHJldmlvdXMiO2E6MTp7czozOiJ1cmwiO3M6MzI6Imh0dHA6Ly9yZXplcnYudGVzdC8/aGVyZD1wcmV2aWV3Ijt9czo2OiJfZmxhc2giO2E6Mjp7czozOiJvbGQiO2E6MDp7fXM6MzoibmV3IjthOjA6e319fQ==', '1764274247');
INSERT INTO `sessions` VALUES ('nLGIOzjsPnTZQOhNiKZ0j7Z9tBoMlQHuvY8vJbfw', null, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Herd/1.21.1 Chrome/120.0.6099.291 Electron/28.2.5 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoicE1xNXhVQ29mR1VYc2F4M08yU0J4cmlPcGZSSUdOTkVjMEJMTHNvbSI7czo5OiJfcHJldmlvdXMiO2E6MTp7czozOiJ1cmwiO3M6MzI6Imh0dHA6Ly9yZXplcnYudGVzdC8/aGVyZD1wcmV2aWV3Ijt9czo2OiJfZmxhc2giO2E6Mjp7czozOiJvbGQiO2E6MDp7fXM6MzoibmV3IjthOjA6e319fQ==', '1765124686');
INSERT INTO `sessions` VALUES ('nW4TUSEaCor8B8pxSnAIw7vLH3ySlZkbc8kQjcGZ', '1', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/142.0.0.0 Safari/537.36', 'YTo1OntzOjY6Il90b2tlbiI7czo0MDoiVUt0Ujl6elhHVUc2Q3ljMDhkUVZ6UExnZGZLdjVRekhMenBSM2JEZCI7czozOiJ1cmwiO2E6MDp7fXM6OToiX3ByZXZpb3VzIjthOjE6e3M6MzoidXJsIjtzOjMxOiJodHRwOi8vcmV6ZXJ2LnRlc3QvYXBpL2Jvb2tpbmdzIjt9czo2OiJfZmxhc2giO2E6Mjp7czozOiJvbGQiO2E6MDp7fXM6MzoibmV3IjthOjA6e319czo1MDoibG9naW5fd2ViXzU5YmEzNmFkZGMyYjJmOTQwMTU4MGYwMTRjN2Y1OGVhNGUzMDk4OWQiO2k6MTt9', '1763244614');
INSERT INTO `sessions` VALUES ('ohmH40ae1X92RN03KeNa4SlbbB3jkIwKcQHhaKsG', null, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/142.0.0.0 Safari/537.36', 'YTo0OntzOjY6Il90b2tlbiI7czo0MDoidVNNa0hKRGRlTnNTZXdMZ3VxaG14Q2tWejh0VGMwbXFOWEltb3dXZyI7czozOiJ1cmwiO2E6MTp7czo4OiJpbnRlbmRlZCI7czoyNzoiaHR0cDovL3JlemVydi50ZXN0L2Jvb2tpbmdzIjt9czo5OiJfcHJldmlvdXMiO2E6MTp7czozOiJ1cmwiO3M6MjQ6Imh0dHA6Ly9yZXplcnYudGVzdC9sb2dpbiI7fXM6NjoiX2ZsYXNoIjthOjI6e3M6Mzoib2xkIjthOjA6e31zOjM6Im5ldyI7YTowOnt9fX0=', '1763315956');
INSERT INTO `sessions` VALUES ('PUd87yeUmTKYZl4McbJ0B2kXhZ8cv67iKgPpATn6', '1', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/142.0.0.0 Safari/537.36', 'YTo0OntzOjY6Il90b2tlbiI7czo0MDoiZ3VwcmJYVDhyRE5rQ0Q2RHdDMDNPV2hQMHc3cnNWSHptRVM5TUlYNSI7czo5OiJfcHJldmlvdXMiO2E6MTp7czozOiJ1cmwiO3M6MzE6Imh0dHA6Ly9yZXplcnYudGVzdC9hcGkvYm9va2luZ3MiO31zOjY6Il9mbGFzaCI7YToyOntzOjM6Im9sZCI7YTowOnt9czozOiJuZXciO2E6MDp7fX1zOjUwOiJsb2dpbl93ZWJfNTliYTM2YWRkYzJiMmY5NDAxNTgwZjAxNGM3ZjU4ZWE0ZTMwOTg5ZCI7aToxO30=', '1763494788');
INSERT INTO `sessions` VALUES ('rPEvZhZTlmVZMLYawKmVjesILflqaGUUI6HbDOj8', null, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Herd/1.21.1 Chrome/120.0.6099.291 Electron/28.2.5 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiRXAyTDRLbGJhcDJUMlZ3ZHFPaDBVQnBKUUlWR0VuZ08yS1hqcVVESCI7czo5OiJfcHJldmlvdXMiO2E6MTp7czozOiJ1cmwiO3M6MzI6Imh0dHA6Ly9yZXplcnYudGVzdC8/aGVyZD1wcmV2aWV3Ijt9czo2OiJfZmxhc2giO2E6Mjp7czozOiJvbGQiO2E6MDp7fXM6MzoibmV3IjthOjA6e319fQ==', '1764183843');
INSERT INTO `sessions` VALUES ('UK21Pv2oOQh3Qbbd5mSIOJOMIpOa3EXtsCewxZD5', null, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/142.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiNlNFVUg5bm1TUW1uWHZsWGhMRHRMZFdvVmtRR0JxdFUzUU91cXBxRCI7czo5OiJfcHJldmlvdXMiO2E6MTp7czozOiJ1cmwiO3M6MjQ6Imh0dHA6Ly9yZXplcnYudGVzdC9sb2dpbiI7fXM6NjoiX2ZsYXNoIjthOjI6e3M6Mzoib2xkIjthOjA6e31zOjM6Im5ldyI7YTowOnt9fX0=', '1765124699');
INSERT INTO `sessions` VALUES ('VDmlTI9mj6ksN1MQgA8qlZA79Tx49lTRzOXF82U8', null, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Herd/1.21.1 Chrome/120.0.6099.291 Electron/28.2.5 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoia0hOSG92QVMzbm12eFJwV0hLbWZyRURrNzlSRjdnYjhBT3J6T2hqdCI7czo5OiJfcHJldmlvdXMiO2E6MTp7czozOiJ1cmwiO3M6MjQ6Imh0dHA6Ly9yZXplcnYudGVzdC9sb2dpbiI7fXM6NjoiX2ZsYXNoIjthOjI6e3M6Mzoib2xkIjthOjA6e31zOjM6Im5ldyI7YTowOnt9fX0=', '1763242744');
INSERT INTO `sessions` VALUES ('z5QqvOLTYIRg96HJgS6tfgDZ4j68fVzuzcoWZ5WP', null, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Herd/1.21.1 Chrome/120.0.6099.291 Electron/28.2.5 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiaU9WdVVFc2VyMkc3YUZNazhzQjlWNjFRZ0ZSOWhYczBQYmNMOFFSMCI7czo5OiJfcHJldmlvdXMiO2E6MTp7czozOiJ1cmwiO3M6MzE6Imh0dHA6Ly9hbHBoYS50ZXN0Lz9oZXJkPXByZXZpZXciO31zOjY6Il9mbGFzaCI7YToyOntzOjM6Im9sZCI7YTowOnt9czozOiJuZXciO2E6MDp7fX19', '1764274247');
INSERT INTO `sessions` VALUES ('Zs9q9pZ9XuS68bXadDi0MpWfy9KGelF27RBU1f0V', null, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/142.0.0.0 Safari/537.36', 'YTo0OntzOjY6Il90b2tlbiI7czo0MDoiSHVhSmNDeWJ5VlJjZVNQU1RQZkFLRTYzMjROS2R5RzZ2dVl0cEs1SSI7czozOiJ1cmwiO2E6MTp7czo4OiJpbnRlbmRlZCI7czoyODoiaHR0cDovL3JlemVydi50ZXN0L2N1c3RvbWVycyI7fXM6OToiX3ByZXZpb3VzIjthOjE6e3M6MzoidXJsIjtzOjI0OiJodHRwOi8vcmV6ZXJ2LnRlc3QvbG9naW4iO31zOjY6Il9mbGFzaCI7YToyOntzOjM6Im9sZCI7YTowOnt9czozOiJuZXciO2E6MDp7fX19', '1763414729');

-- ----------------------------
-- Table structure for temp_files
-- ----------------------------
DROP TABLE IF EXISTS `temp_files`;
CREATE TABLE `temp_files` (
  `id` int(11) NOT NULL,
  `uuid` int(11) DEFAULT NULL,
  `filename` varchar(255) DEFAULT NULL,
  `mime` varchar(255) DEFAULT NULL,
  `hash` varchar(255) DEFAULT NULL,
  `size` double DEFAULT NULL,
  `disk` varchar(255) DEFAULT 'temp',
  `path` varchar(255) DEFAULT NULL,
  `used` int(11) DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- ----------------------------
-- Records of temp_files
-- ----------------------------

-- ----------------------------
-- Table structure for users
-- ----------------------------
DROP TABLE IF EXISTS `users`;
CREATE TABLE `users` (
  `id` bigint(20) unsigned NOT NULL AUTO_INCREMENT,
  `name` varchar(255) DEFAULT NULL,
  `username` varchar(255) NOT NULL DEFAULT '',
  `phone` varchar(255) NOT NULL DEFAULT '',
  `phone_verified_at` timestamp NULL DEFAULT NULL,
  `email` varchar(255) DEFAULT NULL,
  `email_verified_at` timestamp NULL DEFAULT NULL,
  `password` varchar(255) NOT NULL,
  `two_factor_secret` text DEFAULT NULL,
  `two_factor_recovery_codes` text DEFAULT NULL,
  `two_factor_confirmed_at` timestamp NULL DEFAULT NULL,
  `remember_token` varchar(100) DEFAULT NULL,
  `role` enum('owner','staff') DEFAULT 'owner',
  `workspace_id` bigint(20) DEFAULT NULL,
  `referral_code` varchar(255) DEFAULT NULL,
  `profile_image` varchar(255) DEFAULT '',
  `credit` decimal(20,2) DEFAULT 0.00,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `users_username_unique` (`username`) USING BTREE,
  UNIQUE KEY `users_phone_unique` (`phone`) USING BTREE,
  UNIQUE KEY `users_email_unique` (`email`)
) ENGINE=InnoDB AUTO_INCREMENT=5 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- ----------------------------
-- Records of users
-- ----------------------------
INSERT INTO `users` VALUES ('1', 'admin', 'admin', '', null, null, null, '$2y$12$gRns/Myxc0qih56emzxiK.q9lJaf/Zbc/CG/RifgRJ4X3J2VprUSK', null, null, null, null, 'owner', null, null, null, '0.00', '2025-10-11 20:24:17', '2025-10-19 17:02:17');
INSERT INTO `users` VALUES ('4', 'hossain', 'hossain', '09158270654', null, null, null, '$2y$12$a3yOg6y9keHOmSQpF8nhgeygP2UUZl/ELpXB18oal65gYvf9ASP0W', null, null, null, null, 'owner', '2', null, null, '0.00', '2025-11-04 19:42:03', '2025-11-04 19:42:03');

-- ----------------------------
-- Table structure for workspaces
-- ----------------------------
DROP TABLE IF EXISTS `workspaces`;
CREATE TABLE `workspaces` (
  `id` bigint(20) unsigned NOT NULL AUTO_INCREMENT,
  `owner_id` bigint(20) DEFAULT NULL,
  `name` varchar(255) NOT NULL,
  `type` enum('salon','clinic','repair','education','other') DEFAULT NULL,
  `phone` varchar(255) DEFAULT '',
  `email` varchar(255) DEFAULT NULL,
  `address` varchar(255) DEFAULT NULL,
  `logo` varchar(255) DEFAULT '',
  `working_hours` longtext CHARACTER SET utf8mb4 COLLATE utf8mb4_bin DEFAULT NULL,
  `timezone` varchar(255) DEFAULT '',
  `subscription_plan` enum('free','pro','business') DEFAULT 'free',
  `description` text DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `users_email_unique` (`email`)
) ENGINE=InnoDB AUTO_INCREMENT=3 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- ----------------------------
-- Records of workspaces
-- ----------------------------
INSERT INTO `workspaces` VALUES ('1', '1', 'admin', 'other', '', null, null, '', null, '', 'free', null, null, null);
INSERT INTO `workspaces` VALUES ('2', '4', 'hossain', 'other', '09158270654', null, null, '', null, '', 'free', null, '2025-11-04 19:42:03', '2025-11-04 19:42:03');
