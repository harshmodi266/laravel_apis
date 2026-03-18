-- phpMyAdmin SQL Dump
-- version 5.2.1
-- https://www.phpmyadmin.net/
--
-- Host: 127.0.0.1
-- Generation Time: Mar 18, 2026 at 07:03 AM
-- Server version: 10.4.32-MariaDB
-- PHP Version: 8.0.30

SET SQL_MODE = "NO_AUTO_VALUE_ON_ZERO";
START TRANSACTION;
SET time_zone = "+00:00";


/*!40101 SET @OLD_CHARACTER_SET_CLIENT=@@CHARACTER_SET_CLIENT */;
/*!40101 SET @OLD_CHARACTER_SET_RESULTS=@@CHARACTER_SET_RESULTS */;
/*!40101 SET @OLD_COLLATION_CONNECTION=@@COLLATION_CONNECTION */;
/*!40101 SET NAMES utf8mb4 */;

--
-- Database: `laravel_apis`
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
-- Table structure for table `failed_jobs`
--

CREATE TABLE `failed_jobs` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `uuid` varchar(255) NOT NULL,
  `connection` text NOT NULL,
  `queue` text NOT NULL,
  `payload` longtext NOT NULL,
  `exception` longtext NOT NULL,
  `failed_at` timestamp NOT NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `jobs`
--

CREATE TABLE `jobs` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `queue` varchar(255) NOT NULL,
  `payload` longtext NOT NULL,
  `attempts` tinyint(3) UNSIGNED NOT NULL,
  `reserved_at` int(10) UNSIGNED DEFAULT NULL,
  `available_at` int(10) UNSIGNED NOT NULL,
  `created_at` int(10) UNSIGNED NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `job_batches`
--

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
  `finished_at` int(11) DEFAULT NULL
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
(1, '0001_01_01_000000_create_users_table', 1),
(2, '0001_01_01_000001_create_cache_table', 1),
(3, '0001_01_01_000002_create_jobs_table', 1),
(4, '2026_02_26_050817_create_personal_access_tokens_table', 2);

-- --------------------------------------------------------

--
-- Table structure for table `password_reset_tokens`
--

CREATE TABLE `password_reset_tokens` (
  `email` varchar(255) NOT NULL,
  `token` varchar(255) NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `personal_access_tokens`
--

CREATE TABLE `personal_access_tokens` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `tokenable_type` varchar(255) NOT NULL,
  `tokenable_id` bigint(20) UNSIGNED NOT NULL,
  `name` text NOT NULL,
  `token` varchar(64) NOT NULL,
  `abilities` text DEFAULT NULL,
  `last_used_at` timestamp NULL DEFAULT NULL,
  `expires_at` timestamp NULL DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `personal_access_tokens`
--

INSERT INTO `personal_access_tokens` (`id`, `tokenable_type`, `tokenable_id`, `name`, `token`, `abilities`, `last_used_at`, `expires_at`, `created_at`, `updated_at`) VALUES
(1, 'App\\Models\\User', 1, 'API TOKEN', '80cd9f62e8140a00abc650852d213dc3b3e2bf72c520315f9f5008e26bbc5e03', '[\"*\"]', NULL, NULL, '2026-02-26 00:10:00', '2026-02-26 00:10:00'),
(2, 'App\\Models\\User', 1, 'API TOKEN', 'a5cae76c3fc9c9eebd61ab3349ab7ad985dc1e63a2c6c810eed7b90446d7cf15', '[\"*\"]', NULL, NULL, '2026-02-26 00:12:37', '2026-02-26 00:12:37'),
(3, 'App\\Models\\User', 1, 'API TOKEN', '655243281f39c519d9d025bb41e86a3b33aba2ca6237256a2e8b0ad9ac6519c3', '[\"*\"]', NULL, NULL, '2026-02-26 00:13:28', '2026-02-26 00:13:28'),
(4, 'App\\Models\\User', 2, 'API TOKEN', 'f2d6f7d5d12c7477318e1795bd638a1ec2adbe14cc517705ae20d1b942a13460', '[\"*\"]', NULL, NULL, '2026-02-26 00:27:03', '2026-02-26 00:27:03'),
(6, 'App\\Models\\User', 4, 'API TOKEN', '8770df9a72d3bb0dd4c2e4d690b3c52d90d765e5a3262544ac7374236f022af0', '[\"*\"]', NULL, NULL, '2026-02-26 00:49:37', '2026-02-26 00:49:37'),
(8, 'App\\Models\\User', 5, 'API TOKEN', 'b7c6aca47e0377b94ffd0ad8b8d331f09307fb99ea019df8f398eca20697f387', '[\"*\"]', NULL, NULL, '2026-02-26 00:53:36', '2026-02-26 00:53:36'),
(9, 'App\\Models\\User', 6, 'API TOKEN', '68eea2fce3d3253dac0bd0dc80b0ed7005322e9bc8b7b3a542d6fba0f72367f0', '[\"*\"]', NULL, NULL, '2026-02-26 00:54:47', '2026-02-26 00:54:47'),
(10, 'App\\Models\\User', 7, 'API TOKEN', '58ce001b6179440355cec6f4827cff59414fdbd1448b852292c73d2ad977b326', '[\"*\"]', NULL, NULL, '2026-02-26 01:27:00', '2026-02-26 01:27:00'),
(11, 'App\\Models\\User', 7, 'API TOKEN', '5e9930781f7de86c3155f963094a50b8403b1588656fddd77a594193d9c99c88', '[\"*\"]', NULL, NULL, '2026-02-26 01:27:37', '2026-02-26 01:27:37'),
(12, 'App\\Models\\User', 8, 'API TOKEN', '0f307f4d715da6fcd19df5c563d006173cb889436dccccf16e859d9c1def5392', '[\"*\"]', NULL, NULL, '2026-02-26 02:10:21', '2026-02-26 02:10:21'),
(15, 'App\\Models\\User', 9, 'API TOKEN', '3e7dc8ca31e929a11963afe86756d0851159dcee8d81f146ca6e873701599f84', '[\"*\"]', NULL, NULL, '2026-02-26 02:40:31', '2026-02-26 02:40:31'),
(16, 'App\\Models\\User', 9, 'API TOKEN', '1e41039bdc24c176fce7adde773b7b569a3e0bb7ceb1ae8f719dd9f409072b04', '[\"*\"]', NULL, NULL, '2026-02-26 02:41:11', '2026-02-26 02:41:11'),
(19, 'App\\Models\\User', 9, 'API TOKEN', '62eb14066e926e25d4477d93e2f25621f7cccc5cc10dbb851016ef279939e02f', '[\"*\"]', NULL, NULL, '2026-02-26 03:44:31', '2026-02-26 03:44:31'),
(20, 'App\\Models\\User', 9, 'API TOKEN', '06a0b88acefdd350cbc3b07311dbfc55967d5fcde512775d7a5c60e06acc887c', '[\"*\"]', NULL, NULL, '2026-02-26 03:51:55', '2026-02-26 03:51:55'),
(21, 'App\\Models\\User', 9, 'API TOKEN', 'bb40bba4a0dfb1a90810f4beedcfc924a2835c9b9c9f2548019614668ce31315', '[\"*\"]', NULL, NULL, '2026-02-26 03:52:24', '2026-02-26 03:52:24'),
(22, 'App\\Models\\User', 9, 'API TOKEN', '71e8e5c20aae3ef0aa5333c8d48543ca78654cd60db8cc86f45a4b64433a593b', '[\"*\"]', NULL, NULL, '2026-02-26 03:52:40', '2026-02-26 03:52:40'),
(23, 'App\\Models\\User', 9, 'API TOKEN', '24d4823e618f254c2a9272a5ac8158b00859e7b2ea246e7ad4b2f44a6d868cdf', '[\"*\"]', NULL, NULL, '2026-02-26 03:53:16', '2026-02-26 03:53:16'),
(24, 'App\\Models\\User', 9, 'API TOKEN', 'c497e17e5842386c5ba37d3ffde81101289df0e6ba49af7c5008614ee7a3a240', '[\"*\"]', NULL, NULL, '2026-02-26 03:53:21', '2026-02-26 03:53:21'),
(25, 'App\\Models\\User', 9, 'API TOKEN', 'a16753c5f50b12af3e9792bd2a2953a26fd387494cade0b782ddae22098dc3df', '[\"*\"]', NULL, NULL, '2026-02-26 03:53:27', '2026-02-26 03:53:27'),
(26, 'App\\Models\\User', 9, 'API TOKEN', 'e2b168c76fd097349c941bb72624ce9f1e91a4954f4e96a2dae9ce806b5586c9', '[\"*\"]', NULL, NULL, '2026-02-26 03:53:37', '2026-02-26 03:53:37'),
(27, 'App\\Models\\User', 9, 'API TOKEN', '6d2dff1226398b9893bdbf025ffdab5ae082ae876fc4b6e607a0dd87aa0f32cd', '[\"*\"]', NULL, NULL, '2026-02-26 04:02:04', '2026-02-26 04:02:04'),
(28, 'App\\Models\\User', 9, 'API TOKEN', 'e13776ccff5f245bd58b9b90652180ffbdc8dda3f3b1f94ca5cf3323875e3128', '[\"*\"]', NULL, NULL, '2026-02-26 04:14:53', '2026-02-26 04:14:53'),
(29, 'App\\Models\\User', 9, 'API TOKEN', '5031d9f6e080df2843bb2e28cc9262935455638a38943a9e3fc19cd71ae27717', '[\"*\"]', NULL, NULL, '2026-02-26 04:15:52', '2026-02-26 04:15:52'),
(30, 'App\\Models\\User', 9, 'API TOKEN', '21821b25614f2873c209cc1b766cf69d9aa8b4e346882619e0ec458a66b32a5a', '[\"*\"]', NULL, NULL, '2026-02-26 04:15:53', '2026-02-26 04:15:53'),
(31, 'App\\Models\\User', 9, 'API TOKEN', 'fc38961f51ce1eb4d6bf8e97a6407caf310eeb3b089373c71d065521bcb680f9', '[\"*\"]', NULL, NULL, '2026-02-26 04:15:54', '2026-02-26 04:15:54'),
(32, 'App\\Models\\User', 9, 'API TOKEN', 'd1cfbad8a145cb3c0b47125f4ec92fc4572a73d368c6c1abcbe6baec22626fd4', '[\"*\"]', NULL, NULL, '2026-02-26 04:16:04', '2026-02-26 04:16:04'),
(33, 'App\\Models\\User', 9, 'API TOKEN', '1e0c0b32194a066b6a58950af3e03e57295897c61b69293907f9833d4f3c23b9', '[\"*\"]', NULL, NULL, '2026-02-26 04:27:00', '2026-02-26 04:27:00'),
(34, 'App\\Models\\User', 9, 'API TOKEN', '9683819cfc14771af6670e000a5ffa33b3c08b3f4c9d8aa0de0778343853a36b', '[\"*\"]', NULL, NULL, '2026-02-26 04:27:08', '2026-02-26 04:27:08'),
(35, 'App\\Models\\User', 9, 'API TOKEN', '3fd0faa2076f322d159ee030a24da154faa05d364df174b8dbd1ce4c764d617b', '[\"*\"]', NULL, NULL, '2026-02-26 04:27:13', '2026-02-26 04:27:13'),
(36, 'App\\Models\\User', 9, 'API TOKEN', 'd26708c300e4900a3403086a9db7cbaa61b6114f310de862ecd7bb170e6258e8', '[\"*\"]', NULL, NULL, '2026-02-26 04:29:07', '2026-02-26 04:29:07'),
(37, 'App\\Models\\User', 9, 'API TOKEN', 'f335551091b2ae95f29d02a99f99d45bad08880ef93d2cf29eb7f3ca9493a066', '[\"*\"]', NULL, NULL, '2026-02-26 04:29:32', '2026-02-26 04:29:32'),
(38, 'App\\Models\\User', 9, 'API TOKEN', '7d07e58852a33bd75f780bcfa8172f0405323467299663165e8fa401682f0edd', '[\"*\"]', NULL, NULL, '2026-02-26 04:29:34', '2026-02-26 04:29:34'),
(39, 'App\\Models\\User', 9, 'API TOKEN', '822f44c7bd2a3fcfe1b09982d65f43172c63ec011928808a969b2a7cfc46a251', '[\"*\"]', NULL, NULL, '2026-02-26 04:29:41', '2026-02-26 04:29:41'),
(40, 'App\\Models\\User', 9, 'API TOKEN', '3ff9ebdfbb933ee960b0a1d29ce97d581f1a11f51528720e46ec3e63d63d0819', '[\"*\"]', NULL, NULL, '2026-02-26 04:29:42', '2026-02-26 04:29:42'),
(41, 'App\\Models\\User', 9, 'API TOKEN', 'bc5e20f243551ef4d121cd8c81129a638a1f7d81fb6e91966648ab1040acb140', '[\"*\"]', NULL, NULL, '2026-02-26 04:29:45', '2026-02-26 04:29:45'),
(42, 'App\\Models\\User', 9, 'API TOKEN', 'f139f507953bfc6aaecb7c136c171c183eed5a16f3f642cd1eb6d6eada921d94', '[\"*\"]', NULL, NULL, '2026-02-26 04:30:09', '2026-02-26 04:30:09'),
(43, 'App\\Models\\User', 9, 'API TOKEN', 'a66d2ba0e4baea2bd9d79fca2b57dea57c30353a551aa418009b9b035254759c', '[\"*\"]', NULL, NULL, '2026-02-26 04:30:11', '2026-02-26 04:30:11'),
(44, 'App\\Models\\User', 9, 'API TOKEN', '2a03ef5725ad4cea9a7dd464e8529e9ed7b3b1441f8cf12de61853979af2b4f4', '[\"*\"]', NULL, NULL, '2026-02-26 04:30:15', '2026-02-26 04:30:15'),
(45, 'App\\Models\\User', 9, 'API TOKEN', '22c396b23f438c63677c7394bbea775d06780afdf255d478002c5db428272202', '[\"*\"]', NULL, NULL, '2026-02-26 04:30:19', '2026-02-26 04:30:19'),
(47, 'App\\Models\\User', 11, 'API TOKEN', '5c11e0fdc97564caddd29402e213642e6dd39d19433e703ae975c0ed00859b9f', '[\"*\"]', NULL, NULL, '2026-02-26 05:01:23', '2026-02-26 05:01:23'),
(48, 'App\\Models\\User', 11, 'API TOKEN', '8d793165cd9f88b58bffcecfcddf7fd6423076fb844223b7925101a78112d1eb', '[\"*\"]', '2026-02-27 03:48:33', NULL, '2026-02-26 05:01:34', '2026-02-27 03:48:33'),
(49, 'App\\Models\\User', 12, 'API TOKEN', 'd3267a0ae6bea25256b51a67e7ccdf487b707d6bddeba8ba64660d027d2c8db2', '[\"*\"]', NULL, NULL, '2026-02-26 05:41:34', '2026-02-26 05:41:34'),
(50, 'App\\Models\\User', 13, 'API TOKEN', 'f84cf8626d89af70311ac4943521fee4a1270d76935a710e1243f8408a57b3e6', '[\"*\"]', NULL, NULL, '2026-02-26 05:51:42', '2026-02-26 05:51:42'),
(51, 'App\\Models\\User', 14, 'API TOKEN', '9f51158125e3a021b81f41301546bb9322351bbb92c494468cd1b7c4bd54519f', '[\"*\"]', NULL, NULL, '2026-02-26 05:52:13', '2026-02-26 05:52:13'),
(52, 'App\\Models\\User', 15, 'API TOKEN', 'bd272a278d9dcf2f0aea86fec287b55699f4a916de3d5a7330c3c0ae423b7ded', '[\"*\"]', NULL, NULL, '2026-02-26 06:09:05', '2026-02-26 06:09:05'),
(56, 'App\\Models\\User', 16, 'API TOKEN', '57d39a230edaac73895fd47dede1a67163b53fbf0b13e5d8eb6ca738f611517d', '[\"*\"]', NULL, NULL, '2026-02-26 06:24:49', '2026-02-26 06:24:49'),
(57, 'App\\Models\\User', 17, 'API TOKEN', '50098947057ff0de739c0d9913587bb88ed24d5d6fc6981e002b6041bbf950ab', '[\"*\"]', NULL, NULL, '2026-02-26 06:35:29', '2026-02-26 06:35:29'),
(58, 'App\\Models\\User', 18, 'API TOKEN', '834e115b95206bf3b9d4fe4fa8b74ef215fc54c9099bf230d19ab6cd1d6c922c', '[\"*\"]', NULL, NULL, '2026-02-26 06:42:01', '2026-02-26 06:42:01'),
(59, 'App\\Models\\User', 19, 'API TOKEN', '7cadb0837fce4c9de6839f5937174900f2a01d1faa16dd7e149bec9842cb95fb', '[\"*\"]', NULL, NULL, '2026-02-26 06:45:20', '2026-02-26 06:45:20'),
(60, 'App\\Models\\User', 20, 'API TOKEN', 'eb829e1cc0481413f62a815d77d2661481d6a28ce0581585c6de5c45a448f54f', '[\"*\"]', NULL, NULL, '2026-02-26 06:47:09', '2026-02-26 06:47:09'),
(61, 'App\\Models\\User', 21, 'API TOKEN', '4d97a83685b64de4f09ff045ef7ea2ac476e45493c89fa76ef0fccce83bdf93e', '[\"*\"]', NULL, NULL, '2026-02-26 06:48:12', '2026-02-26 06:48:12'),
(62, 'App\\Models\\User', 22, 'API TOKEN', 'f17363341d5c44a05d41b75a5f2d2bdd207f517ebcb00a66065d2989a4fc27c6', '[\"*\"]', NULL, NULL, '2026-02-26 06:56:20', '2026-02-26 06:56:20'),
(67, 'App\\Models\\User', 24, 'API TOKEN', 'a7346408fd5a0237fa836b97730f7928c5644cd2ff723fbef03d286ef4dc8e5c', '[\"*\"]', NULL, NULL, '2026-02-26 23:34:03', '2026-02-26 23:34:03'),
(68, 'App\\Models\\User', 24, 'API TOKEN', 'afb551c123d3934c2d3a04224199f3543d95dee78c153bb4d21dfc5367f4f4a7', '[\"*\"]', NULL, NULL, '2026-02-26 23:34:53', '2026-02-26 23:34:53'),
(70, 'App\\Models\\User', 24, 'API TOKEN', '020e935c748fa3135f4f4d7274a18ee6bfc31e21c1d3a257a84a7671bfd7a7cb', '[\"*\"]', NULL, NULL, '2026-02-26 23:35:49', '2026-02-26 23:35:49'),
(72, 'App\\Models\\User', 24, 'API TOKEN', '9a66f3c0c2f66a918d654071d2c30fda6840dbb0a58a2749b3c49b4556734a22', '[\"*\"]', NULL, NULL, '2026-02-26 23:37:09', '2026-02-26 23:37:09'),
(86, 'App\\Models\\User', 3, 'API TOKEN', 'e0f63e2a5e8257dff5d2dfe6d3989f62bd2f9cf66bc5657b4ea9c3a9415ca5df', '[\"*\"]', NULL, NULL, '2026-02-27 01:33:47', '2026-02-27 01:33:47'),
(87, 'App\\Models\\User', 3, 'API TOKEN', 'f95223c05ff61f038c7b8489604d5165fbafb22c537b9b233bba3e2725e67607', '[\"*\"]', '2026-02-27 01:59:59', NULL, '2026-02-27 01:56:27', '2026-02-27 01:59:59'),
(88, 'App\\Models\\User', 3, 'API TOKEN', '965e3cdc323b70d6eab1898ce396612c8dcc08ba2691cfd67b932b2bb5830d36', '[\"*\"]', '2026-02-27 02:04:34', NULL, '2026-02-27 02:00:11', '2026-02-27 02:04:34'),
(89, 'App\\Models\\User', 3, 'API TOKEN', '82549883aa0a9e710589dbee0d34134872defbc4421105e0c6e2064a6f784afc', '[\"*\"]', NULL, NULL, '2026-02-27 02:01:01', '2026-02-27 02:01:01'),
(90, 'App\\Models\\User', 3, 'API TOKEN', '2c5a909f967ccfe2d446998f2f43825027abfdfa49f070d8ef5a10191a740d4e', '[\"*\"]', '2026-02-27 02:22:04', NULL, '2026-02-27 02:11:23', '2026-02-27 02:22:04'),
(91, 'App\\Models\\User', 3, 'API TOKEN', 'ea4fa52970b5b122c0a439950bd63e48c8edfeafbc49714a3662940e6c7a98f2', '[\"*\"]', '2026-02-27 02:34:47', NULL, '2026-02-27 02:22:12', '2026-02-27 02:34:47'),
(92, 'App\\Models\\User', 3, 'API TOKEN', '31d8308eeb70d8f01b25c1d8e48377f6c47cffe305c2142af4a8ab8e509a5c18', '[\"*\"]', '2026-02-27 03:57:41', NULL, '2026-02-27 02:34:11', '2026-02-27 03:57:41'),
(93, 'App\\Models\\User', 25, 'API TOKEN', '3a622b85d0cd0a4d433455701b3e5213da8d99f6543a5e52e9fc402f88398915', '[\"*\"]', NULL, NULL, '2026-02-27 02:52:20', '2026-02-27 02:52:20'),
(106, 'App\\Models\\User', 29, 'API TOKEN', '35c8e730fd90b4f41262f3e1fc50e906756aaf3977b909df229a0564bd7c7347', '[\"*\"]', NULL, NULL, '2026-02-27 06:08:51', '2026-02-27 06:08:51');

-- --------------------------------------------------------

--
-- Table structure for table `sessions`
--

CREATE TABLE `sessions` (
  `id` varchar(255) NOT NULL,
  `user_id` bigint(20) UNSIGNED DEFAULT NULL,
  `ip_address` varchar(45) DEFAULT NULL,
  `user_agent` text DEFAULT NULL,
  `payload` longtext NOT NULL,
  `last_activity` int(11) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `users`
--

CREATE TABLE `users` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `name` varchar(255) NOT NULL,
  `email` varchar(255) NOT NULL,
  `email_verified_at` timestamp NULL DEFAULT NULL,
  `password` varchar(255) NOT NULL,
  `remember_token` varchar(100) DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `users`
--

INSERT INTO `users` (`id`, `name`, `email`, `email_verified_at`, `password`, `remember_token`, `created_at`, `updated_at`) VALUES
(1, 'Harsh', 'harsh@gmail.com', NULL, '$2y$12$tuVKyldHF9S8FtoDNau2/uC27cf0KVs5NQBLdHW.guZqMAT1tJZAW', NULL, '2026-02-26 00:10:00', '2026-02-26 00:10:00'),
(2, 'harit', 'harit@gmail.com', NULL, '$2y$12$O8mUkKB2CbRFSfOuGhigMugD4UxJTQhcgfBXHr1uai/7u9Blx0lS.', NULL, '2026-02-26 00:27:03', '2026-02-26 00:27:03'),
(3, 'parsh', 'parsh@gmail.com', NULL, '$2y$12$6op24d7AbHj31nhyc5E6oOFS4Orr6VUALBBEAlgAV4Pr.8XdCmZ7.', NULL, '2026-02-26 00:35:03', '2026-02-27 02:34:47'),
(10, 'dev', 'dev@gmail.com', NULL, '$2y$12$KspNWvEfjGkGTn5ThahwzOi4KMpNxHA18eyLFxbP1CFLhB5Pa3CLy', NULL, '2026-02-26 03:36:40', '2026-02-26 03:36:40'),
(11, 'dev patel', 'devpatel@gmail.com', NULL, '$2y$12$V04c46xd1IWYdLu3G3EYp.9lhvzOoh7HftT2phf/Ks87O4l18fr9C', NULL, '2026-02-26 05:01:23', '2026-02-26 05:01:23'),
(20, 'sd', '1@gmail.com', NULL, '$2y$12$jBDgdgERQC6T3sE4b.JNGev7a1/wobqg0nRlBewKgaQccYhXCu/JK', NULL, '2026-02-26 06:47:09', '2026-02-26 06:47:09'),
(21, 'sd', '2@gmail.com', NULL, '$2y$12$MuWZ8ogzpPFJCYZtL/pQ8O/hEqh924JA/CDuO3H9NO3vkB5inZ6yG', NULL, '2026-02-26 06:48:12', '2026-02-26 06:48:12'),
(22, 'sd', '3@gmail.com', NULL, '$2y$12$LnA7sFY74kWqFyoYOrDJQ.C1ZwjKJk8QpCHsc9CtizNheyYpn6.8C', NULL, '2026-02-26 06:56:20', '2026-02-26 06:56:20'),
(23, 'bhargav', 'bhargav@gmail.com', NULL, '$2y$12$25M8c1pj0/.Vhp89ihqW9egpqGhW7C1TXy.eARBTgs4ZNTMBlYrqK', NULL, '2026-02-26 23:26:07', '2026-02-27 00:43:36'),
(24, 'hurrr', 'hurr@huurr.c12', NULL, '$2y$12$u8YkYRc14iDjiTl6Jpnyke2YUEEdbI7yCeet7HhZnqeYdrTXGTbBW', NULL, '2026-02-26 23:34:03', '2026-02-26 23:34:03'),
(25, 'sddf', '4@gmailc.om', NULL, '$2y$12$MHPvEfNEa4uP1TR7YgNBvORwYcv8tqWTiOlh4grWAG2h.PgxxcBmK', NULL, '2026-02-27 02:52:20', '2026-02-27 02:52:20'),
(26, 'asd', '5@gmail.com', NULL, '$2y$12$7eX7jqW41DLFDmWPzF7ES.n.8ZK93SIYu79zMF2teC0D28pL0tCYe', NULL, '2026-02-27 02:52:50', '2026-02-27 07:30:06'),
(27, 'asd', '6@gmail.com', NULL, '$2y$12$B8mX9T2zJm15rJ1zmaeq8uc8cm5h32ifSnfpTbb1piKb.1RJOb3lK', NULL, '2026-02-27 05:35:10', '2026-02-27 05:35:10'),
(28, 'shg', '7@gmail.com', NULL, '$2y$12$jzFoAWVYwVx4Ln2K0g3WZez8k3v2x2mg2wuvErf6DVK.aG.olc/pu', NULL, '2026-02-27 06:00:23', '2026-02-27 06:00:23'),
(29, 'divy', 'divy@gmail.com', NULL, '$2y$12$ugWTxVC6z83Ta16nLIj1cezK5QlORHRhXSiz2ZjhsbgPQ/RpaRkku', NULL, '2026-02-27 06:08:51', '2026-02-27 06:13:01'),
(30, 'shg', '8@gmail.com', NULL, '$2y$12$GFPwLQ50YOiKzjeDCnxRTOne/HPCml3L5BbxtgrwDJ3xq4P5tdx8.', NULL, '2026-02-27 07:33:42', '2026-02-27 07:35:22');

--
-- Indexes for dumped tables
--

--
-- Indexes for table `cache`
--
ALTER TABLE `cache`
  ADD PRIMARY KEY (`key`),
  ADD KEY `cache_expiration_index` (`expiration`);

--
-- Indexes for table `cache_locks`
--
ALTER TABLE `cache_locks`
  ADD PRIMARY KEY (`key`),
  ADD KEY `cache_locks_expiration_index` (`expiration`);

--
-- Indexes for table `failed_jobs`
--
ALTER TABLE `failed_jobs`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `failed_jobs_uuid_unique` (`uuid`);

--
-- Indexes for table `jobs`
--
ALTER TABLE `jobs`
  ADD PRIMARY KEY (`id`),
  ADD KEY `jobs_queue_index` (`queue`);

--
-- Indexes for table `job_batches`
--
ALTER TABLE `job_batches`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `migrations`
--
ALTER TABLE `migrations`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `password_reset_tokens`
--
ALTER TABLE `password_reset_tokens`
  ADD PRIMARY KEY (`email`);

--
-- Indexes for table `personal_access_tokens`
--
ALTER TABLE `personal_access_tokens`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `personal_access_tokens_token_unique` (`token`),
  ADD KEY `personal_access_tokens_tokenable_type_tokenable_id_index` (`tokenable_type`,`tokenable_id`),
  ADD KEY `personal_access_tokens_expires_at_index` (`expires_at`);

--
-- Indexes for table `sessions`
--
ALTER TABLE `sessions`
  ADD PRIMARY KEY (`id`),
  ADD KEY `sessions_user_id_index` (`user_id`),
  ADD KEY `sessions_last_activity_index` (`last_activity`);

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
-- AUTO_INCREMENT for table `failed_jobs`
--
ALTER TABLE `failed_jobs`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `jobs`
--
ALTER TABLE `jobs`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `migrations`
--
ALTER TABLE `migrations`
  MODIFY `id` int(10) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=5;

--
-- AUTO_INCREMENT for table `personal_access_tokens`
--
ALTER TABLE `personal_access_tokens`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=109;

--
-- AUTO_INCREMENT for table `users`
--
ALTER TABLE `users`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=31;
COMMIT;

/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
