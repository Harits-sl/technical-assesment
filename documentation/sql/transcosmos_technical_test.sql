-- phpMyAdmin SQL Dump
-- version 5.2.1
-- https://www.phpmyadmin.net/
--
-- Host: 127.0.0.1
-- Generation Time: Oct 02, 2025 at 10:17 AM
-- Server version: 10.4.32-MariaDB
-- PHP Version: 8.2.12

SET SQL_MODE = "NO_AUTO_VALUE_ON_ZERO";
START TRANSACTION;
SET time_zone = "+00:00";


/*!40101 SET @OLD_CHARACTER_SET_CLIENT=@@CHARACTER_SET_CLIENT */;
/*!40101 SET @OLD_CHARACTER_SET_RESULTS=@@CHARACTER_SET_RESULTS */;
/*!40101 SET @OLD_COLLATION_CONNECTION=@@COLLATION_CONNECTION */;
/*!40101 SET NAMES utf8mb4 */;

--
-- Database: `transcosmos_technical_test`
--

-- --------------------------------------------------------

--
-- Table structure for table `cache`
--

CREATE TABLE `cache` (
  `key` varchar(255) NOT NULL,
  `value` mediumtext NOT NULL,
  `expiration` int(11) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `cache`
--

INSERT INTO `cache` (`key`, `value`, `expiration`) VALUES
('laravel-cache-0XCksr94oNDFA64f', 'a:1:{s:11:\"valid_until\";i:1759390642;}', 1760597482),
('laravel-cache-4hzNAzbPI0eys2Y1', 'a:1:{s:11:\"valid_until\";i:1759387743;}', 1760597163),
('laravel-cache-5yhyQRFitNz5KpWJ', 'a:1:{s:11:\"valid_until\";i:1759377557;}', 1760586977),
('laravel-cache-yLRkfq4mqn8QEmTu', 'a:1:{s:11:\"valid_until\";i:1759387584;}', 1760597244);

-- --------------------------------------------------------

--
-- Table structure for table `cache_locks`
--

CREATE TABLE `cache_locks` (
  `key` varchar(255) NOT NULL,
  `owner` varchar(255) NOT NULL,
  `expiration` int(11) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `migrations`
--

CREATE TABLE `migrations` (
  `id` int(10) UNSIGNED NOT NULL,
  `migration` varchar(255) NOT NULL,
  `batch` int(11) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `migrations`
--

INSERT INTO `migrations` (`id`, `migration`, `batch`) VALUES
(1, '0001_01_01_000001_create_cache_table', 1),
(2, '2025_10_02_030819_create_users_table', 1),
(3, '2025_10_02_031030_create_tasks_table', 1),
(4, '2025_10_02_031106_create_task_attachments_table', 1),
(5, '2025_10_02_031138_create_task_comments_table', 1);

-- --------------------------------------------------------

--
-- Table structure for table `tasks`
--

CREATE TABLE `tasks` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `title` varchar(200) NOT NULL,
  `description` text DEFAULT NULL,
  `status` enum('pending','in_progress','completed','cancelled') NOT NULL DEFAULT 'pending',
  `priority` enum('low','medium','high') NOT NULL DEFAULT 'medium',
  `assigned_user_id` bigint(20) UNSIGNED DEFAULT NULL,
  `created_by` bigint(20) UNSIGNED NOT NULL,
  `due_date` date DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `tasks`
--

INSERT INTO `tasks` (`id`, `title`, `description`, `status`, `priority`, `assigned_user_id`, `created_by`, `due_date`, `created_at`, `updated_at`) VALUES
(11, 'Harum aut hic.', 'Ut omnis repellendus exercitationem ipsam. Quod quibusdam illo placeat dolorem molestiae repudiandae. Dolores quis quaerat est quibusdam quia in in. Doloribus facere iure nam illo.', 'in_progress', 'medium', 4, 1, '2025-10-16', '2025-10-01 20:27:00', '2025-10-01 20:27:00'),
(12, 'Excepturi odio non qui.', 'Sint iure et ut qui nisi error. Eius aperiam deleniti est veniam laborum. Mollitia qui laborum voluptatibus cum nihil in. Vel aut ea et quod rerum qui praesentium amet.', 'completed', 'medium', 1, 1, '2025-10-03', '2025-10-01 20:27:00', '2025-10-01 20:27:00'),
(13, 'Placeat nisi autem cumque.', 'Deserunt dolores est perferendis alias veniam dolorem voluptas est. Architecto aut qui distinctio provident nihil alias non. Minima et dolorem totam. Numquam molestiae error laboriosam qui ratione.', 'in_progress', 'low', 3, 1, '2025-10-06', '2025-10-01 20:27:00', '2025-10-01 20:27:00'),
(14, 'Excepturi pariatur cum impedit.', 'Quisquam nemo dolorum ex ut. Amet molestiae fugit autem laudantium porro. Temporibus sapiente ut possimus nihil voluptates. Harum enim amet doloremque dolorem et fugit et. Officiis ea dolorum soluta tenetur a unde.', 'pending', 'medium', 5, 1, '2025-10-27', '2025-10-01 20:27:00', '2025-10-01 20:27:00'),
(15, 'Corporis laboriosam.', 'Dolorem qui omnis exercitationem expedita ad est perspiciatis. Quia libero laborum mollitia nobis voluptas et nam. Adipisci officiis voluptas quas nihil id autem ad.', 'pending', 'high', 4, 1, '2025-10-30', '2025-10-01 20:27:00', '2025-10-01 20:27:00'),
(17, 'asdsad', 'asdasd', 'pending', 'high', NULL, 1, NULL, '2025-10-02 00:22:11', '2025-10-02 00:22:11'),
(18, 'asdsad', 'sadsad', 'completed', 'high', NULL, 1, '2025-10-09', '2025-10-02 00:33:57', '2025-10-02 00:33:57');

-- --------------------------------------------------------

--
-- Table structure for table `task_attachments`
--

CREATE TABLE `task_attachments` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `task_id` bigint(20) UNSIGNED NOT NULL,
  `file_name` varchar(255) NOT NULL,
  `file_path` varchar(255) NOT NULL,
  `file_size` int(10) UNSIGNED DEFAULT NULL,
  `mime_type` varchar(100) DEFAULT NULL,
  `uploaded_at` timestamp NOT NULL DEFAULT current_timestamp(),
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `task_attachments`
--

INSERT INTO `task_attachments` (`id`, `task_id`, `file_name`, `file_path`, `file_size`, `mime_type`, `uploaded_at`, `created_at`, `updated_at`) VALUES
(1, 13, 'earum.pdf', 'uploads/c45d4fbc-c703-366b-bbaa-e1712cb1dbe4.pdf', 419772, 'application/pdf', '2025-10-01 20:27:00', '2025-10-01 20:27:00', '2025-10-01 20:27:00'),
(2, 13, 'recusandae.pdf', 'uploads/4a9e973e-df41-3b32-8017-a8ab009a0a47.pdf', 260533, 'application/pdf', '2025-10-01 20:27:00', '2025-10-01 20:27:00', '2025-10-01 20:27:00');

-- --------------------------------------------------------

--
-- Table structure for table `task_comments`
--

CREATE TABLE `task_comments` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `task_id` bigint(20) UNSIGNED NOT NULL,
  `user_id` bigint(20) UNSIGNED NOT NULL,
  `comment` text NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `task_comments`
--

INSERT INTO `task_comments` (`id`, `task_id`, `user_id`, `comment`, `created_at`, `updated_at`) VALUES
(1, 13, 5, 'At eum porro dolorem rerum velit.', '2025-10-01 20:27:00', '2025-10-01 20:27:00'),
(4, 14, 5, 'Iure ut et similique ipsum et nesciunt at.', '2025-10-01 20:27:00', '2025-10-01 20:27:00'),
(5, 15, 2, 'Incidunt sint non quis possimus.', '2025-10-01 20:27:00', '2025-10-01 20:27:00');

-- --------------------------------------------------------

--
-- Table structure for table `users`
--

CREATE TABLE `users` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `name` varchar(155) NOT NULL,
  `email` varchar(155) NOT NULL,
  `password` varchar(255) NOT NULL,
  `role` enum('admin','user') NOT NULL DEFAULT 'user',
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `users`
--

INSERT INTO `users` (`id`, `name`, `email`, `password`, `role`, `created_at`, `updated_at`) VALUES
(1, 'Admin User', 'admin@example.com', '$2y$12$6GccHBef60iS9H5UC5NdweclPsoxqsbRQ.7JmQEyS4kk44gPm1SZi', 'admin', '2025-10-01 20:26:59', '2025-10-01 20:26:59'),
(2, 'Yasmeen Stroman', 'abel33@example.net', '$2y$12$tfKtBEvJiwGH/iCW9Ibj5uq6kq4V1D9a9eknJRjAmk7h3zIbpAI4u', 'user', '2025-10-01 20:27:00', '2025-10-01 20:27:00'),
(3, 'Jordon Witting', 'lizzie.kshlerin@example.com', '$2y$12$AB1GEmpGrOACpCwlZutiuuFvz/0JDZTfeVYenN1vKKNBDDACU.zU2', 'admin', '2025-10-01 20:27:00', '2025-10-01 20:27:00'),
(4, 'Pedro Ziemann', 'ybarrows@example.org', '$2y$12$UGCqi5WgbP1AzMcHawm3fOn5T9tSBeRyW2lcjfg5LeIZPvDZPf7HW', 'admin', '2025-10-01 20:27:00', '2025-10-01 20:27:00'),
(5, 'Rasheed Mohr', 'swift.shanna@example.net', '$2y$12$QkC.ylr3RVhFHgbgK24TUO3jJhv3Viz0BjTYw/7o113KTpvwxStW6', 'user', '2025-10-01 20:27:00', '2025-10-01 20:27:00');

--
-- Indexes for dumped tables
--

--
-- Indexes for table `cache`
--
ALTER TABLE `cache`
  ADD PRIMARY KEY (`key`);

--
-- Indexes for table `cache_locks`
--
ALTER TABLE `cache_locks`
  ADD PRIMARY KEY (`key`);

--
-- Indexes for table `migrations`
--
ALTER TABLE `migrations`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `tasks`
--
ALTER TABLE `tasks`
  ADD PRIMARY KEY (`id`),
  ADD KEY `tasks_assigned_user_id_foreign` (`assigned_user_id`),
  ADD KEY `tasks_created_by_foreign` (`created_by`),
  ADD KEY `tasks_status_priority_index` (`status`,`priority`);

--
-- Indexes for table `task_attachments`
--
ALTER TABLE `task_attachments`
  ADD PRIMARY KEY (`id`),
  ADD KEY `task_attachments_task_id_foreign` (`task_id`);

--
-- Indexes for table `task_comments`
--
ALTER TABLE `task_comments`
  ADD PRIMARY KEY (`id`),
  ADD KEY `task_comments_user_id_foreign` (`user_id`),
  ADD KEY `task_comments_task_id_user_id_index` (`task_id`,`user_id`);

--
-- Indexes for table `users`
--
ALTER TABLE `users`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `users_email_unique` (`email`);

--
-- AUTO_INCREMENT for dumped tables
--

--
-- AUTO_INCREMENT for table `migrations`
--
ALTER TABLE `migrations`
  MODIFY `id` int(10) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=6;

--
-- AUTO_INCREMENT for table `tasks`
--
ALTER TABLE `tasks`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=19;

--
-- AUTO_INCREMENT for table `task_attachments`
--
ALTER TABLE `task_attachments`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=16;

--
-- AUTO_INCREMENT for table `task_comments`
--
ALTER TABLE `task_comments`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=11;

--
-- AUTO_INCREMENT for table `users`
--
ALTER TABLE `users`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=6;

--
-- Constraints for dumped tables
--

--
-- Constraints for table `tasks`
--
ALTER TABLE `tasks`
  ADD CONSTRAINT `tasks_assigned_user_id_foreign` FOREIGN KEY (`assigned_user_id`) REFERENCES `users` (`id`) ON DELETE SET NULL,
  ADD CONSTRAINT `tasks_created_by_foreign` FOREIGN KEY (`created_by`) REFERENCES `users` (`id`) ON DELETE CASCADE;

--
-- Constraints for table `task_attachments`
--
ALTER TABLE `task_attachments`
  ADD CONSTRAINT `task_attachments_task_id_foreign` FOREIGN KEY (`task_id`) REFERENCES `tasks` (`id`) ON DELETE CASCADE;

--
-- Constraints for table `task_comments`
--
ALTER TABLE `task_comments`
  ADD CONSTRAINT `task_comments_task_id_foreign` FOREIGN KEY (`task_id`) REFERENCES `tasks` (`id`) ON DELETE CASCADE,
  ADD CONSTRAINT `task_comments_user_id_foreign` FOREIGN KEY (`user_id`) REFERENCES `users` (`id`) ON DELETE CASCADE;
COMMIT;

/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
