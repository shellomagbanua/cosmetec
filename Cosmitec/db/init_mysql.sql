-- phpMyAdmin SQL Dump
-- version 5.1.1
-- https://www.phpmyadmin.net/
--
-- Host: 127.0.0.1
-- Generation Time: Oct 31, 2025 at 06:11 AM
-- Server version: 10.4.20-MariaDB
-- PHP Version: 8.0.9

SET SQL_MODE = "NO_AUTO_VALUE_ON_ZERO";
START TRANSACTION;
SET time_zone = "+00:00";


/*!40101 SET @OLD_CHARACTER_SET_CLIENT=@@CHARACTER_SET_CLIENT */;
/*!40101 SET @OLD_CHARACTER_SET_RESULTS=@@CHARACTER_SET_RESULTS */;
/*!40101 SET @OLD_COLLATION_CONNECTION=@@COLLATION_CONNECTION */;
/*!40101 SET NAMES utf8mb4 */;

--
-- Database: `cosmitec_db`
--
CREATE DATABASE IF NOT EXISTS `cosmitec_db` DEFAULT CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci;
USE `cosmitec_db`;

-- --------------------------------------------------------

--
-- Table structure for table `auth_group`
--

CREATE TABLE `auth_group` (
  `id` int(11) NOT NULL,
  `name` varchar(150) COLLATE utf8mb4_unicode_ci NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `auth_group_permissions`
--

CREATE TABLE `auth_group_permissions` (
  `id` bigint(20) NOT NULL,
  `group_id` int(11) NOT NULL,
  `permission_id` int(11) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `auth_permission`
--

CREATE TABLE `auth_permission` (
  `id` int(11) NOT NULL,
  `name` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `content_type_id` int(11) NOT NULL,
  `codename` varchar(100) COLLATE utf8mb4_unicode_ci NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `auth_permission`
--

INSERT INTO `auth_permission` (`id`, `name`, `content_type_id`, `codename`) VALUES
(1, 'Can add log entry', 1, 'add_logentry'),
(2, 'Can change log entry', 1, 'change_logentry'),
(3, 'Can delete log entry', 1, 'delete_logentry'),
(4, 'Can view log entry', 1, 'view_logentry'),
(5, 'Can add permission', 2, 'add_permission'),
(6, 'Can change permission', 2, 'change_permission'),
(7, 'Can delete permission', 2, 'delete_permission'),
(8, 'Can view permission', 2, 'view_permission'),
(9, 'Can add group', 3, 'add_group'),
(10, 'Can change group', 3, 'change_group'),
(11, 'Can delete group', 3, 'delete_group'),
(12, 'Can view group', 3, 'view_group'),
(13, 'Can add content type', 4, 'add_contenttype'),
(14, 'Can change content type', 4, 'change_contenttype'),
(15, 'Can delete content type', 4, 'delete_contenttype'),
(16, 'Can view content type', 4, 'view_contenttype'),
(17, 'Can add session', 5, 'add_session'),
(18, 'Can change session', 5, 'change_session'),
(19, 'Can delete session', 5, 'delete_session'),
(20, 'Can view session', 5, 'view_session'),
(21, 'Can add user', 6, 'add_user'),
(22, 'Can change user', 6, 'change_user'),
(23, 'Can delete user', 6, 'delete_user'),
(24, 'Can view user', 6, 'view_user'),
(25, 'Can add product', 7, 'add_product'),
(26, 'Can change product', 7, 'change_product'),
(27, 'Can delete product', 7, 'delete_product'),
(28, 'Can view product', 7, 'view_product'),
(29, 'Can add product feedback', 8, 'add_productfeedback'),
(30, 'Can change product feedback', 8, 'change_productfeedback'),
(31, 'Can delete product feedback', 8, 'delete_productfeedback'),
(32, 'Can view product feedback', 8, 'view_productfeedback'),
(33, 'Can add order', 9, 'add_order'),
(34, 'Can change order', 9, 'change_order'),
(35, 'Can delete order', 9, 'delete_order'),
(36, 'Can view order', 9, 'view_order'),
(37, 'Can add order item', 10, 'add_orderitem'),
(38, 'Can change order item', 10, 'change_orderitem'),
(39, 'Can delete order item', 10, 'delete_orderitem'),
(40, 'Can view order item', 10, 'view_orderitem');

-- --------------------------------------------------------

--
-- Table structure for table `django_admin_log`
--

CREATE TABLE `django_admin_log` (
  `id` int(11) NOT NULL,
  `action_time` datetime(6) NOT NULL,
  `object_id` longtext COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `object_repr` varchar(200) COLLATE utf8mb4_unicode_ci NOT NULL,
  `action_flag` smallint(5) UNSIGNED NOT NULL CHECK (`action_flag` >= 0),
  `change_message` longtext COLLATE utf8mb4_unicode_ci NOT NULL,
  `content_type_id` int(11) DEFAULT NULL,
  `user_id` int(11) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `django_content_type`
--

CREATE TABLE `django_content_type` (
  `id` int(11) NOT NULL,
  `app_label` varchar(100) COLLATE utf8mb4_unicode_ci NOT NULL,
  `model` varchar(100) COLLATE utf8mb4_unicode_ci NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `django_content_type`
--

INSERT INTO `django_content_type` (`id`, `app_label`, `model`) VALUES
(6, 'accounts', 'user'),
(1, 'admin', 'logentry'),
(3, 'auth', 'group'),
(2, 'auth', 'permission'),
(4, 'contenttypes', 'contenttype'),
(9, 'orders', 'order'),
(10, 'orders', 'orderitem'),
(7, 'products', 'product'),
(8, 'products', 'productfeedback'),
(5, 'sessions', 'session');

-- --------------------------------------------------------

--
-- Table structure for table `django_migrations`
--

CREATE TABLE `django_migrations` (
  `id` bigint(20) NOT NULL,
  `app` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `name` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `applied` datetime(6) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `django_migrations`
--

INSERT INTO `django_migrations` (`id`, `app`, `name`, `applied`) VALUES
(1, 'contenttypes', '0001_initial', '2025-10-24 03:19:57.300938'),
(2, 'admin', '0001_initial', '2025-10-24 03:19:57.473790'),
(3, 'admin', '0002_logentry_remove_auto_add', '2025-10-24 03:19:57.480415'),
(4, 'admin', '0003_logentry_add_action_flag_choices', '2025-10-24 03:19:57.486732'),
(5, 'contenttypes', '0002_remove_content_type_name', '2025-10-24 03:19:57.599751'),
(6, 'auth', '0001_initial', '2025-10-24 03:19:57.992826'),
(7, 'auth', '0002_alter_permission_name_max_length', '2025-10-24 03:19:58.182199'),
(8, 'auth', '0003_alter_user_email_max_length', '2025-10-24 03:19:58.191084'),
(9, 'auth', '0004_alter_user_username_opts', '2025-10-24 03:19:58.201583'),
(10, 'auth', '0005_alter_user_last_login_null', '2025-10-24 03:19:58.214516'),
(11, 'auth', '0006_require_contenttypes_0002', '2025-10-24 03:19:58.220123'),
(12, 'auth', '0007_alter_validators_add_error_messages', '2025-10-24 03:19:58.229729'),
(13, 'auth', '0008_alter_user_username_max_length', '2025-10-24 03:19:58.242633'),
(14, 'auth', '0009_alter_user_last_name_max_length', '2025-10-24 03:19:58.257461'),
(15, 'auth', '0010_alter_group_name_max_length', '2025-10-24 03:19:58.290511'),
(16, 'auth', '0011_update_proxy_permissions', '2025-10-24 03:19:58.309277'),
(17, 'auth', '0012_alter_user_first_name_max_length', '2025-10-24 03:19:58.320418'),
(18, 'sessions', '0001_initial', '2025-10-24 03:19:58.390751'),
(19, 'orders', '0001_initial', '2025-10-24 08:02:10.588938'),
(20, 'orders', '0002_alter_order_shipping_address_and_more', '2025-10-30 22:18:05.014719');

-- --------------------------------------------------------

--
-- Table structure for table `django_session`
--

CREATE TABLE `django_session` (
  `session_key` varchar(40) COLLATE utf8mb4_unicode_ci NOT NULL,
  `session_data` longtext COLLATE utf8mb4_unicode_ci NOT NULL,
  `expire_date` datetime(6) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `django_session`
--

INSERT INTO `django_session` (`session_key`, `session_data`, `expire_date`) VALUES
('4e8is7t0wme5j38r6bf1m1xdh9t41jnk', '.eJxVjDsOwyAQBe9CHaHlZyBlep8BLQsOTiKQjF1FuXtsyUXSzsx7bxZwW0vYel7CnNiVCXb5ZRHpmesh0gPrvXFqdV3myI-En7bzsaX8up3t30HBXva1SRZoiqhQpoQEQjs_KAOEhM5JBOWEnBCs9jpnY42MGp1W0oPY4cA-X-ruNyc:1vCXxh:DVqy7DkRjsrxYFr5oVgvgmfw5S3GsjTcTh7wihE8lyM', '2025-10-26 06:41:13.216324'),
('5jbczjmhs1bxathm7d5m7g18i3r32q6j', '.eJxVjDsOwyAQBe9CHaHlZyBlep8BLQsOTiKQjF1FuXtsyUXSzsx7bxZwW0vYel7CnNiVCXb5ZRHpmesh0gPrvXFqdV3myI-En7bzsaX8up3t30HBXva1SRZoiqhQpoQEQjs_KAOEhM5JBOWEnBCs9jpnY42MGp1W0oPY4cA-X-ruNyc:1vCXxg:t1nyMo0pSLIEdX8GL4oz-DrcyGeGVsLBejErYgRrPIA', '2025-10-26 06:41:12.559124'),
('a353emqr6uv3wpnt1w4t856ee1dnqlt9', '.eJxVjEEOgjAQRe_StWlay0wHl-45A-lMp4IaSCisjHdXEha6_e-9_zJ92tah36ou_ZjNxQRz-t04yUOnHeR7mm6zlXlal5HtrtiDVtvNWZ_Xw_07GFIdvjW40EZ1hZSYzkrAQB4hSuOQuSmtx0BOfNGsEQUZC8REBSB4IRTz_gDPDDeW:1vCWaD:d_nTDszZNPTSILGJ7k2LanU-w-UaWAYmD9ru57LreBc', '2025-10-26 05:12:53.048916'),
('pzauzazvfkfv6aa6by4w5x6l67b0u8c8', '.eJxVjEEOwiAQRe_C2hBwIIBL956BMMwgVQNJaVfGu9smXej2v_f-W8S0LjWug-c4kbgIEKffDVN-ctsBPVK7d5l7W-YJ5a7Igw5568Sv6-H-HdQ06lYHOjMRFXRBGwYNACEkRBvAKFRgNFrInh2YrKBY56lsQGtGnciD-HwB5uA3xg:1vCRyP:zWrN-oqjGCjoHfrOXe84ybo1DDnvxuvJWzrmSsPZ0jM', '2025-10-26 00:17:33.170947'),
('uisrb0i620txrylacwvr1xm2fijmbhys', '.eJxVjDsOwjAQBe_iGlmx4y8lPWewdu1dHECOFCcV4u4QKQW0b2beSyTY1pq2TkuaijgLJU6_G0J-UNtBuUO7zTLPbV0mlLsiD9rldS70vBzu30GFXr91Jvbak-KiDFgNQx4VGGcdRDbKe0BF0TuPAyNnzToEDphtjIbdSCzeH_VDOHQ:1vCCYU:74CrrkkERBEPFVqs_jGQfgojOGdTYqi0CUUKyn2mcC8', '2025-10-25 07:49:46.998343'),
('w45wp8zi1kyuhtslumubtbn3t4xd6pia', '.eJxVjDsOwyAQBe9CHaHlZyBlep8BLQsOTiKQjF1FuXtsyUXSzsx7bxZwW0vYel7CnNiVCXb5ZRHpmesh0gPrvXFqdV3myI-En7bzsaX8up3t30HBXva1SRZoiqhQpoQEQjs_KAOEhM5JBOWEnBCs9jpnY42MGp1W0oPY4cA-X-ruNyc:1vCXqU:VkHw2_oFVy00IMATRHbUUmQIQw73zlupZSc1_s6pkUM', '2025-10-26 06:33:46.311976'),
('yxt1k95b9e534ln2i7cpubnau1xjvujc', '.eJxVjDsOwyAQBe9CHaHlZyBlep8BLQsOTiKQjF1FuXtsyUXSzsx7bxZwW0vYel7CnNiVCXb5ZRHpmesh0gPrvXFqdV3myI-En7bzsaX8up3t30HBXva1SRZoiqhQpoQEQjs_KAOEhM5JBOWEnBCs9jpnY42MGp1W0oPY4cA-X-ruNyc:1vCXz5:YrZApKptKt2wVEgtVpgyPRFksP96ZAw7SoiAUhMw24k', '2025-10-26 06:42:39.723285'),
('zsdmomxui9syzhzeasu5kmjbgndnatt5', '.eJxVjDsOwyAQBe9CHaHlZyBlep8BLQsOTiKQjF1FuXtsyUXSzsx7bxZwW0vYel7CnNiVCXb5ZRHpmesh0gPrvXFqdV3myI-En7bzsaX8up3t30HBXva1SRZoiqhQpoQEQjs_KAOEhM5JBOWEnBCs9jpnY42MGp1W0oPY4cA-X-ruNyc:1vCXz6:iD1xS9_egPpbMFgde2IZI_kj2WxayMgjqapV840Qtyo', '2025-10-26 06:42:40.591669');

-- --------------------------------------------------------

--
-- Table structure for table `orders`
--

CREATE TABLE `orders` (
  `order_id` int(11) NOT NULL,
  `user_id` int(11) NOT NULL,
  `order_date` timestamp NOT NULL DEFAULT current_timestamp(),
  `total_amount` decimal(10,2) NOT NULL,
  `status` enum('PENDING','SHIPPED','DELIVERED') COLLATE utf8mb4_unicode_ci DEFAULT 'PENDING',
  `shipping_full_name` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `shipping_address` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `shipping_city` varchar(100) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `shipping_state` varchar(100) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `shipping_zip_code` varchar(20) COLLATE utf8mb4_unicode_ci DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `orders`
--

INSERT INTO `orders` (`order_id`, `user_id`, `order_date`, `total_amount`, `status`, `shipping_full_name`, `shipping_address`, `shipping_city`, `shipping_state`, `shipping_zip_code`) VALUES
(1, 3, '2025-10-24 00:15:17', '486.00', 'PENDING', 'user', 'test', 'Bago City', 'ph', '6101'),
(2, 3, '2025-10-24 00:41:57', '486.00', 'PENDING', 'Test Master', 'test', 'Bago City', 'ph', '6101'),
(3, 3, '2025-10-24 00:42:26', '72.00', 'PENDING', 'Test Master', 'test', 'Bago City', 'ph', '6101'),
(4, 3, '2025-10-24 07:45:04', '243.00', 'PENDING', 'Test Master', 'test', 'Bago City', 'ph', '6101'),
(5, 1, '2025-10-24 07:54:14', '243.00', 'PENDING', 'None', 'test', 'Bago City', 'ph', '6101'),
(6, 3, '2025-10-24 21:23:10', '48.00', 'PENDING', 'Test Master', 'test', 'Bago City', 'ph', '6101'),
(7, 3, '2025-10-24 22:33:05', '50.00', 'PENDING', 'Test Master', 'test', 'Bago City', 'ph', '6101'),
(8, 3, '2025-10-24 22:45:51', '34.00', 'PENDING', 'Shello', 'test', 'Bago City', 'ph', '6101'),
(9, 3, '2025-10-30 14:20:44', '233.00', 'PENDING', 'Shello', 'test', 'Bago City', 'ph', '6101');

-- --------------------------------------------------------

--
-- Table structure for table `order_items`
--

CREATE TABLE `order_items` (
  `order_item_id` int(11) NOT NULL,
  `order_id` int(11) NOT NULL,
  `product_id` int(11) NOT NULL,
  `quantity` int(11) NOT NULL,
  `unit_price` decimal(10,2) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `order_items`
--

INSERT INTO `order_items` (`order_item_id`, `order_id`, `product_id`, `quantity`, `unit_price`) VALUES
(8, 8, 5, 1, '34.00'),
(9, 9, 8, 1, '233.00');

-- --------------------------------------------------------

--
-- Table structure for table `products`
--

CREATE TABLE `products` (
  `product_id` int(11) NOT NULL,
  `name` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `description` text COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `price` decimal(10,2) NOT NULL,
  `stock_quantity` int(11) NOT NULL,
  `image_url` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL COMMENT 'Stores the path to uploaded product image',
  `created_at` timestamp NOT NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `products`
--

INSERT INTO `products` (`product_id`, `name`, `description`, `price`, `stock_quantity`, `image_url`, `created_at`) VALUES
(5, 'test', 'test', '34.00', 33, 'https://imgs.search.brave.com/CS-xw8bGfbjU474W6WSMf1llgefupvWH8NR3GEgUigQ/rs:fit:860:0:0:0/g:ce/aHR0cHM6Ly93d3cu/dGhlc2FmZWtlZXBl/ci5jb20vY2RuL3No/b3AvcHJvZHVjdHMv/c2FmZS1ndWFyZC1n/ci00MC1ndW4tc2Fm/ZS5qcGc_dj0xNjcy/OTk2NTgxJndpZHRo/PTI4MA', '2025-10-24 22:45:14'),
(6, 'test245', 'test', '23.00', 25, '', '2025-10-30 14:14:41'),
(7, 'resr', 'test', '233.00', 233, 'product_images/MANTIKA_ZM0GAqV.JPG', '2025-10-30 14:18:51'),
(8, 'resr', 'test', '233.00', 232, 'product_images/MANTIKA.JPG', '2025-10-30 14:18:51');

-- --------------------------------------------------------

--
-- Table structure for table `product_feedback`
--

CREATE TABLE `product_feedback` (
  `feedback_id` int(11) NOT NULL,
  `user_id` int(11) NOT NULL,
  `product_id` int(11) NOT NULL,
  `rating` int(11) DEFAULT NULL,
  `comment` text COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `reported_allergy_incident` tinyint(1) DEFAULT 0,
  `feedback_date` timestamp NOT NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `product_feedback`
--

INSERT INTO `product_feedback` (`feedback_id`, `user_id`, `product_id`, `rating`, `comment`, `reported_allergy_incident`, `feedback_date`) VALUES
(5, 3, 5, 4, 'make', 1, '2025-10-24 22:46:02');

-- --------------------------------------------------------

--
-- Table structure for table `users`
--

CREATE TABLE `users` (
  `user_id` int(11) NOT NULL,
  `email` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `password` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `role` enum('ADMIN','USER') COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT 'USER',
  `full_name` varchar(100) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `is_profile_allergy_risk` tinyint(1) DEFAULT 0,
  `created_at` timestamp NOT NULL DEFAULT current_timestamp(),
  `last_login` datetime DEFAULT NULL,
  `is_superuser` tinyint(1) DEFAULT 0,
  `is_staff` tinyint(1) DEFAULT 0,
  `is_active` tinyint(1) DEFAULT 1,
  `date_joined` timestamp NULL DEFAULT current_timestamp(),
  `password_hash` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `users`
--

INSERT INTO `users` (`user_id`, `email`, `password`, `role`, `full_name`, `is_profile_allergy_risk`, `created_at`, `last_login`, `is_superuser`, `is_staff`, `is_active`, `date_joined`, `password_hash`) VALUES
(1, 'admin@example.com', NULL, 'ADMIN', NULL, 0, '2025-10-23 19:35:16', '2025-10-30 22:21:24', 1, 1, 1, '2025-10-24 03:35:16', 'pbkdf2_sha256$600000$pPMpQUxqNf9spCbnf1tatn$KINnlRp94tnLsYHmwLHcOw0MaCT6GhS56dEIYs03UxM='),
(2, 'user@example.com', NULL, 'ADMIN', NULL, 0, '2025-10-23 19:35:40', NULL, 1, 1, 1, '2025-10-24 03:35:40', 'pbkdf2_sha256$600000$12eo2CR0OWqu4NTk4WdiO3$WUZGWysNwH/wVjRCqSw92yQQsVC/4n8ZXjd4lNRjgTA='),
(3, 'user2@example.com', NULL, 'USER', 'test', 1, '2025-10-23 19:56:12', '2025-10-30 22:20:27', 0, 0, 1, '2025-10-24 03:56:12', 'pbkdf2_sha256$600000$qy1BSCSJP4efBPcbTynLDI$w4Zv22BNj0yUQcSkPCOUel0eb6vMLpVhMSsg+fqVeE0=');

--
-- Indexes for dumped tables
--

--
-- Indexes for table `auth_group`
--
ALTER TABLE `auth_group`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `name` (`name`);

--
-- Indexes for table `auth_group_permissions`
--
ALTER TABLE `auth_group_permissions`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `auth_group_permissions_group_id_permission_id_0cd325b0_uniq` (`group_id`,`permission_id`),
  ADD KEY `auth_group_permissio_permission_id_84c5c92e_fk_auth_perm` (`permission_id`);

--
-- Indexes for table `auth_permission`
--
ALTER TABLE `auth_permission`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `auth_permission_content_type_id_codename_01ab375a_uniq` (`content_type_id`,`codename`);

--
-- Indexes for table `django_admin_log`
--
ALTER TABLE `django_admin_log`
  ADD PRIMARY KEY (`id`),
  ADD KEY `django_admin_log_content_type_id_c4bce8eb_fk_django_co` (`content_type_id`),
  ADD KEY `django_admin_log_user_id_c564eba6_fk_users_user_id` (`user_id`);

--
-- Indexes for table `django_content_type`
--
ALTER TABLE `django_content_type`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `django_content_type_app_label_model_76bd3d3b_uniq` (`app_label`,`model`);

--
-- Indexes for table `django_migrations`
--
ALTER TABLE `django_migrations`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `django_session`
--
ALTER TABLE `django_session`
  ADD PRIMARY KEY (`session_key`),
  ADD KEY `django_session_expire_date_a5c62663` (`expire_date`);

--
-- Indexes for table `orders`
--
ALTER TABLE `orders`
  ADD PRIMARY KEY (`order_id`),
  ADD KEY `user_id` (`user_id`);

--
-- Indexes for table `order_items`
--
ALTER TABLE `order_items`
  ADD PRIMARY KEY (`order_item_id`),
  ADD KEY `order_id` (`order_id`),
  ADD KEY `product_id` (`product_id`);

--
-- Indexes for table `products`
--
ALTER TABLE `products`
  ADD PRIMARY KEY (`product_id`);

--
-- Indexes for table `product_feedback`
--
ALTER TABLE `product_feedback`
  ADD PRIMARY KEY (`feedback_id`),
  ADD UNIQUE KEY `unique_user_product_feedback` (`user_id`,`product_id`),
  ADD KEY `product_id` (`product_id`);

--
-- Indexes for table `users`
--
ALTER TABLE `users`
  ADD PRIMARY KEY (`user_id`),
  ADD UNIQUE KEY `email` (`email`);

--
-- AUTO_INCREMENT for dumped tables
--

--
-- AUTO_INCREMENT for table `auth_group`
--
ALTER TABLE `auth_group`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `auth_group_permissions`
--
ALTER TABLE `auth_group_permissions`
  MODIFY `id` bigint(20) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `auth_permission`
--
ALTER TABLE `auth_permission`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=41;

--
-- AUTO_INCREMENT for table `django_admin_log`
--
ALTER TABLE `django_admin_log`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `django_content_type`
--
ALTER TABLE `django_content_type`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=11;

--
-- AUTO_INCREMENT for table `django_migrations`
--
ALTER TABLE `django_migrations`
  MODIFY `id` bigint(20) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=21;

--
-- AUTO_INCREMENT for table `orders`
--
ALTER TABLE `orders`
  MODIFY `order_id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=10;

--
-- AUTO_INCREMENT for table `order_items`
--
ALTER TABLE `order_items`
  MODIFY `order_item_id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=10;

--
-- AUTO_INCREMENT for table `products`
--
ALTER TABLE `products`
  MODIFY `product_id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=9;

--
-- AUTO_INCREMENT for table `product_feedback`
--
ALTER TABLE `product_feedback`
  MODIFY `feedback_id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=7;

--
-- AUTO_INCREMENT for table `users`
--
ALTER TABLE `users`
  MODIFY `user_id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=4;

--
-- Constraints for dumped tables
--

--
-- Constraints for table `auth_group_permissions`
--
ALTER TABLE `auth_group_permissions`
  ADD CONSTRAINT `auth_group_permissio_permission_id_84c5c92e_fk_auth_perm` FOREIGN KEY (`permission_id`) REFERENCES `auth_permission` (`id`),
  ADD CONSTRAINT `auth_group_permissions_group_id_b120cbf9_fk_auth_group_id` FOREIGN KEY (`group_id`) REFERENCES `auth_group` (`id`);

--
-- Constraints for table `auth_permission`
--
ALTER TABLE `auth_permission`
  ADD CONSTRAINT `auth_permission_content_type_id_2f476e4b_fk_django_co` FOREIGN KEY (`content_type_id`) REFERENCES `django_content_type` (`id`);

--
-- Constraints for table `django_admin_log`
--
ALTER TABLE `django_admin_log`
  ADD CONSTRAINT `django_admin_log_content_type_id_c4bce8eb_fk_django_co` FOREIGN KEY (`content_type_id`) REFERENCES `django_content_type` (`id`),
  ADD CONSTRAINT `django_admin_log_user_id_c564eba6_fk_users_user_id` FOREIGN KEY (`user_id`) REFERENCES `users` (`user_id`);

--
-- Constraints for table `orders`
--
ALTER TABLE `orders`
  ADD CONSTRAINT `orders_ibfk_1` FOREIGN KEY (`user_id`) REFERENCES `users` (`user_id`);

--
-- Constraints for table `order_items`
--
ALTER TABLE `order_items`
  ADD CONSTRAINT `order_items_ibfk_1` FOREIGN KEY (`order_id`) REFERENCES `orders` (`order_id`),
  ADD CONSTRAINT `order_items_ibfk_2` FOREIGN KEY (`product_id`) REFERENCES `products` (`product_id`);

--
-- Constraints for table `product_feedback`
--
ALTER TABLE `product_feedback`
  ADD CONSTRAINT `product_feedback_ibfk_1` FOREIGN KEY (`user_id`) REFERENCES `users` (`user_id`),
  ADD CONSTRAINT `product_feedback_ibfk_2` FOREIGN KEY (`product_id`) REFERENCES `products` (`product_id`);
COMMIT;

/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
