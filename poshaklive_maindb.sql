-- phpMyAdmin SQL Dump
-- version 5.2.3
-- https://www.phpmyadmin.net/
--
-- Host: localhost:3306
-- Generation Time: Nov 07, 2026 at 08:17 PM
-- Server version: 10.11.15-MariaDB
-- PHP Version: 8.4.27

SET SQL_MODE = "NO_AUTO_VALUE_ON_ZERO";
START TRANSACTION;
SET time_zone = "+00:00";


/*!40101 SET @OLD_CHARACTER_SET_CLIENT=@@CHARACTER_SET_CLIENT */;
/*!40101 SET @OLD_CHARACTER_SET_RESULTS=@@CHARACTER_SET_RESULTS */;
/*!40101 SET @OLD_COLLATION_CONNECTION=@@COLLATION_CONNECTION */;
/*!40101 SET NAMES utf8mb4 */;

--
-- Database: `poshaklive_maindb`
--

-- --------------------------------------------------------

--
-- Table structure for table `aboutimages`
--

CREATE TABLE `aboutimages` (
  `id` int(10) UNSIGNED NOT NULL,
  `about_id` int(10) UNSIGNED NOT NULL,
  `image` varchar(255) NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `abouts`
--

CREATE TABLE `abouts` (
  `id` int(10) UNSIGNED NOT NULL,
  `image` varchar(255) NOT NULL,
  `name` varchar(255) NOT NULL,
  `description` longtext NOT NULL,
  `description_top` longtext NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `abouts`
--

INSERT INTO `abouts` (`id`, `image`, `name`, `description`, `description_top`, `created_at`, `updated_at`) VALUES
(1, 'uploads/about/1737606806-whatsapp-image-2025-01-20-at-5.18.41-pm.webp', 'Poshak', '<p><span style=\"background-color: var(--ct-card-bg); font-size: var(--ct-body-font-size); font-weight: var(--ct-body-font-weight); text-align: var(--ct-body-text-align);\">Once we receive your returned product, it will be forwarded to the Product Packaging and Inspection Department. It will take 1-3 business days to verify the issue, and after verification, if it is found that the claim is valid, the product will be exchanged, or the money will be refunded.</span></p>', '<div class=\"col-lg-12\" style=\"margin-top: var(--bs-gutter-y); margin-right: 0px; margin-bottom: 0px; margin-left: 0px; padding-top: 0px; padding-right: calc(var(--bs-gutter-x) * .5); padding-bottom: 0px; padding-left: calc(var(--bs-gutter-x) * .5); font-family: &quot;Noto Sans&quot;, sans-serif; width: 1140px; max-width: 100%; color: rgb(33, 37, 41); font-size: 16px;\"><div class=\"quicktech-mission\" style=\"margin: 0px; padding: 0px;\"><h3 style=\"margin-top: 0px; margin-bottom: 0.5rem; padding: 0px; font-family: &quot;Noto Sans&quot;, sans-serif; font-weight: 600; line-height: 1.2; font-size: 20px;\"><br></h3></div></div><div class=\"col-lg-12\" style=\"margin-top: var(--bs-gutter-y); margin-right: 0px; margin-bottom: 0px; margin-left: 0px; padding-top: 0px; padding-right: calc(var(--bs-gutter-x) * .5); padding-bottom: 0px; padding-left: calc(var(--bs-gutter-x) * .5); font-family: &quot;Noto Sans&quot;, sans-serif; width: 1140px; max-width: 100%; font-size: 16px;\"><div class=\"quicktech-its-new\" style=\"margin: 0px; padding: 10px;\"><h3 style=\"margin-top: 0px; margin-bottom: 0.5rem; padding: 0px; font-family: &quot;Noto Sans&quot;, sans-serif; line-height: 1.2; font-size: 18px; color: rgb(33, 37, 41);\">IT\'S YOU BUT NEW</h3></div></div>', NULL, '2025-01-23 04:36:00');

-- --------------------------------------------------------

--
-- Table structure for table `attributes`
--

CREATE TABLE `attributes` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `slug` varchar(255) DEFAULT NULL,
  `product_id` bigint(20) UNSIGNED NOT NULL,
  `variant_id` bigint(20) UNSIGNED DEFAULT NULL,
  `attribute_name` varchar(255) DEFAULT NULL,
  `attribute_size` varchar(100) DEFAULT NULL,
  `attribute_qty` int(11) NOT NULL DEFAULT 0,
  `attribute_image` varchar(255) DEFAULT NULL,
  `attribute_id` int(255) DEFAULT NULL,
  `sold` int(11) NOT NULL DEFAULT 0,
  `last_stock` int(11) NOT NULL DEFAULT 0,
  `attribute_price` int(11) DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `attributes`
--

INSERT INTO `attributes` (`id`, `slug`, `product_id`, `variant_id`, `attribute_name`, `attribute_size`, `attribute_qty`, `attribute_image`, `attribute_id`, `sold`, `last_stock`, `attribute_price`, `created_at`, `updated_at`) VALUES
(13, NULL, 68, 7, 'M', NULL, 0, NULL, NULL, 0, 0, 50, '2024-09-18 04:35:51', '2024-09-18 04:35:51'),
(14, NULL, 68, 7, 'L', NULL, 0, NULL, NULL, 0, 0, 100, '2024-09-18 04:35:51', '2024-09-18 04:35:51'),
(15, NULL, 68, 7, 'XL', NULL, 0, NULL, NULL, 0, 0, 120, '2024-09-18 04:35:51', '2024-09-18 04:35:51'),
(16, NULL, 68, 8, 'Red', NULL, 0, NULL, NULL, 0, 0, 30, '2024-09-18 04:35:51', '2024-09-18 04:35:51'),
(17, NULL, 68, 8, 'White', NULL, 0, NULL, NULL, 0, 0, 60, '2024-09-18 04:35:51', '2024-09-18 04:35:51'),
(18, NULL, 68, 8, 'Black', NULL, 0, NULL, NULL, 0, 0, 90, '2024-09-18 04:35:51', '2024-09-18 04:35:51'),
(19, NULL, 68, 8, 'Light Gray', NULL, 0, NULL, NULL, 0, 0, 120, '2024-09-18 04:35:51', '2024-09-18 04:35:51'),
(20, NULL, 70, 9, 'red', NULL, 0, NULL, NULL, 0, 0, 500, '2024-10-10 09:39:27', '2024-10-10 09:39:27'),
(21, NULL, 70, 9, 'green', NULL, 0, NULL, NULL, 0, 0, 600, '2024-10-10 09:39:27', '2024-10-10 09:39:27'),
(22, NULL, 70, 9, 'white', NULL, 0, NULL, NULL, 0, 0, 1000, '2024-10-10 09:39:27', '2024-10-10 09:39:27'),
(23, NULL, 74, 10, 'Red', NULL, 0, NULL, NULL, 0, 0, 20000, '2024-11-20 07:22:16', '2024-11-20 07:22:16'),
(52, NULL, 77, 14, 'M', NULL, 0, NULL, NULL, 0, 0, 300, '2024-11-30 09:44:34', '2024-11-30 09:44:34'),
(56, NULL, 78, 15, 'S', NULL, 0, NULL, NULL, 0, 0, 500, '2025-01-22 08:48:12', '2025-01-22 08:48:12'),
(57, NULL, 78, 15, 'XL', NULL, 0, NULL, NULL, 0, 0, 600, '2025-01-22 08:48:12', '2025-01-22 08:48:12'),
(58, NULL, 76, 16, 'ad', NULL, 0, NULL, NULL, 0, 0, 0, '2025-01-22 09:16:11', '2025-01-22 09:16:11'),
(59, NULL, 79, 17, 'dsc', NULL, 0, NULL, NULL, 0, 0, 0, '2025-01-22 09:34:03', '2025-01-22 09:34:03'),
(60, NULL, 78, 18, 'Red', NULL, 0, NULL, NULL, 0, 0, 500, '2025-02-04 10:33:39', '2025-02-04 10:33:39'),
(61, NULL, 78, 18, 'Green', NULL, 0, NULL, NULL, 0, 0, 500, '2025-02-04 10:33:39', '2025-02-04 10:33:39'),
(62, NULL, 78, 18, 'Blue', NULL, 0, NULL, NULL, 0, 0, 500, '2025-02-04 10:33:39', '2025-02-04 10:33:39'),
(63, NULL, 92, 31, 'Red', NULL, 5, NULL, NULL, 0, 0, 0, '2025-02-05 04:49:00', '2025-02-05 04:49:00'),
(64, NULL, 92, 31, 'Green', NULL, 5, NULL, NULL, 0, 0, 0, '2025-02-05 04:49:00', '2025-02-05 04:49:00'),
(65, NULL, 92, 31, 'Blue', NULL, 5, NULL, NULL, 0, 0, 0, '2025-02-05 04:49:00', '2025-02-05 04:49:00'),
(66, NULL, 92, 32, 'S', NULL, 5, NULL, NULL, 0, 0, 0, '2025-02-05 04:49:00', '2025-02-05 04:49:00'),
(67, NULL, 92, 32, 'M', NULL, 5, NULL, NULL, 0, 0, 0, '2025-02-05 04:49:00', '2025-02-05 04:49:00'),
(68, NULL, 92, 32, 'L', NULL, 5, NULL, NULL, 0, 0, 0, '2025-02-05 04:49:00', '2025-02-05 04:49:00'),
(69, NULL, 95, 34, 'Red', NULL, 5, 'uploads/attributes/4ur4TGIzVFA9ya9q6JUy1WtkOjmYfvTeMh14p88F.webp', NULL, 0, 0, NULL, '2025-02-06 08:56:00', '2025-02-06 08:56:00'),
(70, NULL, 95, 34, 'Green', NULL, 5, 'uploads/attributes/w3rRvNuC40X7ikw4PVcXRjOa0y9QejeNfeTSocdC.jpg', NULL, 0, 0, NULL, '2025-02-06 08:56:00', '2025-02-06 08:56:00'),
(71, NULL, 95, 35, 'S', NULL, 5, 'uploads/attributes/zG93a8PVh3zhTH7iOesCl4U9lpUA53jxy1dXpGeQ.jpg', NULL, 0, 0, NULL, '2025-02-06 08:56:00', '2025-02-06 08:56:00'),
(72, NULL, 95, 35, 'M', NULL, 5, 'uploads/attributes/d0dK7hXSclYy63F5nJQQYsaYRytah9SohCPABMIO.jpg', NULL, 0, 0, NULL, '2025-02-06 08:56:00', '2025-02-06 08:56:00'),
(73, NULL, 96, 36, 'Red', NULL, 5, 'uploads/attributes/1738834109-pexels-anete-lusina-7256868-684x1024.jpg', NULL, 0, 0, NULL, '2025-02-06 09:28:29', '2025-02-06 09:28:29'),
(74, NULL, 96, 36, 'Green', NULL, 5, 'uploads/attributes/1738834109-pexels-anete-lusina-7256915-683x1024.jpg', NULL, 0, 0, NULL, '2025-02-06 09:28:29', '2025-02-06 09:28:29'),
(75, NULL, 96, 37, 'S', NULL, 5, 'uploads/attributes/1738834109-pexels-anete-lusina-7256868-684x1024.jpg', NULL, 0, 0, NULL, '2025-02-06 09:28:29', '2025-02-06 09:28:29'),
(76, NULL, 96, 37, 'M', NULL, 5, 'uploads/attributes/1738834109-pexels-michael-burrows-7147454-1024x683.jpg', NULL, 0, 0, NULL, '2025-02-06 09:28:29', '2025-02-06 09:28:29'),
(77, NULL, 97, 38, 'Red', NULL, 10, 'uploads/attributes/1739254095-a1.jpg', NULL, 0, 0, NULL, '2025-02-11 06:08:15', '2025-02-11 06:08:15'),
(78, NULL, 97, 38, 'Green', NULL, 10, 'uploads/attributes/1739254095-generator.png', NULL, 0, 0, NULL, '2025-02-11 06:08:15', '2025-02-11 06:08:15'),
(79, NULL, 97, 38, 'Blue', NULL, 10, 'uploads/attributes/1739254095-trans.jpg', NULL, 0, 0, NULL, '2025-02-11 06:08:15', '2025-02-11 06:08:15'),
(80, NULL, 97, 39, 'S', NULL, 10, 'uploads/attributes/1739254095-a1.jpg', NULL, 0, 0, NULL, '2025-02-11 06:08:15', '2025-02-11 06:08:15'),
(81, NULL, 97, 39, 'M', NULL, 10, 'uploads/attributes/1739254095-generator.png', NULL, 0, 0, NULL, '2025-02-11 06:08:15', '2025-02-11 06:08:15'),
(82, NULL, 97, 39, 'L', NULL, 10, 'uploads/attributes/1739254095-trans.jpg', NULL, 0, 0, NULL, '2025-02-11 06:08:15', '2025-02-11 06:08:15'),
(83, NULL, 98, 40, 'Red', 'M', 10, 'uploads/attributes/1739265530-info.png', NULL, 0, 0, NULL, '2025-02-11 09:18:50', '2025-02-11 09:18:50'),
(84, NULL, 98, 40, 'Green', 'L', 10, 'uploads/attributes/1739265530-mil1.png', NULL, 0, 0, NULL, '2025-02-11 09:18:50', '2025-02-11 09:18:50'),
(85, NULL, 98, 40, 'Blue', 'XL', 10, 'uploads/attributes/1739265530-generator.png', NULL, 0, 0, NULL, '2025-02-11 09:18:50', '2025-02-11 09:18:50'),
(86, NULL, 99, 41, 'Red', 'M', 5, 'uploads/attributes/1739676237-pexels-anete-lusina-7256915-683x1024.jpg', NULL, 0, 0, NULL, '2025-02-16 03:23:57', '2025-02-16 03:23:57'),
(87, NULL, 100, 42, 'Sky Blue', 'M', 5, 'uploads/attributes/1739676593-pexels-anete-lusina-7256915-683x1024.jpg', NULL, 0, 0, NULL, '2025-02-16 03:29:53', '2025-02-16 03:29:53'),
(88, NULL, 100, 42, 'Light Green', 'L', 5, 'uploads/attributes/1739676593-pexels-anete-lusina-7256924-1920x600.jpg', NULL, 0, 0, NULL, '2025-02-16 03:29:53', '2025-02-16 03:29:53'),
(89, NULL, 101, 43, 'Sky Blue', 'M', 5, 'uploads/attributes/1739678211-pexels-anete-lusina-7256868-684x1024.jpg', NULL, 0, 0, NULL, '2025-02-16 03:56:51', '2025-02-16 03:56:51'),
(90, NULL, 102, 44, 'Sky Blue', 'M', 5, 'uploads/attributes/1739678241-pexels-anete-lusina-7256868-684x1024.jpg', NULL, 0, 0, NULL, '2025-02-16 03:57:21', '2025-02-16 03:57:21'),
(91, NULL, 102, 44, 'Light Green', 'L', 5, 'uploads/attributes/1739678241-pexels-anete-lusina-7256915-683x1024.jpg', NULL, 0, 0, NULL, '2025-02-16 03:57:21', '2025-02-16 03:57:21'),
(98, NULL, 117, 57, 'Sky Blue', 'M', 5, NULL, NULL, 0, 0, NULL, '2025-02-16 04:44:49', '2025-02-16 04:44:49'),
(99, NULL, 117, 57, 'Light Blue', 'L', 5, NULL, NULL, 0, 0, NULL, '2025-02-16 04:44:49', '2025-02-16 04:44:49'),
(101, NULL, 119, 59, 'red', 'X', 100, NULL, NULL, 0, 0, NULL, '2025-02-16 08:39:15', '2025-02-16 08:39:15'),
(106, NULL, 124, 64, 'Red', 'X', 100, NULL, NULL, 0, 0, NULL, '2025-02-17 12:02:29', '2025-02-17 12:02:29'),
(107, NULL, 125, 65, 'Rookies Jeans co. - 1112', 'X', 100, 'uploads/attributes/1739678211-pexels-anete-lusina-7256868-684x1024.jpg', NULL, 0, 0, NULL, '2025-02-17 12:06:15', '2025-02-17 12:06:15'),
(108, NULL, 125, 65, 'Rookies Jeans co. - 1111', 'Y', 200, 'uploads/attributes/1739254095-generator.png', NULL, 0, 0, NULL, '2025-02-17 12:06:15', '2025-02-17 12:06:15'),
(109, NULL, 125, 65, 'Rookies Jeans co. - 1116', 'XL', 50, 'uploads/attributes/1739254095-trans.jpg', NULL, 0, 0, NULL, '2025-02-17 12:06:15', '2025-02-17 12:06:15'),
(110, NULL, 126, 66, 'Color', 'X', 100, NULL, NULL, 0, 0, NULL, '2025-02-18 03:28:10', '2025-02-18 03:28:10'),
(111, NULL, 142, 77, 'Rookies Jeans co. - 1112', 'XL', 100, NULL, NULL, 0, 0, NULL, '2025-02-18 06:26:54', '2025-02-18 06:26:54'),
(112, NULL, 143, 78, 'Rookies Jeans co. - 1112', 'X', 100, NULL, NULL, 0, 0, NULL, '2025-02-18 06:32:11', '2025-02-18 06:32:11'),
(113, NULL, 144, 79, 'Color', 'X', 100, NULL, NULL, 0, 0, NULL, '2025-02-18 06:38:15', '2025-02-18 06:38:15'),
(114, NULL, 145, 80, 'Rookies Jeans co. - 1112', 'X', 100, NULL, NULL, 0, 0, NULL, '2025-02-18 06:53:18', '2025-02-18 06:53:18'),
(115, NULL, 147, 81, 'Green', 'X', 100, 'uploads/attributes/1739862842-product_1738497511_7661.jpg', NULL, 0, 0, NULL, '2025-02-18 07:14:04', '2025-02-18 07:14:04'),
(116, NULL, 148, 82, 'Green', 'X', 100, 'uploads/attributes/1739862859-product_1738497511_7661.jpg', NULL, 0, 0, NULL, '2025-02-18 07:14:20', '2025-02-18 07:14:20'),
(117, NULL, 149, 83, 'Green', 'X', 100, 'uploads/attributes/1739862871-product_1738497511_7661.jpg', NULL, 0, 0, NULL, '2025-02-18 07:14:32', '2025-02-18 07:14:32'),
(118, NULL, 152, 86, 'Rookies Jeans co. - 1112', 'X', 100, '\"uploads\\/attributes\\/1739863661-product_1738497511_1273.jpg\"', NULL, 0, 0, NULL, '2025-02-18 07:27:43', '2025-02-18 07:27:43'),
(119, NULL, 153, 87, 'Red', 'X', 100, '\"uploads\\/attributes\\/1739863869-product_1738497511_1273.jpg\"', NULL, 0, 0, NULL, '2025-02-18 07:31:12', '2025-02-18 07:31:12'),
(120, NULL, 154, 88, 'Green', 'X', 100, '\"uploads\\/attributes\\/1739864120-product_1738497511_7661.jpg\"', NULL, 0, 0, NULL, '2025-02-18 07:35:21', '2025-02-18 07:35:21'),
(121, NULL, 156, 90, 'Rookies Jeans co. - 1112', 'X', 100, 'uploads/attributes/1739864416-product_1738497511_7661.jpg', NULL, 0, 0, NULL, '2025-02-18 07:40:17', '2025-02-18 07:40:17'),
(122, NULL, 157, 91, 'Green', 'X', 100, 'uploads/attributes/1739865378-product_1738497511_4891.jpg', NULL, 0, 0, NULL, '2025-02-18 07:56:21', '2025-02-18 07:56:21'),
(123, NULL, 158, 92, 'Green', 'X', 100, 'uploads/attributes/1739865611-product_1738497511_4891.jpg', NULL, 0, 0, NULL, '2025-02-18 08:00:13', '2025-02-18 08:00:13'),
(124, NULL, 158, 92, 'Red', 'Y', 100, 'uploads/attributes/1739865613-product_1738497511_1273.jpg', NULL, 0, 0, NULL, '2025-02-18 08:00:16', '2025-02-18 08:00:16'),
(125, NULL, 159, 93, 'Red', 'X', 100, '[]', NULL, 0, 0, NULL, '2025-02-18 08:07:23', '2025-02-18 08:07:23'),
(126, NULL, 160, 94, 'Green', 'X', 100, 'uploads/attributes/1739676237-pexels-anete-lusina-7256915-683x1024.jpg', NULL, 0, 0, NULL, '2025-02-18 08:11:26', '2025-02-18 08:11:26'),
(127, NULL, 161, 95, 'Green', 'X', 100, '[]', NULL, 0, 0, NULL, '2025-02-18 08:15:32', '2025-02-18 08:15:32'),
(128, NULL, 167, 101, 'Color', 'X', 100, '[\"uploads\\/attributes\\/1739867459-product_1738497511_1273.jpg\",\"uploads\\/attributes\\/1739867462-product_1738497511_4891.jpg\"]', NULL, 0, 0, NULL, '2025-02-18 08:31:04', '2025-02-18 08:31:04'),
(129, NULL, 168, 102, 'Green', 'X', 100, '[\"uploads\\/attributes\\/1739867702-product_1738497511_1273.jpg\",\"uploads\\/attributes\\/1739867705-product_1738497511_4891.jpg\"]', NULL, 0, 0, NULL, '2025-02-18 08:35:07', '2025-02-18 08:35:07'),
(130, NULL, 168, 102, 'Red', 'Y', 100, '[]', NULL, 0, 0, NULL, '2025-02-18 08:35:07', '2025-02-18 08:35:07'),
(131, NULL, 169, 103, 'Red', 'X', 100, '[\"uploads\\/attributes\\/1739867819-product_1738497511_1273.jpg\",\"uploads\\/attributes\\/1739867821-product_1738497511_4891.jpg\"]', NULL, 0, 0, NULL, '2025-02-18 08:37:03', '2025-02-18 08:37:03'),
(133, NULL, 171, 105, 'Red', 'X', 100, '[\"uploads\\/attributes\\/1739869751-product_1738497511_1273.jpg\",\"uploads\\/attributes\\/1739869753-product_1738497511_4891.jpg\"]', NULL, 0, 0, NULL, '2025-02-18 09:09:15', '2025-02-18 09:09:15'),
(134, NULL, 172, 106, 'Light blue', 'X', 100, '[\"uploads\\/attributes\\/1739870370-main_image_1738497511_1145.jpg\",\"uploads\\/attributes\\/1739870371-product_1738497512_1930.jpg\",\"uploads\\/attributes\\/1739870372-product_1738497512_4329.jpg\"]', NULL, 0, 0, NULL, '2025-02-18 09:19:35', '2025-02-18 09:19:35'),
(136, NULL, 173, 108, 'Green', 'XL', 100, '[\"uploads\\/attributes\\/1739870588-main_image_1738497511_1145.jpg\",\"uploads\\/attributes\\/1739870590-product_1738497512_1930.jpg\",\"uploads\\/attributes\\/1739870591-product_1738497512_4329.jpg\"]', NULL, 0, 0, NULL, '2025-02-18 09:23:14', '2025-02-18 09:23:14'),
(137, NULL, 173, 110, 'Red', 'X', 100, '[]', NULL, 0, 0, NULL, '2025-02-18 09:52:09', '2025-02-18 09:52:09'),
(138, NULL, 173, 111, 'Dark', 'XXL', 100, '[\"uploads\\/attributes\\/1739873455-main_image_1738497511_1145.jpg\",\"uploads\\/attributes\\/1739873456-product_1738497512_1930.jpg\",\"uploads\\/attributes\\/1739873457-product_1738497512_4329.jpg\"]', NULL, 0, 0, NULL, '2025-02-18 10:11:00', '2025-02-18 10:11:00'),
(139, NULL, 173, 112, 'Light blue', 'Y', 100, '[\"uploads\\/attributes\\/1739873742-main_image_1738992185_6461.jpg\",\"uploads\\/attributes\\/1739873743-product_1738992185_5686.jpg\",\"uploads\\/attributes\\/1739873745-product_1738992185_5970.jpg\"]', NULL, 0, 0, NULL, '2025-02-18 10:15:46', '2025-02-18 10:15:46'),
(140, NULL, 174, 113, 'Green', 'XL', 100, '[\"uploads\\/attributes\\/1739874510-main_image_1738992185_6461.jpg\",\"uploads\\/attributes\\/1739874511-product_1738992185_5686.jpg\",\"uploads\\/attributes\\/1739874513-product_1738992185_5970.jpg\"]', NULL, 0, 0, NULL, '2025-02-18 10:28:34', '2025-02-18 10:28:34'),
(141, NULL, 175, 114, 'Green', 'XL', 100, '[\"uploads\\/attributes\\/1739874813-product_1738497512_1930.jpg\",\"uploads\\/attributes\\/1739874814-product_1738497512_4329---copy.jpg\",\"uploads\\/attributes\\/1739874817-product_1738497512_4329.jpg\"]', NULL, 0, 0, NULL, '2025-02-18 10:33:39', '2025-02-18 10:33:39'),
(142, NULL, 175, 115, 'Jet Black', 'XXL', 100, '[\"uploads\\/attributes\\/1739874879-main_image_1738992185_6461.jpg\",\"uploads\\/attributes\\/1739874881-product_1738992185_5686.jpg\",\"uploads\\/attributes\\/1739874883-product_1738992185_5970.jpg\"]', NULL, 0, 0, NULL, '2025-02-18 10:34:44', '2025-02-18 10:34:44'),
(143, NULL, 176, 116, 'light blue', 'XL', 100, '[\"uploads\\/attributes\\/1739878087-product_1738497512_1930.jpg\",\"uploads\\/attributes\\/1739878088-product_1738497512_4329---copy.jpg\",\"uploads\\/attributes\\/1739878091-product_1738497512_4329.jpg\"]', NULL, 0, 0, NULL, '2025-02-18 11:28:13', '2025-02-18 11:28:13'),
(144, NULL, 176, 116, 'dark blue', 'X', 100, '[]', NULL, 0, 0, NULL, '2025-02-18 11:28:13', '2025-02-18 11:28:13'),
(145, 'poshak-multiple-product-145', 177, 117, 'light Blue', 'XL', 100, '[\"uploads\\/attributes\\/1739936459-main_image_1738497511_1145.jpg\",\"uploads\\/attributes\\/1739936460-product_1738497512_4329.jpg\"]', 0, 0, 0, NULL, '2025-02-19 03:41:03', '2025-02-19 03:41:03'),
(146, 'poshak-multiple-product-146', 177, 118, 'Deep Blue', 'XXL', 100, '[\"uploads\\/attributes\\/1739936520-main_image_1738992185_6461.jpg\",\"uploads\\/attributes\\/1739936522-product_1738992185_5686.jpg\",\"uploads\\/attributes\\/1739936524-product_1738992185_5970.jpg\"]', NULL, 0, 0, NULL, '2025-02-19 03:42:05', '2025-02-19 03:42:05'),
(147, 'poshak-multiple-product-147', 177, 119, 'Ash', 'M', 100, '[\"uploads\\/attributes\\/1739936757-product_1734782718_9688.jpg\",\"uploads\\/attributes\\/1739936759-product_1734782720_8549.jpg\",\"uploads\\/attributes\\/1739936760-product_1734782722_2317.jpg\"]', NULL, 0, 0, NULL, '2025-02-19 03:46:02', '2025-02-19 03:46:02'),
(149, NULL, 178, 122, 'ds', 'm', 2, '[\"uploads\\/attributes\\/1740026240-whatsapp-image-2025-02-18-at-12.52.08-pm.jpeg\"]', NULL, 0, 0, NULL, '2025-02-20 04:37:20', '2025-02-20 04:37:20'),
(150, NULL, 178, 123, 's', 'm', 1, '[\"uploads\\/attributes\\/1740026294-whatsapp-image-2025-02-18-at-12.43.07-pm.jpeg\"]', NULL, 0, 0, NULL, '2025-02-20 04:38:14', '2025-02-20 04:38:14'),
(151, NULL, 180, 124, 'we', 'd', 1, '[\"uploads\\/attributes\\/1740075136-white-hoodie-white-sweatshirt-hoodies-for-men-hoody-for-women-unisex-pullover-hoodie-for-women-men-hoodie-with-pullover_a2948858-3b97-49ad-9d75-503f411cf54c.1af6d69b770b382f25c0c46b5c3e9b72.webp\"]', NULL, 0, 0, NULL, '2025-02-20 18:12:16', '2025-02-20 18:12:16'),
(152, NULL, 180, 126, 'wed', 'wed', 223, '[]', NULL, 0, 0, NULL, '2025-02-20 18:12:16', '2025-02-20 18:12:16'),
(153, NULL, 180, 126, '232', '23', 32, '[]', NULL, 0, 0, NULL, '2025-02-20 18:12:16', '2025-02-20 18:12:16'),
(154, NULL, 180, 126, '23', '223', 23, '[]', NULL, 0, 0, NULL, '2025-02-20 18:12:16', '2025-02-20 18:12:16'),
(155, NULL, 181, 127, 'de', 'we', 2, '[\"uploads\\/attributes\\/1740075341-1.jpg\"]', NULL, 0, 0, NULL, '2025-02-20 18:15:41', '2025-02-20 18:15:41'),
(156, NULL, 181, 128, 'ewd', '23', 23, '[]', NULL, 0, 0, NULL, '2025-02-20 18:15:41', '2025-02-20 18:15:41'),
(157, NULL, 181, 128, '23', '23', 23, '[]', NULL, 0, 0, NULL, '2025-02-20 18:15:41', '2025-02-20 18:15:41'),
(158, NULL, 181, 129, 'wed', 'we', 32, '[]', NULL, 0, 0, NULL, '2025-02-20 18:15:41', '2025-02-20 18:15:41'),
(159, NULL, 181, 129, 'wdsdw', 'ewd', 23, '[]', NULL, 0, 0, NULL, '2025-02-20 18:15:41', '2025-02-20 18:15:41'),
(160, NULL, 181, 129, '23', 'edw', 23, '[]', NULL, 0, 0, NULL, '2025-02-20 18:15:41', '2025-02-20 18:15:41'),
(164, NULL, 183, 134, 'awd', 'asd', 12, '[\"uploads\\/attributes\\/1740075780-1.jpg\"]', NULL, 0, 0, NULL, '2025-02-20 18:23:00', '2025-02-20 18:23:00'),
(165, NULL, 183, 135, 'ads', 'asd', 21, '[]', NULL, 0, 0, NULL, '2025-02-20 18:23:00', '2025-02-20 18:23:00'),
(166, NULL, 183, 135, '23', 'qwe', 23, '[]', NULL, 0, 0, NULL, '2025-02-20 18:23:00', '2025-02-20 18:23:00'),
(167, NULL, 183, 136, 'asd', 'asd', 123, '[]', NULL, 0, 0, NULL, '2025-02-20 18:23:00', '2025-02-20 18:23:00'),
(168, NULL, 183, 136, '123', '123', 132, '[]', NULL, 0, 0, NULL, '2025-02-20 18:23:00', '2025-02-20 18:23:00'),
(169, NULL, 183, 136, '123', '123', 123, '[]', NULL, 0, 0, NULL, '2025-02-20 18:23:00', '2025-02-20 18:23:00'),
(170, NULL, 184, 137, 'wed', '12', 12, '[\"uploads\\/attributes\\/1740076340-1.jpg\"]', NULL, 0, 0, NULL, '2025-02-20 18:32:20', '2025-02-20 18:32:20'),
(171, NULL, 184, 138, 'ewqd', '12', 12, '[]', NULL, 0, 0, NULL, '2025-02-20 18:32:20', '2025-02-20 18:32:20'),
(172, NULL, 184, 138, 'wed', 'wed', 23, '[]', NULL, 0, 0, NULL, '2025-02-20 18:32:20', '2025-02-20 18:32:20'),
(173, NULL, 186, 140, 'sad', 'sad', 23, '[\"uploads\\/attributes\\/1740076478-3.jpg\"]', NULL, 0, 0, NULL, '2025-02-20 18:34:38', '2025-02-20 18:34:38'),
(174, NULL, 187, 141, '21', 'wq', 21, '[\"uploads\\/attributes\\/1740077385-2.jpg\"]', NULL, 0, 0, NULL, '2025-02-20 18:49:45', '2025-02-20 18:49:45'),
(175, NULL, 187, 142, '21', '13', 123, '[]', NULL, 0, 0, NULL, '2025-02-20 18:49:45', '2025-02-20 18:49:45'),
(176, NULL, 187, 142, 'ds', 'sad', 213, '[]', NULL, 0, 0, NULL, '2025-02-20 18:49:45', '2025-02-20 18:49:45'),
(177, NULL, 188, 143, 'qw', 'qw', 1, '[\"uploads\\/attributes\\/1740077489-11.avif\"]', NULL, 0, 0, NULL, '2025-02-20 18:51:29', '2025-02-20 18:51:29'),
(179, NULL, 188, 145, '12', '12', 12, '[\"uploads\\/attributes\\/1740077521-1.jpg\"]', NULL, 0, 0, NULL, '2025-02-20 18:52:01', '2025-02-20 18:52:01'),
(180, NULL, 188, 146, '12', '12', 123, '[\"uploads\\/attributes\\/1740077565-1.jpg\"]', NULL, 0, 0, NULL, '2025-02-20 18:52:45', '2025-02-20 18:52:45'),
(181, NULL, 188, 147, '213', '231', 21, '[\"uploads\\/attributes\\/1740077636-11.avif\"]', NULL, 0, 0, NULL, '2025-02-20 18:53:56', '2025-02-20 18:53:56'),
(182, NULL, 189, 148, 'asd', 'asd', 21, '[\"uploads\\/attributes\\/1740077726-2.jpg\"]', NULL, 0, 0, NULL, '2025-02-20 18:55:26', '2025-02-20 18:55:26'),
(183, NULL, 189, 149, 'asd', 'sad', 21, '[]', NULL, 0, 0, NULL, '2025-02-20 18:55:26', '2025-02-20 18:55:26'),
(184, NULL, 189, 149, 'sad', 'ssad', 234, '[]', NULL, 0, 0, NULL, '2025-02-20 18:55:26', '2025-02-20 18:55:26'),
(188, NULL, 190, 153, 'ASD', 'ASD', 1, '[\"uploads\\/attributes\\/1740078208-1.jpg\",\"uploads\\/attributes\\/1740078208-2.jpg\",\"uploads\\/attributes\\/1740078208-3.jpg\"]', NULL, 0, 0, NULL, '2025-02-20 19:03:28', '2025-02-20 19:03:28'),
(192, NULL, 190, 157, 'SAD', 'SAD', 21, '[\"uploads\\/attributes\\/1740078323-3.jpg\",\"uploads\\/attributes\\/1740078323-4.jpg\",\"uploads\\/attributes\\/1740078323-wp2993789-black-and-grey-hd-wallpapers.jpg\"]', NULL, 0, 0, NULL, '2025-02-20 19:05:23', '2025-02-20 19:05:23'),
(193, NULL, 191, 158, 'Black', '32', 20, '[\"uploads\\/attributes\\/1740244937-product_1733676721_7754.jpg\"]', NULL, 0, 0, NULL, '2025-02-22 23:22:17', '2025-02-22 23:22:17'),
(196, NULL, 192, 161, 'light Blue ', 'X', 86, '[\"uploads\\/attributes\\/1740282493-product_1738497512_1930.jpg\",\"uploads\\/attributes\\/1740282493-product_1738497512_4329---copy.jpg\",\"uploads\\/attributes\\/1740282493-product_1738497512_4329.jpg\"]', NULL, 0, 0, NULL, '2025-02-23 09:48:13', '2025-02-27 11:12:53'),
(197, NULL, 192, 162, 'Deep Blue', 'XXL', 91, '[\"uploads\\/attributes\\/1740282549-main_image_1738992185_6461.jpg\",\"uploads\\/attributes\\/1740282549-product_1738992185_5686.jpg\",\"uploads\\/attributes\\/1740282549-product_1738992185_5970.jpg\"]', NULL, 0, 0, NULL, '2025-02-23 09:49:09', '2025-02-27 11:20:10'),
(198, NULL, 195, 163, 'light Blue ', 'X', 97, '[\"uploads\\/attributes\\/1740384650-product_1733605707_6165.jpg\",\"uploads\\/attributes\\/1740384650-product_1733605708_6170.jpg\",\"uploads\\/attributes\\/1740384650-product_1733605709_4957.jpg\"]', NULL, 0, 0, NULL, '2025-02-24 14:10:50', '2025-02-26 11:12:02'),
(199, NULL, 195, 164, 'Jet Black', 'XXL', 100, '[\"uploads\\/attributes\\/1740384710-main_image_1733605712_2904.jpg\",\"uploads\\/attributes\\/1740384710-product_1733605713_8157.jpg\",\"uploads\\/attributes\\/1740384710-product_1733605713_9608.jpg\"]', NULL, 0, 0, NULL, '2025-02-24 14:11:50', '2025-02-24 14:11:50'),
(200, NULL, 195, 165, 'Deep Blue', 'M', 100, '[\"uploads\\/attributes\\/1740384758-main_image_1733605702_5511.jpg\",\"uploads\\/attributes\\/1740384758-product_1733605703_4780.jpg\",\"uploads\\/attributes\\/1740384758-product_1733605703_9726.jpg\"]', NULL, 0, 0, NULL, '2025-02-24 14:12:38', '2025-02-24 14:12:38'),
(201, NULL, 201, 171, 'asd', 'asd', 21, '[\"uploads\\/attributes\\/1740385319-11.webp\",\"uploads\\/attributes\\/1740385319-blog-right.webp\"]', NULL, 0, 0, NULL, '2025-02-24 14:21:59', '2025-02-24 14:21:59'),
(202, NULL, 203, 173, 'light Blue', 'X', 99, '[\"uploads\\/attributes\\/1740385963-main_image_1733570928_6371.jpg\",\"uploads\\/attributes\\/1740385963-product_1733570929_3662.jpg\",\"uploads\\/attributes\\/1740385963-product_1733570930_5082.jpg\"]', NULL, 0, 0, NULL, '2025-02-24 14:32:43', '2025-02-27 10:53:40'),
(203, NULL, 203, 174, 'Deep Blue', 'XXL', 98, '[\"uploads\\/attributes\\/1740386080-product_1733570426_3846.jpg\",\"uploads\\/attributes\\/1740386080-1740042066-product_1738497511_7661-(3).jpg\"]', NULL, 0, 0, NULL, '2025-02-24 14:34:40', '2025-02-27 07:08:49'),
(204, NULL, 203, 175, 'Jet Black', 'M', 100, '[\"uploads\\/attributes\\/1740386162-product_1733570926_9388.jpg\",\"uploads\\/attributes\\/1740386162-product_1733570927_4760.jpg\",\"uploads\\/attributes\\/1740386162-product_1733570928_6216-(1).jpg\"]', NULL, 0, 0, NULL, '2025-02-24 14:36:02', '2025-02-24 14:36:02'),
(205, NULL, 204, 176, 'Light Blue', 'M', 100, '[\"uploads\\/attributes\\/1740386410-product_1733676720_2297.jpg\",\"uploads\\/attributes\\/1740386410-product_1733676721_7754.jpg\",\"uploads\\/attributes\\/1740386410-product_1733676722_2736.jpg\"]', NULL, 0, 0, NULL, '2025-02-24 14:40:10', '2025-02-24 14:40:10'),
(206, NULL, 204, 177, 'Ash Black', 'XXL', 98, '[\"uploads\\/attributes\\/1740386522-product_1733676715_8932.jpg\",\"uploads\\/attributes\\/1740386522-product_1733676716_6771.jpg\",\"uploads\\/attributes\\/1740386522-product_1738497512_4329---copy.jpg\"]', NULL, 0, 0, NULL, '2025-02-24 14:42:02', '2025-02-27 07:08:49'),
(209, NULL, 206, 180, 'Solid Wash', 'XXL', 100, '[\"uploads\\/attributes\\/1740388009-product_1735713145_7811.jpg\",\"uploads\\/attributes\\/1740388009-product_1735713148_3270.jpg\",\"uploads\\/attributes\\/1740388009-product_1735713149_8471.jpg\",\"uploads\\/attributes\\/1740388009-product_1736238971_4029.jpg\"]', NULL, 0, 0, NULL, '2025-02-24 15:06:49', '2025-02-24 15:06:49'),
(212, NULL, 206, 183, 'Light Green', 'X', 100, '[\"uploads\\/attributes\\/1740388789-product_1735713140_1455.jpg\",\"uploads\\/attributes\\/1740388789-product_1735713141_5414.jpg\",\"uploads\\/attributes\\/1740388789-product_1735713142_5445.jpg\",\"uploads\\/attributes\\/1740388789-product_1735713143_9862.jpg\"]', NULL, 0, 0, NULL, '2025-02-24 15:19:49', '2025-02-24 15:19:49'),
(213, NULL, 206, 184, 'RED Green', 'M', 100, '[\"uploads\\/attributes\\/1740388910-product_1735713140_1455.jpg\",\"uploads\\/attributes\\/1740388910-product_1735713141_5414.jpg\",\"uploads\\/attributes\\/1740388910-product_1735713142_5445.jpg\",\"uploads\\/attributes\\/1740388910-product_1735713143_9862.jpg\"]', NULL, 0, 0, NULL, '2025-02-24 15:21:50', '2025-02-24 15:21:50'),
(214, NULL, 207, 185, 'Black Blue', 'XXL', 100, '[\"uploads\\/attributes\\/1740397257-product_1738040464_5311.jpg\",\"uploads\\/attributes\\/1740397257-product_1738040464_7231.jpg\",\"uploads\\/attributes\\/1740397257-product_1738040464_7288.jpg\"]', NULL, 0, 0, NULL, '2025-02-24 11:40:57', '2025-02-24 11:40:57'),
(215, NULL, 208, 186, 'Black Blue', 'XXL', 100, '[\"uploads\\/attributes\\/1740397667-product_1738040464_5311.jpg\",\"uploads\\/attributes\\/1740397667-product_1738040464_7231.jpg\",\"uploads\\/attributes\\/1740397667-product_1738040464_7288.jpg\"]', NULL, 0, 0, NULL, '2025-02-24 11:47:47', '2025-02-24 11:47:47'),
(216, NULL, 209, 187, 'Black Blue', 'XXL', 97, '[\"uploads\\/attributes\\/1740397950-product_1738040464_5311.jpg\",\"uploads\\/attributes\\/1740397950-product_1738040464_7231.jpg\",\"uploads\\/attributes\\/1740397950-product_1738040464_7288.jpg\"]', NULL, 0, 0, NULL, '2025-02-24 11:52:30', '2025-02-26 10:48:34'),
(217, NULL, 209, 188, 'light Blue', 'X', 50, '[\"uploads\\/attributes\\/1740398257-product_1738074919_3326.jpg\",\"uploads\\/attributes\\/1740398257-product_1738074919_4098.jpg\",\"uploads\\/attributes\\/1740398257-product_1738074919_6100.jpg\"]', NULL, 0, 0, NULL, '2025-02-24 11:57:37', '2025-02-24 11:57:37'),
(218, NULL, 209, 187, 'Black', 'M', 50, '[\"uploads\\/attributes\\/1740398654-product_1738074919_2338.jpg\",\"uploads\\/attributes\\/1740398654-product_1738074919_3326.jpg\",\"uploads\\/attributes\\/1740398654-product_1738074919_4721.jpg\"]', NULL, 0, 0, NULL, '2025-02-24 12:04:14', '2025-02-24 12:04:14'),
(219, NULL, 206, 189, 'RED RED', 'MM', 100, '[\"uploads\\/attributes\\/1740398895-product_1738040464_7288.jpg\",\"uploads\\/attributes\\/1740398895-product_1738074919_2338.jpg\",\"uploads\\/attributes\\/1740398895-product_1738074919_4721.jpg\"]', NULL, 0, 0, NULL, '2025-02-24 12:08:15', '2025-02-24 12:08:15'),
(220, NULL, 210, 190, 'Khaki', 'XXL', 100, '[\"uploads\\/attributes\\/1740547791-product_1733922368_1861.jpg\",\"uploads\\/attributes\\/1740547791-product_1733922369_5415.jpg\",\"uploads\\/attributes\\/1740547792-product_1733922369_5619.jpg\"]', NULL, 0, 0, NULL, '2025-02-26 05:29:53', '2025-02-26 05:29:53'),
(221, NULL, 210, 191, 'Gray', 'X', 48, '[\"uploads\\/attributes\\/1740547857-product_1733922370_2182.jpg\",\"uploads\\/attributes\\/1740547858-thumbnail_1733922367_4486.jpg\"]', NULL, 0, 0, NULL, '2025-02-26 05:30:58', '2025-02-26 07:24:51'),
(222, NULL, 209, 192, 'Black Black', 'L', 100, '[\"uploads\\/attributes\\/1740650023-product_1734782718_9688-(1).jpg\",\"uploads\\/attributes\\/1740650023-product_1734782718_9688.jpg\",\"uploads\\/attributes\\/1740650023-product_1734782720_8549.jpg\"]', NULL, 0, 0, NULL, '2025-02-27 09:53:43', '2025-02-27 09:53:43'),
(223, NULL, 211, 193, 'red', 'xxl', 200, '[\"uploads\\/attributes\\/1740650192-main_image_1739701331_9829.jpg\",\"uploads\\/attributes\\/1740650192-cb917ff4367952a737f7c1ee30dda52a.jpg\"]', NULL, 0, 0, NULL, '2025-02-27 09:56:32', '2025-02-27 09:56:32'),
(227, NULL, 212, 197, 'blue', 'm', 200, '[\"uploads\\/attributes\\/1740652819-whatsapp-image-2025-02-09-at-3.04.42-pm.jpeg\"]', NULL, 0, 0, NULL, '2025-02-27 10:40:19', '2025-02-27 10:40:19'),
(228, NULL, 210, 190, 'Red', 'M', 100, '[\"uploads\\/attributes\\/1740653640-product_1734782718_9688.jpg\",\"uploads\\/attributes\\/1740653640-product_1734782720_8549.jpg\",\"uploads\\/attributes\\/1740653640-product_1734782722_2317.jpg\"]', NULL, 0, 0, NULL, '2025-02-27 10:54:00', '2025-02-27 10:54:00'),
(229, NULL, 213, 198, 'Green', 'XXL', 100, '[\"uploads\\/attributes\\/1740655834-product_1738962139_7685.jpg\",\"uploads\\/attributes\\/1740655834-product_1739701332_1739.jpg\",\"uploads\\/attributes\\/1740655834-product_1739701332_9314.jpg\"]', NULL, 0, 0, NULL, '2025-02-27 11:30:34', '2025-02-27 11:30:34'),
(230, NULL, 213, 199, 'Red', 'XL', 50, '[]', NULL, 0, 0, NULL, '2025-02-27 11:30:34', '2025-02-27 11:30:34'),
(231, NULL, 214, 200, 'Green', 'X', 100, '[\"uploads\\/attributes\\/1740657107-product_1739701331_8100.jpg\",\"uploads\\/attributes\\/1740657107-product_1739701332_1739.jpg\"]', NULL, 0, 0, NULL, '2025-02-27 11:51:47', '2025-02-27 11:51:47'),
(232, NULL, 214, 201, 'Red', 'XL', 99, '[\"uploads\\/attributes\\/1740657107-product_1738962139_5219.jpg\",\"uploads\\/attributes\\/1740657107-product_1738962139_6340.jpg\"]', NULL, 0, 0, NULL, '2025-02-27 11:51:47', '2025-02-27 12:15:58'),
(233, NULL, 214, 202, 'Light blue', 'M', 99, '[\"uploads\\/attributes\\/1740657799-main_image_1738497511_1145.jpg\",\"uploads\\/attributes\\/1740657799-product_1733570927_4760.jpg\"]', NULL, 0, 0, NULL, '2025-02-27 12:03:19', '2025-02-27 12:17:09'),
(234, NULL, 214, 203, 'Deep Blue', 'LL', 49, '[\"uploads\\/attributes\\/1740657799-product_1733676720_2297.jpg\",\"uploads\\/attributes\\/1740657799-product_1733676721_7754.jpg\"]', NULL, 0, 0, NULL, '2025-02-27 12:03:19', '2025-02-27 12:17:09'),
(235, NULL, 214, 204, 'Sky blue', 'YY', 100, '[\"uploads\\/attributes\\/1740658094-product_1733676722_2736.jpg\",\"uploads\\/attributes\\/1740658094-product_1734782718_9688.jpg\"]', NULL, 0, 0, NULL, '2025-02-27 12:08:14', '2025-02-27 12:08:14'),
(236, NULL, 214, 205, 'Sky Deep blue', 'YL', 100, '[\"uploads\\/attributes\\/1740658094-product_1733676721_7754.jpg\",\"uploads\\/attributes\\/1740658094-product_1738497512_1930.jpg\"]', NULL, 0, 0, NULL, '2025-02-27 12:08:14', '2025-02-27 12:08:14'),
(237, NULL, 214, 206, 'Sky Deep Deep blue', 'YLM', 50, '[\"uploads\\/attributes\\/1740658094-product_1738497512_4329---copy.jpg\",\"uploads\\/attributes\\/1740658094-product_1738992185_5970.jpg\"]', NULL, 0, 0, NULL, '2025-02-27 12:08:14', '2025-02-27 12:08:14'),
(238, NULL, 215, 207, 'Light', 'XXL', 92, '[\"uploads\\/attributes\\/1740659009-product_1733676720_2297.jpg\",\"uploads\\/attributes\\/1740659009-product_1733676721_7754.jpg\"]', NULL, 0, 0, NULL, '2025-02-27 12:23:29', '2025-02-27 12:34:01'),
(239, NULL, 215, 208, 'lIGTT', 'yy', 96, '[\"uploads\\/attributes\\/1740659009-product_1733676722_2736.jpg\",\"uploads\\/attributes\\/1740659009-product_1734782718_9688.jpg\"]', NULL, 0, 0, NULL, '2025-02-27 12:23:29', '2025-02-27 12:31:25'),
(240, NULL, 215, 209, 'lIGTTBBLUE', 'YLM', 45, '[\"uploads\\/attributes\\/1740659009-product_1733570927_4760.jpg\",\"uploads\\/attributes\\/1740659009-product_1733570928_6216-(1).jpg\"]', NULL, 0, 0, NULL, '2025-02-27 12:23:29', '2025-02-27 12:31:25'),
(255, NULL, 217, 224, 'Light Ash', '30', 9, '[\"uploads\\/attributes\\/1740894574-tommy-light-ash.jpg\"]', NULL, 0, 0, NULL, '2025-03-02 05:49:34', '2025-03-10 07:42:21'),
(256, NULL, 217, 225, 'Deep Ash', '32', 10, '[\"uploads\\/attributes\\/1740894574-img_1388.jpg\"]', NULL, 0, 0, NULL, '2025-03-02 05:49:34', '2025-03-02 05:49:34'),
(257, NULL, 217, 226, 'C', '34', 10, '[\"uploads\\/attributes\\/1740894717-img_1388.jpg\"]', NULL, 0, 0, NULL, '2025-03-02 05:51:57', '2025-03-02 05:51:57'),
(302, NULL, 218, 250, 'Black', '30', 20, '[\"uploads\\/attributes\\/1741251034-whatsapp-image-2025-02-09-at-3.04.24-pm.jpeg\"]', NULL, 0, 0, NULL, '2025-03-06 08:50:34', '2025-03-06 08:50:34'),
(303, NULL, 218, 251, 'Black', '32', 20, '[\"uploads\\/attributes\\/1741251034-whatsapp-image-2025-02-09-at-3.04.24-pm.jpeg\"]', NULL, 0, 0, NULL, '2025-03-06 08:50:34', '2025-03-06 08:50:34'),
(304, NULL, 219, 252, 'Yellow', 'XL', 50, '[\"uploads\\/attributes\\/1741251359-product_1733570927_4760.jpg\",\"uploads\\/attributes\\/1741251359-product_1733570928_6216-(1).jpg\"]', NULL, 0, 0, NULL, '2025-03-06 08:55:59', '2025-03-06 08:55:59'),
(305, NULL, 219, 252, '', '30', 52, '[]', NULL, 0, 0, NULL, '2025-03-06 08:55:59', '2025-03-06 09:31:33'),
(306, NULL, 219, 252, '', '32', 40, '[]', NULL, 0, 0, NULL, '2025-03-06 08:55:59', '2025-03-06 09:31:56'),
(307, NULL, 219, 253, 'Yellow Grey', '30', 50, '[\"uploads\\/attributes\\/1741251442-product_1733676715_8932.jpg\",\"uploads\\/attributes\\/1741251442-product_1733676716_6771.jpg\"]', NULL, 0, 0, NULL, '2025-03-06 08:57:22', '2025-03-06 09:32:13'),
(308, NULL, 219, 253, '', 'X', 40, '[]', NULL, 0, 0, NULL, '2025-03-06 08:57:22', '2025-03-06 08:57:22'),
(309, NULL, 219, 253, '', 'M', 50, '[]', NULL, 0, 0, NULL, '2025-03-06 08:57:22', '2025-03-06 08:57:22'),
(310, NULL, 218, 254, 'Black', '34', 20, '[\"uploads\\/attributes\\/1741252049-whatsapp-image-2025-02-09-at-3.04.24-pm.jpeg\"]', NULL, 0, 0, NULL, '2025-03-06 09:07:29', '2025-03-06 09:07:29'),
(311, NULL, 218, 254, '', '36', 20, '[]', NULL, 0, 0, NULL, '2025-03-06 09:07:29', '2025-03-06 09:07:29'),
(312, NULL, 218, 254, '', '38', 10, '[]', NULL, 0, 0, NULL, '2025-03-06 09:07:29', '2025-03-06 09:07:29'),
(315, NULL, 205, 257, 'Light BLUE', 'XL', 50, '[\"uploads\\/attributes\\/1741252914-product_1733570926_9388.jpg\",\"uploads\\/attributes\\/1741252914-product_1733570927_4760.jpg\"]', NULL, 0, 0, NULL, '2025-03-06 09:21:54', '2025-03-06 09:21:54'),
(316, NULL, 205, 257, '', 'YL', 51, '[]', NULL, 0, 0, NULL, '2025-03-06 09:21:54', '2025-03-09 09:38:44'),
(333, NULL, 205, 264, 'Deep BLUE', 'LL', 50, '[\"uploads\\/attributes\\/1741493692-product_1733676720_2297.jpg\",\"uploads\\/attributes\\/1741493692-product_1733676721_7754.jpg\"]', NULL, 0, 0, NULL, '2025-03-09 04:14:52', '2025-03-09 06:10:41'),
(335, NULL, 205, 265, 'Deep Blue', 'XXL', 50, '[\"uploads\\/attributes\\/1741494385-product_1738497512_4329---copy.jpg\",\"uploads\\/attributes\\/1741494385-product_1738497512_4329.jpg\"]', NULL, 0, 0, NULL, '2025-03-09 04:26:25', '2025-03-09 06:10:47'),
(336, NULL, 205, 265, '', 'LL', 50, '[]', NULL, 0, 0, NULL, '2025-03-09 04:26:25', '2025-03-09 04:26:25'),
(337, NULL, 205, 265, '', 'YL', 50, '[]', NULL, 0, 0, NULL, '2025-03-09 04:26:25', '2025-03-09 04:33:34'),
(338, NULL, 205, 266, 'New Blue', 'UU', 50, '[]', NULL, 0, 0, NULL, '2025-03-09 05:46:35', '2025-03-09 09:27:00'),
(340, NULL, 221, 268, 'Red', 'XL', 50, '[\"uploads\\/attributes\\/1741499530-product_1733676720_2297.jpg\",\"uploads\\/attributes\\/1741499530-product_1733676721_7754.jpg\"]', NULL, 0, 0, NULL, '2025-03-09 05:52:10', '2025-03-09 05:52:10'),
(341, NULL, 205, 269, 'Tane Blue', 'LL', 49, '[\"uploads\\/attributes\\/1741499817-product_1734782718_9688.jpg\",\"uploads\\/attributes\\/1741499817-product_1738497512_1930.jpg\"]', NULL, 0, 0, NULL, '2025-03-09 05:56:57', '2025-03-09 06:56:01'),
(342, NULL, 205, 269, '', 'KL', 50, '[]', NULL, 0, 0, NULL, '2025-03-09 05:56:57', '2025-03-09 05:56:57'),
(346, NULL, 222, 273, 'Deep Blue', '30', 50, '[\"uploads\\/attributes\\/1741503091-product_1737182204_2712-(1).jpg\"]', NULL, 0, 0, NULL, '2025-03-09 06:51:31', '2025-03-09 06:51:31'),
(347, NULL, 222, 273, '', '32', 50, '[]', NULL, 0, 0, NULL, '2025-03-09 06:51:31', '2025-03-09 08:41:29'),
(348, NULL, 222, 273, '', '36', 50, '[]', NULL, 0, 0, NULL, '2025-03-09 06:51:31', '2025-03-09 06:51:31'),
(349, NULL, 222, 273, '', '38', 50, '[]', NULL, 0, 0, NULL, '2025-03-09 06:51:31', '2025-03-09 06:51:31'),
(350, NULL, 222, 274, 'Medium Light', '32', 50, '[\"uploads\\/attributes\\/1741503220-product_1737182204_3787.jpg\"]', NULL, 0, 0, NULL, '2025-03-09 06:53:40', '2025-03-09 06:53:40'),
(351, NULL, 222, 274, '', '34', 50, '[]', NULL, 0, 0, NULL, '2025-03-09 06:53:40', '2025-03-09 06:53:40'),
(352, NULL, 222, 274, '', '36', 50, '[]', NULL, 0, 0, NULL, '2025-03-09 06:53:40', '2025-03-09 06:53:40'),
(354, NULL, 223, 276, 'dark Blue', '20', 50, '[\"uploads\\/attributes\\/1741505491-product_1733600433_3491.jpg\",\"uploads\\/attributes\\/1741505491-product_1733600434_8357.jpg\"]', NULL, 0, 0, NULL, '2025-03-09 07:31:31', '2025-03-09 07:31:31'),
(355, NULL, 223, 276, '', '21', 50, '[]', NULL, 0, 0, NULL, '2025-03-09 07:31:31', '2025-03-09 07:31:31'),
(356, NULL, 223, 276, '', '22', 50, '[]', NULL, 0, 0, NULL, '2025-03-09 07:31:31', '2025-03-09 07:31:31'),
(357, NULL, 223, 277, 'light pant', '30', 50, '[\"uploads\\/attributes\\/1741505534-product_1738962139_2010.jpg\",\"uploads\\/attributes\\/1741505534-product_1738962139_3629.jpg\"]', NULL, 0, 0, NULL, '2025-03-09 07:32:14', '2025-03-09 07:32:14'),
(358, NULL, 223, 277, '', '31', 50, '[]', NULL, 0, 0, NULL, '2025-03-09 07:32:14', '2025-03-09 07:32:14'),
(359, NULL, 223, 277, '', '32', 50, '[]', NULL, 0, 0, NULL, '2025-03-09 07:32:14', '2025-03-09 07:32:14'),
(360, NULL, 224, 278, 'Red', 'XL', 50, '[\"uploads\\/attributes\\/1741511201-product_1734782720_8549.jpg\",\"uploads\\/attributes\\/1741511201-product_1734782722_2317.jpg\"]', NULL, 0, 0, NULL, '2025-03-09 09:06:41', '2025-03-09 09:06:41'),
(361, NULL, 224, 279, 'Green', 'YL', 50, '[\"uploads\\/attributes\\/1741511275-product_1734782720_8549.jpg\",\"uploads\\/attributes\\/1741511275-product_1734782722_2317.jpg\"]', NULL, 0, 0, NULL, '2025-03-09 09:07:55', '2025-03-09 10:09:10'),
(362, NULL, 224, 279, '', 'Red', 50, '[]', NULL, 0, 0, NULL, '2025-03-09 09:07:55', '2025-03-09 09:07:55'),
(363, NULL, 224, 279, '', 'blue', 50, '[]', NULL, 0, 0, NULL, '2025-03-09 09:07:55', '2025-03-09 09:51:40'),
(364, NULL, 225, 280, 'deep blue', '40', 50, '[\"uploads\\/attributes\\/1741512072-product_1737182204_2712-(1).jpg\"]', NULL, 0, 0, NULL, '2025-03-09 09:21:12', '2025-03-09 09:21:12'),
(365, NULL, 225, 281, 'medium black', '41', 100, '[\"uploads\\/attributes\\/1741512072-product_1737182204_3787.jpg\"]', NULL, 0, 0, NULL, '2025-03-09 09:21:12', '2025-03-09 09:25:40'),
(366, NULL, 226, 282, 'BLACK', 'X', 50, '[\"uploads\\/attributes\\/1741529525-main_image_1740933518_4117.jpg\",\"uploads\\/attributes\\/1741529525-product_1740933518_1692.jpg\"]', NULL, 0, 0, NULL, '2025-03-09 14:12:05', '2025-03-09 14:12:05'),
(367, NULL, 228, 283, 'BLACK', 'X', 50, '[\"uploads\\/attributes\\/1741533547-product_1740933518_2561.jpg\",\"uploads\\/attributes\\/1741533547-product_1740933518_3932.jpg\"]', NULL, 0, 0, NULL, '2025-03-09 15:19:07', '2025-03-09 15:19:07'),
(368, NULL, 228, 284, 'RED', 'XL', 50, '[\"uploads\\/attributes\\/1741533547-product_1740933518_2561.jpg\",\"uploads\\/attributes\\/1741533547-product_1740933518_3932.jpg\"]', NULL, 0, 0, NULL, '2025-03-09 15:19:07', '2025-03-09 15:19:07'),
(369, NULL, 230, 285, 'RED', 'X', 50, '[\"uploads\\/attributes\\/1741533897-product_1740933518_2561.jpg\",\"uploads\\/attributes\\/1741533897-product_1740933518_3932.jpg\"]', NULL, 0, 0, NULL, '2025-03-09 15:24:57', '2025-03-09 15:24:57'),
(370, NULL, 230, 286, 'Black', 'XL', 50, '[\"uploads\\/attributes\\/1741533897-product_1740933518_7770.jpg\",\"uploads\\/attributes\\/1741533897-product_1740933589_4706.jpg\"]', NULL, 0, 0, NULL, '2025-03-09 15:24:57', '2025-03-09 15:24:57'),
(371, NULL, 231, 287, 'Black', 'XL', 50, '[\"uploads\\/attributes\\/1741534345-product_1740933518_7770.jpg\",\"uploads\\/attributes\\/1741534345-product_1740933589_4706.jpg\"]', NULL, 0, 0, NULL, '2025-03-09 15:32:25', '2025-03-09 15:32:25'),
(372, NULL, 231, 288, 'RED', 'X', 50, '[\"uploads\\/attributes\\/1741534345-product_1740933518_2561.jpg\",\"uploads\\/attributes\\/1741534345-product_1740933518_3932.jpg\"]', NULL, 0, 0, NULL, '2025-03-09 15:32:25', '2025-03-09 15:32:25'),
(373, NULL, 233, 289, 'Black', 'XL', 50, '[\"uploads\\/attributes\\/1741535659-product_1740933518_2561.jpg\",\"uploads\\/attributes\\/1741535659-product_1740933518_3932.jpg\"]', NULL, 0, 0, NULL, '2025-03-09 15:54:19', '2025-03-09 15:54:19'),
(374, NULL, 233, 289, '', 'M', 50, '[]', NULL, 0, 0, NULL, '2025-03-09 15:54:19', '2025-03-09 15:54:19'),
(375, NULL, 233, 289, '', 'MM', 50, '[]', NULL, 0, 0, NULL, '2025-03-09 15:54:19', '2025-03-09 15:54:19'),
(376, NULL, 233, 290, 'RED', 'X', 50, '[\"uploads\\/attributes\\/1741535659-product_1740933518_3932.jpg\",\"uploads\\/attributes\\/1741535659-product_1740933518_7770.jpg\"]', NULL, 0, 0, NULL, '2025-03-09 15:54:19', '2025-03-09 15:54:19'),
(377, NULL, 233, 290, '', 'X', 50, '[]', NULL, 0, 0, NULL, '2025-03-09 15:54:19', '2025-03-09 15:54:19'),
(378, NULL, 233, 290, '', 'kk', 50, '[]', NULL, 0, 0, NULL, '2025-03-09 15:54:19', '2025-03-09 15:54:19'),
(379, NULL, 234, 291, 'Black', 'XL', 50, '[\"uploads\\/attributes\\/1741535791-product_1740933518_1692.jpg\",\"uploads\\/attributes\\/1741535791-product_1740933518_2561.jpg\"]', NULL, 0, 0, NULL, '2025-03-09 15:56:31', '2025-03-10 03:24:36'),
(380, NULL, 234, 291, '', 'M', 50, '[]', NULL, 0, 0, NULL, '2025-03-09 15:56:31', '2025-03-10 03:24:31'),
(381, NULL, 234, 292, 'RED', 'X', 50, '[\"uploads\\/attributes\\/1741535791-product_1740933518_7770.jpg\",\"uploads\\/attributes\\/1741535791-product_1740933589_4706.jpg\"]', NULL, 0, 0, NULL, '2025-03-09 15:56:31', '2025-03-10 03:24:26'),
(382, NULL, 234, 292, '', 'TT', 50, '[]', NULL, 0, 0, NULL, '2025-03-09 15:56:31', '2025-03-09 15:56:31'),
(383, NULL, 235, 293, 'Balck', 'LL', 50, '[\"uploads\\/attributes\\/1741577948-product_1733600422_3223.jpg\",\"uploads\\/attributes\\/1741577948-product_1733600423_2995.jpg\"]', NULL, 0, 0, NULL, '2025-03-10 03:39:08', '2025-03-10 03:53:11'),
(384, NULL, 235, 293, '', 'YL', 50, '[]', NULL, 0, 0, NULL, '2025-03-10 03:39:08', '2025-03-10 03:39:08'),
(385, NULL, 235, 293, '', 'MM', 50, '[]', NULL, 0, 0, NULL, '2025-03-10 03:39:08', '2025-03-10 03:39:08'),
(386, NULL, 235, 294, 'DARK', 'XL', 50, '[\"uploads\\/attributes\\/1741578607-product_1738497511_1273.jpg\",\"uploads\\/attributes\\/1741578607-product_1738497511_4891.jpg\"]', NULL, 0, 0, NULL, '2025-03-10 03:50:07', '2025-03-10 03:50:07'),
(387, NULL, 235, 294, '', 'LL', 50, '[]', NULL, 0, 0, NULL, '2025-03-10 03:50:07', '2025-03-10 03:50:07'),
(388, NULL, 235, 295, 'Red', 'XL', 50, '[\"uploads\\/attributes\\/1741578681-product_1738497511_7661.jpg\"]', NULL, 0, 0, NULL, '2025-03-10 03:51:21', '2025-03-10 03:51:21'),
(389, NULL, 235, 295, '', 'LL', 50, '[]', NULL, 0, 0, NULL, '2025-03-10 03:51:21', '2025-03-10 03:51:21'),
(390, NULL, 235, 295, '', 'Y', 50, '[]', NULL, 0, 0, NULL, '2025-03-10 03:51:21', '2025-03-10 03:51:21'),
(391, NULL, 235, 296, 'GREEN', 'XXL', 50, '[\"uploads\\/attributes\\/1741578681-product_1738497511_4891.jpg\"]', NULL, 0, 0, NULL, '2025-03-10 03:51:21', '2025-03-10 03:51:21'),
(392, NULL, 235, 296, '', 'YLM', 50, '[]', NULL, 0, 0, NULL, '2025-03-10 03:51:21', '2025-03-10 03:51:21'),
(393, NULL, 236, 297, 'white', 'S', 97, '[\"uploads\\/attributes\\/1741579943-product_1737182204_2712-(1).jpg\"]', NULL, 0, 0, NULL, '2025-03-10 04:12:23', '2025-03-10 04:18:01'),
(394, NULL, 236, 297, '', 'M', 50, '[]', NULL, 0, 0, NULL, '2025-03-10 04:12:23', '2025-03-10 04:12:23'),
(395, NULL, 236, 297, '', 'L', 50, '[]', NULL, 0, 0, NULL, '2025-03-10 04:12:23', '2025-03-10 04:12:23'),
(396, NULL, 236, 298, 'Black', 'M', 47, '[\"uploads\\/attributes\\/1741579943-main_image_1737182204_3531.jpg\"]', NULL, 0, 0, NULL, '2025-03-10 04:12:23', '2025-03-10 04:18:01'),
(397, NULL, 236, 298, '', 'XL', 50, '[]', NULL, 0, 0, NULL, '2025-03-10 04:12:23', '2025-03-10 04:12:23'),
(398, NULL, 236, 298, '', 'XXL', 50, '[]', NULL, 0, 0, NULL, '2025-03-10 04:12:23', '2025-03-10 04:12:23'),
(399, NULL, 237, 299, 'Deep Ash', '32', 10, '[\"uploads\\/attributes\\/1741583568-tommy-deep-ash.jpg\"]', NULL, 0, 0, NULL, '2025-03-10 05:12:48', '2025-03-10 05:12:48'),
(400, NULL, 237, 299, '', '34', 10, '[]', NULL, 0, 0, NULL, '2025-03-10 05:12:48', '2025-03-10 05:12:48'),
(401, NULL, 237, 299, '', '36', 10, '[]', NULL, 0, 0, NULL, '2025-03-10 05:12:48', '2025-03-10 05:12:48'),
(402, NULL, 237, 299, '', '38', 10, '[]', NULL, 0, 0, NULL, '2025-03-10 05:12:48', '2025-03-10 05:12:48'),
(403, NULL, 237, 299, '', 'x', 10, '[]', NULL, 0, 0, NULL, '2025-03-10 05:12:48', '2025-03-10 05:12:48'),
(404, NULL, 216, 300, 'Black', '28', 19, '[\"uploads\\/attributes\\/1741597187-img_2793.jpg\"]', NULL, 0, 0, NULL, '2025-03-10 08:59:47', '2025-03-10 10:15:17'),
(405, NULL, 216, 300, '', '30', 16, '[]', NULL, 0, 0, NULL, '2025-03-10 08:59:47', '2025-03-11 08:09:03'),
(406, NULL, 216, 300, '', '32', 19, '[]', NULL, 0, 0, NULL, '2025-03-10 08:59:47', '2025-03-10 10:15:17'),
(407, NULL, 216, 300, '', '34', 20, '[]', NULL, 0, 0, NULL, '2025-03-10 08:59:47', '2025-03-10 09:48:15'),
(408, NULL, 216, 300, '', '36', 19, '[]', NULL, 0, 0, NULL, '2025-03-10 08:59:47', '2025-07-22 14:13:21'),
(409, NULL, 216, 300, '', '38', 19, '[]', NULL, 0, 0, NULL, '2025-03-10 08:59:47', '2025-06-19 07:51:49'),
(420, NULL, 239, 306, 'Gold Brown', 'Y', 50, '[\"uploads\\/attributes\\/1741676838-product_1738497511_4891.jpg\",\"uploads\\/attributes\\/1741676838-product_1738497511_7661.jpg\"]', NULL, 0, 0, NULL, '2025-03-11 07:07:18', '2025-03-11 07:07:18'),
(421, NULL, 239, 306, '', 'LL', 50, '[]', NULL, 0, 0, NULL, '2025-03-11 07:07:18', '2025-03-11 07:07:18'),
(427, NULL, 238, 308, 'Grey', '30', 2, '[\"uploads\\/attributes\\/1741677116-levis-grey-(2).jpg\"]', NULL, 0, 0, NULL, '2025-03-11 07:11:56', '2025-03-11 07:11:56'),
(428, NULL, 238, 308, '', '32', 8, '[]', NULL, 0, 0, NULL, '2025-03-11 07:11:56', '2025-03-11 07:11:56'),
(429, NULL, 238, 308, '', '34', 10, '[]', NULL, 0, 0, NULL, '2025-03-11 07:11:56', '2025-03-11 07:11:56'),
(434, NULL, 240, 311, 'Gold Brown', '21', 50, '[\"uploads\\/attributes\\/1741678679-main_image_1739701331_9829.jpg\"]', NULL, 0, 0, NULL, '2025-03-11 07:37:59', '2025-03-11 07:37:59'),
(435, NULL, 240, 311, '', '20', 50, '[]', NULL, 0, 0, NULL, '2025-03-11 07:37:59', '2025-03-11 07:37:59'),
(436, NULL, 241, 312, 'Gold Brown', '30', 50, '[\"uploads\\/attributes\\/1741678934-main_image_1739701331_9829-(1).jpg\",\"uploads\\/attributes\\/1741678934-main_image_1739701331_9829.jpg\"]', NULL, 0, 0, NULL, '2025-03-11 07:42:14', '2025-03-11 07:42:14'),
(437, NULL, 241, 312, '', '32', 47, '[]', NULL, 0, 0, NULL, '2025-03-11 07:42:14', '2025-03-11 08:02:39'),
(438, NULL, 242, 313, 'Solid Blue', '30', 2, '[\"uploads\\/attributes\\/1741679752-img_0902-(1).jpg\"]', NULL, 0, 0, NULL, '2025-03-11 07:55:52', '2025-03-11 07:55:52'),
(439, NULL, 242, 313, '', '32', 5, '[]', NULL, 0, 0, NULL, '2025-03-11 07:55:52', '2025-03-11 07:55:52'),
(440, NULL, 242, 313, '', '34', 5, '[]', NULL, 0, 0, NULL, '2025-03-11 07:55:52', '2025-03-11 07:55:52'),
(441, NULL, 242, 313, '', '36', 8, '[]', NULL, 0, 0, NULL, '2025-03-11 07:55:52', '2025-03-11 07:55:52'),
(442, NULL, 242, 313, '', '40', 1, '[]', NULL, 0, 0, NULL, '2025-03-11 07:55:52', '2025-03-11 07:55:52'),
(443, NULL, 243, 314, 'Deep Blue', 'XL', 50, '[\"uploads\\/attributes\\/1741685224-product_1738497511_1273.jpg\",\"uploads\\/attributes\\/1741685224-product_1738497511_4891.jpg\"]', NULL, 0, 0, NULL, '2025-03-11 09:27:04', '2025-03-11 09:27:04'),
(444, NULL, 243, 314, '', 'x', 50, '[]', NULL, 0, 0, NULL, '2025-03-11 09:27:04', '2025-03-11 09:27:04'),
(445, NULL, 244, 315, 'sdadsf', 'm', 23, '[\"uploads\\/attributes\\/1741686777-supervision.png\",\"uploads\\/attributes\\/1741686777-rocket.png\",\"uploads\\/attributes\\/1741686777-money.png\"]', NULL, 0, 0, NULL, '2025-03-11 09:52:57', '2025-03-11 09:52:57'),
(446, NULL, 244, 315, '', 'l', 2, '[]', NULL, 0, 0, NULL, '2025-03-11 09:52:57', '2025-03-11 09:52:57'),
(447, NULL, 245, 316, 'Navy Blue', '30', 5, '[\"uploads\\/attributes\\/1741687320-img_0882-compressed.jpg\"]', NULL, 0, 0, NULL, '2025-03-11 10:02:00', '2025-03-11 10:02:00'),
(448, NULL, 245, 316, '', '32', 1, '[]', NULL, 0, 0, NULL, '2025-03-11 10:02:00', '2025-03-11 10:02:00'),
(449, NULL, 245, 316, '', '34', 3, '[]', NULL, 0, 0, NULL, '2025-03-11 10:02:00', '2025-03-11 10:02:00'),
(450, NULL, 245, 316, '', '36', 5, '[]', NULL, 0, 0, NULL, '2025-03-11 10:02:00', '2025-03-11 10:02:00'),
(451, NULL, 245, 316, '', '38', 6, '[]', NULL, 0, 0, NULL, '2025-03-11 10:02:00', '2025-03-11 10:02:00'),
(452, NULL, 246, 317, 'Navy Blue', '30', 4, '[\"uploads\\/attributes\\/1741687710-img_0882-compressed.jpg\"]', NULL, 0, 0, NULL, '2025-03-11 10:08:30', '2025-10-13 09:08:53'),
(453, NULL, 246, 317, '', '32', 1, '[]', NULL, 0, 0, NULL, '2025-03-11 10:08:30', '2025-03-11 10:08:30'),
(454, NULL, 246, 317, '', '34', 3, '[]', NULL, 0, 0, NULL, '2025-03-11 10:08:30', '2025-03-11 10:08:30'),
(455, NULL, 246, 317, '', '36', 4, '[]', NULL, 0, 0, NULL, '2025-03-11 10:08:30', '2025-06-22 06:54:04'),
(456, NULL, 246, 317, '', '38', 6, '[]', NULL, 0, 0, NULL, '2025-03-11 10:08:30', '2025-03-11 10:08:30'),
(457, NULL, 247, 318, 'Solid Blue', '30', 2, '[\"uploads\\/attributes\\/1741688405-img_0902-(1).jpg\"]', NULL, 0, 0, NULL, '2025-03-11 10:20:05', '2025-03-11 10:20:05'),
(458, NULL, 247, 318, '', '32', 5, '[]', NULL, 0, 0, NULL, '2025-03-11 10:20:05', '2025-03-11 10:20:05'),
(459, NULL, 247, 318, '', '34', 5, '[]', NULL, 0, 0, NULL, '2025-03-11 10:20:05', '2025-03-11 10:20:05'),
(460, NULL, 247, 318, '', '36', 8, '[]', NULL, 0, 0, NULL, '2025-03-11 10:20:05', '2025-03-11 10:20:05'),
(461, NULL, 247, 318, '', '38', 0, '[]', NULL, 0, 0, NULL, '2025-03-11 10:20:05', '2025-03-11 10:20:05'),
(462, NULL, 247, 318, '', '40', 1, '[]', NULL, 0, 0, NULL, '2025-03-11 10:20:05', '2025-03-11 10:20:05'),
(463, NULL, 248, 319, 'Indigo Blue', '30', 1, '[\"uploads\\/attributes\\/1741688678-img_0896-(1).jpg\"]', NULL, 0, 0, NULL, '2025-03-11 10:24:38', '2025-03-11 10:24:38'),
(464, NULL, 248, 319, '', '32', 5, '[]', NULL, 0, 0, NULL, '2025-03-11 10:24:38', '2025-11-14 09:37:07'),
(465, NULL, 248, 319, '', '34', 8, '[]', NULL, 0, 0, NULL, '2025-03-11 10:24:38', '2025-03-11 10:24:38'),
(466, NULL, 248, 319, '', '36', 6, '[]', NULL, 0, 0, NULL, '2025-03-11 10:24:38', '2025-03-11 10:24:38'),
(467, NULL, 248, 319, '', '38', 5, '[]', NULL, 0, 0, NULL, '2025-03-11 10:24:39', '2025-03-11 10:24:39'),
(468, NULL, 248, 320, 'Solid Blue', '30', 2, '[\"uploads\\/attributes\\/1741688870-img_0902-(1).jpg\"]', NULL, 0, 0, NULL, '2025-03-11 10:27:50', '2025-03-11 10:27:50'),
(469, NULL, 248, 320, '', '32', 5, '[]', NULL, 0, 0, NULL, '2025-03-11 10:27:50', '2025-03-11 10:27:50'),
(470, NULL, 248, 320, '', '34', 5, '[]', NULL, 0, 0, NULL, '2025-03-11 10:27:51', '2025-03-11 10:27:51'),
(471, NULL, 248, 320, '', '36', 8, '[]', NULL, 0, 0, NULL, '2025-03-11 10:27:51', '2025-03-11 10:27:51'),
(472, NULL, 248, 320, '', '40', 1, '[]', NULL, 0, 0, NULL, '2025-03-11 10:27:51', '2025-03-11 10:27:51');
INSERT INTO `attributes` (`id`, `slug`, `product_id`, `variant_id`, `attribute_name`, `attribute_size`, `attribute_qty`, `attribute_image`, `attribute_id`, `sold`, `last_stock`, `attribute_price`, `created_at`, `updated_at`) VALUES
(473, NULL, 248, 321, 'Black', '30', 5, '[\"uploads\\/attributes\\/1741689406-levis-black---copy.jpg\"]', NULL, 0, 0, NULL, '2025-03-11 10:36:46', '2025-03-11 10:36:46'),
(474, NULL, 248, 321, '', '32', 5, '[]', NULL, 0, 0, NULL, '2025-03-11 10:36:46', '2025-03-11 10:36:46'),
(475, NULL, 248, 321, '', '34', 5, '[]', NULL, 0, 0, NULL, '2025-03-11 10:36:46', '2025-03-11 10:36:46'),
(476, NULL, 248, 321, '', '36', 5, '[]', NULL, 0, 0, NULL, '2025-03-11 10:36:46', '2025-03-11 10:36:46'),
(477, NULL, 248, 321, '', '38', 5, '[]', NULL, 0, 0, NULL, '2025-03-11 10:36:46', '2025-03-11 10:36:46'),
(478, NULL, 249, 322, 'White', 'L', 0, '[\"uploads\\/attributes\\/1741770983-product_1741731285_3668.jpg\"]', NULL, 0, 0, NULL, '2025-03-12 09:16:23', '2025-03-13 09:42:36'),
(479, NULL, 249, 322, '', 'M', 23, '[]', NULL, 0, 0, NULL, '2025-03-12 09:16:23', '2025-06-22 06:53:37'),
(480, NULL, 249, 322, '', 'XL', 30, '[]', NULL, 0, 0, NULL, '2025-03-12 09:16:23', '2025-03-12 09:16:23'),
(481, NULL, 249, 322, '', 'XXL', 35, '[]', NULL, 0, 0, NULL, '2025-03-12 09:16:23', '2025-03-12 09:16:23'),
(482, NULL, 249, 323, 'Black', 'L', 20, '[\"uploads\\/attributes\\/1741770983-product_1741731285_1216.jpg\"]', NULL, 0, 0, NULL, '2025-03-12 09:16:23', '2025-03-12 09:16:23'),
(483, NULL, 249, 323, '', 'M', 25, '[]', NULL, 0, 0, NULL, '2025-03-12 09:16:23', '2025-03-12 09:16:23'),
(484, NULL, 249, 323, '', 'XL', 30, '[]', NULL, 0, 0, NULL, '2025-03-12 09:16:23', '2025-03-12 09:16:23'),
(485, NULL, 249, 323, '', 'XXL', 35, '[]', NULL, 0, 0, NULL, '2025-03-12 09:16:23', '2025-03-12 09:16:23'),
(486, NULL, 250, 324, 'Blue', '30', 5, '[\"uploads\\/attributes\\/1741858808-product_1737182204_2712-(1).jpg\"]', NULL, 0, 0, NULL, '2025-03-13 09:40:08', '2025-03-13 09:40:08'),
(487, NULL, 250, 324, '', '32', 5, '[]', NULL, 0, 0, NULL, '2025-03-13 09:40:08', '2025-03-13 09:40:08'),
(488, NULL, 250, 325, 'Red', '30', 5, '[\"uploads\\/attributes\\/1741858808-product_1737182204_2712-(1).jpg\",\"uploads\\/attributes\\/1741858808-product_1737182204_3787.jpg\"]', NULL, 0, 0, NULL, '2025-03-13 09:40:08', '2025-03-13 09:40:08'),
(489, NULL, 250, 325, '', '32', 5, '[]', NULL, 0, 0, NULL, '2025-03-13 09:40:08', '2025-03-13 09:40:08'),
(490, NULL, 250, 326, 'White', '30', 5, '[\"uploads\\/attributes\\/1741858808-main_image_1737182204_3531.jpg\"]', NULL, 0, 0, NULL, '2025-03-13 09:40:08', '2025-03-13 09:40:08'),
(491, NULL, 250, 326, '', '32', 5, '[]', NULL, 0, 0, NULL, '2025-03-13 09:40:08', '2025-03-13 09:40:08'),
(492, NULL, 251, 327, 'blue', '28', 10, '[\"uploads\\/attributes\\/1752743220-download-(6).jpeg\"]', NULL, 0, 0, NULL, '2025-07-17 09:07:00', '2025-07-17 09:07:00'),
(493, NULL, 251, 327, '', '30', 20, '[]', NULL, 0, 0, NULL, '2025-07-17 09:07:00', '2025-07-17 09:07:00'),
(494, NULL, 251, 327, '', '32', 20, '[]', NULL, 0, 0, NULL, '2025-07-17 09:07:00', '2025-07-17 09:07:00'),
(495, NULL, 253, 329, 'Acid', '30', 4, '[\"uploads\\/attributes\\/1753624434-whatsapp-image-2025-07-21-at-06.08.00_1ee9903f.jpg\"]', NULL, 0, 0, NULL, '2025-07-27 13:53:54', '2025-07-27 13:53:54'),
(496, NULL, 253, 329, '', '32', 4, '[]', NULL, 0, 0, NULL, '2025-07-27 13:53:54', '2025-07-27 13:53:54'),
(497, NULL, 253, 329, '', '34', 4, '[]', NULL, 0, 0, NULL, '2025-07-27 13:53:54', '2025-07-27 13:53:54'),
(498, NULL, 253, 329, '', '36', 2, '[]', NULL, 0, 0, NULL, '2025-07-27 13:53:54', '2025-07-27 13:53:54'),
(499, NULL, 253, 329, '', '38', 2, '[]', NULL, 0, 0, NULL, '2025-07-27 13:53:54', '2025-07-27 13:53:54'),
(500, NULL, 254, 330, 'Mid Blue', '30', 2, '[\"uploads\\/attributes\\/1753624684-whatsapp-image-2025-07-21-at-06.08.02_35663514.jpg\"]', NULL, 0, 0, NULL, '2025-07-27 13:58:04', '2025-07-27 13:58:04'),
(501, NULL, 254, 330, '', '32', 4, '[]', NULL, 0, 0, NULL, '2025-07-27 13:58:04', '2025-07-27 13:58:04'),
(502, NULL, 254, 330, '', '34', 4, '[]', NULL, 0, 0, NULL, '2025-07-27 13:58:04', '2025-07-27 13:58:04'),
(503, NULL, 254, 330, '', '36', 2, '[]', NULL, 0, 0, NULL, '2025-07-27 13:58:04', '2025-07-27 13:58:04'),
(504, NULL, 254, 330, '', '38', 2, '[]', NULL, 0, 0, NULL, '2025-07-27 13:58:04', '2025-07-27 13:58:04'),
(505, NULL, 255, 331, 'Dark Ash', '30', 2, '[\"uploads\\/attributes\\/1753624867-whatsapp-image-2025-07-21-at-06.08.05_e0318e1c.jpg\"]', NULL, 0, 0, NULL, '2025-07-27 14:01:07', '2025-07-27 14:01:07'),
(506, NULL, 255, 331, '', '32', 4, '[]', NULL, 0, 0, NULL, '2025-07-27 14:01:07', '2025-07-27 14:01:07'),
(507, NULL, 255, 331, '', '34', 4, '[]', NULL, 0, 0, NULL, '2025-07-27 14:01:07', '2025-07-27 14:01:07'),
(508, NULL, 255, 331, '', '36', 2, '[]', NULL, 0, 0, NULL, '2025-07-27 14:01:07', '2025-07-27 14:01:07'),
(509, NULL, 255, 331, '', '38', 2, '[]', NULL, 0, 0, NULL, '2025-07-27 14:01:07', '2025-07-27 14:01:07'),
(510, NULL, 256, 333, 'Blue', '30', 6, '[\"uploads\\/attributes\\/1763280561-whatsapp-image-2025-11-16-at-12.49.51_d81d9103.jpg\"]', NULL, 0, 0, NULL, '2025-11-16 08:09:21', '2025-11-16 17:40:07'),
(511, NULL, 256, 333, '', '32', 11, '[]', NULL, 0, 0, NULL, '2025-11-16 08:09:21', '2025-11-18 09:07:22'),
(512, NULL, 256, 333, '', '34', 18, '[]', NULL, 0, 0, NULL, '2025-11-16 08:09:21', '2025-11-16 08:09:21'),
(513, NULL, 256, 333, '', '36', 10, '[]', NULL, 0, 0, NULL, '2025-11-16 08:09:21', '2025-11-16 17:40:45'),
(514, NULL, 256, 333, '', '38', 10, '[]', NULL, 0, 0, NULL, '2025-11-16 08:09:21', '2025-11-16 17:40:56'),
(515, NULL, 257, 334, 'Dusty Blue', '30', 6, '[\"uploads\\/attributes\\/1763309497-whatsapp-image-2025-11-16-at-12.49.53_a6de717b.jpg\"]', NULL, 0, 0, NULL, '2025-11-16 16:11:37', '2025-11-16 16:11:37'),
(516, NULL, 257, 334, '', '32', 14, '[]', NULL, 0, 0, NULL, '2025-11-16 16:11:37', '2025-11-16 16:11:37'),
(517, NULL, 257, 334, '', '34', 16, '[]', NULL, 0, 0, NULL, '2025-11-16 16:11:37', '2025-11-16 16:11:37'),
(518, NULL, 257, 334, '', '36', 11, '[]', NULL, 0, 0, NULL, '2025-11-16 16:11:37', '2025-11-16 16:11:37'),
(519, NULL, 257, 334, '', '38', 12, '[]', NULL, 0, 0, NULL, '2025-11-16 16:11:37', '2025-11-16 16:11:37'),
(520, NULL, 258, 335, 'Dark Ash', '30', 8, '[\"uploads\\/attributes\\/1763310116-whatsapp-image-2025-11-16-at-12.49.53_14c81fa0.jpg\"]', NULL, 0, 0, NULL, '2025-11-16 16:21:56', '2025-11-16 16:21:56'),
(521, NULL, 258, 335, '', '32', 11, '[]', NULL, 0, 0, NULL, '2025-11-16 16:21:56', '2025-11-16 16:21:56'),
(522, NULL, 258, 335, '', '34', 14, '[]', NULL, 0, 0, NULL, '2025-11-16 16:21:56', '2025-11-16 16:21:56'),
(523, NULL, 258, 335, '', '36', 10, '[]', NULL, 0, 0, NULL, '2025-11-16 16:21:56', '2025-11-16 16:21:56'),
(524, NULL, 258, 335, '', '38', 8, '[]', NULL, 0, 0, NULL, '2025-11-16 16:21:56', '2025-11-16 16:21:56'),
(525, NULL, 259, 336, 'Levi\'s Black', '30', 0, '[\"uploads\\/attributes\\/1763311111-whatsapp-image-2025-11-16-at-22.30.16_c0a6f61c.jpg\"]', NULL, 0, 0, NULL, '2025-11-16 16:38:31', '2025-11-16 16:38:31'),
(526, NULL, 259, 336, '', '32', 0, '[]', NULL, 0, 0, NULL, '2025-11-16 16:38:31', '2025-11-16 16:38:31'),
(527, NULL, 259, 336, '', '34', 7, '[]', NULL, 0, 0, NULL, '2025-11-16 16:38:31', '2025-11-24 17:39:41'),
(528, NULL, 259, 336, '', '36', 5, '[]', NULL, 0, 0, NULL, '2025-11-16 16:38:31', '2025-11-16 16:38:31'),
(529, NULL, 259, 336, '', '38', 6, '[]', NULL, 0, 0, NULL, '2025-11-16 16:38:31', '2025-11-24 17:39:57'),
(530, NULL, 260, 337, 'Dark Ash', '30', 0, '[\"uploads\\/attributes\\/1763313654-whatsapp-image-2025-11-16-at-23.02.16_b4fe1485.jpg\"]', NULL, 0, 0, NULL, '2025-11-16 17:20:54', '2025-11-16 17:20:54'),
(531, NULL, 260, 337, '', '32', 3, '[]', NULL, 0, 0, NULL, '2025-11-16 17:20:54', '2025-11-16 17:20:54'),
(532, NULL, 260, 337, '', '34', 5, '[]', NULL, 0, 0, NULL, '2025-11-16 17:20:54', '2025-11-16 17:20:54'),
(533, NULL, 260, 337, '', '36', 4, '[]', NULL, 0, 0, NULL, '2025-11-16 17:20:54', '2025-11-16 17:20:54'),
(534, NULL, 260, 337, '', '38', 1, '[]', NULL, 0, 0, NULL, '2025-11-16 17:20:54', '2025-11-16 17:20:54'),
(535, NULL, 261, 338, 'Light Wash', '30', 0, '[\"uploads\\/attributes\\/1763314121-whatsapp-image-2025-11-16-at-23.02.15_6f265a09.jpg\"]', NULL, 0, 0, NULL, '2025-11-16 17:28:41', '2025-11-16 17:28:41'),
(536, NULL, 261, 338, '', '32', 4, '[]', NULL, 0, 0, NULL, '2025-11-16 17:28:41', '2025-11-16 17:28:41'),
(537, NULL, 261, 338, '', '34', 7, '[]', NULL, 0, 0, NULL, '2025-11-16 17:28:41', '2025-11-16 17:28:41'),
(538, NULL, 261, 338, '', '36', 8, '[]', NULL, 0, 0, NULL, '2025-11-16 17:28:41', '2025-11-16 17:28:41'),
(539, NULL, 261, 338, '', '38', 5, '[]', NULL, 0, 0, NULL, '2025-11-16 17:28:41', '2025-11-16 17:28:41'),
(540, NULL, 262, 339, 'Blue', '30', 5, '[\"uploads\\/attributes\\/1763314391-whatsapp-image-2025-11-16-at-23.02.16_4ccf2b0e.jpg\"]', NULL, 0, 0, NULL, '2025-11-16 17:33:11', '2025-11-16 17:33:11'),
(541, NULL, 262, 339, '', '32', 4, '[]', NULL, 0, 0, NULL, '2025-11-16 17:33:11', '2025-11-16 17:33:11'),
(542, NULL, 262, 339, '', '34', 9, '[]', NULL, 0, 0, NULL, '2025-11-16 17:33:11', '2025-11-16 17:33:11'),
(543, NULL, 262, 339, '', '36', 8, '[]', NULL, 0, 0, NULL, '2025-11-16 17:33:11', '2025-11-16 17:33:11'),
(544, NULL, 262, 339, '', '28', 12, '[]', NULL, 0, 0, NULL, '2025-11-16 17:33:11', '2025-11-16 17:33:11'),
(545, NULL, 263, 340, 'Black', '30', 100, '[\"uploads\\/attributes\\/1763314752-whatsapp-image-2025-11-16-at-23.02.16_e8c62107.jpg\"]', NULL, 0, 0, NULL, '2025-11-16 17:39:12', '2025-11-25 10:39:58'),
(546, NULL, 263, 340, '', '32', 3, '[]', NULL, 0, 0, NULL, '2025-11-16 17:39:12', '2025-11-16 17:39:12'),
(547, NULL, 263, 340, '', '34', 7, '[]', NULL, 0, 0, NULL, '2025-11-16 17:39:12', '2025-11-16 17:39:12'),
(548, NULL, 263, 340, '', '36', 6, '[]', NULL, 0, 0, NULL, '2025-11-16 17:39:12', '2025-11-16 17:39:12'),
(549, NULL, 263, 340, '', '38', 5, '[]', NULL, 0, 0, NULL, '2025-11-16 17:39:13', '2025-11-16 17:39:13'),
(572, NULL, 267, 347, 'White', '30', 100, '[\"uploads\\/attributes\\/1764067491-1741689406-levis-black---copy.jpg\"]', NULL, 0, 0, NULL, '2025-11-25 10:44:53', '2025-11-25 10:44:53'),
(573, NULL, 267, 347, '', '31', 100, '[]', NULL, 0, 0, NULL, '2025-11-25 10:44:53', '2025-11-25 10:44:53'),
(574, NULL, 267, 348, 'Black', '32', 100, '[\"uploads\\/attributes\\/1764067587-product_1733605707_6165.jpg\"]', NULL, 0, 0, NULL, '2025-11-25 10:46:27', '2025-11-25 10:46:27'),
(581, NULL, 264, 352, 'Red', '30', 100, '[\"uploads\\/attributes\\/1764068198-product_1733605713_8157.jpg\"]', NULL, 0, 0, NULL, '2025-11-25 10:56:38', '2025-11-25 10:56:38'),
(582, NULL, 264, 352, '', '32', 100, '[]', NULL, 0, 0, NULL, '2025-11-25 10:56:38', '2025-11-25 10:56:38'),
(583, NULL, 264, 353, 'White', '30', 100, '[\"uploads\\/attributes\\/1764068310-product_1733605709_4957.jpg\"]', NULL, 0, 0, NULL, '2025-11-25 10:58:31', '2025-11-25 10:58:31'),
(584, NULL, 264, 353, '', '32', 100, '[]', NULL, 0, 0, NULL, '2025-11-25 10:58:31', '2025-11-25 10:58:31'),
(585, NULL, 264, 354, 'White', '30', 100, '[\"uploads\\/attributes\\/1764068367-product_1733570926_5058.jpg\"]', NULL, 0, 0, NULL, '2025-11-25 10:59:27', '2025-11-25 10:59:27'),
(586, NULL, 264, 354, '', '31', 100, '[]', NULL, 0, 0, NULL, '2025-11-25 10:59:27', '2025-11-25 10:59:27'),
(589, NULL, 266, 356, 'Black', '30', 100, '[\"uploads\\/attributes\\/1764068625-product_1733605707_6165.jpg\"]', NULL, 0, 0, NULL, '2025-11-25 11:03:46', '2025-11-25 11:03:46'),
(590, NULL, 266, 356, '', '32', 100, '[]', NULL, 0, 0, NULL, '2025-11-25 11:03:46', '2025-11-25 11:03:46'),
(591, NULL, 265, 357, 'Deep Blue', '30', 100, '[\"uploads\\/attributes\\/1764068702-product_1733605709_4957.jpg\"]', NULL, 0, 0, NULL, '2025-11-25 11:05:03', '2025-11-25 11:05:03'),
(592, NULL, 265, 357, '', '32', 100, '[]', NULL, 0, 0, NULL, '2025-11-25 11:05:03', '2025-11-25 11:05:03'),
(598, NULL, 268, 359, 'Dusty Blue', '30', 100, '[\"uploads\\/attributes\\/1764147135-product_1735713142_5445.jpg\"]', NULL, 0, 0, NULL, '2025-11-26 08:52:17', '2025-11-26 08:52:17'),
(599, NULL, 268, 359, '', '32', 19, '[]', NULL, 0, 0, NULL, '2025-11-26 08:52:17', '2025-11-26 08:52:17'),
(600, NULL, 269, 360, 'Dusty Blue', '30', 7, '[\"uploads\\/attributes\\/1764147610-levi\'s-dusty-blue.jpg\"]', NULL, 0, 0, NULL, '2025-11-26 09:00:10', '2025-12-10 08:29:01'),
(601, NULL, 269, 360, '', '32', 19, '[]', NULL, 0, 0, NULL, '2025-11-26 09:00:10', '2025-11-26 09:00:10'),
(602, NULL, 269, 360, '', '34', 15, '[]', NULL, 0, 0, NULL, '2025-11-26 09:00:10', '2026-03-03 13:05:09'),
(603, NULL, 269, 360, '', '36', 9, '[]', NULL, 0, 0, NULL, '2025-11-26 09:00:10', '2025-11-26 09:00:10'),
(604, NULL, 269, 360, '', '38', 12, '[]', NULL, 0, 0, NULL, '2025-11-26 09:00:10', '2025-11-26 09:00:10'),
(605, NULL, 270, 361, 'Deep Blue', '30', 6, '[\"uploads\\/attributes\\/1764227019-levi\'s-blue.jpg\"]', NULL, 0, 0, NULL, '2025-11-27 07:03:39', '2025-11-27 07:03:39'),
(606, NULL, 270, 361, '', '32', 15, '[]', NULL, 0, 0, NULL, '2025-11-27 07:03:39', '2025-11-27 07:03:39'),
(607, NULL, 270, 361, '', '34', 12, '[]', NULL, 0, 0, NULL, '2025-11-27 07:03:39', '2026-01-01 09:05:01'),
(608, NULL, 270, 361, '', '36', 9, '[]', NULL, 0, 0, NULL, '2025-11-27 07:03:39', '2025-11-27 07:03:39'),
(609, NULL, 270, 361, '', '38', 11, '[]', NULL, 0, 0, NULL, '2025-11-27 07:03:39', '2025-11-27 07:03:39'),
(610, NULL, 271, 362, 'Dark Ash', '30', 3, '[\"uploads\\/attributes\\/1764236359-levi\'s-dark-ash.jpg\"]', NULL, 0, 0, NULL, '2025-11-27 09:39:20', '2025-11-27 09:39:20'),
(611, NULL, 271, 362, '', '32', 12, '[]', NULL, 0, 0, NULL, '2025-11-27 09:39:20', '2025-11-27 09:39:20'),
(612, NULL, 271, 362, '', '34', 15, '[]', NULL, 0, 0, NULL, '2025-11-27 09:39:20', '2025-11-27 09:39:20'),
(613, NULL, 271, 362, '', '36', 16, '[]', NULL, 0, 0, NULL, '2025-11-27 09:39:20', '2025-11-27 09:39:20'),
(614, NULL, 271, 362, '', '38', 11, '[]', NULL, 0, 0, NULL, '2025-11-27 09:39:20', '2025-12-07 18:55:49'),
(615, NULL, 272, 363, 'Navy Blue', '30', 5, '[\"uploads\\/attributes\\/1764236705-levi\'s-navy-blue.jpg\"]', NULL, 0, 0, NULL, '2025-11-27 09:45:05', '2025-11-27 09:45:05'),
(616, NULL, 272, 363, '', '32', 1, '[]', NULL, 0, 0, NULL, '2025-11-27 09:45:05', '2025-11-27 09:45:05'),
(617, NULL, 272, 363, '', '34', 5, '[]', NULL, 0, 0, NULL, '2025-11-27 09:45:05', '2025-11-27 09:45:05'),
(618, NULL, 272, 363, '', '36', 0, '[]', NULL, 0, 0, NULL, '2025-11-27 09:45:05', '2025-11-27 09:45:05'),
(619, NULL, 272, 363, '', '38', 0, '[]', NULL, 0, 0, NULL, '2025-11-27 09:45:05', '2025-12-17 06:26:46'),
(620, NULL, 273, 364, 'Indigo Blue', '30', 7, '[\"uploads\\/attributes\\/1764237125-levi\'s-indigo-blue.jpg\"]', NULL, 0, 0, NULL, '2025-11-27 09:52:05', '2025-11-27 09:52:05'),
(621, NULL, 273, 364, '', '32', 0, '[]', NULL, 0, 0, NULL, '2025-11-27 09:52:05', '2025-11-27 09:52:05'),
(622, NULL, 273, 364, '', '34', 11, '[]', NULL, 0, 0, NULL, '2025-11-27 09:52:05', '2025-11-27 09:52:05'),
(623, NULL, 273, 364, '', '36', 0, '[]', NULL, 0, 0, NULL, '2025-11-27 09:52:05', '2025-11-27 09:52:05'),
(624, NULL, 273, 364, '', '38', 6, '[]', NULL, 0, 0, NULL, '2025-11-27 09:52:05', '2025-11-27 09:52:05'),
(625, NULL, 274, 365, 'Black Wash', '30', 0, '[\"uploads\\/attributes\\/1764237540-levi\'s-black-wash.jpg\"]', NULL, 0, 0, NULL, '2025-11-27 09:59:00', '2025-11-27 09:59:00'),
(626, NULL, 274, 365, '', '32', 0, '[]', NULL, 0, 0, NULL, '2025-11-27 09:59:00', '2025-11-27 09:59:00'),
(627, NULL, 274, 365, '', '34', 7, '[]', NULL, 0, 0, NULL, '2025-11-27 09:59:00', '2025-11-27 09:59:00'),
(628, NULL, 274, 365, '', '36', 5, '[]', NULL, 0, 0, NULL, '2025-11-27 09:59:00', '2025-11-27 09:59:00'),
(629, NULL, 274, 365, '', '38', 6, '[]', NULL, 0, 0, NULL, '2025-11-27 09:59:00', '2025-11-27 09:59:00'),
(630, NULL, 275, 366, 'Z Black', '30', 0, '[\"uploads\\/attributes\\/1764237981-levi\'s-z-black.jpg\"]', NULL, 0, 0, NULL, '2025-11-27 10:06:21', '2025-11-27 10:06:21'),
(631, NULL, 275, 366, '', '32', 0, '[]', NULL, 0, 0, NULL, '2025-11-27 10:06:21', '2025-11-27 10:06:21'),
(632, NULL, 275, 366, '', '34', 8, '[]', NULL, 0, 0, NULL, '2025-11-27 10:06:21', '2025-11-27 10:06:21'),
(633, NULL, 275, 366, '', '36', 10, '[]', NULL, 0, 0, NULL, '2025-11-27 10:06:21', '2025-11-27 10:06:21'),
(634, NULL, 275, 366, '', '38', 7, '[]', NULL, 0, 0, NULL, '2025-11-27 10:06:21', '2025-11-27 10:06:21'),
(635, NULL, 276, 367, 'Dark Ash', '30', 0, '[\"uploads\\/attributes\\/1764238724-th-dark-ash.jpg\"]', NULL, 0, 0, NULL, '2025-11-27 10:18:44', '2025-11-27 10:18:44'),
(636, NULL, 276, 367, '', '32', 3, '[]', NULL, 0, 0, NULL, '2025-11-27 10:18:44', '2025-11-27 10:18:44'),
(637, NULL, 276, 367, '', '34', 5, '[]', NULL, 0, 0, NULL, '2025-11-27 10:18:44', '2025-11-27 10:18:44'),
(638, NULL, 276, 367, '', '36', 1, '[]', NULL, 0, 0, NULL, '2025-11-27 10:18:44', '2025-11-27 10:18:44'),
(639, NULL, 276, 367, '', '38', 3, '[]', NULL, 0, 0, NULL, '2025-11-27 10:18:44', '2025-11-27 10:18:44'),
(640, NULL, 277, 368, 'Light Ash', '30', 0, '[\"uploads\\/attributes\\/1764239167-th-light-ash.jpg\"]', NULL, 0, 0, NULL, '2025-11-27 10:26:07', '2025-11-27 10:26:07'),
(641, NULL, 277, 368, '', '32', 5, '[]', NULL, 0, 0, NULL, '2025-11-27 10:26:07', '2025-11-27 10:26:07'),
(642, NULL, 277, 368, '', '34', 17, '[]', NULL, 0, 0, NULL, '2025-11-27 10:26:07', '2025-11-30 08:57:06'),
(643, NULL, 277, 368, '', '36', 11, '[]', NULL, 0, 0, NULL, '2025-11-27 10:26:07', '2025-11-27 10:26:07'),
(644, NULL, 277, 368, '', '38', 0, '[]', NULL, 0, 0, NULL, '2025-11-27 10:26:07', '2025-11-27 10:26:07'),
(645, NULL, 278, 369, 'Acid Wash', '30', 0, '[\"uploads\\/attributes\\/1764248611-levis-acid-blue.jpeg\"]', NULL, 0, 0, NULL, '2025-11-27 13:03:31', '2025-11-27 13:03:31'),
(646, NULL, 278, 369, '', '32', 0, '[]', NULL, 0, 0, NULL, '2025-11-27 13:03:31', '2025-11-27 13:03:31'),
(647, NULL, 278, 369, '', '34', 0, '[]', NULL, 0, 0, NULL, '2025-11-27 13:03:31', '2025-11-27 13:03:31'),
(648, NULL, 278, 369, '', '36', 9, '[]', NULL, 0, 0, NULL, '2025-11-27 13:03:31', '2025-11-27 13:03:31'),
(649, NULL, 278, 369, '', '38', 20, '[]', NULL, 0, 0, NULL, '2025-11-27 13:03:31', '2025-12-26 13:19:40'),
(650, NULL, 279, 370, 'Grey', '30', 2, '[\"uploads\\/attributes\\/1764252256-levi\'s-grey.jpeg\"]', NULL, 0, 0, NULL, '2025-11-27 14:04:16', '2025-11-27 14:04:16'),
(651, NULL, 279, 370, '', '32', 0, '[]', NULL, 0, 0, NULL, '2025-11-27 14:04:16', '2025-11-27 14:04:16'),
(652, NULL, 279, 370, '', '34', 11, '[]', NULL, 0, 0, NULL, '2025-11-27 14:04:16', '2025-11-27 14:04:16'),
(653, NULL, 279, 370, '', '36', 2, '[]', NULL, 0, 0, NULL, '2025-11-27 14:04:16', '2025-11-27 14:04:16'),
(654, NULL, 279, 370, '', '38', 10, '[]', NULL, 0, 0, NULL, '2025-11-27 14:04:16', '2025-11-27 14:04:16'),
(655, NULL, 280, 371, 'Grey Wash', '30', 2, '[\"uploads\\/attributes\\/1764253072-levi\'s-grey-wash.jpeg\"]', NULL, 0, 0, NULL, '2025-11-27 14:17:52', '2025-11-27 14:17:52'),
(656, NULL, 280, 371, '', '32', 6, '[]', NULL, 0, 0, NULL, '2025-11-27 14:17:52', '2025-11-27 14:17:52'),
(657, NULL, 280, 371, '', '34', 6, '[]', NULL, 0, 0, NULL, '2025-11-27 14:17:52', '2025-11-27 14:17:52'),
(658, NULL, 280, 371, '', '36', 0, '[]', NULL, 0, 0, NULL, '2025-11-27 14:17:52', '2025-11-27 14:17:52'),
(659, NULL, 280, 371, '', '38', 0, '[]', NULL, 0, 0, NULL, '2025-11-27 14:17:52', '2025-11-27 14:17:52'),
(660, NULL, 281, 372, 'Ash', '30', 0, '[\"uploads\\/attributes\\/1764253357-levi\'s-ash.jpeg\"]', NULL, 0, 0, NULL, '2025-11-27 14:22:37', '2025-11-27 14:22:37'),
(661, NULL, 281, 372, '', '32', 2, '[]', NULL, 0, 0, NULL, '2025-11-27 14:22:37', '2026-01-06 05:58:07'),
(662, NULL, 281, 372, '', '34', 3, '[]', NULL, 0, 0, NULL, '2025-11-27 14:22:37', '2025-11-27 14:22:37'),
(663, NULL, 281, 372, '', '36', 0, '[]', NULL, 0, 0, NULL, '2025-11-27 14:22:37', '2025-11-27 14:22:37'),
(664, NULL, 281, 372, '', '38', 5, '[]', NULL, 0, 0, NULL, '2025-11-27 14:22:37', '2025-11-27 14:22:37'),
(665, NULL, 282, 373, 'Z Black', '30', 0, '[\"uploads\\/attributes\\/1764253751-ae-z-black.jpg\"]', NULL, 0, 0, NULL, '2025-11-27 14:29:11', '2025-11-27 14:29:11'),
(666, NULL, 282, 373, '', '32', 0, '[]', NULL, 0, 0, NULL, '2025-11-27 14:29:11', '2025-11-27 14:29:11'),
(667, NULL, 282, 373, '', '34', 15, '[]', NULL, 0, 0, NULL, '2025-11-27 14:29:11', '2025-11-27 14:29:11'),
(668, NULL, 282, 373, '', '36', 3, '[]', NULL, 0, 0, NULL, '2025-11-27 14:29:11', '2025-11-27 14:29:11'),
(669, NULL, 282, 373, '', '38', 1, '[]', NULL, 0, 0, NULL, '2025-11-27 14:29:11', '2025-11-27 14:29:11'),
(670, NULL, 283, 374, 'Light Blue', '30', 0, '[\"uploads\\/attributes\\/1764254116-ae-light-blue.jpeg\"]', NULL, 0, 0, NULL, '2025-11-27 14:35:16', '2025-11-27 14:35:16'),
(671, NULL, 283, 374, '', '32', 2, '[]', NULL, 0, 0, NULL, '2025-11-27 14:35:16', '2025-11-27 14:35:16'),
(672, NULL, 283, 374, '', '34', 11, '[]', NULL, 0, 0, NULL, '2025-11-27 14:35:16', '2025-11-27 14:35:16'),
(673, NULL, 283, 374, '', '36', 4, '[]', NULL, 0, 0, NULL, '2025-11-27 14:35:16', '2025-11-27 14:35:16'),
(674, NULL, 283, 374, '', '38', 6, '[]', NULL, 0, 0, NULL, '2025-11-27 14:35:16', '2025-11-27 14:35:16'),
(675, NULL, 284, 375, 'Blue', '30', 0, '[\"uploads\\/attributes\\/1764301456-ae-blue.jpeg\"]', NULL, 0, 0, NULL, '2025-11-28 03:44:16', '2025-11-28 03:44:16'),
(676, NULL, 284, 375, '', '32', 0, '[]', NULL, 0, 0, NULL, '2025-11-28 03:44:16', '2025-11-28 03:44:16'),
(677, NULL, 284, 375, '', '34', 5, '[]', NULL, 0, 0, NULL, '2025-11-28 03:44:16', '2025-11-28 03:44:16'),
(678, NULL, 284, 375, '', '36', 6, '[]', NULL, 0, 0, NULL, '2025-11-28 03:44:16', '2025-11-28 03:44:16'),
(679, NULL, 284, 375, '', '37', 6, '[]', NULL, 0, 0, NULL, '2025-11-28 03:44:16', '2025-11-28 03:44:16'),
(680, NULL, 285, 376, 'Navy Blue', '30', 1, '[\"uploads\\/attributes\\/1764301735-ae-navy-blue.jpeg\"]', NULL, 0, 0, NULL, '2025-11-28 03:48:55', '2025-11-28 03:48:55'),
(681, NULL, 285, 376, '', '32', 2, '[]', NULL, 0, 0, NULL, '2025-11-28 03:48:55', '2025-11-28 03:48:55'),
(682, NULL, 285, 376, '', '34', 4, '[]', NULL, 0, 0, NULL, '2025-11-28 03:48:55', '2025-11-28 03:48:55'),
(683, NULL, 285, 376, '', '36', 4, '[]', NULL, 0, 0, NULL, '2025-11-28 03:48:55', '2025-11-28 03:48:55'),
(684, NULL, 285, 376, '', '38', 4, '[]', NULL, 0, 0, NULL, '2025-11-28 03:48:55', '2025-11-28 03:48:55'),
(685, NULL, 286, 377, 'Blue', '30', 6, '[\"uploads\\/attributes\\/1772546647-levis-blue.jpeg\"]', NULL, 0, 0, NULL, '2026-03-03 14:04:07', '2026-03-03 14:04:07'),
(686, NULL, 286, 377, '', '32', 13, '[]', NULL, 0, 0, NULL, '2026-03-03 14:04:07', '2026-03-03 14:04:07'),
(687, NULL, 286, 377, '', '34', 9, '[]', NULL, 0, 0, NULL, '2026-03-03 14:04:07', '2026-03-03 14:04:07'),
(688, NULL, 286, 377, '', '36', 5, '[]', NULL, 0, 0, NULL, '2026-03-03 14:04:07', '2026-03-03 14:04:07'),
(689, NULL, 286, 377, '', '38', 3, '[]', NULL, 0, 0, NULL, '2026-03-03 14:04:07', '2026-03-03 14:04:07'),
(690, NULL, 287, 378, 'Mid Blue', '30', 5, '[\"uploads\\/attributes\\/1772546969-levis-mid-blue.jpeg\"]', NULL, 0, 0, NULL, '2026-03-03 14:09:29', '2026-03-03 14:09:29'),
(691, NULL, 287, 378, '', '32', 13, '[]', NULL, 0, 0, NULL, '2026-03-03 14:09:29', '2026-03-03 14:09:29'),
(692, NULL, 287, 378, '', '34', 12, '[]', NULL, 0, 0, NULL, '2026-03-03 14:09:29', '2026-03-03 14:09:29'),
(693, NULL, 287, 378, '', '36', 7, '[]', NULL, 0, 0, NULL, '2026-03-03 14:09:29', '2026-03-03 14:09:29'),
(694, NULL, 287, 378, '', '28', 3, '[]', NULL, 0, 0, NULL, '2026-03-03 14:09:29', '2026-03-03 14:09:29'),
(695, NULL, 288, 379, 'Light Blue', '30', 7, '[\"uploads\\/attributes\\/1772547148-levis-light-blue.jpeg\"]', NULL, 0, 0, NULL, '2026-03-03 14:12:28', '2026-03-03 14:12:28'),
(696, NULL, 288, 379, '', '32', 12, '[]', NULL, 0, 0, NULL, '2026-03-03 14:12:28', '2026-03-03 14:12:28'),
(697, NULL, 288, 379, '', '34', 6, '[]', NULL, 0, 0, NULL, '2026-03-03 14:12:28', '2026-03-03 14:12:28'),
(698, NULL, 288, 379, '', '36', 5, '[]', NULL, 0, 0, NULL, '2026-03-03 14:12:28', '2026-03-03 14:12:28'),
(699, NULL, 288, 379, '', '38', 2, '[]', NULL, 0, 0, NULL, '2026-03-03 14:12:28', '2026-03-03 14:12:28');

-- --------------------------------------------------------

--
-- Table structure for table `attribute_image`
--

CREATE TABLE `attribute_image` (
  `id` int(11) NOT NULL,
  `attribute_id` int(11) NOT NULL,
  `image` varchar(255) DEFAULT NULL,
  `created_at` timestamp NOT NULL DEFAULT current_timestamp(),
  `updated_at` timestamp NOT NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=latin1 COLLATE=latin1_swedish_ci;

-- --------------------------------------------------------

--
-- Table structure for table `banners`
--

CREATE TABLE `banners` (
  `id` int(10) UNSIGNED NOT NULL,
  `category_id` int(11) NOT NULL,
  `image` varchar(255) NOT NULL,
  `link` varchar(255) NOT NULL,
  `status` tinyint(4) NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `banners`
--

INSERT INTO `banners` (`id`, `category_id`, `image`, `link`, `status`, `created_at`, `updated_at`) VALUES
(30, 3, 'uploads/category/1737605250-etsy-banner-size-1.webp', '#', 1, '2024-10-14 05:48:35', '2025-01-23 04:07:30'),
(32, 5, 'uploads/category/1737605186-etsy-banner-size-1.webp', '#', 1, '2024-10-14 06:00:03', '2025-01-23 04:06:26'),
(33, 4, 'uploads/category/1739185436-slider_image-2566611738571272.webp', '#', 1, '2024-11-04 05:31:10', '2025-02-10 11:03:57'),
(36, 1, 'uploads/banner/1741691539-poshak-life-style.webp', '#', 1, '2025-03-11 11:12:19', '2025-03-11 11:12:19'),
(37, 1, 'uploads/banner/1741691700-poshak-life-style-(4).webp', '#', 1, '2025-03-11 11:15:00', '2025-03-11 11:15:00');

-- --------------------------------------------------------

--
-- Table structure for table `banner_categories`
--

CREATE TABLE `banner_categories` (
  `id` int(10) UNSIGNED NOT NULL,
  `name` varchar(255) NOT NULL,
  `status` tinyint(4) NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `banner_categories`
--

INSERT INTO `banner_categories` (`id`, `name`, `status`, `created_at`, `updated_at`) VALUES
(1, 'Slider (1020x340)', 1, '2023-02-21 03:05:14', '2023-02-21 03:05:14'),
(2, 'Shop By Concern', 1, '2024-09-12 04:20:13', '2024-09-12 04:20:13'),
(3, 'Top Banner (Categories)', 1, '2024-10-14 05:46:12', '2024-10-14 05:57:22'),
(4, 'Top Banner (Offer Categories)', 1, '2024-10-14 05:57:54', '2024-10-14 05:58:08'),
(5, 'Top Banner (Brands)', 1, '2024-10-14 05:58:20', '2024-10-14 05:58:20');

-- --------------------------------------------------------

--
-- Table structure for table `billing_addresses`
--

CREATE TABLE `billing_addresses` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `name` varchar(255) NOT NULL,
  `phone` varchar(255) NOT NULL,
  `email` varchar(255) NOT NULL,
  `address` text NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `billing_addresses`
--

INSERT INTO `billing_addresses` (`id`, `name`, `phone`, `email`, `address`, `created_at`, `updated_at`) VALUES
(1, 'Md Akbar Hossain', '01776328578', 'user@gmail.com', '01776328578', NULL, '2025-02-11 11:34:49');

-- --------------------------------------------------------

--
-- Table structure for table `brands`
--

CREATE TABLE `brands` (
  `id` int(10) UNSIGNED NOT NULL,
  `name` varchar(255) NOT NULL,
  `slug` varchar(255) NOT NULL,
  `image` varchar(255) NOT NULL DEFAULT 'public/uploads/category/default.png',
  `status` tinyint(4) NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `brands`
--

INSERT INTO `brands` (`id`, `name`, `slug`, `image`, `status`, `created_at`, `updated_at`) VALUES
(42, 'American Eagle', 'american-eagle', 'uploads/brand/1740665534-img_1082.jpg', 1, '2025-02-22 23:03:11', '2025-02-27 14:12:16'),
(44, 'Tommy Hilfiger', 'tommy-hilfiger', 'uploads/brand/1740665505-img_1086.jpg', 1, '2025-02-22 23:04:42', '2025-02-27 14:11:47'),
(45, 'Levi\'s', 'levi\'s', 'uploads/brand/1740665622-img-20240213-wa0025.webp', 1, '2025-02-27 14:12:47', '2025-02-27 14:13:42'),
(46, 'Calvin Kelin', 'calvin-kelin', 'uploads/brand/1740665643-img_1083.jpg', 1, '2025-02-27 14:13:22', '2025-02-27 14:14:04'),
(47, 'Just Jeans', 'just-jeans', 'uploads/brand/1740665730-img-20240213-wa0021.webp', 1, '2025-02-27 14:15:30', '2025-02-27 14:15:30');

-- --------------------------------------------------------

--
-- Table structure for table `campaigns`
--

CREATE TABLE `campaigns` (
  `id` int(10) UNSIGNED NOT NULL,
  `name` varchar(255) NOT NULL,
  `slug` varchar(255) NOT NULL,
  `short_description` text NOT NULL,
  `description` text NOT NULL,
  `second_description` text DEFAULT NULL,
  `desc` longtext DEFAULT NULL,
  `video` text DEFAULT NULL,
  `review` text NOT NULL,
  `product_id` int(11) NOT NULL,
  `image_one` text DEFAULT NULL,
  `image_two` text DEFAULT NULL,
  `image_three` text DEFAULT NULL,
  `status` varchar(55) NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `campaign_reviews`
--

CREATE TABLE `campaign_reviews` (
  `id` int(10) UNSIGNED NOT NULL,
  `image` varchar(255) NOT NULL,
  `campaign_id` int(11) NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `campaign_reviews`
--

INSERT INTO `campaign_reviews` (`id`, `image`, `campaign_id`, `created_at`, `updated_at`) VALUES
(1, 'public/uploads/campaign/1692268570-review-one.png', 1, '2023-08-17 10:36:10', '2023-08-17 10:36:10'),
(2, 'public/uploads/campaign/1692268571-review-one.png', 1, '2023-08-17 10:36:11', '2023-08-17 10:36:11'),
(3, 'public/uploads/campaign/1692268571-review-one.png', 1, '2023-08-17 10:36:11', '2023-08-17 10:36:11'),
(4, 'public/uploads/campaign/1692268571-review-one.png', 1, '2023-08-17 10:36:11', '2023-08-17 10:36:11'),
(5, 'public/uploads/campaign/1692268571-review-one.png', 1, '2023-08-17 10:36:11', '2023-08-17 10:36:11'),
(9, 'public/uploads/campaign/1692268643-review-one.png', 1, '2023-08-17 10:37:23', '2023-08-17 10:37:23'),
(10, 'public/uploads/campaign/1692268643-review-one.png', 1, '2023-08-17 10:37:23', '2023-08-17 10:37:23'),
(11, 'public/uploads/campaign/1692268643-review-one.png', 1, '2023-08-17 10:37:23', '2023-08-17 10:37:23'),
(12, 'public/uploads/campaign/1692268644-review-one.png', 1, '2023-08-17 10:37:24', '2023-08-17 10:37:24'),
(14, 'public/uploads/campaign/1705550872-614brc0tunl.webp', 5, '2024-01-18 04:07:52', '2024-01-18 04:07:52'),
(15, 'public/uploads/campaign/1705673281-img_8232.png', 2, '2024-01-19 14:08:01', '2024-01-19 14:08:01'),
(16, 'public/uploads/campaign/1705673281-img_8301.png', 2, '2024-01-19 14:08:01', '2024-01-19 14:08:01'),
(17, 'public/uploads/campaign/1705673281-img_8300.png', 2, '2024-01-19 14:08:01', '2024-01-19 14:08:01'),
(18, 'public/uploads/campaign/1705831055-organic-food.jpg', 6, '2024-01-21 09:57:35', '2024-01-21 09:57:35'),
(19, 'public/uploads/campaign/1705831055-vegetables-and-fruits.png', 6, '2024-01-21 09:57:35', '2024-01-21 09:57:35'),
(20, 'public/uploads/campaign/1705831055-what-is-organic-food.jpg', 6, '2024-01-21 09:57:35', '2024-01-21 09:57:35'),
(21, 'public/uploads/campaign/1705902930-24.jpg', 7, '2024-01-22 05:55:30', '2024-01-22 05:55:30'),
(22, 'public/uploads/campaign/1705902930-23.jpg', 7, '2024-01-22 05:55:30', '2024-01-22 05:55:30'),
(23, 'public/uploads/campaign/1705902930-21.jpg', 7, '2024-01-22 05:55:30', '2024-01-22 05:55:30'),
(24, 'public/uploads/campaign/1705902930-22.jpg', 7, '2024-01-22 05:55:30', '2024-01-22 05:55:30'),
(25, 'public/uploads/campaign/1705902931-img_7777.heic', 7, '2024-01-22 05:55:31', '2024-01-22 05:55:31');

-- --------------------------------------------------------

--
-- Table structure for table `categories`
--

CREATE TABLE `categories` (
  `id` int(10) UNSIGNED NOT NULL,
  `name` varchar(255) NOT NULL,
  `slug` varchar(255) NOT NULL,
  `parent_id` int(11) NOT NULL DEFAULT 0,
  `image` varchar(255) DEFAULT 'public/uploads/category/default.png',
  `description` text DEFAULT NULL,
  `meta_description` text DEFAULT NULL,
  `front_view` int(11) DEFAULT NULL,
  `status` tinyint(4) NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `categories`
--

INSERT INTO `categories` (`id`, `name`, `slug`, `parent_id`, `image`, `description`, `meta_description`, `front_view`, `status`, `created_at`, `updated_at`) VALUES
(200, 'Tommy Hilfiger', 'tommy-hilfiger', 0, 'uploads/category/1741691884-img_1086.jpg', 'Tommy Hilfiger Jeans – Now Available at PoshakLive.com! 👖✨\r\n\r\n✔ Soft cotton stretch fabric for all-day comfort\r\n✔ 2% spandex for the perfect amount of flexibility\r\n✔ Available sizes: 30, 32, 34, 36, 38\r\n✔ Timeless style & premium quality with the signature Tommy Hilfiger touch\r\n\r\nUpgrade your denim collection today! 🛍️ #TommyHilfiger #DenimStyle #PoshakLive', 'Shop the latest Tommy Hilfiger jeans at PoshakLive.com! Premium quality, perfect fit, and timeless style. Elevate your denim collection today! 👖✨ #TommyHilfiger #DenimStyle\"', 1, 1, '2025-02-22 23:17:12', '2025-03-11 11:18:04'),
(201, 'American Eagle', 'american-eagle', 0, 'uploads/category/1741691834-img_1082.jpg', 'American Eagle Jeans – Effortless Style & Ultimate Comfort 👖✨\r\n\r\nDiscover the perfect fit with American Eagle jeans, designed for those who value comfort, quality, and style. Made from soft, stretchable denim, these jeans offer maximum flexibility and a comfortable feel for everyday wear. Whether you prefer a slim, skinny, straight, or relaxed fit, American Eagle delivers versatile designs that suit every style. Elevate your denim game with trendy washes, durable fabric, and a fit that moves with you.\r\n\r\nShop now and find your perfect pair at PoshakLive.com! 🛍️ #AmericanEagle #LiveYourDenim #PoshakStyle', 'Shop American Eagle jeans at PoshakLive.com! Soft stretch denim, perfect fit, and trendy styles for ultimate comfort. Find your perfect pair today! 👖✨ #AmericanEagle #DenimStyle', 1, 1, '2025-02-27 14:18:56', '2025-03-11 11:17:14'),
(202, 'Levi\'s', 'levis', 202, 'uploads/category/1741691796-img-20240213-wa0025.webp', 'Levi’s Jeans – Timeless Style & Perfect Fit 👖✨\r\nExperience iconic denim with Levi’s jeans, crafted for durability, comfort, and effortless style. Made from high-quality cotton with stretch fabric, these jeans offer a perfect fit that moves with you. Available in a variety of classic and modern styles, Levi’s jeans are designed for those who appreciate authenticity and lasting quality. Whether you choose a slim, straight, or relaxed fit, Levi’s delivers the ultimate denim experience.\r\n\r\nShop now at PoshakLive.com and own a piece of denim history! 🛍️ #Levis #DenimLegend #PoshakStyle', 'Levi’s Jeans – The Original Denim Revolution 👖🔥\r\nFor decades, Levi’s has set the standard in denim fashion. Designed with premium cotton and a hint of stretch, these jeans offer all-day comfort and durability. Whether you’re dressing up or keeping it casual, Levi’s jeans provide a classic fit with a modern edge. Available in various styles and washes, they are a must-have for every wardrobe.\r\n\r\nFind your perfect pair today at PoshakLive.com! 👖✨ #LevisDenim #IconicStyle #PoshakLive', 1, 1, '2025-02-27 14:21:34', '2026-03-06 14:09:00'),
(203, 'Calvin Kelin', 'calvin-kelin', 0, 'uploads/category/1741691987-img_1083.jpg', 'Calvin Klein Jeans – Modern Elegance, Ultimate Comfort 👖✨\r\nUpgrade your denim collection with Calvin Klein jeans, designed for a sleek, contemporary look with premium stretch denim for all-day comfort. Featuring soft cotton fabric with a perfect fit, these jeans offer a refined yet casual style that effortlessly blends fashion and function. Whether you prefer slim, straight, or relaxed fits, Calvin Klein jeans provide a tailored silhouette with a modern edge.\r\n\r\nShop now at PoshakLive.com and redefine your denim style! 🛍️ #CalvinKlein #EffortlessStyle #PoshakLive', 'Calvin Klein Jeans – Timeless Denim with a Modern Twist 👖🔥\r\nExperience the perfect balance of sophistication and comfort with Calvin Klein jeans. Crafted from high-quality cotton with a touch of stretch, these jeans offer a flattering fit that moves with you. Whether for a casual outing or a stylish night out, Calvin Klein delivers versatile denim with signature minimalist details and premium quality.\r\n\r\nFind your perfect pair today at PoshakLive.com! ✨ #CKJeans #DenimPerfection #PoshakStyle', 1, 1, '2025-02-27 14:23:09', '2025-03-11 11:19:47'),
(204, 'Category', 'category', 203, 'uploads/category/1741603064-product_1737539080_6757.webp', 'description', 'description', 0, 1, '2025-03-10 10:37:44', '2025-03-10 10:39:08'),
(209, 'Category', 'category', 200, 'uploads/category/1785150072-3.webp', 'dslfmff', 'lfkdhfjid', 0, 1, '2026-07-27 11:01:12', '2026-07-27 11:02:40'),
(210, 'Category', 'category', 201, 'uploads/category/1785151012-628138382_122258486498115266_696107895166112053_n.webp', '1', '1', 0, 1, '2026-07-27 11:11:41', '2026-07-27 11:16:52');

-- --------------------------------------------------------

--
-- Table structure for table `childcategories`
--

CREATE TABLE `childcategories` (
  `id` int(10) UNSIGNED NOT NULL,
  `category_id` bigint(20) UNSIGNED NOT NULL,
  `subcategory_id` bigint(20) UNSIGNED NOT NULL,
  `name` varchar(255) NOT NULL,
  `slug` varchar(255) NOT NULL,
  `status` tinyint(1) NOT NULL DEFAULT 0,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `colors`
--

CREATE TABLE `colors` (
  `id` int(10) UNSIGNED NOT NULL,
  `colorName` varchar(255) DEFAULT NULL,
  `color` varchar(255) DEFAULT NULL,
  `status` varchar(255) DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `colors`
--

INSERT INTO `colors` (`id`, `colorName`, `color`, `status`, `created_at`, `updated_at`) VALUES
(18, 'Red', '#ff0000', '1', '2024-11-20 07:14:54', '2024-11-20 07:14:54'),
(19, 'Green', '#04be1a', '1', '2025-02-05 04:33:42', '2025-02-05 04:33:42'),
(20, 'Blue', '#056bf0', '1', '2025-02-05 04:34:38', '2025-02-05 04:34:38'),
(21, 'Black', '#000000', '1', '2025-02-16 09:12:20', '2025-02-16 09:12:32'),
(22, 'Navy', '#cfcfcf', '1', '2025-11-16 07:15:32', '2025-11-16 07:15:32');

-- --------------------------------------------------------

--
-- Table structure for table `concerns`
--

CREATE TABLE `concerns` (
  `id` int(10) UNSIGNED NOT NULL,
  `image` varchar(255) NOT NULL,
  `link` varchar(255) NOT NULL,
  `status` tinyint(1) NOT NULL DEFAULT 0,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `concerns`
--

INSERT INTO `concerns` (`id`, `image`, `link`, `status`, `created_at`, `updated_at`) VALUES
(8, 'uploads/concern/1732792118-image_2024-11-28_170836062.webp', 'https://7lakesbeauty.com/category/acne-treatment', 0, '2024-11-28 11:05:57', '2025-01-23 04:08:22');

-- --------------------------------------------------------

--
-- Table structure for table `contacts`
--

CREATE TABLE `contacts` (
  `id` int(10) UNSIGNED NOT NULL,
  `hotline` varchar(50) DEFAULT NULL,
  `hotmail` varchar(50) DEFAULT NULL,
  `phone` varchar(50) NOT NULL,
  `email` varchar(50) NOT NULL,
  `address` varchar(255) NOT NULL,
  `maplink` varchar(255) DEFAULT NULL,
  `status` tinyint(4) NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `contacts`
--

INSERT INTO `contacts` (`id`, `hotline`, `hotmail`, `phone`, `email`, `address`, `maplink`, `status`, `created_at`, `updated_at`) VALUES
(1, '01922265742', 'example@gmail.com', '01922265742', 'mdsazidamin@gmail.com', 'Kolabagan, Joydebpur, Gazipur', NULL, 1, '2023-01-22 10:35:29', '2026-09-24 09:07:34');

-- --------------------------------------------------------

--
-- Table structure for table `couponcodes`
--

CREATE TABLE `couponcodes` (
  `id` int(10) UNSIGNED NOT NULL,
  `couponcode` varchar(191) NOT NULL,
  `expairdate` varchar(191) DEFAULT NULL,
  `offertype` tinyint(4) NOT NULL,
  `amount` varchar(191) NOT NULL,
  `buyammount` varchar(191) NOT NULL,
  `status` tinyint(4) NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `couponcodes`
--

INSERT INTO `couponcodes` (`id`, `couponcode`, `expairdate`, `offertype`, `amount`, `buyammount`, `status`, `created_at`, `updated_at`) VALUES
(1, 'SAVE3', '2025-12-31', 2, '30', '300', 0, '2022-03-26 18:04:52', '2024-11-27 10:39:33'),
(5, 'TEST_100', '2025-06-30', 2, '100', '200', 1, '2025-06-22 06:51:35', '2025-06-22 06:51:35');

-- --------------------------------------------------------

--
-- Table structure for table `coupon_useds`
--

CREATE TABLE `coupon_useds` (
  `id` int(10) UNSIGNED NOT NULL,
  `customerId` int(11) DEFAULT NULL,
  `couponcode` varchar(191) DEFAULT NULL,
  `usedate` varchar(191) DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `create_pages`
--

CREATE TABLE `create_pages` (
  `id` int(10) UNSIGNED NOT NULL,
  `name` varchar(255) NOT NULL,
  `slug` varchar(255) NOT NULL,
  `title` varchar(255) NOT NULL,
  `description` text NOT NULL,
  `status` tinyint(4) NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `create_pages`
--

INSERT INTO `create_pages` (`id`, `name`, `slug`, `title`, `description`, `status`, `created_at`, `updated_at`) VALUES
(1, 'Refund & Return Policy', 'refund-return-policy', 'Refund & Return Policy', '<p><strong>If you receive a product that is damaged in shipping, defective, or not the product you ordered, please return it to Poshak, and we\'ll arrange for a replacement. However, some conditions apply. Those are:</strong></p><h3><strong>RETURN POLICY</strong></h3><ul><li><strong>Order must be checked in front of the delivery person (Inside Dhaka).</strong></li><li>If any defect is found (damaged/defective/wrong product) after opening the parcel, inform the “Customer Relationship Management Department” (through hotline +8801700000) as soon as possible along with a picture/video proof.</li><li>We need a <strong>full-length video proof of opening the parcel package</strong> (outside Dhaka).</li><li>Used/swatched products will not be considered for exchange or refund.</li><li>The return policy will not be valid after the seal is broken or if the product does not suit you.</li><li>If the customer chooses or places an order by themselves and wants to return/change the product (except damaged products), the request will not be accepted.</li><li><strong>7 Days Easy Return:</strong> In any case, if the product is intact and you want to exchange it with another product, you can come to our physical showroom and exchange it with other products within 7 days after receiving the product.</li></ul><h3><strong>REFUND POLICY</strong></h3><p>Once we receive your returned product, it will be forwarded to the Product Packaging and Inspection Department. It will take 1-3 business days to verify the issue, and after verification, if it is found that the claim is valid, the product will be exchanged, or the money will be refunded.</p><p>If the claim does not match our return policy, <strong>Poshak</strong> will not be liable to exchange or refund the money.</p>', 1, '2023-02-24 22:30:39', '2025-01-23 04:23:54'),
(2, 'Privacy Policy', 'privacy-policy', 'Privacy Policy', '<p><strong>Who we are</strong><br>The terms \"we\", \"our\", and \"us\" used in this policy refer to <a rel=\"noopener\" target=\"_new\" href=\"https://www.poshak.com\">https://www.poshak.com</a>. We are committed to protecting the privacy of our customers. This privacy policy enables you to understand what information we may collect from you when you visit poshak.com and its subpages. It also clarifies how we use such information and the choices you have with respect to our use of this information.</p><p><strong>What personal data we collect and why we collect it</strong><br>When you visit <a rel=\"noopener\" target=\"_new\" href=\"https://www.poshak.com\">https://www.poshak.com</a> and its subpages, place an order, make a purchase, contact us, or participate in any activities we conduct, we collect your identifiable information, such as your name, email address, phone number, etc. We also maintain records of your history and interests to improve your shopping experience.</p><p><strong>Comments</strong><br>When visitors leave comments on the site, we collect the data shown in the comments form, as well as the visitor’s IP address and browser user agent string to help with spam detection.</p><p><strong>Cookies</strong><br>We use \"cookie\" technology that allows our <a rel=\"noopener\" target=\"_new\" href=\"https://www.poshak.com\">https://www.poshak.com</a> to recognize your browser, distinguish you from other customers, and enhance and personalize your online shopping experience. Cookies help us remember and process the items in your shopping cart, understand and save your preferences for future visits, and compile aggregate data about site traffic and site interaction so that we can improve our website design, products, services, and campaigns. In this case also, third parties are contractually prohibited from using your information of browsing history and product interest in any manner other than helping Poshak.</p><p>If you prefer, you can change the settings on your browser to prevent cookies from being stored. However, this may prevent you from taking full advantage of <a rel=\"noopener\" target=\"_new\" href=\"https://www.poshak.com\">https://www.poshak.com</a>.</p><p><strong>Embedded content from other websites</strong><br>Articles on this site may include embedded content (e.g., videos, images, articles, etc.). Embedded content from other websites behaves in the exact same way as if the visitor has visited the other website.</p><p>These websites may collect data about you, use cookies, embed additional third-party tracking, and monitor your interaction with that embedded content, including tracking your interaction with the embedded content if you have an account and are logged in to that website.</p><p><strong>Disclosure</strong><br>We may disclose your personal information if we are required by law to do so or if you violate our Terms of Service.</p><p><strong>How long we retain your data</strong><br>If you leave a comment, the comment and its metadata are retained indefinitely. This is so we can recognize and approve any follow-up comments automatically instead of holding them in a moderation queue.</p><p>For users that register on our website (if any), we also store the personal information they provide in their user profile. All users can see, edit, or delete their personal information at any time (except they cannot change their username). Website administrators can also see and edit that information.</p><p><strong>What rights you have over your data</strong><br>If you have an account on this site or have left comments, you can request to receive an exported file of the personal data we hold about you, including any data you have provided to us. You can also request that we erase any personal data we hold about you. This does not include any data we are obliged to keep for administrative, legal, or security purposes.</p><p><strong>Age Of Consent</strong><br>By using this site, you represent that you are at least the age of majority in your state or province of residence or that you are the age of majority in your state or province of residence and you have given us your consent to allow any of your minor dependents to use this site.</p><p><strong>Changes To This Privacy Policy</strong><br>We reserve the right to modify this privacy policy at any time, so please review it frequently. Changes and clarifications will take effect immediately upon their posting on the website. If we make material changes to this policy, we will notify you here that it has been updated, so that you are aware of what information we collect, how we use it, and under what circumstances, if any, we use and/or disclose it.</p><p>If our store is acquired or merged with another company, your information may be transferred to the new owners so that we may continue to sell products to you.</p><p><strong>Questions</strong><br>For any concerns regarding this policy, you can contact us via email at <a rel=\"noopener\">poshak@gmail.com</a>.</p>', 1, '2023-02-24 22:59:34', '2025-01-23 04:22:42'),
(3, 'Terms & Condition', 'terms-condition', 'Terms & Condition', 'Lorem Ipsum is simply dummy text of the printing and typesetting industry. Lorem Ipsum has been the industry\'s standard dummy text ever since the 1500s, when an unknown printer took a galley of type and scrambled it to make a type specimen book. It has survived not only five centuries, but also the leap into electronic typesetting, remaining essentially unchanged. It was popularised in the 1960s with the release of Letraset sheets containing Lorem Ipsum passages, and more recently with desktop publishing software like Aldus PageMaker including versions of Lorem Ipsum.', 1, '2023-02-24 23:01:40', '2023-03-17 11:18:11'),
(4, 'ABOUT US', 'about-us', 'ABOUT US', '<p>Hello and welcome to Zero Bazar., the place to find the best & every category of necessary products for every taste and occasions. We thoroughly check the quality of our goods, working only with reliable suppliers so that you only receive the best quality product.</p><p>We believe in high quality and exceptional customer service. But most importantly, we believe shopping is a right, not a luxury, so we strive to deliver the best products at the most affordable prices, and ship them to you regardless of where you are located in Bangladesh.</p><p>The interests of our customers are always top priority for us, so we hope you will enjoy our products as much as we enjoy making them available to you. Thank you</p><p><span style=\"background-color: var(--ct-card-bg); font-size: var(--ct-body-font-size); font-weight: var(--ct-body-font-weight); text-align: var(--ct-body-text-align);\">Zero Bazar</span><span style=\"background-color: var(--ct-card-bg); font-size: var(--ct-body-font-size); font-weight: var(--ct-body-font-weight); text-align: var(--ct-body-text-align);\"> </span>is a decent Bangladeshi online store which have a motive to serve their customer by serving with variety of products related to their lifestyle. <span style=\"background-color: var(--ct-card-bg); font-size: var(--ct-body-font-size); font-weight: var(--ct-body-font-weight); text-align: var(--ct-body-text-align);\">Being a regular customer of </span>Zero Bazar<span style=\"background-color: var(--ct-card-bg); font-size: var(--ct-body-font-size); font-weight: var(--ct-body-font-weight); text-align: var(--ct-body-text-align);\"> you can fully depend on us to find everything you need </span><span style=\"background-color: var(--ct-card-bg); font-size: var(--ct-body-font-size); font-weight: var(--ct-body-font-weight); text-align: var(--ct-body-text-align);\">in a cheap price for</span><span style=\"background-color: var(--ct-card-bg); font-size: var(--ct-body-font-size); font-weight: var(--ct-body-font-weight); text-align: var(--ct-body-text-align);\"> your daily life. </span></p><p><span style=\"background-color: var(--ct-card-bg); font-size: var(--ct-body-font-size); font-weight: var(--ct-body-font-weight); text-align: var(--ct-body-text-align);\">We have a very good supply chain to source products </span><span style=\"background-color: var(--ct-card-bg); font-size: var(--ct-body-font-size); font-weight: var(--ct-body-font-weight); text-align: var(--ct-body-text-align);\">from Bangladesh, China, Japan & Vietnam</span><span style=\"background-color: var(--ct-card-bg); font-size: var(--ct-body-font-size); font-weight: var(--ct-body-font-weight); text-align: var(--ct-body-text-align);\"> for our valuable customers. </span></p><p><span style=\"background-color: var(--ct-card-bg); font-size: var(--ct-body-font-size); font-weight: var(--ct-body-font-weight); text-align: var(--ct-body-text-align);\">Our support team is highly responsive and professional at customer\'s queries to serve them positively. The logistics partners of </span>Zero Bazar<span style=\"background-color: var(--ct-card-bg); font-size: var(--ct-body-font-size); font-weight: var(--ct-body-font-weight); text-align: var(--ct-body-text-align);\"> are committed to deliver product within Dhaka city by 24 hours & outside of Dhaka city by 72 hours from the ordering time. </span></p><p><span style=\"background-color: var(--ct-card-bg); font-size: var(--ct-body-font-size); font-weight: var(--ct-body-font-weight); text-align: var(--ct-body-text-align);\">Our return and refund policies are very customer friendly. We emphasize our customers & their family to be with us for their daily needs. Our goal is to serve globally with the manufactured product from South Asia region. Thank you for visiting us.</span></p>', 1, '2023-03-04 02:58:32', '2025-01-23 04:20:41'),
(5, 'FAQ', 'faq', 'FAQ', 'Lorem Ipsum is simply dummy text of the printing and typesetting industry. Lorem Ipsum has been the industry\'s standard dummy text ever since the 1500s, when an unknown printer took a galley of type and scrambled it to make a type specimen book. It has survived not only five centuries, but also the leap into electronic typesetting, remaining essentially unchanged. It was popularised in the 1960s with the release of Letraset sheets containing Lorem Ipsum passages, and more recently with desktop publishing software like Aldus PageMaker including versions of Lorem Ipsum.', 1, '2023-03-06 11:22:46', '2023-03-17 11:58:11'),
(6, 'KMC Eye Solution', 'kmc-eye-solution', 'Sunglass', '<div class=\"\" data-block=\"true\" data-editor=\"mtq0\" data-offset-key=\"63fnj-0-0\" style=\"margin: 0px; padding: 0px; border: 0px; color: rgb(33, 37, 41); font-family: Jost, sans-serif; background-color: rgb(243, 246, 244);\"><div class=\"_1mf _1mj\" data-offset-key=\"63fnj-0-0\" style=\"margin: 0px; padding: 0px; border: 0px;\"><span data-offset-key=\"63fnj-0-0\" style=\"margin: 0px; padding: 0px; border: 0px;\">High Premium Quality Eyeglass Anti Blue Cut Ray Protection Glass 😎🥰</span></div></div><div class=\"\" data-block=\"true\" data-editor=\"mtq0\" data-offset-key=\"3lc8r-0-0\" style=\"margin: 0px; padding: 0px; border: 0px; color: rgb(33, 37, 41); font-family: Jost, sans-serif; background-color: rgb(243, 246, 244);\"><div class=\"_1mf _1mj\" data-offset-key=\"3lc8r-0-0\" style=\"margin: 0px; padding: 0px; border: 0px;\"><span data-offset-key=\"3lc8r-0-0\" style=\"margin: 0px; padding: 0px; border: 0px;\">চোখ ভালো থাকতে চোখের সুরক্ষা নিশ্চিত করুন।</span></div></div><div class=\"\" data-block=\"true\" data-editor=\"mtq0\" data-offset-key=\"e3iq1-0-0\" style=\"margin: 0px; padding: 0px; border: 0px; color: rgb(33, 37, 41); font-family: Jost, sans-serif; background-color: rgb(243, 246, 244);\"><div class=\"_1mf _1mj\" data-offset-key=\"e3iq1-0-0\" style=\"margin: 0px; padding: 0px; border: 0px;\"><span data-offset-key=\"e3iq1-0-0\" style=\"margin: 0px; padding: 0px; border: 0px;\">👉Anti Blue Cut Ray Protection Glass দিয়ে সুরক্ষিত রাখুন আপনি আপনার চোখকে/</span></div></div><div class=\"\" data-block=\"true\" data-editor=\"mtq0\" data-offset-key=\"d46n-0-0\" style=\"margin: 0px; padding: 0px; border: 0px; color: rgb(33, 37, 41); font-family: Jost, sans-serif; background-color: rgb(243, 246, 244);\"><div class=\"_1mf _1mj\" data-offset-key=\"d46n-0-0\" style=\"margin: 0px; padding: 0px; border: 0px;\"><span data-offset-key=\"d46n-0-0\" style=\"margin: 0px; padding: 0px; border: 0px;\">মোবাইল কম্পিউটার ল্যাপটপ এর স্কীনের ক্ষতিকর Blue light থেকে কিভাবে আপনার চোখকে সুরক্ষিত রাখবেন❗️❓</span></div></div><div class=\"\" data-block=\"true\" data-editor=\"mtq0\" data-offset-key=\"59kbp-0-0\" style=\"margin: 0px; padding: 0px; border: 0px; color: rgb(33, 37, 41); font-family: Jost, sans-serif; background-color: rgb(243, 246, 244);\"><div class=\"_1mf _1mj\" data-offset-key=\"59kbp-0-0\" style=\"margin: 0px; padding: 0px; border: 0px;\"><span data-offset-key=\"59kbp-0-0\" style=\"margin: 0px; padding: 0px; border: 0px;\">⛔️ক্ষতিকর ব্লু-লাইট থেকে আপনার চোখকে সুরক্ষিত রাখতে ব্লু-কাট লেন্সের চশমার বিকল্প নেই, যা মোবাইল কম্পিউটার ল্যাপটপ এর স্কীনের ক্ষতিকর আলো থেকে আপনার চোখকে প্রটেকশন দিবে।</span></div></div><div class=\"\" data-block=\"true\" data-editor=\"mtq0\" data-offset-key=\"2tfve-0-0\" style=\"margin: 0px; padding: 0px; border: 0px; color: rgb(33, 37, 41); font-family: Jost, sans-serif; background-color: rgb(243, 246, 244);\"><div class=\"_1mf _1mj\" data-offset-key=\"2tfve-0-0\" style=\"margin: 0px; padding: 0px; border: 0px;\"><span data-offset-key=\"2tfve-0-0\" style=\"margin: 0px; padding: 0px; border: 0px;\">🛑 এই ক্ষতিকর ব্লু-লাইটের কারনে ১-২ বছরের মধ্যেই ধীরে ধীরে আপনার চোখের দৃষ্টি শক্তি কমতে থাকে।</span></div></div><div class=\"\" data-block=\"true\" data-editor=\"mtq0\" data-offset-key=\"2rhoa-0-0\" style=\"margin: 0px; padding: 0px; border: 0px; color: rgb(33, 37, 41); font-family: Jost, sans-serif; background-color: rgb(243, 246, 244);\"><div class=\"_1mf _1mj\" data-offset-key=\"2rhoa-0-0\" style=\"margin: 0px; padding: 0px; border: 0px;\"><span data-offset-key=\"2rhoa-0-0\" style=\"margin: 0px; padding: 0px; border: 0px;\">🛑 আর এই ব্লু-লাইটের কারনে সাধারণ যে সমস্যাগুলো দেখা দেয় তা হলোঃ-</span></div></div><div class=\"\" data-block=\"true\" data-editor=\"mtq0\" data-offset-key=\"e42jl-0-0\" style=\"margin: 0px; padding: 0px; border: 0px; color: rgb(33, 37, 41); font-family: Jost, sans-serif; background-color: rgb(243, 246, 244);\"><div class=\"_1mf _1mj\" data-offset-key=\"e42jl-0-0\" style=\"margin: 0px; padding: 0px; border: 0px;\"><span data-offset-key=\"e42jl-0-0\" style=\"margin: 0px; padding: 0px; border: 0px;\">❌মাথা ব্যথা।</span></div></div><div class=\"\" data-block=\"true\" data-editor=\"mtq0\" data-offset-key=\"akbqa-0-0\" style=\"margin: 0px; padding: 0px; border: 0px; color: rgb(33, 37, 41); font-family: Jost, sans-serif; background-color: rgb(243, 246, 244);\"><div class=\"_1mf _1mj\" data-offset-key=\"akbqa-0-0\" style=\"margin: 0px; padding: 0px; border: 0px;\"><span data-offset-key=\"akbqa-0-0\" style=\"margin: 0px; padding: 0px; border: 0px;\">❌চোখ জ্বালা করা।</span></div></div><div class=\"\" data-block=\"true\" data-editor=\"mtq0\" data-offset-key=\"7aqds-0-0\" style=\"margin: 0px; padding: 0px; border: 0px; color: rgb(33, 37, 41); font-family: Jost, sans-serif; background-color: rgb(243, 246, 244);\"><div class=\"_1mf _1mj\" data-offset-key=\"7aqds-0-0\" style=\"margin: 0px; padding: 0px; border: 0px;\"><span data-offset-key=\"7aqds-0-0\" style=\"margin: 0px; padding: 0px; border: 0px;\">❌চোখ লাল হয়ে যাওয়া।</span></div></div><div class=\"\" data-block=\"true\" data-editor=\"mtq0\" data-offset-key=\"eviso-0-0\" style=\"margin: 0px; padding: 0px; border: 0px; color: rgb(33, 37, 41); font-family: Jost, sans-serif; background-color: rgb(243, 246, 244);\"><div class=\"_1mf _1mj\" data-offset-key=\"eviso-0-0\" style=\"margin: 0px; padding: 0px; border: 0px;\"><span data-offset-key=\"eviso-0-0\" style=\"margin: 0px; padding: 0px; border: 0px;\">❌চোখ দিয়ে পানি ঝরা।</span></div></div><div class=\"\" data-block=\"true\" data-editor=\"mtq0\" data-offset-key=\"9sh70-0-0\" style=\"margin: 0px; padding: 0px; border: 0px; color: rgb(33, 37, 41); font-family: Jost, sans-serif; background-color: rgb(243, 246, 244);\"><div class=\"_1mf _1mj\" data-offset-key=\"9sh70-0-0\" style=\"margin: 0px; padding: 0px; border: 0px;\"><span data-offset-key=\"9sh70-0-0\" style=\"margin: 0px; padding: 0px; border: 0px;\">❌চোখ শুষ্ক হয়ে যাওয়া।</span></div></div><div class=\"\" data-block=\"true\" data-editor=\"mtq0\" data-offset-key=\"25gdm-0-0\" style=\"margin: 0px; padding: 0px; border: 0px; color: rgb(33, 37, 41); font-family: Jost, sans-serif; background-color: rgb(243, 246, 244);\"><div class=\"_1mf _1mj\" data-offset-key=\"25gdm-0-0\" style=\"margin: 0px; padding: 0px; border: 0px;\"><span data-offset-key=\"25gdm-0-0\" style=\"margin: 0px; padding: 0px; border: 0px;\">❌মাঝে মাঝে চোখে ঝাপসা দেখা।</span></div></div><div class=\"\" data-block=\"true\" data-editor=\"mtq0\" data-offset-key=\"a7ero-0-0\" style=\"margin: 0px; padding: 0px; border: 0px; color: rgb(33, 37, 41); font-family: Jost, sans-serif; background-color: rgb(243, 246, 244);\"><div class=\"_1mf _1mj\" data-offset-key=\"a7ero-0-0\" style=\"margin: 0px; padding: 0px; border: 0px;\"><span data-offset-key=\"a7ero-0-0\" style=\"margin: 0px; padding: 0px; border: 0px;\">❌ রাতে সহজে ঘুম আসবে না, এই ঘুম থেকেই আরও নানা সমস্যা সৃষ্টি হয়।</span></div></div><div class=\"\" data-block=\"true\" data-editor=\"mtq0\" data-offset-key=\"df4j4-0-0\" style=\"margin: 0px; padding: 0px; border: 0px; color: rgb(33, 37, 41); font-family: Jost, sans-serif; background-color: rgb(243, 246, 244);\"><div class=\"_1mf _1mj\" data-offset-key=\"df4j4-0-0\" style=\"margin: 0px; padding: 0px; border: 0px;\"><span data-offset-key=\"df4j4-0-0\" style=\"margin: 0px; padding: 0px; border: 0px;\">🛑 আর এই ক্ষতিকর ব্লু-লাইট দির্ঘদিন চোখের আঘাত করতে থাকলে চোখের রেটিনা ড্যামেজ হয়ে যাওয়া বা চোখের দৃষ্টি শক্তি কমে যাওয়ার সম্ভবনা 99% থাকে।</span></div></div><div class=\"\" data-block=\"true\" data-editor=\"mtq0\" data-offset-key=\"21qs-0-0\" style=\"margin: 0px; padding: 0px; border: 0px; color: rgb(33, 37, 41); font-family: Jost, sans-serif; background-color: rgb(243, 246, 244);\"><div class=\"_1mf _1mj\" data-offset-key=\"21qs-0-0\" style=\"margin: 0px; padding: 0px; border: 0px;\"><span data-offset-key=\"21qs-0-0\" style=\"margin: 0px; padding: 0px; border: 0px;\">✅তাই চোখ ভালো থাকতেই ক্ষতিকর ব্লু-লাইট থেকে আপনার চোখকে প্রটেকশন দিন আমাদের Anti Blue Cut Lens ব্যবহার করে।</span></div></div><div class=\"\" data-block=\"true\" data-editor=\"mtq0\" data-offset-key=\"4s8tb-0-0\" style=\"margin: 0px; padding: 0px; border: 0px; color: rgb(33, 37, 41); font-family: Jost, sans-serif; background-color: rgb(243, 246, 244);\"><div class=\"_1mf _1mj\" data-offset-key=\"4s8tb-0-0\" style=\"margin: 0px; padding: 0px; border: 0px;\"><span data-offset-key=\"4s8tb-0-0\" style=\"margin: 0px; padding: 0px; border: 0px;\">আর আমাদের কাছে সবধরনের পাওয়ার লেন্স চশমা পাওয়া যাবে। আমরা প্রেসক্রিপশন অনুযায়ী সব গ্লাস সেট করে থাকি। যাদের প্রেসক্রিপশন অনুযায়ী সঠিক পাওয়ার লাগবে তারা পরামর্শ জন্য আমাদের এই নাম্বারে যোগাযোগ করুন অথবা অর্ডার করতে কল করুন</span></div></div><div class=\"\" data-block=\"true\" data-editor=\"mtq0\" data-offset-key=\"bi9fh-0-0\" style=\"margin: 0px; padding: 0px; border: 0px; color: rgb(33, 37, 41); font-family: Jost, sans-serif; background-color: rgb(243, 246, 244);\"><div class=\"_1mf _1mj\" data-offset-key=\"bi9fh-0-0\" data-auto-logging-id=\"f3377dfe0d09374\" style=\"margin: 0px; padding: 0px; border: 0px;\"><span data-offset-key=\"bi9fh-0-0\" style=\"margin: 0px; padding: 0px; border: 0px;\">👉01969832793</span></div></div>', 1, '2024-02-29 06:26:18', '2024-02-29 06:26:18'),
(7, 'Shipping & Delivery', 'shipping-delivery', 'Shipping & Delivery', '<p style=\"margin-right: 0px; margin-left: 0px; padding: 0px; font-family: \"Noto Sans\", sans-serif; font-size: 16px; color: rgb(33, 37, 41);\">Once our system processes your order, your products are packed and handed over to our trusted delivery partner. Our delivery partners then bring the package to you at the earliest possibility. In case, they are unable to reach your provided address or at a suitable time, they will contact you to resolve the issue.</p><p style=\"margin-right: 0px; margin-left: 0px; padding: 0px; font-family: \"Noto Sans\", sans-serif; font-size: 16px; color: rgb(33, 37, 41);\"><span style=\"margin: 0px; padding: 0px; font-weight: bolder;\">What are the delivery charges?</span><br style=\"margin: 0px; padding: 0px;\">Inside Dhaka: 60 BDT<br style=\"margin: 0px; padding: 0px;\">Outside Dhaka: 120 BDT<br style=\"margin: 0px; padding: 0px;\"><br style=\"margin: 0px; padding: 0px;\"><span style=\"margin: 0px; padding: 0px; font-weight: bolder;\">What is the estimated delivery time?</span><br style=\"margin: 0px; padding: 0px;\">Inside Dhaka: 1-2 days<br style=\"margin: 0px; padding: 0px;\">Outside Dhaka: 2-5 days<br style=\"margin: 0px; padding: 0px;\"><br style=\"margin: 0px; padding: 0px;\">However, the delivery might be delayed based on the political, environmental, transportation or any other unavoidable issues which will be notified by our customer relationship team.</p>', 1, '2024-10-08 05:59:25', '2025-01-23 04:18:48');

-- --------------------------------------------------------

--
-- Table structure for table `customers`
--

CREATE TABLE `customers` (
  `id` int(10) UNSIGNED NOT NULL,
  `name` varchar(155) NOT NULL,
  `slug` varchar(155) NOT NULL,
  `phone` varchar(55) NOT NULL,
  `email` varchar(55) DEFAULT NULL,
  `district` varchar(100) DEFAULT NULL,
  `area` int(11) DEFAULT NULL,
  `address` varchar(255) DEFAULT NULL,
  `verify` int(11) DEFAULT NULL,
  `forgot` varchar(11) DEFAULT NULL,
  `image` varchar(255) NOT NULL DEFAULT 'public/uploads/default/user.png',
  `password` varchar(255) NOT NULL,
  `remember_token` varchar(255) DEFAULT NULL,
  `status` varchar(55) NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `customers`
--

INSERT INTO `customers` (`id`, `name`, `slug`, `phone`, `email`, `district`, `area`, `address`, `verify`, `forgot`, `image`, `password`, `remember_token`, `status`, `created_at`, `updated_at`) VALUES
(1095, 'Siam', 'siam', '01571767287', 'siam@gmail.com', NULL, NULL, 'dd', 1, NULL, 'public/uploads/default/user.png', '$2y$10$hsmqo0ihaDkZti7adCUQ4OhDhP386GVX0GbbDbS6.aPYYJZUj9kKm', NULL, '1', '2024-09-29 10:01:18', '2025-01-13 09:08:12'),
(1096, 'Nadim', 'nadim', '01720299987', 'nadimh16@gmail.com', NULL, NULL, 'hatirpool', 1, NULL, 'public/uploads/default/user.png', '$2y$10$iny6ACPNlah/7buvrDWcsO62LbTgUoalDz5sdauuvw4/CrvhisSki', NULL, '1', '2024-10-09 05:20:47', '2025-02-25 03:52:52'),
(1099, 'Kartik Banik Shishir', 'kartik-banik-shishir', '01862131292', 'kartikbanikshishir@gmail.com', NULL, NULL, 'Shah Ali Plaza (Level 9), Lift-8, Plot 913, Mirpur-10, Dhaka 1216, Bangladesh.', 1, NULL, 'public/uploads/default/user.png', '$2y$10$K7tJUse1KyApjaPtSdNO/.vhFYj23r/4IwtNI8thNNwNkXj88XmFG', NULL, '1', '2024-10-23 11:13:50', '2025-06-22 06:53:12'),
(1100, '', '', '+8801609228430', NULL, NULL, NULL, NULL, 1, NULL, 'public/uploads/default/user.png', '$2y$10$.UY420glsDUGQm/.wqMbc.F64nkrwdkFXWl.jf4DUBJk6W7.UCxc2', NULL, '1', '2024-11-04 03:55:15', '2024-11-04 11:37:25'),
(1101, 'Al Mosrof Mia', 'al-mosrof-mia', '01609228430', 'admin@gmail', NULL, NULL, 'Mirpur -1', 1, NULL, 'public/uploads/default/user.png', '$2y$10$M9Bl7nroHhWCDl7zoY1Mbeaf5fSOzBHAODa94e/Ui4kkGGBzXbD4.', NULL, '1', '2024-11-04 04:03:21', '2025-01-23 05:42:30'),
(1102, '', '', '1609228430', NULL, NULL, NULL, NULL, 5404, NULL, 'public/uploads/default/user.png', '$2y$10$QvkLw9GfIdlaKAOmssNQm.wDLEZ9lilGC/Zj0h6RsMTplmNJycRWy', NULL, '0', '2024-11-04 04:07:02', '2024-11-04 04:07:02'),
(1103, '', '', '01714345878', NULL, NULL, NULL, NULL, 1, NULL, 'public/uploads/default/user.png', '$2y$10$Y3CkN2Ksg.QrFm7mLn5MTOoEUYgr.HLGt79lwHxNzBnZ15IZ.Ccv6', NULL, '1', '2024-11-04 07:29:20', '2024-11-04 07:29:36'),
(1104, '', '', '01846399090', NULL, NULL, NULL, NULL, 4313, NULL, 'public/uploads/default/user.png', '$2y$10$gsx2YKAOwKbWqR.2LPpsHuJH68Qx8naF3y2lYwCU.QvhsFGa600Iu', NULL, '0', '2024-11-07 08:18:07', '2025-01-02 11:42:06'),
(1105, '', '', '01955249001', NULL, NULL, NULL, NULL, 7518, NULL, 'public/uploads/default/user.png', '$2y$10$Ko6W8xRq6gJk0ym8Ks69oOu/eJ8vmzynfVnklPhpwazHqMHbEZq1i', NULL, '0', '2024-11-27 16:11:59', '2025-02-23 13:26:45'),
(1106, '', '', '0 1765-710825', NULL, NULL, NULL, NULL, 1116, NULL, 'public/uploads/default/user.png', '$2y$10$wz3z5THvXShkJlQ5TtBiwOT03aBQcCMhpBMA0arlGb2zQZUo9B2ay', NULL, '0', '2024-12-18 06:11:13', '2024-12-18 06:11:13'),
(1107, '', '', '01765710825', NULL, NULL, NULL, NULL, 6821, NULL, 'public/uploads/default/user.png', '$2y$10$ico8ere8AMohldgxA57ew.2HA.OrvxfGMNnA2X/fXqjDa/vHSfitq', NULL, '0', '2024-12-18 06:12:21', '2024-12-18 06:13:32'),
(1108, '', '', '01700000000', NULL, NULL, NULL, NULL, 6671, NULL, 'public/uploads/default/user.png', '$2y$10$TqHdr5HkYDUOUSTx35y94eK7yCmU3iHZjs59AKgT5KCssH4uMX.oW', NULL, '0', '2025-01-15 03:52:06', '2025-02-25 05:49:15'),
(1109, 'Md Akbar Hossain', 'md-akbar-hossain', '01776328578', 'akbarhossain5813@gmail.com', NULL, NULL, 'Post Office Road, Moddo Badda, Dhaka-1212', 1, NULL, 'public/uploads/default/user.png', '$2y$10$M48HbxAELEnjk7nALTQJ1e3AHTCFjD5ZaMYrFe1lKfGAxeRBAD0Hi', NULL, '1', '2025-02-09 09:49:01', '2025-02-13 03:44:25'),
(1110, '', '', '01315595248', NULL, NULL, NULL, NULL, 1, NULL, 'public/uploads/default/user.png', '$2y$10$4oF1jxNVIv0dyq6ojYOpS.xSnqOymtG1Xca3frPIECbw7VdzPnJPe', NULL, '1', '2025-02-19 03:13:49', '2025-02-24 12:10:17'),
(1113, 'Sanny', 'sanny', '01515595248', NULL, NULL, NULL, NULL, 1, NULL, 'public/uploads/default/user.png', '$2y$10$DXelkjrfMsh4/EmuOv1GgeDLVYs.rrFq9.wL7eBLOXnyaU4375B5K', NULL, '1', '2025-02-24 12:34:02', '2025-02-24 12:34:02'),
(1114, 'Asad', 'asad', '01771244236', NULL, NULL, NULL, NULL, 1, NULL, 'public/uploads/default/user.png', '$2y$10$MWCnQrHrhcKqMaW/EJDvaO6IKYiFsGXHhPEgyrZBCjCQhP4id/zQS', NULL, '1', '2025-02-24 16:20:53', '2025-02-24 16:20:53'),
(1115, 'sazid', 'sazid', '01922265742', NULL, NULL, NULL, 'gazipur', 1, NULL, 'public/uploads/default/user.png', '$2y$10$V0rd5LudlxJFOUuRJ/.IQezOzyrqWhzwY6lYEqjWMt0b146gwAeAu', NULL, '1', '2025-02-24 15:51:21', '2025-02-27 13:45:49'),
(1116, 'ord', 'ord', '01922265740', NULL, NULL, NULL, NULL, 1, NULL, 'public/uploads/default/user.png', '$2y$10$gBiO5id6IZmHClarBN/THODootLR7FN2kihVxdWwxI.2.ko5VApHa', NULL, '1', '2025-02-24 16:04:33', '2025-02-24 16:04:33'),
(1117, 'Ahmed sabby', 'ahmed-sabby', '01015595248', NULL, NULL, NULL, NULL, 1, NULL, 'public/uploads/default/user.png', '$2y$10$ripfgZUBZFAebab7DK8bW.0CX3r1GT36Sap08Re9v3IgDZzHR0Cs2', NULL, '1', '2025-02-25 03:08:33', '2025-02-25 03:08:33'),
(1118, 'shishir vau', 'shishir-vau', '01415505248', NULL, NULL, NULL, NULL, 1, NULL, 'public/uploads/default/user.png', '$2y$10$kfS1WMGajAVaaMfeDvXzUuO1LfXNbTnLI/FlT30h61lyWSIBJq9G6', NULL, '1', '2025-02-25 03:11:08', '2025-02-25 03:11:08'),
(1119, 'Sanny', 'sanny', '09939333112', NULL, NULL, NULL, NULL, 1, NULL, 'public/uploads/default/user.png', '$2y$10$WzSJFcEXlQZ0TT2tt5/c7uzs9v1SNT1JOXAK6FTG6wMAIJGe0o3LW', NULL, '1', '2025-02-25 03:14:12', '2025-02-25 03:14:12'),
(1120, 'Sanny', 'sanny', '012345678912', NULL, NULL, NULL, NULL, 1, NULL, 'public/uploads/default/user.png', '$2y$10$.z8fPoEbXjJbp0fz4DKuXO324g7wq5xrgpsEKhayu7LpXd7QbFfki', NULL, '1', '2025-02-25 03:42:29', '2025-02-25 03:42:29'),
(1121, 'Al', 'al', '01719544057', NULL, NULL, NULL, NULL, 1, NULL, 'public/uploads/default/user.png', '$2y$10$fR0mPMeenEWGnFTrehhlpe2PO9vjVGEfY.HP/PCd8FL3Hmu8aoNE.', NULL, '1', '2025-02-25 03:54:40', '2025-02-25 03:54:40'),
(1122, 'Internet', 'internet', '01609228431', NULL, NULL, NULL, NULL, 1, NULL, 'public/uploads/default/user.png', '$2y$10$wnaPp1lrNvhMbaT5.8M4UuYH17yeSFCsM1a.LHS3asC2.TMIfzC3C', NULL, '1', '2025-02-25 03:55:34', '2025-02-25 03:55:34'),
(1123, 'sanny', 'sanny', '01212121441', NULL, NULL, NULL, NULL, 1, NULL, 'public/uploads/default/user.png', '$2y$10$zIZAtptSNA.HYXXMsovdHuA42zyJUsF.UpiqcJ4HWFNpGqXmmUMFG', NULL, '1', '2025-02-25 04:53:19', '2025-02-25 04:53:19'),
(1124, 'dc v', 'dc-v', '01609223876', NULL, NULL, NULL, NULL, 1, NULL, 'public/uploads/default/user.png', '$2y$10$Mk1u1d7xS/yI8TtceF5CHOkOnx9IAbcgcjQhj0xctTXk7Y1rloPaa', NULL, '1', '2025-02-25 10:25:07', '2025-02-25 10:25:07'),
(1125, 'petbondi', 'petbondi', '01315595241', NULL, NULL, NULL, NULL, 1, NULL, 'public/uploads/default/user.png', '$2y$10$5L1U/Tp0LdTj7/.ZBeqlxOS7hjVzWuaaZRY7neRdYp2P0269rgh9i', NULL, '1', '2025-02-25 12:20:41', '2025-02-25 12:20:41'),
(1126, 'Md. Asadul Islam', 'md-asadul-islam', '01757311229', NULL, NULL, NULL, NULL, 1, NULL, 'public/uploads/default/user.png', '$2y$10$zbFVgepWw2jVDGh2njHRM.7fL/.vECPGXsf.FBqcv1wtnSnJTgHTi', NULL, '1', '2025-02-25 12:27:54', '2025-02-25 12:27:54'),
(1127, 'Sanny', 'sanny', '01234567891', NULL, NULL, NULL, 'Dhaka', 1, NULL, 'public/uploads/default/user.png', '$2y$10$dt6pUt/etgh.dp.oYGerRe3Mi3vK58SuhsckH8KHMty1oXiZZnzqO', NULL, '1', '2025-02-26 04:01:11', '2025-02-26 05:16:26'),
(1128, 'Sanny', 'sanny', '01222934455', NULL, NULL, NULL, NULL, 1, NULL, 'public/uploads/default/user.png', '$2y$10$gXSqXYNBgCk1A.EVoyht6euEoaF0ufvwKHus4sQndI/qznYVyHLce', NULL, '1', '2025-02-26 04:20:49', '2025-02-26 04:20:49'),
(1129, 'Asadul', 'asadul', '01700123456', NULL, NULL, NULL, NULL, 1, NULL, 'public/uploads/default/user.png', '$2y$10$vXQa4OdluhWovf8sR0mMH.N0vyUxXcaCr.J4i9JCfCrsZNMi6HdGa', NULL, '1', '2025-02-26 07:17:33', '2025-02-26 07:17:33'),
(1130, 'Poshak', 'poshak', '01719544055', NULL, NULL, NULL, NULL, 1, NULL, 'public/uploads/default/user.png', '$2y$10$SCu4Lbik7k8yTnhbXc36eub1whr0mnb2dOGpmDaTnH/m.7XkYVPwu', NULL, '1', '2025-02-26 10:48:34', '2025-02-26 10:48:34'),
(1131, 'poshak', 'poshak', '01834099485', NULL, NULL, NULL, NULL, 1, NULL, 'public/uploads/default/user.png', '$2y$10$m4KnwEVlWYFYc0t0NCVNpezWmCuFfXAhnKB0ERqzFBKbn7t6lVC1i', NULL, '1', '2025-03-02 06:08:27', '2025-03-02 06:08:27'),
(1132, 'Md Alim Khan', 'md-alim-khan', '01870048832', NULL, NULL, NULL, NULL, 1, NULL, 'public/uploads/default/user.png', '$2y$10$oZkTGVuQzrC3NpXZWuUq5.KW4pt3SRG5LZO4pMDNJp82ZEaKAM7HC', NULL, '1', '2025-03-11 08:02:39', '2025-03-11 08:02:39'),
(1133, 'Sadek Islam', 'sadek-islam', '01913311679', NULL, NULL, NULL, NULL, 1, NULL, 'public/uploads/default/user.png', '$2y$10$t4u5XWLYmj1iQo.R3VQniOjuZ/cUPCdTLbSKAaBJhl6n0uj5ERwx.', NULL, '1', '2025-06-19 07:51:49', '2025-06-19 07:51:49'),
(1134, 'Check', 'check', '01789620899', NULL, NULL, NULL, NULL, 1, NULL, 'public/uploads/default/user.png', '$2y$10$FixyqdNrh4oxe7w5U2A47u12jIuGU4SfIFq15acLc9J3Msp5MesKW', NULL, '1', '2025-07-22 14:13:21', '2025-07-22 14:13:21'),
(1135, 'test', 'test', '01555555555', NULL, NULL, NULL, NULL, 1, NULL, 'public/uploads/default/user.png', '$2y$10$DU/cbv7ZjK5lfRZSQ28VO.CUhIS.DAQeGgPWDJintEoPtuzNrQSRC', NULL, '1', '2025-10-13 09:08:53', '2025-10-13 09:08:53'),
(1136, 'masud', 'masud', '01712370255', NULL, NULL, NULL, NULL, 1, NULL, 'public/uploads/default/user.png', '$2y$10$GNb9mmiinZ1ftYeLMYVHXOT3IpsItbP6DXR27NjkkfLX1SrHiomWy', NULL, '1', '2025-11-14 09:37:07', '2025-11-14 09:37:07'),
(1137, 'Test', 'test', '01325748839', NULL, NULL, NULL, NULL, 1, NULL, 'public/uploads/default/user.png', '$2y$10$DRHmGTcFjJm/hIzR2Zi7E.K97T1AqGiMjz4e4mR20mSxCdDA8Py6W', NULL, '1', '2025-11-18 09:07:22', '2025-11-18 09:07:22'),
(1138, 'Lutfor Rahman', 'lutfor-rahman', '01712694132', NULL, NULL, NULL, NULL, 1, NULL, 'public/uploads/default/user.png', '$2y$10$ZgShoG0.MhFaXFFT9FIwSuuVsF1yejqqMJHHfaBnG1IdNQs9S0iUO', NULL, '1', '2025-12-03 01:24:13', '2025-12-26 13:09:54'),
(1139, 'Amit karmakar', 'amit-karmakar', '01682291149', NULL, NULL, NULL, NULL, 1, NULL, 'public/uploads/default/user.png', '$2y$10$wnj8ONR8HRM33O2h1G5DqutcYBGkZD8RhyRdNvb/.opMMK3zQF02y', NULL, '1', '2025-12-07 18:55:49', '2025-12-07 18:55:49'),
(1140, '', '', '9907147448', NULL, NULL, NULL, NULL, 1162, NULL, 'public/uploads/default/user.png', '$2y$10$iCMyU3r3s.bQmN2gK10RhehUNg3QpyMlGvF5c1aM4yTwShryGNJgG', NULL, '0', '2026-01-06 00:11:07', '2026-01-06 00:11:07'),
(1141, 'Tahmid', 'tahmid', '01777849201', NULL, NULL, NULL, NULL, 1, NULL, 'public/uploads/default/user.png', '$2y$10$OF16xQZVvIVDrznYHr7PoO6kNldTtqcbjEloOe7qLMkSvs.xsXuRK', NULL, '1', '2026-01-06 05:58:07', '2026-01-06 05:58:07'),
(1142, '', '', '9760264671', NULL, NULL, NULL, NULL, 5796, NULL, 'public/uploads/default/user.png', '$2y$10$OHOviqot/pnFUu3Ip6vOpeen168wZ/qJ48wG5xFoZj5xr3LVPJ.yW', NULL, '0', '2026-02-10 11:26:02', '2026-02-10 11:28:44'),
(1143, '', '', '7900312639', NULL, NULL, NULL, NULL, 3728, NULL, 'public/uploads/default/user.png', '$2y$10$h.abDkBRwmTRqnbIqXogi.zVg.A6blc4uJaNEktTxqlrEOgGaiCZ2', NULL, '0', '2026-02-10 11:29:25', '2026-02-10 11:29:25'),
(1144, '', '', '8437938161', NULL, NULL, NULL, NULL, 7591, NULL, 'public/uploads/default/user.png', '$2y$10$RvN5kXP/xy281MV/C/g2Zeu/InEnbt.4VUITos1SEkf/aLoK3qfa6', NULL, '0', '2026-02-15 14:01:11', '2026-02-15 14:01:11'),
(1145, '', '', '8891141174', NULL, NULL, NULL, NULL, 2505, NULL, 'public/uploads/default/user.png', '$2y$10$yc4IC.ZO.QpkPXQoGuT9x.d/cPc8qFm.7.07QEFUHTZdMtvdlMpDG', NULL, '0', '2026-04-16 04:38:30', '2026-04-16 04:38:42'),
(1146, 'rtetet', 'rtetet', '01711368777', NULL, NULL, NULL, NULL, 1, NULL, 'public/uploads/default/user.png', '$2y$10$r/TGTYZ3TSRp4..l2jkcSOWVj6uprHV061yhcZkfF6K6h1uzg4vWi', NULL, '1', '2026-04-28 05:48:20', '2026-04-28 05:48:20');

-- --------------------------------------------------------

--
-- Table structure for table `districts`
--

CREATE TABLE `districts` (
  `id` int(10) UNSIGNED NOT NULL,
  `area_id` int(11) NOT NULL,
  `area_name` varchar(255) NOT NULL,
  `district` varchar(255) NOT NULL,
  `shippingfee` varchar(255) NOT NULL,
  `partialpayment` varchar(255) NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `districts`
--

INSERT INTO `districts` (`id`, `area_id`, `area_name`, `district`, `shippingfee`, `partialpayment`, `created_at`, `updated_at`) VALUES
(1, 112, 'Pilkhana', 'Dhaka', '80', '200', '2021-10-23 19:02:41', '2022-12-10 04:25:24'),
(2, 1684, 'Katasur', 'Dhaka', '80', '200', '2021-10-24 19:02:41', '2022-12-10 04:25:24'),
(3, 6, 'Shyamoli', 'Dhaka', '80', '200', '2021-10-25 19:02:40', '2022-12-10 04:25:24'),
(4, 1685, 'Dhanmondi Staff Quarter', 'Dhaka', '80', '200', '2021-10-26 19:02:40', '2022-12-10 04:25:24'),
(5, 418, 'Dhaka Uddyan', 'Dhaka', '80', '200', '2021-10-27 19:02:40', '2022-12-10 04:25:24'),
(6, 7, 'Adabor', 'Dhaka', '80', '200', '2021-10-28 19:02:40', '2022-12-10 04:25:24'),
(7, 114, 'New Market', 'Dhaka', '80', '200', '2021-10-29 19:02:40', '2022-12-10 04:25:24'),
(8, 426, 'Shekhertek', 'Dhaka', '80', '200', '2021-10-30 19:02:40', '2022-12-10 04:25:24'),
(9, 155, 'Old Elephant Road', 'Dhaka', '80', '200', '2021-10-31 19:02:40', '2022-12-10 04:25:24'),
(10, 1660, 'Dhanmondi - Rd 1', 'Dhaka', '80', '200', '2021-10-31 19:02:40', '2022-12-10 04:25:24'),
(11, 326, 'Science Lab', 'Dhaka', '80', '200', '2021-10-31 19:02:40', '2022-12-10 04:25:24'),
(12, 1661, 'Dhanmondi - Rd 2', 'Dhaka', '80', '200', '2021-10-31 19:02:40', '2022-12-10 04:25:24'),
(13, 11, 'Lalmatia', 'Dhaka', '80', '200', '2021-10-31 19:02:40', '2022-12-10 04:25:24'),
(14, 327, 'Sobhanbag', 'Dhaka', '80', '200', '2021-10-31 19:02:40', '2022-12-10 04:25:24'),
(15, 1690, 'Arshinagar', 'Dhaka', '80', '200', '2021-10-31 19:02:40', '2022-12-10 04:25:24'),
(16, 145, 'Dhaka University', 'Dhaka', '80', '200', '2021-10-31 19:02:40', '2022-12-10 04:25:24'),
(17, 1691, 'Washpur', 'Dhaka', '80', '200', '2021-10-31 19:02:40', '2022-12-10 04:25:24'),
(18, 1692, 'Garden City', 'Dhaka', '80', '200', '2021-10-31 19:02:40', '2022-12-10 04:25:24'),
(19, 1693, 'Boddhovumi', 'Dhaka', '80', '200', '2021-10-31 19:02:40', '2022-12-10 04:25:24'),
(20, 148, 'Kazi Nazrul Islam Avenue', 'Dhaka', '80', '200', '2021-10-31 19:02:40', '2022-12-10 04:25:24'),
(21, 1187, 'Kaderabad Housing', 'Dhaka', '80', '200', '2021-10-31 19:02:40', '2022-12-10 04:25:24'),
(22, 149, 'Kawran Bazar', 'Dhaka', '80', '200', '2021-10-31 19:02:40', '2022-12-10 04:25:24'),
(23, 1662, 'Dhanmondi - Rd 4', 'Dhaka', '80', '200', '2021-10-31 19:02:40', '2022-12-10 04:25:24'),
(24, 115, 'Azimpur', 'Dhaka', '80', '200', '2021-10-31 19:02:40', '2022-12-10 04:25:24'),
(25, 162, 'Shahbag', 'Dhaka', '80', '200', '2021-10-31 19:02:40', '2022-12-10 04:25:24'),
(26, 306, 'Monipuripara', 'Dhaka', '80', '200', '2021-10-31 19:02:40', '2022-12-10 04:25:24'),
(27, 309, 'Bosila', 'Dhaka', '80', '200', '2021-10-31 19:02:40', '2022-12-10 04:25:24'),
(28, 1663, 'Dhanmondi - Rd 4A', 'Dhaka', '80', '200', '2021-10-31 19:02:40', '2022-12-10 04:25:24'),
(29, 19, 'Sher-E-Bangla Nagar', 'Dhaka', '80', '200', '2021-10-31 19:02:40', '2022-12-10 04:25:24'),
(30, 116, 'Nilkhet', 'Dhaka', '80', '200', '2021-10-31 19:02:40', '2022-12-10 04:25:24'),
(31, 163, 'Katabon', 'Dhaka', '80', '200', '2021-10-31 19:02:40', '2022-12-10 04:25:24'),
(32, 1664, 'Dhanmondi - Rd 6', 'Dhaka', '80', '200', '2021-10-31 19:02:40', '2022-12-10 04:25:24'),
(33, 164, 'Hatirpool', 'Dhaka', '80', '200', '2021-10-31 19:02:40', '2022-12-10 04:25:24'),
(34, 1210, 'Eastern Housing (Adabor)', 'Dhaka', '80', '200', '2021-10-31 19:02:40', '2022-12-10 04:25:24'),
(35, 1665, 'Dhanmondi - Rd 6', 'Dhaka', '80', '200', '2021-10-31 19:02:40', '2022-12-10 04:25:24'),
(36, 1211, 'Teskunipara', 'Dhaka', '80', '200', '2021-10-31 19:02:40', '2022-12-10 04:25:24'),
(37, 1212, 'DHAKA TENARI MORE', 'Dhaka', '80', '200', '2021-10-31 19:02:40', '2022-12-10 04:25:24'),
(38, 1666, 'Dhanmondi - Rd 3A', 'Dhaka', '80', '200', '2021-10-31 19:02:40', '2022-12-10 04:25:24'),
(39, 1213, 'Shahidnagar', 'Dhaka', '80', '200', '2021-10-31 19:02:40', '2022-12-10 04:25:24'),
(40, 95, 'Bijoy Shoroni', 'Dhaka', '80', '200', '2021-10-31 19:02:40', '2022-12-10 04:25:24'),
(41, 1667, 'Dhanmondi - Rd 6A', 'Dhaka', '80', '200', '2021-10-31 19:02:40', '2022-12-10 04:25:24'),
(42, 1214, 'Jhigatola', 'Dhaka', '80', '200', '2021-10-31 19:02:40', '2022-12-10 04:25:24'),
(43, 185, 'Elephant Road', 'Dhaka', '80', '200', '2021-10-31 19:02:40', '2022-12-10 04:25:24'),
(44, 96, 'Farmgate', 'Dhaka', '80', '200', '2021-10-31 19:02:40', '2022-12-10 04:25:24'),
(45, 1668, 'Dhanmondi - Rd 8', 'Dhaka', '80', '200', '2021-10-31 19:02:40', '2022-12-10 04:25:24'),
(46, 1215, 'Polashi', 'Dhaka', '80', '200', '2021-10-31 19:02:40', '2022-12-10 04:25:24'),
(47, 186, 'Kathalbagan', 'Dhaka', '80', '200', '2021-10-31 19:02:40', '2023-01-07 01:52:02'),
(48, 97, 'Indira Road', 'Dhaka', '80', '200', '2021-10-31 19:02:40', '2022-12-10 04:25:24'),
(49, 1669, 'Dhanmondi - Rd 8A', 'Dhaka', '80', '200', '2021-10-31 19:02:40', '2022-12-10 04:25:24'),
(50, 1216, 'Satmoshjid Road', 'Dhaka', '80', '200', '2021-10-31 19:02:40', '2022-12-10 04:25:24'),
(51, 1670, 'Dhanmondi - Rd 9', 'Dhaka', '80', '200', '2021-10-31 19:02:40', '2022-12-10 04:25:24'),
(52, 1217, 'Shukrabad', 'Dhaka', '80', '200', '2021-10-31 19:02:40', '2022-12-10 04:25:24'),
(53, 188, 'Central Road', 'Dhaka', '80', '200', '2021-10-31 19:02:40', '2022-12-10 04:25:24'),
(54, 99, 'Tejkunipara', 'Dhaka', '80', '200', '2021-10-31 19:02:40', '2022-12-10 04:25:24'),
(55, 1671, 'Dhanmondi - Rd 9A', 'Dhaka', '80', '200', '2021-10-31 19:02:40', '2022-12-10 04:25:24'),
(56, 1218, 'BNP Bazar', 'Dhaka', '80', '200', '2021-10-31 19:02:40', '2022-12-10 04:25:24'),
(57, 100, 'Razabazar', 'Dhaka', '80', '200', '2021-10-31 19:02:40', '2022-12-10 04:25:24'),
(58, 1672, 'Dhanmondi - Rd 10', 'Dhaka', '80', '200', '2021-10-31 19:02:40', '2022-12-10 04:25:24'),
(59, 1673, 'Dhanmondi - Rd 12', 'Dhaka', '80', '200', '2021-10-31 19:02:40', '2022-12-10 04:25:24'),
(60, 1139, 'Dhaka uddan', 'Dhaka', '80', '200', '2021-10-31 19:02:40', '2022-12-10 04:25:24'),
(61, 101, 'Sukrabad', 'Dhaka', '80', '200', '2021-10-31 19:02:40', '2022-12-10 04:25:24'),
(62, 1674, 'Dhanmondi - Rd 12A', 'Dhaka', '80', '200', '2021-10-31 19:02:40', '2022-12-10 04:25:24'),
(63, 1140, 'Nobodoy', 'Dhaka', '80', '200', '2021-10-31 19:02:40', '2022-12-10 04:25:24'),
(64, 102, 'Panthopath', 'Dhaka', '80', '200', '2021-10-31 19:02:40', '2022-12-10 04:25:24'),
(65, 103, 'Kalabagan', 'Dhaka', '80', '200', '2021-10-31 19:02:40', '2022-12-10 04:25:24'),
(66, 1675, 'Dhanmondi - Rd 15', 'Dhaka', '80', '200', '2021-10-31 19:02:40', '2022-12-10 04:25:24'),
(67, 1141, 'Chad Uddan', 'Dhaka', '80', '200', '2021-10-31 19:02:40', '2022-12-10 04:25:24'),
(68, 104, 'Green Road', 'Dhaka', '80', '200', '2021-10-31 19:02:40', '2022-12-10 04:25:24'),
(69, 1676, 'Dhanmondi - Rd 15 A', 'Dhaka', '80', '200', '2021-10-31 19:02:40', '2022-12-10 04:25:24'),
(70, 1142, 'Mohammadia Housing', 'Dhaka', '80', '200', '2021-10-31 19:02:40', '2022-12-10 04:25:24'),
(71, 105, 'Manik Mia Avenue', 'Dhaka', '80', '200', '2021-10-31 19:02:40', '2022-12-10 04:25:24'),
(72, 1677, 'Dhanmondi - Rd 27', 'Dhaka', '80', '200', '2021-10-31 19:02:40', '2022-12-10 04:25:24'),
(73, 1143, 'Ring Road', 'Dhaka', '80', '200', '2021-10-31 19:02:40', '2022-12-10 04:25:24'),
(74, 106, 'Asad Avenue', 'Dhaka', '80', '200', '2021-10-31 19:02:40', '2022-12-10 04:25:24'),
(75, 1678, 'Dhanmondi - Rd 28', 'Dhaka', '80', '200', '2021-10-31 19:02:40', '2022-12-10 04:25:24'),
(76, 1144, 'Tajmahal Road', 'Dhaka', '80', '200', '2021-10-31 19:02:40', '2022-12-10 04:25:24'),
(77, 107, 'West Dhanmondi', 'Dhaka', '80', '200', '2021-10-31 19:02:40', '2022-12-10 04:25:24'),
(78, 1679, 'Dhanmondi - Rd 29', 'Dhaka', '80', '200', '2021-10-31 19:02:40', '2022-12-10 04:25:24'),
(79, 1145, 'Nurjahan Road', 'Dhaka', '80', '200', '2021-10-31 19:02:40', '2022-12-10 04:25:24'),
(80, 133, 'Dhakeshwari', 'Dhaka', '80', '200', '2021-10-31 19:02:40', '2022-12-10 04:25:24'),
(81, 108, 'Shankar', 'Dhaka', '80', '200', '2021-10-31 19:02:40', '2022-12-10 04:25:25'),
(82, 1146, 'Rajia Sultana Road', 'Dhaka', '80', '200', '2021-10-31 19:02:40', '2022-12-10 04:25:25'),
(83, 1, 'Mohammadpur(Dhaka)', 'Dhaka', '80', '200', '2021-10-31 19:02:40', '2022-12-10 04:25:25'),
(84, 273, 'Zigatola', 'Dhaka', '80', '200', '2021-10-31 19:02:40', '2022-12-10 04:25:25'),
(85, 109, 'Rayer Bazar', 'Dhaka', '80', '200', '2021-10-31 19:02:40', '2022-12-10 04:25:25'),
(86, 1681, 'Zafrabad', 'Dhaka', '80', '200', '2021-10-31 19:02:40', '2022-12-10 04:25:25'),
(87, 183, 'Paribag', 'Dhaka', '80', '200', '2021-10-31 19:02:40', '2022-12-10 04:25:25'),
(88, 2, 'Dhanmondi - Rd 3', 'Dhaka', '80', '200', '2021-10-31 19:02:40', '2022-12-10 04:25:25'),
(89, 110, 'Tallabag', 'Dhaka', '80', '200', '2021-10-31 19:02:40', '2022-12-10 04:25:25'),
(90, 1682, 'Sadek Khan Road', 'Dhaka', '80', '200', '2021-10-31 19:02:40', '2022-12-10 04:25:25'),
(91, 111, 'Hazaribag', 'Dhaka', '80', '200', '2021-10-31 19:02:40', '2022-12-10 04:25:25'),
(92, 1683, 'Sher e Bangla Road', 'Dhaka', '80', '200', '2021-10-31 19:02:40', '2022-12-10 04:25:25'),
(93, 67, 'Nikunja', 'Dhaka', '80', '200', '2021-10-31 19:02:40', '2022-12-10 04:25:25'),
(94, 1230, 'Mahanogor', 'Dhaka', '80', '200', '2021-10-31 19:02:40', '2022-12-10 04:25:25'),
(95, 1231, 'Nimtola', 'Dhaka', '80', '200', '2021-10-31 19:02:40', '2022-12-10 04:25:25'),
(96, 1232, 'Nurerchala', 'Dhaka', '80', '200', '2021-10-31 19:02:40', '2022-12-10 04:25:25'),
(97, 1571, 'Jahangir Gate', 'Dhaka', '80', '200', '2021-10-31 19:02:40', '2022-12-10 04:25:25'),
(98, 82, 'South Badda', 'Dhaka', '80', '200', '2021-10-31 19:02:40', '2022-12-10 04:25:25'),
(99, 325, 'Joar Shahara', 'Dhaka', '80', '200', '2021-10-31 19:02:40', '2022-12-10 04:25:25'),
(100, 1572, 'Nijhum gate', 'Dhaka', '80', '200', '2021-10-31 19:02:40', '2022-12-10 04:25:25'),
(101, 83, 'Merul Badda', 'Dhaka', '80', '200', '2021-10-31 19:02:40', '2022-12-10 04:25:25'),
(102, 1573, 'BAF Bashar (Dhaka cantonment)', 'Dhaka', '80', '200', '2021-10-31 19:02:40', '2022-12-10 04:25:25'),
(103, 1199, 'Apollo', 'Dhaka', '80', '200', '2021-10-31 19:02:40', '2022-12-10 04:25:25'),
(104, 84, 'Niketon', 'Dhaka', '80', '200', '2021-10-31 19:02:40', '2022-12-10 04:25:25'),
(105, 72, 'Bashundhara R/A', 'Dhaka', '80', '200', '2021-10-31 19:02:40', '2022-12-10 04:25:25'),
(106, 1574, 'Zia Colony', 'Dhaka', '80', '200', '2021-10-31 19:02:40', '2022-12-10 04:25:25'),
(107, 1200, 'Nurer Chala', 'Dhaka', '80', '200', '2021-10-31 19:02:40', '2022-12-10 04:25:25'),
(108, 85, 'Banani', 'Dhaka', '80', '200', '2021-10-31 19:02:40', '2022-12-10 04:25:25'),
(109, 86, 'Banani DOHS', 'Dhaka', '80', '200', '2021-10-31 19:02:40', '2022-12-10 04:25:25'),
(110, 73, 'Vatara', 'Dhaka', '80', '200', '2021-10-31 19:02:40', '2022-12-10 04:25:25'),
(111, 1575, 'MES colony', 'Dhaka', '80', '200', '2021-10-31 19:02:40', '2022-12-10 04:25:25'),
(112, 1201, 'Bawaila Para', 'Dhaka', '80', '200', '2021-10-31 19:02:40', '2022-12-10 04:25:25'),
(113, 87, 'Mohakhali', 'Dhaka', '80', '200', '2021-10-31 19:02:40', '2022-12-10 04:25:25'),
(114, 74, 'Nadda', 'Dhaka', '80', '200', '2021-10-31 19:02:40', '2022-12-10 04:25:25'),
(115, 1202, 'Satarkul', 'Dhaka', '80', '200', '2021-10-31 19:02:40', '2022-12-10 04:25:25'),
(116, 1185, 'Kunipara', 'Dhaka', '80', '200', '2021-10-31 19:02:40', '2022-12-10 04:25:25'),
(117, 88, 'Mohakhali DOHS', 'Dhaka', '80', '200', '2021-10-31 19:02:40', '2022-12-10 04:25:25'),
(118, 1233, 'Pastola Bazar', 'Dhaka', '80', '200', '2021-10-31 19:02:40', '2022-12-10 04:25:25'),
(119, 14, 'Gudaraghat (Badda)', 'Dhaka', '80', '200', '2021-10-31 19:02:40', '2022-12-10 04:25:25'),
(120, 75, 'Baridhara', 'Dhaka', '80', '200', '2021-10-31 19:02:40', '2022-12-10 04:25:25'),
(121, 1206, 'Khilbar Tek', 'Dhaka', '80', '200', '2021-10-31 19:02:40', '2022-12-10 04:25:25'),
(122, 1186, 'Babli Masjid', 'Dhaka', '80', '200', '2021-10-31 19:02:40', '2022-12-10 04:25:25'),
(123, 1234, 'Poschim Badda', 'Dhaka', '80', '200', '2021-10-31 19:02:40', '2022-12-10 04:25:25'),
(124, 76, 'Baridhara DOHS', 'Dhaka', '80', '200', '2021-10-31 19:02:40', '2022-12-10 04:25:25'),
(125, 1235, 'Purbo Badda', 'Dhaka', '80', '200', '2021-10-31 19:02:40', '2022-12-10 04:25:25'),
(126, 77, 'Notun Bazar', 'Dhaka', '80', '200', '2021-10-31 19:02:40', '2022-12-10 04:25:25'),
(127, 91, 'Aziz Palli', 'Dhaka', '80', '200', '2021-10-31 19:02:40', '2022-12-10 04:25:25'),
(128, 1236, 'Sat-tola Bazar', 'Dhaka', '80', '200', '2021-10-31 19:02:40', '2022-12-10 04:25:25'),
(129, 78, 'Adarsha Nagar (Badda)', 'Dhaka', '80', '200', '2021-10-31 19:02:40', '2022-12-10 04:25:25'),
(130, 1317, 'Namapara-Khilkhet', 'Dhaka', '80', '200', '2021-10-31 19:02:40', '2022-12-10 04:25:25'),
(131, 92, 'Bashtola', 'Dhaka', '80', '200', '2021-10-31 19:02:40', '2022-12-10 04:25:25'),
(132, 1237, 'Shaheenbagh', 'Dhaka', '80', '200', '2021-10-31 19:02:40', '2022-12-10 04:25:25'),
(133, 79, 'Shahjadpur', 'Dhaka', '80', '200', '2021-10-31 19:02:40', '2022-12-10 04:25:25'),
(134, 93, 'South Baridhara DIT Project', 'Dhaka', '80', '200', '2021-10-31 19:02:40', '2022-12-10 04:25:25'),
(135, 1238, 'Subastu', 'Dhaka', '80', '200', '2021-10-31 19:02:40', '2022-12-10 04:25:25'),
(136, 21, 'Cantonment Post Office', 'Dhaka', '80', '200', '2021-10-31 19:02:40', '2022-12-10 04:25:25'),
(137, 80, 'Uttor Badda', 'Dhaka', '80', '200', '2021-10-31 19:02:40', '2022-12-10 04:25:25'),
(138, 94, 'Aftabnagar', 'Dhaka', '80', '200', '2021-10-31 19:02:40', '2022-12-10 04:25:25'),
(139, 1239, 'ICDDRB', 'Dhaka', '80', '200', '2021-10-31 19:02:40', '2022-12-10 04:25:25'),
(140, 81, 'Middle Badda', 'Dhaka', '80', '200', '2021-10-31 19:02:40', '2022-12-10 04:25:25'),
(141, 39, 'Namapara', 'Dhaka', '80', '200', '2021-10-31 19:02:40', '2022-12-10 04:25:25'),
(142, 1240, 'Satrasta', 'Dhaka', '80', '200', '2021-10-31 19:02:40', '2022-12-10 04:25:25'),
(143, 1348, 'Niketon Bazar', 'Dhaka', '80', '200', '2021-10-31 19:02:40', '2022-12-10 04:25:25'),
(144, 323, 'Nakhalpara', 'Dhaka', '80', '200', '2021-10-31 19:02:40', '2022-12-10 04:25:25'),
(145, 1268, 'Rosulbagh(Mohakhali)', 'Dhaka', '80', '200', '2021-10-31 19:02:40', '2022-12-10 04:25:25'),
(146, 1241, 'Tekpara Adorsonagor', 'Dhaka', '80', '200', '2021-10-31 19:02:40', '2022-12-10 04:25:25'),
(147, 1242, 'Uttar Badda', 'Dhaka', '80', '200', '2021-10-31 19:02:40', '2022-12-10 04:25:25'),
(148, 1323, 'Aftab Nagar', 'Dhaka', '80', '200', '2021-10-31 19:02:40', '2022-12-10 04:25:25'),
(149, 98, 'Tejgaon', 'Dhaka', '80', '200', '2021-10-31 19:02:40', '2022-12-10 04:25:25'),
(150, 1243, 'Wireless', 'Dhaka', '80', '200', '2021-10-31 19:02:40', '2022-12-10 04:25:25'),
(151, 1244, 'Solmaid', 'Dhaka', '80', '200', '2021-10-31 19:02:40', '2022-12-10 04:25:25'),
(152, 27, 'M.E.S', 'Dhaka', '80', '200', '2021-10-31 19:02:40', '2022-12-10 04:25:25'),
(153, 44, 'Kurmitola', 'Dhaka', '80', '200', '2021-10-31 19:02:40', '2022-12-10 04:25:25'),
(154, 1245, '300 Feet', 'Dhaka', '80', '200', '2021-10-31 19:02:40', '2022-12-10 04:25:25'),
(155, 45, 'Shewra', 'Dhaka', '80', '200', '2021-10-31 19:02:40', '2022-12-10 04:25:25'),
(156, 1219, 'Kalachandpur', 'Dhaka', '80', '200', '2021-10-31 19:02:40', '2022-12-10 04:25:25'),
(157, 174, 'Khilbari Tek (Badda)', 'Dhaka', '80', '200', '2021-10-31 19:02:40', '2022-12-10 04:25:25'),
(158, 1220, 'Jogonnathpur', 'Dhaka', '80', '200', '2021-10-31 19:02:40', '2022-12-10 04:25:25'),
(159, 1221, 'Kuratuli', 'Dhaka', '80', '200', '2021-10-31 19:02:40', '2022-12-10 04:25:25'),
(160, 1329, 'TV gate', 'Dhaka', '80', '200', '2021-10-31 19:02:40', '2022-12-10 04:25:25'),
(161, 1222, 'Alatunnessa School Road', 'Dhaka', '80', '200', '2021-10-31 19:02:40', '2022-12-10 04:25:25'),
(162, 1224, 'Bou Bazar - Mohakhali, Dhaka', 'Dhaka', '80', '200', '2021-10-31 19:02:40', '2022-12-10 04:25:25'),
(163, 1733, 'Nikunja 2', 'Dhaka', '80', '200', '2021-10-31 19:02:40', '2022-12-10 04:25:25'),
(164, 51, 'Kuril', 'Dhaka', '80', '200', '2021-10-31 19:02:40', '2022-12-10 04:25:25'),
(165, 1225, 'Chairman Goli', 'Dhaka', '80', '200', '2021-10-31 19:02:40', '2022-12-10 04:25:25'),
(166, 1226, 'Confidence Tower, Jhilpar', 'Dhaka', '80', '200', '2021-10-31 19:02:40', '2022-12-10 04:25:25'),
(167, 1227, 'Fuji Trade Center', 'Dhaka', '80', '200', '2021-10-31 19:02:40', '2022-12-10 04:25:25'),
(168, 3, 'Gulshan', 'Dhaka', '80', '200', '2021-10-31 19:02:40', '2022-12-10 04:25:25'),
(169, 1228, 'Khil Barirtek', 'Dhaka', '80', '200', '2021-10-31 19:02:40', '2022-12-10 04:25:25'),
(170, 1229, 'Korail', 'Dhaka', '80', '200', '2021-10-31 19:02:40', '2022-12-10 04:25:25'),
(171, 66, 'Khilkhet', 'Dhaka', '80', '200', '2021-10-31 19:02:40', '2022-12-10 04:25:25'),
(172, 449, 'Mirpur Taltola', 'Dhaka', '80', '200', '2021-10-31 19:02:40', '2022-12-10 04:25:25'),
(173, 1332, 'Gudaraghat-Mirpur', 'Dhaka', '80', '200', '2021-10-31 19:02:40', '2022-12-10 04:25:25'),
(174, 277, 'Kalshi', 'Dhaka', '80', '200', '2021-10-31 19:02:40', '2022-12-10 04:25:25'),
(175, 1333, 'Namapara-Mirpur', 'Dhaka', '80', '200', '2021-10-31 19:02:40', '2022-12-10 04:25:25'),
(176, 1334, 'Oxygen', 'Dhaka', '80', '200', '2021-10-31 19:02:40', '2022-12-10 04:25:25'),
(177, 1600, 'Mirpur 60 feet', 'Dhaka', '80', '200', '2021-10-31 19:02:40', '2022-12-10 04:25:25'),
(178, 8, 'Darussalam', 'Dhaka', '80', '200', '2021-10-31 19:02:40', '2022-12-10 04:25:25'),
(179, 9, 'Gabtoli', 'Dhaka', '80', '200', '2021-10-31 19:02:40', '2022-12-10 04:25:25'),
(180, 1335, 'Technical', 'Dhaka', '80', '200', '2021-10-31 19:02:40', '2022-12-10 04:25:25'),
(181, 1481, 'Eastern Housing (Pallabi)', 'Dhaka', '80', '200', '2021-10-31 19:02:40', '2022-12-10 04:25:25'),
(182, 10, 'Pallabi', 'Dhaka', '80', '200', '2021-10-31 19:02:40', '2022-12-10 04:25:25'),
(183, 1336, 'Mirpur 13 /14 / 15', 'Dhaka', '80', '200', '2021-10-31 19:02:40', '2022-12-10 04:25:25'),
(184, 1337, 'Benaroshi Polli', 'Dhaka', '80', '200', '2021-10-31 19:02:40', '2022-12-10 04:25:25'),
(185, 12, 'Mirpur DOHS', 'Dhaka', '80', '200', '2021-10-31 19:02:40', '2022-12-10 04:25:25'),
(186, 329, 'ECB Chattar', 'Dhaka', '80', '200', '2021-10-31 19:02:40', '2022-12-10 04:25:25'),
(187, 1338, 'Beribadh-Mirpur', 'Dhaka', '80', '200', '2021-10-31 19:02:40', '2022-12-10 04:25:25'),
(188, 13, 'Kochukhet', 'Dhaka', '80', '200', '2021-10-31 19:02:40', '2022-12-10 04:25:25'),
(189, 1339, 'Buddhijibi Road', 'Dhaka', '80', '200', '2021-10-31 19:02:40', '2022-12-10 04:25:25'),
(190, 1340, 'Purobi Cinema Hall', 'Dhaka', '80', '200', '2021-10-31 19:02:40', '2022-12-10 04:25:25'),
(191, 89, 'South Monipur', 'Dhaka', '80', '200', '2021-10-31 19:02:40', '2022-12-10 04:25:25'),
(192, 17, 'Agargaon', 'Dhaka', '80', '200', '2021-10-31 19:02:40', '2022-12-10 04:25:25'),
(193, 1341, 'Mondir-Mirpur', 'Dhaka', '80', '200', '2021-10-31 19:02:40', '2022-12-10 04:25:25'),
(194, 1694, 'Mirpur - 6', 'Dhaka', '80', '200', '2021-10-31 19:02:40', '2022-12-10 04:25:25'),
(195, 90, 'Shah Ali Bag', 'Dhaka', '80', '200', '2021-10-31 19:02:40', '2022-12-10 04:25:25'),
(196, 18, 'Monipur', 'Dhaka', '80', '200', '2021-10-31 19:02:40', '2022-12-10 04:25:25'),
(197, 1342, 'Palasnagor', 'Dhaka', '80', '200', '2021-10-31 19:02:40', '2022-12-10 04:25:25'),
(198, 1343, 'Purobi', 'Dhaka', '80', '200', '2021-10-31 19:02:40', '2022-12-10 04:25:25'),
(199, 20, 'Ibrahimpur', 'Dhaka', '80', '200', '2021-10-31 19:02:40', '2022-12-10 04:25:25'),
(200, 1344, 'Rupnagor', 'Dhaka', '80', '200', '2021-10-31 19:02:40', '2022-12-10 04:25:25'),
(201, 1345, 'Senpara', 'Dhaka', '80', '200', '2021-10-31 19:02:40', '2022-12-10 04:25:25'),
(202, 315, 'Mirpur 2', 'Dhaka', '80', '200', '2021-10-31 19:02:40', '2022-12-10 04:25:25'),
(203, 1131, 'Birulia', 'Dhaka', '80', '200', '2021-10-31 19:02:40', '2022-12-10 04:25:25'),
(204, 1346, 'BRTA', 'Dhaka', '80', '200', '2021-10-31 19:02:40', '2022-12-10 04:25:25'),
(205, 22, 'Mirpur Cantonment', 'Dhaka', '80', '200', '2021-10-31 19:02:40', '2022-12-10 04:25:25'),
(206, 37, 'Dewanpara', 'Dhaka', '80', '200', '2021-10-31 19:02:40', '2022-12-10 04:25:25'),
(207, 1347, 'Zoo', 'Dhaka', '80', '200', '2021-10-31 19:02:40', '2022-12-10 04:25:25'),
(208, 23, 'Kafrul', 'Dhaka', '80', '200', '2021-10-31 19:02:40', '2022-12-10 04:25:25'),
(209, 40, 'Mastertek', 'Dhaka', '80', '200', '2021-10-31 19:02:40', '2022-12-10 04:25:25'),
(210, 1695, 'Mirpur - 7', 'Dhaka', '80', '200', '2021-10-31 19:02:40', '2022-12-10 04:25:25'),
(211, 24, 'Vashantek', 'Dhaka', '80', '200', '2021-10-31 19:02:40', '2022-12-10 04:25:25'),
(212, 41, 'Balughat', 'Dhaka', '80', '200', '2021-10-31 19:02:40', '2022-12-10 04:25:25'),
(213, 1696, 'Mirpur - 11', 'Dhaka', '80', '200', '2021-10-31 19:02:40', '2022-12-10 04:25:25'),
(214, 25, 'Manikdi', 'Dhaka', '80', '200', '2021-10-31 19:02:40', '2022-12-10 04:25:25'),
(215, 42, 'Barontek', 'Dhaka', '80', '200', '2021-10-31 19:02:40', '2022-12-10 04:25:25'),
(216, 1697, 'Mirpur - 11.5', 'Dhaka', '80', '200', '2021-10-31 19:02:40', '2022-12-10 04:25:25'),
(217, 26, 'Matikata', 'Dhaka', '80', '200', '2021-10-31 19:02:40', '2022-12-10 04:25:25'),
(218, 43, 'Goltek', 'Dhaka', '80', '200', '2021-10-31 19:02:40', '2022-12-10 04:25:25'),
(219, 1698, 'Mirpur - 12', 'Dhaka', '80', '200', '2021-10-31 19:02:40', '2022-12-10 04:25:25'),
(220, 28, 'Rupnagar Residential Area', 'Dhaka', '80', '200', '2021-10-31 19:02:40', '2022-12-10 04:25:25'),
(221, 1699, 'Mirpur - 13', 'Dhaka', '80', '200', '2021-10-31 19:02:40', '2022-12-10 04:25:25'),
(222, 1165, 'Kallanpur', 'Dhaka', '80', '200', '2021-10-31 19:02:40', '2022-12-10 04:25:25'),
(223, 29, 'Duaripara', 'Dhaka', '80', '200', '2021-10-31 19:02:40', '2022-12-10 04:25:25'),
(224, 1700, 'Mirpur - 15', 'Dhaka', '80', '200', '2021-10-31 19:02:40', '2022-12-10 04:25:25'),
(225, 1166, 'Amin Bazar', 'Dhaka', '150', '510', '2021-10-31 19:02:40', '2022-12-14 10:16:43'),
(226, 30, 'Rainkhola', 'Dhaka', '80', '200', '2021-10-31 19:02:40', '2022-12-10 04:25:25'),
(227, 1701, 'Mirpur - 14', 'Dhaka', '80', '200', '2021-10-31 19:02:40', '2022-12-10 04:25:25'),
(228, 1167, 'Lalkuthi', 'Dhaka', '80', '200', '2021-10-31 19:02:40', '2022-12-10 04:25:25'),
(229, 31, 'Mirpur Diabari', 'Dhaka', '80', '200', '2021-10-31 19:02:40', '2022-12-10 04:25:25'),
(230, 1168, 'Mirpur 1', 'Dhaka', '80', '200', '2021-10-31 19:02:40', '2022-12-10 04:25:25'),
(231, 32, 'Mazar Road', 'Dhaka', '80', '200', '2021-10-31 19:02:40', '2022-12-10 04:25:25'),
(232, 1169, 'Tolarbag', 'Dhaka', '80', '200', '2021-10-31 19:02:40', '2022-12-10 04:25:25'),
(233, 33, 'Shagufta', 'Dhaka', '80', '200', '2021-10-31 19:02:40', '2022-12-10 04:25:25'),
(234, 1594, 'Arambag (Mirpur)', 'Dhaka', '80', '200', '2021-10-31 19:02:40', '2022-12-10 04:25:25'),
(235, 1170, 'Ahmed Nagar', 'Dhaka', '80', '200', '2021-10-31 19:02:40', '2022-12-10 04:25:25'),
(236, 1331, 'Mirpur 10', 'Dhaka', '80', '200', '2021-10-31 19:02:40', '2022-12-10 04:25:25'),
(237, 1171, 'Paikpara', 'Dhaka', '80', '200', '2021-10-31 19:02:40', '2022-12-10 04:25:25'),
(238, 1172, 'Pirerbag', 'Dhaka', '80', '200', '2021-10-31 19:02:40', '2022-12-10 04:25:25'),
(239, 35, 'Baigertek', 'Dhaka', '80', '200', '2021-10-31 19:02:40', '2022-12-10 04:25:25'),
(240, 1173, 'Taltola (Mirpur)', 'Dhaka', '80', '200', '2021-10-31 19:02:40', '2022-12-10 04:25:25'),
(241, 36, 'Madina nagar', 'Dhaka', '80', '200', '2021-10-31 19:02:40', '2022-12-10 04:25:25'),
(242, 1174, 'MES Colony', 'Dhaka', '80', '200', '2021-10-31 19:02:40', '2022-12-10 04:25:25'),
(243, 1175, 'Zia Colony', 'Dhaka', '80', '200', '2021-10-31 19:02:40', '2022-12-10 04:25:25'),
(244, 275, 'Kazipara', 'Dhaka', '80', '200', '2021-10-31 19:02:40', '2022-12-10 04:25:25'),
(245, 1176, 'Ajiz Market', 'Dhaka', '80', '200', '2021-10-31 19:02:40', '2022-12-10 04:25:25'),
(246, 276, 'Shewrapara', 'Dhaka', '80', '200', '2021-10-31 19:02:40', '2022-12-10 04:25:25'),
(247, 5, 'Kallyanpur', 'Dhaka', '80', '200', '2021-10-31 19:02:40', '2022-12-10 04:25:25'),
(248, 139, 'Fakirapul', 'Dhaka', '80', '200', '2021-10-31 19:02:40', '2022-12-10 04:25:25'),
(249, 152, 'Shantibag', 'Dhaka', '80', '200', '2021-10-31 19:02:40', '2022-12-10 04:25:25'),
(250, 140, 'Kakrail', 'Dhaka', '80', '200', '2021-10-31 19:02:40', '2022-12-10 04:25:25'),
(251, 153, 'Baily Road', 'Dhaka', '80', '200', '2021-10-31 19:02:40', '2022-12-10 04:25:25'),
(252, 154, 'Minto Road', 'Dhaka', '80', '200', '2021-10-31 19:02:40', '2022-12-10 04:25:25'),
(253, 69, 'Hajipara (Rampura)', 'Dhaka', '80', '200', '2021-10-31 19:02:40', '2022-12-10 04:25:25'),
(254, 141, 'Naya Paltan', 'Dhaka', '80', '200', '2021-10-31 19:02:40', '2022-12-10 04:25:25'),
(255, 142, 'Bijoynagar (Paltan)', 'Dhaka', '80', '200', '2021-10-31 19:02:40', '2022-12-10 04:25:25'),
(256, 156, 'Eskaton Garden Road', 'Dhaka', '80', '200', '2021-10-31 19:02:40', '2022-12-10 04:25:25'),
(257, 143, 'Press Club', 'Dhaka', '80', '200', '2021-10-31 19:02:40', '2022-12-10 04:25:25'),
(258, 144, 'High Court', 'Dhaka', '80', '200', '2021-10-31 19:02:40', '2022-12-10 04:25:25'),
(259, 157, 'Eskaton', 'Dhaka', '80', '200', '2021-10-31 19:02:40', '2022-12-10 04:25:25'),
(260, 158, 'Moghbazar', 'Dhaka', '80', '200', '2021-10-31 19:02:40', '2022-12-10 04:25:25'),
(261, 288, 'Purana Paltan', 'Dhaka', '80', '200', '2021-10-31 19:02:40', '2022-12-10 04:25:25'),
(262, 159, 'Mouchak', 'Dhaka', '80', '200', '2021-10-31 19:02:40', '2022-12-10 04:25:25'),
(263, 334, 'Arambag (Motijheel)', 'Dhaka', '80', '200', '2021-10-31 19:02:40', '2022-12-10 04:25:25'),
(264, 160, 'Malibag', 'Dhaka', '80', '200', '2021-10-31 19:02:40', '2022-12-10 04:25:25'),
(265, 161, 'Rampura', 'Dhaka', '80', '200', '2021-10-31 19:02:40', '2022-12-10 04:25:25'),
(266, 1207, 'Buddho Mondir', 'Dhaka', '80', '200', '2021-10-31 19:02:40', '2022-12-10 04:25:25'),
(267, 1208, 'Sipahibag', 'Dhaka', '80', '200', '2021-10-31 19:02:40', '2022-12-10 04:25:25'),
(268, 1636, 'Banasree Block - A', 'Dhaka', '80', '200', '2021-10-31 19:02:40', '2022-12-10 04:25:25'),
(269, 1209, 'TT Para', 'Dhaka', '80', '200', '2021-10-31 19:02:40', '2022-12-10 04:25:25'),
(270, 1637, 'Banasree Block - B', 'Dhaka', '80', '200', '2021-10-31 19:02:40', '2022-12-10 04:25:25'),
(271, 165, 'Bashabo', 'Dhaka', '80', '200', '2021-10-31 19:02:40', '2022-12-10 04:25:25'),
(272, 1638, 'Banasree Block - C', 'Dhaka', '80', '200', '2021-10-31 19:02:40', '2022-12-10 04:25:25'),
(273, 1132, 'Shahjahanpur (Dhaka)', 'Dhaka', '80', '200', '2021-10-31 19:02:40', '2022-12-10 04:25:25'),
(274, 166, 'Khilgaon', 'Dhaka', '80', '200', '2021-10-31 19:02:40', '2022-12-10 04:25:25'),
(275, 1639, 'Banasree Block - D', 'Dhaka', '80', '200', '2021-10-31 19:02:40', '2022-12-10 04:25:25'),
(276, 1640, 'Banasree Block - E', 'Dhaka', '80', '200', '2021-10-31 19:02:40', '2022-12-10 04:25:25'),
(277, 319, 'Siddweswari', 'Dhaka', '80', '200', '2021-10-31 19:02:40', '2022-12-10 04:25:25'),
(278, 167, 'Middle Bashabo', 'Dhaka', '80', '200', '2021-10-31 19:02:40', '2022-12-10 04:25:25'),
(279, 1641, 'Banasree Block - F', 'Dhaka', '80', '200', '2021-10-31 19:02:40', '2022-12-10 04:25:25'),
(280, 168, 'Goran', 'Dhaka', '80', '200', '2021-10-31 19:02:40', '2022-12-10 04:25:25'),
(281, 1642, 'Banasree Block - G', 'Dhaka', '80', '200', '2021-10-31 19:02:40', '2022-12-10 04:25:25'),
(282, 169, 'Madartek', 'Dhaka', '80', '200', '2021-10-31 19:02:40', '2022-12-10 04:25:25'),
(283, 396, 'Nandipara', 'Dhaka', '80', '200', '2021-10-31 19:02:40', '2022-12-10 04:25:25'),
(284, 1643, 'Banasree Block - H', 'Dhaka', '80', '200', '2021-10-31 19:02:40', '2022-12-10 04:25:25'),
(285, 187, 'Malibagh Taltola', 'Dhaka', '80', '200', '2021-10-31 19:02:40', '2022-12-10 04:25:25'),
(286, 170, 'Manik Nagar', 'Dhaka', '80', '200', '2021-10-31 19:02:40', '2022-12-10 04:25:25'),
(287, 171, 'Shahjahanpur', 'Dhaka', '80', '200', '2021-10-31 19:02:40', '2022-12-10 04:25:25'),
(288, 1644, 'Banasree Block - I', 'Dhaka', '80', '200', '2021-10-31 19:02:40', '2022-12-10 04:25:25'),
(289, 1324, 'Gulbagh', 'Dhaka', '80', '200', '2021-10-31 19:02:40', '2022-12-10 04:25:25'),
(290, 1137, 'Haterrjheel', 'Dhaka', '80', '200', '2021-10-31 19:02:40', '2022-12-10 04:25:25'),
(291, 125, 'Tikatuly', 'Dhaka', '80', '200', '2021-10-31 19:02:40', '2022-12-10 04:25:25'),
(292, 126, 'Motijheel', 'Dhaka', '80', '200', '2021-10-31 19:02:40', '2022-12-10 04:25:25'),
(293, 172, 'Banasree (Rampura)', 'Dhaka', '80', '200', '2021-10-31 19:02:40', '2022-12-10 04:25:25'),
(294, 403, 'Gopibag', 'Dhaka', '80', '200', '2021-10-31 19:02:40', '2022-12-10 04:25:25'),
(295, 1645, 'Banasree Block - J', 'Dhaka', '80', '200', '2021-10-31 19:02:40', '2022-12-10 04:25:25'),
(296, 189, 'Sabujbag', 'Dhaka', '80', '200', '2021-10-31 19:02:40', '2022-12-10 04:25:25'),
(297, 1325, 'Meradiya Bazar', 'Dhaka', '80', '200', '2021-10-31 19:02:40', '2022-12-10 04:25:25'),
(298, 173, 'Meradia', 'Dhaka', '80', '200', '2021-10-31 19:02:40', '2022-12-10 04:25:25'),
(299, 1646, 'Banasree Block - K', 'Dhaka', '80', '200', '2021-10-31 19:02:40', '2022-12-10 04:25:25'),
(300, 190, 'Shiddheswari', 'Dhaka', '80', '200', '2021-10-31 19:02:40', '2022-12-10 04:25:25'),
(301, 1326, 'Mirbagh', 'Dhaka', '80', '200', '2021-10-31 19:02:40', '2022-12-10 04:25:25'),
(302, 1647, 'Banasree Block - L', 'Dhaka', '80', '200', '2021-10-31 19:02:40', '2022-12-10 04:25:25'),
(303, 1327, 'Modhubagh', 'Dhaka', '80', '200', '2021-10-31 19:02:40', '2022-12-10 04:25:25'),
(304, 1328, 'Rampura TV center', 'Dhaka', '80', '200', '2021-10-31 19:02:40', '2022-12-10 04:25:25'),
(305, 1648, 'Banasree Block - M', 'Dhaka', '80', '200', '2021-10-31 19:02:40', '2022-12-10 04:25:25'),
(306, 266, 'Shegunbagicha', 'Dhaka', '80', '200', '2021-10-31 19:02:40', '2022-12-10 04:25:25'),
(307, 177, 'Mughdapara', 'Dhaka', '80', '200', '2021-10-31 19:02:40', '2022-12-10 04:25:25'),
(308, 1649, 'Banasree Block - N', 'Dhaka', '80', '200', '2021-10-31 19:02:40', '2022-12-10 04:25:25'),
(309, 267, 'Rajarbag', 'Dhaka', '80', '200', '2021-10-31 19:02:40', '2022-12-10 04:25:25'),
(310, 1330, 'Ulan road', 'Dhaka', '80', '200', '2021-10-31 19:02:40', '2022-12-10 04:25:25'),
(311, 1223, 'Purbo Rampura', 'Dhaka', '80', '200', '2021-10-31 19:02:40', '2022-12-10 04:25:25'),
(312, 1251, 'Chamelibag', 'Dhaka', '80', '200', '2021-10-31 19:02:40', '2022-12-10 04:25:25'),
(313, 181, 'Hatirjheel', 'Dhaka', '80', '200', '2021-10-31 19:02:40', '2022-12-10 04:25:25'),
(314, 134, 'Kamalapur', 'Dhaka', '80', '200', '2021-10-31 19:02:40', '2022-12-10 04:25:25'),
(315, 182, 'Banglamotor', 'Dhaka', '80', '200', '2021-10-31 19:02:40', '2022-12-10 04:25:25'),
(316, 1128, 'Manda(Dhaka)', 'Dhaka', '80', '200', '2021-10-31 19:02:40', '2022-12-10 04:25:25'),
(317, 1596, 'Nazimuddin Road (Malibag)', 'Dhaka', '80', '200', '2021-10-31 19:02:40', '2022-12-10 04:25:25'),
(318, 150, 'Ramna', 'Dhaka', '80', '200', '2021-10-31 19:02:40', '2022-12-10 04:25:25'),
(319, 137, 'Dainik Bangla Mor', 'Dhaka', '80', '200', '2021-10-31 19:02:40', '2022-12-10 04:25:25'),
(320, 151, 'Shantinagar', 'Dhaka', '80', '200', '2021-10-31 19:02:40', '2022-12-10 04:25:25'),
(321, 1657, 'Uttara Sector - 15', 'Dhaka', '80', '200', '2021-10-31 19:02:40', '2022-12-10 04:25:25'),
(322, 324, 'Dokshingaon', 'Dhaka', '80', '200', '2021-10-31 19:02:40', '2022-12-10 04:25:25'),
(323, 1686, 'Uttara Sector - 16', 'Dhaka', '80', '200', '2021-10-31 19:02:40', '2022-12-10 04:25:25'),
(324, 1152, 'Uttara Sector 5', 'Dhaka', '80', '200', '2021-10-31 19:02:40', '2022-12-10 04:25:25'),
(325, 1687, 'Uttara Sector - 17', 'Dhaka', '80', '200', '2021-10-31 19:02:40', '2022-12-10 04:25:25'),
(326, 1153, 'Uttara Sector 14', 'Dhaka', '80', '200', '2021-10-31 19:02:40', '2022-12-10 04:25:25'),
(327, 1688, 'Uttara Sector - 18', 'Dhaka', '80', '200', '2021-10-31 19:02:40', '2022-12-10 04:25:25'),
(328, 1154, 'Uttara Sector 3', 'Dhaka', '80', '200', '2021-10-31 19:02:40', '2022-12-10 04:25:25'),
(329, 1155, 'Uttara Sector 7', 'Dhaka', '80', '200', '2021-10-31 19:02:40', '2022-12-10 04:25:25'),
(330, 1156, 'Uttara Sector 9', 'Dhaka', '80', '200', '2021-10-31 19:02:40', '2022-12-10 04:25:25'),
(331, 1157, 'Uttara Sector 11', 'Dhaka', '80', '200', '2021-10-31 19:02:40', '2022-12-10 04:25:25'),
(332, 1158, 'Nalbhog', 'Dhaka', '80', '200', '2021-10-31 19:02:40', '2022-12-10 04:25:25'),
(333, 1160, 'Phulbaria', 'Dhaka', '80', '200', '2021-10-31 19:02:40', '2022-12-10 04:25:25'),
(334, 352, 'Kamarpara', 'Dhaka', '80', '200', '2021-10-31 19:02:40', '2022-12-10 04:25:25'),
(335, 1161, 'Dhour', 'Dhaka', '80', '200', '2021-10-31 19:02:40', '2022-12-10 04:25:25'),
(336, 1295, 'Ranavola', 'Dhaka', '80', '200', '2021-10-31 19:02:40', '2022-12-10 04:25:25'),
(337, 1162, 'Bhatuliya', 'Dhaka', '80', '200', '2021-10-31 19:02:40', '2022-12-10 04:25:25'),
(338, 1318, 'Ahalia-Uttara', 'Dhaka', '80', '200', '2021-10-31 19:02:40', '2022-12-10 04:25:25'),
(339, 1320, 'Diabari', 'Dhaka', '80', '200', '2021-10-31 19:02:40', '2022-12-10 04:25:25'),
(340, 1321, 'Habib Market-Uttara', 'Dhaka', '80', '200', '2021-10-31 19:02:40', '2022-12-10 04:25:25'),
(341, 1322, 'Pakuria-Uttara', 'Dhaka', '80', '200', '2021-10-31 19:02:40', '2022-12-10 04:25:25'),
(342, 1163, 'Bamnartek', 'Dhaka', '80', '200', '2021-10-31 19:02:40', '2022-12-10 04:25:25'),
(343, 1164, 'Turag', 'Dhaka', '80', '200', '2021-10-31 19:02:40', '2022-12-10 04:25:25'),
(344, 1650, 'Uttara Sector - 1', 'Dhaka', '80', '200', '2021-10-31 19:02:40', '2022-12-10 04:25:25'),
(345, 34, 'Bawnia', 'Dhaka', '80', '200', '2021-10-31 19:02:40', '2022-12-10 04:25:25'),
(346, 1654, 'Uttara Sector - 10', 'Dhaka', '80', '200', '2021-10-31 19:02:40', '2022-12-10 04:25:25'),
(347, 1655, 'Uttara Sector - 12', 'Dhaka', '80', '200', '2021-10-31 19:02:40', '2022-12-10 04:25:25'),
(348, 1656, 'Uttara Sector - 13', 'Dhaka', '80', '200', '2021-10-31 19:02:40', '2022-12-10 04:25:25'),
(349, 1257, 'Kotwali (Puran Dhaka)', 'Dhaka', '80', '200', '2021-10-31 19:02:40', '2022-12-10 04:25:25'),
(350, 113, 'Nawabgonj Puran Dhaka', 'Dhaka', '80', '200', '2021-10-31 19:02:40', '2022-12-10 04:25:25'),
(351, 1258, 'Railway Colony', 'Dhaka', '80', '200', '2021-10-31 19:02:40', '2022-12-10 04:25:25'),
(352, 1259, 'Rajar Dewri', 'Dhaka', '80', '200', '2021-10-31 19:02:40', '2022-12-10 04:25:25'),
(353, 284, 'Sutrapur', 'Dhaka', '80', '200', '2021-10-31 19:02:40', '2022-12-10 04:25:25'),
(354, 1261, 'Sat rowja', 'Dhaka', '80', '200', '2021-10-31 19:02:40', '2022-12-10 04:25:25'),
(355, 286, 'Kamrangichar', 'Dhaka', '80', '200', '2021-10-31 19:02:40', '2022-12-10 04:25:25'),
(356, 1262, 'Tantibazar', 'Dhaka', '80', '200', '2021-10-31 19:02:40', '2022-12-10 04:25:25'),
(357, 146, 'Dhaka Medical', 'Dhaka', '80', '200', '2021-10-31 19:02:40', '2022-12-10 04:25:25'),
(358, 147, 'Bongo Bondhu Avenue', 'Dhaka', '80', '200', '2021-10-31 19:02:40', '2022-12-10 04:25:25'),
(359, 346, 'Armanitola', 'Dhaka', '80', '200', '2021-10-31 19:02:40', '2022-12-10 04:25:25'),
(360, 349, 'Islambag', 'Dhaka', '80', '200', '2021-10-31 19:02:40', '2022-12-10 04:25:25'),
(361, 354, 'Mitford', 'Dhaka', '80', '200', '2021-10-31 19:02:40', '2022-12-10 04:25:25'),
(362, 117, 'Lalbagh', 'Dhaka', '80', '200', '2021-10-31 19:02:40', '2022-12-10 04:25:25'),
(363, 355, 'Shakhari Bazar', 'Dhaka', '80', '200', '2021-10-31 19:02:40', '2022-12-10 04:25:25'),
(364, 118, 'Chawkbazar (Dhaka)', 'Dhaka', '80', '200', '2021-10-31 19:02:40', '2022-12-10 04:25:25'),
(365, 356, 'Katherpol', 'Dhaka', '80', '200', '2021-10-31 19:02:40', '2022-12-10 04:25:25'),
(366, 316, 'Bongshal', 'Dhaka', '80', '200', '2021-10-31 19:02:40', '2022-12-10 04:25:25'),
(367, 119, 'Naya Bazar', 'Dhaka', '80', '200', '2021-10-31 19:02:40', '2022-12-10 04:25:25'),
(368, 357, 'Bangla Bazar', 'Dhaka', '80', '200', '2021-10-31 19:02:40', '2022-12-10 04:25:25'),
(369, 120, 'Tatibazar', 'Dhaka', '80', '200', '2021-10-31 19:02:40', '2022-12-10 04:25:25'),
(370, 358, 'Patuatuly', 'Dhaka', '80', '200', '2021-10-31 19:02:40', '2022-12-10 04:25:25'),
(371, 121, 'Luxmi Bazar', 'Dhaka', '80', '200', '2021-10-31 19:02:40', '2022-12-10 04:25:25'),
(372, 123, 'Puran Dhaka', 'Dhaka', '80', '200', '2021-10-31 19:02:40', '2022-12-10 04:25:25'),
(373, 124, 'Siddique Bazar', 'Dhaka', '80', '200', '2021-10-31 19:02:40', '2022-12-10 04:25:25'),
(374, 397, 'Nazira Bazar', 'Dhaka', '80', '200', '2021-10-31 19:02:40', '2022-12-10 04:25:25'),
(375, 127, 'Nawabpur', 'Dhaka', '80', '200', '2021-10-31 19:02:40', '2022-12-10 04:25:25'),
(376, 128, 'Kaptan Bazar', 'Dhaka', '80', '200', '2021-10-31 19:02:40', '2022-12-10 04:25:25'),
(377, 263, 'Dolaikhal', 'Dhaka', '80', '200', '2021-10-31 19:02:40', '2022-12-10 04:25:25'),
(378, 1248, 'Mahut Tuli', 'Dhaka', '80', '200', '2021-10-31 19:02:40', '2022-12-10 04:25:25'),
(379, 129, 'Gulistan', 'Dhaka', '80', '200', '2021-10-31 19:02:40', '2022-12-10 04:25:25'),
(380, 406, 'Sadarghat (Dhaka)', 'Dhaka', '80', '200', '2021-10-31 19:02:40', '2022-12-10 04:25:25'),
(381, 1249, 'Alubazar', 'Dhaka', '80', '200', '2021-10-31 19:02:40', '2022-12-10 04:25:25'),
(382, 130, 'Bongo Bazar', 'Dhaka', '80', '200', '2021-10-31 19:02:40', '2022-12-10 04:25:25'),
(383, 407, 'Kaltabazar', 'Dhaka', '80', '200', '2021-10-31 19:02:40', '2022-12-10 04:25:25'),
(384, 1250, 'Badam Toli', 'Dhaka', '80', '200', '2021-10-31 19:02:40', '2022-12-10 04:25:25'),
(385, 131, 'Chankarpul', 'Dhaka', '80', '200', '2021-10-31 19:02:40', '2022-12-10 04:25:25'),
(386, 269, 'Babubazar', 'Dhaka', '80', '200', '2021-10-31 19:02:40', '2022-12-10 04:25:25'),
(387, 270, 'Islampur(Dhaka)', 'Dhaka', '80', '200', '2021-10-31 19:02:40', '2022-12-10 04:25:25'),
(388, 132, 'Palashi', 'Dhaka', '80', '200', '2021-10-31 19:02:40', '2022-12-10 04:25:25'),
(389, 409, 'Gandaria', 'Dhaka', '80', '200', '2021-10-31 19:02:40', '2022-12-10 04:25:25'),
(390, 1595, 'Nazimuddin Road (Puran Dhaka)', 'Dhaka', '80', '200', '2021-10-31 19:02:40', '2022-12-10 04:25:25'),
(391, 271, 'Imamgonj', 'Dhaka', '80', '200', '2021-10-31 19:02:40', '2022-12-10 04:25:25'),
(392, 1252, 'Dholaikhal', 'Dhaka', '80', '200', '2021-10-31 19:02:40', '2022-12-10 04:25:25'),
(393, 272, 'Nayabazar', 'Dhaka', '80', '200', '2021-10-31 19:02:40', '2022-12-10 04:25:25'),
(394, 1253, 'Doyagonj', 'Dhaka', '80', '200', '2021-10-31 19:02:40', '2022-12-10 04:25:25'),
(395, 1254, 'Farashgong', 'Dhaka', '80', '200', '2021-10-31 19:02:40', '2022-12-10 04:25:25'),
(396, 135, 'Wari', 'Dhaka', '80', '200', '2021-10-31 19:02:40', '2022-12-10 04:25:25'),
(397, 136, 'Narinda', 'Dhaka', '80', '200', '2021-10-31 19:02:40', '2022-12-10 04:25:25'),
(398, 184, 'Bakshibazar', 'Dhaka', '80', '200', '2021-10-31 19:02:40', '2022-12-10 04:25:25'),
(399, 1395, 'Firozshah', 'Chittagong', '150', '510', '2021-10-31 19:02:40', '2022-12-10 04:22:52'),
(400, 1396, 'GEC', 'Chittagong', '150', '510', '2021-10-31 19:02:40', '2022-12-10 04:22:52'),
(401, 1397, 'Halishahar', 'Chittagong', '150', '510', '2021-10-31 19:02:40', '2022-12-10 04:22:52'),
(402, 1398, 'Halishshar', 'Chittagong', '150', '510', '2021-10-31 19:02:40', '2022-12-10 04:22:52'),
(403, 1458, 'Sadarghat', 'Chittagong', '150', '510', '2021-10-31 19:02:40', '2022-12-10 04:22:52'),
(404, 1366, 'Cadet College', 'Chittagong', '150', '510', '2021-10-31 19:02:40', '2022-12-10 04:22:52'),
(405, 1367, 'Chandgaon', 'Chittagong', '150', '510', '2021-10-31 19:02:40', '2022-12-10 04:22:52'),
(406, 1368, 'Chattogram Airport', 'Chittagong', '150', '510', '2021-10-31 19:02:40', '2022-12-10 04:22:52'),
(407, 1369, 'Chattogram Bandar', 'Chittagong', '150', '510', '2021-10-31 19:02:40', '2022-12-10 04:22:52'),
(408, 1370, 'Chattogram Cantonment', 'Chittagong', '150', '510', '2021-10-31 19:02:40', '2022-12-10 04:22:52'),
(409, 1371, 'Chattogram Chawkbazar', 'Chittagong', '150', '510', '2021-10-31 19:02:40', '2022-12-10 04:22:52'),
(410, 1431, 'Mohard', 'Chittagong', '150', '510', '2021-10-31 19:02:40', '2022-12-10 04:22:52'),
(411, 1372, 'Chattogram Customs Acca', 'Chittagong', '150', '510', '2021-10-31 19:02:40', '2022-12-10 04:22:52'),
(412, 999, 'Sitakundu', 'Chittagong', '150', '510', '2021-10-31 19:02:40', '2022-12-10 04:22:52'),
(413, 1373, 'Chattogram GPO', 'Chittagong', '150', '510', '2021-10-31 19:02:40', '2022-12-10 04:22:52'),
(414, 1433, 'Nasirabad', 'Chittagong', '150', '510', '2021-10-31 19:02:40', '2022-12-10 04:22:52'),
(415, 1407, 'Jalalabad', 'Chittagong', '150', '510', '2021-10-31 19:02:40', '2022-12-10 04:22:52'),
(416, 1374, 'Chattogram New Market', 'Chittagong', '150', '510', '2021-10-31 19:02:40', '2022-12-10 04:22:52'),
(417, 1434, 'North Halishahar', 'Chittagong', '150', '510', '2021-10-31 19:02:40', '2022-12-10 04:22:52'),
(418, 1375, 'Chattogram Oxygen', 'Chittagong', '150', '510', '2021-10-31 19:02:40', '2022-12-10 04:22:52'),
(419, 1435, 'North Kattali', 'Chittagong', '150', '510', '2021-10-31 19:02:40', '2022-12-10 04:22:52'),
(420, 1349, 'Kotwali Chattogram', 'Chittagong', '150', '510', '2021-10-31 19:02:40', '2022-12-10 04:22:52'),
(421, 1135, 'Bondor (Chittagong)', 'Chittagong', '150', '510', '2021-10-31 19:02:40', '2022-12-10 04:22:52'),
(422, 1376, 'Chattogram Politechnic Institute', 'Chittagong', '150', '510', '2021-10-31 19:02:40', '2022-12-10 04:22:52'),
(423, 1436, 'North Katuli', 'Chittagong', '150', '510', '2021-10-31 19:02:40', '2022-12-10 04:22:52'),
(424, 1437, 'Noyabazar', 'Chittagong', '150', '510', '2021-10-31 19:02:40', '2022-12-10 04:22:52'),
(425, 1350, 'Agrabad', 'Chittagong', '150', '510', '2021-10-31 19:02:40', '2022-12-10 04:22:52'),
(426, 1464, 'Sitakunda Barabkunda', 'Chittagong', '150', '510', '2021-10-31 19:02:40', '2022-12-10 04:22:52'),
(427, 1136, 'Barahatia', 'Chittagong', '150', '510', '2021-10-31 19:02:40', '2022-12-10 04:22:52'),
(428, 1377, 'Chattogram Sailors Colony', 'Chittagong', '150', '510', '2021-10-31 19:02:40', '2022-12-10 04:22:52'),
(429, 1438, 'Pahartoli', 'Chittagong', '150', '510', '2021-10-31 19:02:40', '2022-12-10 04:22:52'),
(430, 1351, 'AK Khan', 'Chittagong', '150', '510', '2021-10-31 19:02:40', '2022-12-10 04:22:52'),
(431, 1465, 'Sitakunda Baroidhala', 'Chittagong', '150', '510', '2021-10-31 19:02:40', '2022-12-10 04:22:52'),
(432, 1378, 'Colonel Hat', 'Chittagong', '150', '510', '2021-10-31 19:02:40', '2022-12-10 04:22:52'),
(433, 1379, 'Combined Military Hospital (CMH)', 'Chittagong', '150', '510', '2021-10-31 19:02:40', '2022-12-10 04:22:52'),
(434, 1439, 'Panchlaish', 'Chittagong', '150', '510', '2021-10-31 19:02:40', '2022-12-10 04:22:52'),
(435, 1352, 'Al- Amin Baria Madra', 'Chittagong', '150', '510', '2021-10-31 19:02:40', '2022-12-10 04:22:52'),
(436, 1466, 'Sitakunda Bawashbaria', 'Chittagong', '150', '510', '2021-10-31 19:02:40', '2022-12-10 04:22:52'),
(437, 1380, 'Court Buliding', 'Chittagong', '150', '510', '2021-10-31 19:02:40', '2022-12-10 04:22:52'),
(438, 1440, 'Patenga', 'Chittagong', '150', '510', '2021-10-31 19:02:40', '2022-12-10 04:22:52'),
(439, 1353, 'Al- Amin Baria Madrasa', 'Chittagong', '150', '510', '2021-10-31 19:02:40', '2022-12-10 04:22:52'),
(440, 1467, 'Sitakunda Bhatiari', 'Chittagong', '150', '510', '2021-10-31 19:02:40', '2022-12-10 04:22:52'),
(441, 1354, 'Amin Jute Mills', 'Chittagong', '150', '510', '2021-10-31 19:02:40', '2022-12-10 04:22:52'),
(442, 1468, 'Sitakunda Fouzdarhat', 'Chittagong', '150', '510', '2021-10-31 19:02:40', '2022-12-10 04:22:52'),
(443, 1122, 'Chittagong Sadar', 'Chittagong', '150', '510', '2021-10-31 19:02:40', '2022-12-10 04:22:52'),
(444, 1382, 'Dakkshin Pahartoli', 'Chittagong', '150', '510', '2021-10-31 19:02:40', '2022-12-10 04:22:52'),
(445, 1355, 'Anandabazar', 'Chittagong', '150', '510', '2021-10-31 19:02:40', '2022-12-10 04:22:52'),
(446, 1469, 'Sitakunda Jafrabad', 'Chittagong', '150', '510', '2021-10-31 19:02:40', '2022-12-10 04:22:52'),
(447, 1383, 'Double Mooring', 'Chittagong', '150', '510', '2021-10-31 19:02:40', '2022-12-10 04:22:52'),
(448, 1443, 'Rampur', 'Chittagong', '150', '510', '2021-10-31 19:02:40', '2022-12-10 04:22:52'),
(449, 1470, 'Sitakunda Kumira', 'Chittagong', '150', '510', '2021-10-31 19:02:40', '2022-12-10 04:22:52'),
(450, 1471, 'South Halishahar', 'Chittagong', '150', '510', '2021-10-31 19:02:40', '2022-12-10 04:22:52'),
(451, 1444, 'Rampura TSO', 'Chittagong', '150', '510', '2021-10-31 19:02:40', '2022-12-10 04:22:52'),
(452, 1358, 'Bayezid Bostami', 'Chittagong', '150', '510', '2021-10-31 19:02:40', '2022-12-10 04:22:52'),
(453, 1473, 'Wazedia', 'Chittagong', '150', '510', '2021-10-31 19:02:40', '2022-12-10 04:22:52'),
(454, 1419, 'Kattuli', 'Chittagong', '150', '510', '2021-10-31 19:02:40', '2022-12-10 04:22:52'),
(455, 1420, 'Khulshi', 'Chittagong', '150', '510', '2021-10-31 19:02:40', '2022-12-10 04:22:52'),
(456, 1388, 'Export Processing', 'Chittagong', '150', '510', '2021-10-31 19:02:40', '2022-12-10 04:22:52'),
(457, 1423, 'Middle Patenga', 'Chittagong', '150', '510', '2021-10-31 19:02:40', '2022-12-10 04:22:52'),
(458, 1474, 'No area', 'Dhaka', '80', '200', '2021-10-31 19:02:40', '2022-12-10 04:25:25'),
(459, 448, 'CWH', 'Dhaka', '80', '200', '2021-10-31 19:02:40', '2022-12-10 04:25:25'),
(460, 292, 'Shyampur', 'Dhaka', '80', '200', '2021-10-31 19:02:40', '2022-12-10 04:25:25'),
(461, 296, 'Dholaipar', 'Dhaka', '80', '200', '2021-10-31 19:02:40', '2022-12-10 04:25:25'),
(462, 313, 'Shonir Akhra', 'Dhaka', '80', '200', '2021-10-31 19:02:40', '2022-12-10 04:25:25'),
(463, 1246, 'Mirhazirbagh', 'Dhaka', '80', '200', '2021-10-31 19:02:40', '2022-12-10 04:25:25'),
(464, 404, 'Shwamibag', 'Dhaka', '80', '200', '2021-10-31 19:02:40', '2022-12-10 04:25:25'),
(465, 405, 'Sayedabad', 'Dhaka', '80', '200', '2021-10-31 19:02:40', '2022-12-10 04:25:25'),
(466, 178, 'Golapbag (Dhaka)', 'Dhaka', '80', '200', '2021-10-31 19:02:40', '2022-12-10 04:25:25'),
(467, 408, 'Jurain', 'Dhaka', '80', '200', '2021-10-31 19:02:40', '2022-12-10 04:25:25'),
(468, 179, 'Jatrabari', 'Dhaka', '80', '200', '2021-10-31 19:02:40', '2022-12-10 04:25:25'),
(469, 411, 'RayerBag', 'Dhaka', '80', '200', '2021-10-31 19:02:40', '2022-12-10 04:25:25'),
(470, 412, 'Faridabad (Jatrabari)', 'Dhaka', '80', '200', '2021-10-31 19:02:40', '2022-12-10 04:25:25'),
(471, 1255, 'Dholpur', 'Dhaka', '80', '200', '2021-10-31 19:02:40', '2022-12-10 04:25:25'),
(472, 414, 'Donia', 'Dhaka', '80', '200', '2021-10-31 19:02:40', '2022-12-10 04:25:25'),
(473, 1597, 'Kodomtoli (Jatrabari)', 'Dhaka', '80', '200', '2021-10-31 19:02:40', '2022-12-10 04:25:25'),
(474, 415, 'Postogola', 'Dhaka', '80', '200', '2021-10-31 19:02:40', '2022-12-10 04:25:25'),
(475, 915, 'Fenchuganj', 'Sylhet', '150', '510', '2021-10-31 19:02:40', '2022-12-10 04:22:52'),
(476, 916, 'Gowainghat', 'Sylhet', '150', '510', '2021-10-31 19:02:40', '2022-12-10 04:22:52'),
(477, 917, 'Golapganj (Sylhet)', 'Sylhet', '150', '510', '2021-10-31 19:02:40', '2022-12-10 04:22:52'),
(478, 918, 'Jaintapur', 'Sylhet', '150', '510', '2021-10-31 19:02:40', '2022-12-10 04:22:52'),
(479, 920, 'Kanaighat', 'Sylhet', '150', '510', '2021-10-31 19:02:40', '2022-12-10 04:22:52'),
(480, 921, 'Amberkhana (Sylhet)', 'Sylhet', '150', '510', '2021-10-31 19:02:40', '2022-12-10 04:22:52'),
(481, 922, 'South Surma', 'Sylhet', '150', '510', '2021-10-31 19:02:40', '2022-12-10 04:22:52'),
(482, 1497, 'Akhalia', 'Sylhet', '150', '510', '2021-10-31 19:02:40', '2022-12-10 04:22:52'),
(483, 1498, 'Tilaghor', 'Sylhet', '150', '510', '2021-10-31 19:02:40', '2022-12-10 04:22:52'),
(484, 1499, 'Shibganj(sylhet)', 'Sylhet', '150', '510', '2021-10-31 19:02:40', '2022-12-10 04:22:52'),
(485, 1494, 'Zindabazar', 'Sylhet', '150', '510', '2021-10-31 19:02:40', '2022-12-10 04:22:52'),
(486, 1500, 'Uposhohor(Sylhet)', 'Sylhet', '150', '510', '2021-10-31 19:02:40', '2022-12-10 04:22:52'),
(487, 1495, 'Pathantula', 'Sylhet', '150', '510', '2021-10-31 19:02:40', '2022-12-10 04:22:52'),
(488, 1501, 'Kodomtoli', 'Sylhet', '150', '510', '2021-10-31 19:02:40', '2022-12-10 04:22:52'),
(489, 1496, 'Subidbazar', 'Sylhet', '150', '510', '2021-10-31 19:02:40', '2022-12-10 04:22:52'),
(490, 1502, 'Sheikhghat.', 'Sylhet', '150', '510', '2021-10-31 19:02:40', '2022-12-10 04:22:52'),
(491, 1503, 'Majortila', 'Sylhet', '150', '510', '2021-10-31 19:02:40', '2022-12-10 04:22:52'),
(492, 1504, 'Subhanighat', 'Sylhet', '150', '510', '2021-10-31 19:02:40', '2022-12-10 04:22:52'),
(493, 911, 'Balaganj', 'Sylhet', '150', '510', '2021-10-31 19:02:40', '2022-12-10 04:22:52'),
(494, 913, 'Biswanath', 'Sylhet', '150', '510', '2021-10-31 19:02:40', '2022-12-10 04:22:52'),
(495, 914, 'Companyganj (Sylhet)', 'Sylhet', '150', '510', '2021-10-31 19:02:40', '2022-12-10 04:22:52'),
(496, 1284, 'Khartail', 'Dhaka', '80', '200', '2021-10-31 19:02:40', '2022-12-10 04:25:25'),
(497, 1542, 'Jinumarket', 'Gazipur', '150', '510', '2021-10-31 19:02:40', '2022-12-10 04:22:52'),
(498, 1285, 'Majukhan', 'Dhaka', '80', '200', '2021-10-31 19:02:40', '2022-12-10 04:25:25'),
(499, 1543, 'T & T(Gazipur)', 'Gazipur', '150', '510', '2021-10-31 19:02:40', '2022-12-10 04:22:52'),
(500, 1197, 'Ershadnagar', 'Dhaka', '80', '200', '2021-10-31 19:02:40', '2022-12-10 04:25:25'),
(501, 1286, 'Milgate', 'Dhaka', '80', '200', '2021-10-31 19:02:40', '2022-12-10 04:25:25'),
(502, 1544, 'Shilmun', 'Gazipur', '150', '510', '2021-10-31 19:02:40', '2022-12-10 04:22:52'),
(503, 1198, 'Sataish', 'Dhaka', '80', '200', '2021-10-31 19:02:40', '2022-12-10 04:25:25'),
(504, 1287, 'National University', 'Dhaka', '80', '200', '2021-10-31 19:02:40', '2022-12-10 04:25:25'),
(505, 1545, 'Mudafa', 'Gazipur', '150', '510', '2021-10-31 19:02:40', '2022-12-10 04:22:52'),
(506, 1288, 'Surtaranga', 'Dhaka', '80', '200', '2021-10-31 19:02:40', '2022-12-10 04:25:25'),
(507, 1546, 'Khapara', 'Gazipur', '150', '510', '2021-10-31 19:02:40', '2022-12-10 04:22:52'),
(508, 1289, 'Targach', 'Dhaka', '80', '200', '2021-10-31 19:02:40', '2022-12-10 04:25:25'),
(509, 1547, 'Malakerbari', 'Gazipur', '150', '510', '2021-10-31 19:02:40', '2022-12-10 04:22:52'),
(510, 1263, 'Khairtail', 'Dhaka', '80', '200', '2021-10-31 19:02:40', '2022-12-10 04:25:25'),
(511, 1290, 'Rail Station', 'Dhaka', '80', '200', '2021-10-31 19:02:40', '2022-12-10 04:25:25'),
(512, 1548, 'Bypass Road (Gazipur)', 'Gazipur', '150', '510', '2021-10-31 19:02:40', '2022-12-10 04:22:52'),
(513, 1549, 'Kodda', 'Gazipur', '150', '510', '2021-10-31 19:02:40', '2022-12-10 04:22:52'),
(514, 1264, 'Bonomala', 'Dhaka', '80', '200', '2021-10-31 19:02:40', '2022-12-10 04:25:25'),
(515, 1291, 'Boro Dewra', 'Dhaka', '80', '200', '2021-10-31 19:02:40', '2022-12-10 04:25:25'),
(516, 1550, 'Duet Road', 'Gazipur', '150', '510', '2021-10-31 19:02:40', '2022-12-10 04:22:52'),
(517, 1265, 'Morkun', 'Dhaka', '80', '200', '2021-10-31 19:02:40', '2022-12-10 04:25:25'),
(518, 1551, 'Shibbari', 'Gazipur', '150', '510', '2021-10-31 19:02:40', '2022-12-10 04:22:52'),
(519, 1552, 'Shimultoli', 'Gazipur', '150', '510', '2021-10-31 19:02:40', '2022-12-10 04:22:52'),
(520, 647, 'Chowrasta (Gazipur)', 'Gazipur', '150', '510', '2021-10-31 19:02:40', '2022-12-10 04:22:52'),
(521, 1188, 'Kunia', 'Dhaka', '80', '200', '2021-10-31 19:02:40', '2022-12-10 04:25:25'),
(522, 1553, 'Jorpukur', 'Gazipur', '150', '510', '2021-10-31 19:02:40', '2022-12-10 04:22:52'),
(523, 1189, 'Gacha', 'Dhaka', '80', '200', '2021-10-31 19:02:40', '2022-12-10 04:25:25'),
(524, 1190, 'Boro Bari', 'Dhaka', '80', '200', '2021-10-31 19:02:40', '2022-12-10 04:25:25'),
(525, 1554, 'Salna', 'Gazipur', '150', '510', '2021-10-31 19:02:40', '2022-12-10 04:22:52');
INSERT INTO `districts` (`id`, `area_id`, `area_name`, `district`, `shippingfee`, `partialpayment`, `created_at`, `updated_at`) VALUES
(526, 649, 'Kaliganj(Gazipur)', 'Gazipur', '150', '510', '2021-10-31 19:02:40', '2022-12-10 04:22:52'),
(527, 1191, 'Board Bazar', 'Dhaka', '80', '200', '2021-10-31 19:02:40', '2022-12-10 04:25:25'),
(528, 1192, 'Kamarjuri', 'Dhaka', '80', '200', '2021-10-31 19:02:40', '2022-12-10 04:25:25'),
(529, 1266, 'Bhadam', 'Dhaka', '80', '200', '2021-10-31 19:02:40', '2022-12-10 04:25:25'),
(530, 1193, 'Dattapara', 'Dhaka', '80', '200', '2021-10-31 19:02:40', '2022-12-10 04:25:25'),
(531, 1267, 'Boro Dewra Dakkhin Para', 'Dhaka', '80', '200', '2021-10-31 19:02:40', '2022-12-10 04:25:25'),
(532, 1194, 'Auchpara', 'Dhaka', '80', '200', '2021-10-31 19:02:40', '2022-12-10 04:25:25'),
(533, 1195, 'Cherag Ali', 'Dhaka', '80', '200', '2021-10-31 19:02:40', '2022-12-10 04:25:25'),
(534, 1269, 'Gopalpur', 'Dhaka', '80', '200', '2021-10-31 19:02:40', '2022-12-10 04:25:25'),
(535, 1196, 'Tongi Bazar (Dhaka)', 'Dhaka', '80', '200', '2021-10-31 19:02:40', '2022-12-10 04:25:25'),
(536, 1270, 'College Gate (Tongi)', 'Dhaka', '80', '200', '2021-10-31 19:02:40', '2022-12-10 04:25:25'),
(537, 1271, 'Boardbazar', 'Dhaka', '80', '200', '2021-10-31 19:02:40', '2022-12-10 04:25:25'),
(538, 1272, 'Gazipura', 'Dhaka', '80', '200', '2021-10-31 19:02:40', '2022-12-10 04:25:25'),
(539, 1273, 'Hossain Market (Tongi)', 'Dhaka', '80', '200', '2021-10-31 19:02:40', '2022-12-10 04:25:25'),
(540, 1274, 'Signboard (Gazipur)', 'Dhaka', '80', '200', '2021-10-31 19:02:40', '2022-12-10 04:25:25'),
(541, 1275, 'Joydebpur', 'Dhaka', '80', '200', '2021-10-31 19:02:40', '2022-12-10 04:25:25'),
(542, 1276, 'Dhirasrom', 'Dhaka', '80', '200', '2021-10-31 19:02:40', '2022-12-10 04:25:25'),
(543, 1277, 'Dattapara Road', 'Dhaka', '80', '200', '2021-10-31 19:02:40', '2022-12-10 04:25:25'),
(544, 1536, 'Pubail', 'Gazipur', '150', '510', '2021-10-31 19:02:40', '2022-12-10 04:22:52'),
(545, 1278, 'Badekomelosshor', 'Dhaka', '80', '200', '2021-10-31 19:02:40', '2022-12-10 04:25:25'),
(546, 1279, 'Borobari', 'Dhaka', '80', '200', '2021-10-31 19:02:40', '2022-12-10 04:25:25'),
(547, 1537, 'Mirerbazar', 'Gazipur', '150', '510', '2021-10-31 19:02:40', '2022-12-10 04:22:52'),
(548, 1280, 'Choidana', 'Dhaka', '80', '200', '2021-10-31 19:02:40', '2022-12-10 04:25:25'),
(549, 1538, 'Ulokhola', 'Gazipur', '150', '510', '2021-10-31 19:02:40', '2022-12-10 04:22:52'),
(550, 1281, 'Deger Chala', 'Dhaka', '80', '200', '2021-10-31 19:02:40', '2022-12-10 04:25:25'),
(551, 1539, 'Modhumita', 'Gazipur', '150', '510', '2021-10-31 19:02:40', '2022-12-10 04:22:52'),
(552, 1282, 'Gazcha', 'Dhaka', '80', '200', '2021-10-31 19:02:40', '2022-12-10 04:25:25'),
(553, 1540, 'Miraspara', 'Gazipur', '150', '510', '2021-10-31 19:02:40', '2022-12-10 04:22:52'),
(554, 63, 'Tongi', 'Gazipur', '150', '510', '2021-10-31 19:02:40', '2022-12-10 04:22:52'),
(555, 1283, 'Hariken', 'Dhaka', '80', '200', '2021-10-31 19:02:40', '2022-12-10 04:25:25'),
(556, 1541, 'Pagar', 'Gazipur', '150', '510', '2021-10-31 19:02:40', '2022-12-10 04:22:52'),
(557, 282, 'Ashulia', 'Dhaka', '150', '510', '2021-10-31 19:02:40', '2022-12-14 10:15:49'),
(558, 283, 'Amin Bazar', 'Dhaka', '150', '510', '2021-10-31 19:02:40', '2022-12-14 10:16:34'),
(559, 365, 'Dhamrai', 'Dhaka', '80', '200', '2021-10-31 19:02:40', '2022-12-10 04:25:25'),
(560, 1127, 'Baipayl', 'Dhaka', '80', '200', '2021-10-31 19:02:40', '2022-12-10 04:25:25'),
(561, 53, 'Savar', 'Dhaka', '150', '510', '2021-10-31 19:02:40', '2022-12-14 10:15:10'),
(562, 61, 'Savar Cantonment', 'Dhaka', '150', '510', '2021-10-31 19:02:40', '2022-12-14 10:14:50'),
(563, 1178, 'Aga Nagar', 'Dhaka', '80', '200', '2021-10-31 19:02:40', '2022-12-10 04:25:25'),
(564, 1179, 'Kathuria', 'Dhaka', '80', '200', '2021-10-31 19:02:40', '2022-12-10 04:25:25'),
(565, 1180, 'Goljarbag', 'Dhaka', '80', '200', '2021-10-31 19:02:40', '2022-12-10 04:25:25'),
(566, 1181, 'Nazirabag', 'Dhaka', '80', '200', '2021-10-31 19:02:40', '2022-12-10 04:25:25'),
(567, 1260, 'Hasnabad', 'Dhaka', '80', '200', '2021-10-31 19:02:40', '2022-12-10 04:25:25'),
(568, 1182, 'Kaliganj - Keraniganj', 'Dhaka', '150', '510', '2021-10-31 19:02:40', '2022-12-14 10:17:35'),
(569, 1183, 'Nazarganj', 'Dhaka', '80', '200', '2021-10-31 19:02:40', '2022-12-10 04:25:25'),
(570, 1184, 'Zinzira', 'Dhaka', '80', '200', '2021-10-31 19:02:40', '2022-12-10 04:25:25'),
(571, 305, 'Keranigonj', 'Dhaka', '150', '510', '2021-10-31 19:02:40', '2022-12-14 10:17:28'),
(572, 1125, 'Kalatia', 'Dhaka', '80', '200', '2021-10-31 19:02:40', '2022-12-10 04:25:25'),
(573, 1256, 'Kodomtoli(Keraniganj)', 'Dhaka', '150', '510', '2021-10-31 19:02:40', '2022-12-14 10:17:22'),
(574, 707, 'Bandar (Narayanganj)', 'Narayanganj', '150', '510', '2021-10-31 19:02:40', '2022-12-10 04:22:52'),
(575, 708, 'Chashara (Narayanganj)', 'Narayanganj', '150', '510', '2021-10-31 19:02:40', '2022-12-10 04:22:52'),
(576, 1658, 'Signboard (Narayanganj)', 'Narayanganj', '150', '510', '2021-10-31 19:02:40', '2022-12-10 04:22:52'),
(577, 1659, 'Jalkuri (Narayanganj)', 'Narayanganj', '150', '510', '2021-10-31 19:02:40', '2022-12-10 04:22:52'),
(578, 710, 'Sonargaon', 'Narayanganj', '150', '510', '2021-10-31 19:02:40', '2022-12-10 04:22:52'),
(579, 1689, 'Chittagong Road (Narayanganj)', 'Narayanganj', '150', '510', '2021-10-31 19:02:40', '2022-12-10 04:22:52'),
(580, 1133, 'Shanarpar (Narayanganj)', 'Narayanganj', '150', '510', '2021-10-31 19:02:40', '2022-12-10 04:22:52'),
(581, 1247, 'Bhuigarh-Narayangonj', 'Narayanganj', '150', '510', '2021-10-31 19:02:40', '2022-12-10 04:22:52'),
(582, 1123, 'Siddhirganj', 'Narayanganj', '150', '510', '2021-10-31 19:02:40', '2022-12-10 04:22:52'),
(583, 1124, 'Fatullah', 'Narayanganj', '150', '510', '2021-10-31 19:02:40', '2022-12-10 04:22:52'),
(584, 1680, 'Shibu Market (Narayanganj)', 'Narayanganj', '150', '510', '2021-10-31 19:02:40', '2022-12-10 04:22:52'),
(585, 1000, 'Barura', 'Comilla', '150', '510', '2021-10-31 19:02:40', '2022-12-10 04:22:52'),
(586, 1001, 'Brahmanpara', 'Comilla', '150', '510', '2021-10-31 19:02:40', '2022-12-10 04:22:52'),
(587, 1002, 'Burichang', 'Comilla', '150', '510', '2021-10-31 19:02:40', '2022-12-10 04:22:52'),
(588, 1003, 'Chandina', 'Comilla', '150', '510', '2021-10-31 19:02:40', '2022-12-10 04:22:52'),
(589, 1005, 'Comilla Sadar', 'Comilla', '150', '510', '2021-10-31 19:02:40', '2022-12-10 04:22:52'),
(590, 1007, 'Debiduar', 'Comilla', '150', '510', '2021-10-31 19:02:40', '2022-12-10 04:22:52'),
(591, 1015, 'Comilla Sadar South', 'Comilla', '150', '510', '2021-10-31 19:02:40', '2022-12-10 04:22:52'),
(592, 782, 'Batiaghata', 'Khulna', '150', '510', '2021-10-31 19:02:40', '2022-12-10 04:22:52'),
(593, 783, 'Dacope', 'Khulna', '150', '510', '2021-10-31 19:02:40', '2022-12-10 04:22:52'),
(594, 784, 'Dighalia', 'Khulna', '150', '510', '2021-10-31 19:02:40', '2022-12-10 04:22:52'),
(595, 785, 'Dumuria', 'Khulna', '150', '510', '2021-10-31 19:02:40', '2022-12-10 04:22:52'),
(596, 786, 'Phultala', 'Khulna', '150', '510', '2021-10-31 19:02:40', '2022-12-10 04:22:52'),
(597, 789, 'Rupsa', 'Khulna', '150', '510', '2021-10-31 19:02:40', '2022-12-10 04:22:52'),
(598, 790, 'Khalispur', 'Khulna', '150', '510', '2021-10-31 19:02:40', '2022-12-10 04:22:52'),
(599, 791, 'Sonadanga', 'Khulna', '150', '510', '2021-10-31 19:02:40', '2022-12-10 04:22:52'),
(600, 792, 'Khan jahan ali', 'Khulna', '150', '510', '2021-10-31 19:02:40', '2022-12-10 04:22:52'),
(601, 793, 'Doulatpur', 'Khulna', '150', '510', '2021-10-31 19:02:40', '2022-12-10 04:22:52'),
(602, 1120, 'Khulna Sadar', 'Khulna', '150', '510', '2021-10-31 19:02:40', '2022-12-10 04:22:52'),
(603, 794, 'Terokhada', 'Khulna', '150', '510', '2021-10-31 19:02:40', '2022-12-10 04:22:52'),
(604, 1528, 'Chorpara (Mymensingh)', 'Mymensingh', '150', '510', '2021-10-31 19:02:40', '2022-12-10 04:22:52'),
(605, 1529, 'Kachijhuli', 'Mymensingh', '150', '510', '2021-10-31 19:02:40', '2022-12-10 04:22:52'),
(606, 695, 'Dhubaura', 'Mymensingh', '150', '510', '2021-10-31 19:02:40', '2022-12-10 04:22:52'),
(607, 1530, 'College Road (Mymensigh)', 'Mymensingh', '150', '510', '2021-10-31 19:02:40', '2022-12-10 04:22:52'),
(608, 696, 'Fulbaria (Mymensingh)', 'Mymensingh', '150', '510', '2021-10-31 19:02:40', '2022-12-10 04:22:52'),
(609, 1531, 'Akua', 'Mymensingh', '150', '510', '2021-10-31 19:02:40', '2022-12-10 04:22:52'),
(610, 697, 'Fulpur', 'Mymensingh', '150', '510', '2021-10-31 19:02:40', '2022-12-10 04:22:52'),
(611, 1532, 'Agriculture University (Mymensingh)', 'Mymensingh', '150', '510', '2021-10-31 19:02:40', '2022-12-10 04:22:52'),
(612, 1533, 'Zilla School Mor (Mymensingh)', 'Mymensingh', '150', '510', '2021-10-31 19:02:40', '2022-12-10 04:22:52'),
(613, 699, 'Koltapara (Gouripur Mymensingh)', 'Mymensingh', '150', '510', '2021-10-31 19:02:40', '2022-12-10 04:22:52'),
(614, 1534, 'Rohomotpur Bypass', 'Mymensingh', '150', '510', '2021-10-31 19:02:40', '2022-12-10 04:22:52'),
(615, 700, 'Haluaghat', 'Mymensingh', '150', '510', '2021-10-31 19:02:40', '2022-12-10 04:22:52'),
(616, 1535, 'Mashkanda', 'Mymensingh', '150', '510', '2021-10-31 19:02:40', '2022-12-10 04:22:52'),
(617, 701, 'Iswarganj', 'Mymensingh', '150', '510', '2021-10-31 19:02:40', '2022-12-10 04:22:52'),
(618, 702, 'Kacharighat (Mymensingh)', 'Mymensingh', '150', '510', '2021-10-31 19:02:40', '2022-12-10 04:22:52'),
(619, 703, 'Muktagacha', 'Mymensingh', '150', '510', '2021-10-31 19:02:40', '2022-12-10 04:22:52'),
(620, 704, 'Nandail', 'Mymensingh', '150', '510', '2021-10-31 19:02:40', '2022-12-10 04:22:52'),
(621, 932, 'Barisal Sadar', 'Barisal', '150', '510', '2021-10-31 19:02:40', '2022-12-10 04:22:52'),
(622, 935, 'Mehendiganj', 'Barisal', '150', '510', '2021-10-31 19:02:40', '2022-12-10 04:22:52'),
(623, 929, 'Babuganj', 'Barisal', '150', '510', '2021-10-31 19:02:40', '2022-12-10 04:22:52'),
(624, 930, 'Bakerganj', 'Barisal', '150', '510', '2021-10-31 19:02:40', '2022-12-10 04:22:52'),
(625, 931, 'Banaripara', 'Barisal', '150', '510', '2021-10-31 19:02:40', '2022-12-10 04:22:52'),
(626, 658, 'Dewanganj', 'Jamalpur', '150', '510', '2021-10-31 19:02:40', '2022-12-10 04:22:52'),
(627, 659, 'Islampur(Jamalpur)', 'Jamalpur', '150', '510', '2021-10-31 19:02:40', '2022-12-10 04:22:52'),
(628, 660, 'Jamalpur Sadar', 'Jamalpur', '150', '510', '2021-10-31 19:02:40', '2022-12-10 04:22:52'),
(629, 661, 'Madarganj', 'Jamalpur', '150', '510', '2021-10-31 19:02:40', '2022-12-10 04:22:52'),
(630, 662, 'Melandah', 'Jamalpur', '150', '510', '2021-10-31 19:02:40', '2022-12-10 04:22:52'),
(631, 663, 'Sharishabari', 'Jamalpur', '150', '510', '2021-10-31 19:02:40', '2022-12-10 04:22:52'),
(632, 1603, 'Subidkhali', 'Patuakhali', '150', '510', '2021-10-31 19:02:40', '2022-12-10 04:22:52'),
(633, 1606, 'Bagabandar', 'Patuakhali', '150', '510', '2021-10-31 19:02:40', '2022-12-10 04:22:52'),
(634, 1607, 'Kalaia', 'Patuakhali', '150', '510', '2021-10-31 19:02:40', '2022-12-10 04:22:52'),
(635, 1609, 'Birpasha', 'Patuakhali', '150', '510', '2021-10-31 19:02:40', '2022-12-10 04:22:52'),
(636, 949, 'Bauphal', 'Patuakhali', '150', '510', '2021-10-31 19:02:40', '2022-12-10 04:22:52'),
(637, 950, 'Dasmina', 'Patuakhali', '150', '510', '2021-10-31 19:02:40', '2022-12-10 04:22:52'),
(638, 951, 'Dumki', 'Patuakhali', '150', '510', '2021-10-31 19:02:40', '2022-12-10 04:22:52'),
(639, 952, 'Galachipa', 'Patuakhali', '150', '510', '2021-10-31 19:02:40', '2022-12-10 04:22:52'),
(640, 954, 'Mirjaganj', 'Patuakhali', '150', '510', '2021-10-31 19:02:40', '2022-12-10 04:22:52'),
(641, 955, 'Patuakhali Sadar', 'Patuakhali', '150', '510', '2021-10-31 19:02:40', '2022-12-10 04:22:52'),
(642, 677, 'Kalkini', 'Madaripur', '150', '510', '2021-10-31 19:02:40', '2022-12-10 04:22:52'),
(643, 678, 'Madaripur Sadar', 'Madaripur', '150', '510', '2021-10-31 19:02:40', '2022-12-10 04:22:52'),
(644, 679, 'Rajoir', 'Madaripur', '150', '510', '2021-10-31 19:02:40', '2022-12-10 04:22:52'),
(645, 680, 'Shibchar', 'Madaripur', '150', '510', '2021-10-31 19:02:40', '2022-12-10 04:22:52'),
(646, 1716, 'Kacari (Munshiganj)', 'Munshiganj', '150', '510', '2021-10-31 19:02:40', '2022-12-10 04:22:52'),
(647, 1717, 'Super Market Mor (Munshiganj)', 'Munshiganj', '150', '510', '2021-10-31 19:02:40', '2022-12-10 04:22:52'),
(648, 1718, 'Munshir Hat (Munshiganj)', 'Munshiganj', '150', '510', '2021-10-31 19:02:40', '2022-12-10 04:22:52'),
(649, 1719, 'Mirkadim (Munshiganj)', 'Munshiganj', '150', '510', '2021-10-31 19:02:40', '2022-12-10 04:22:52'),
(650, 1720, 'Rikabibazar (Munshiganj)', 'Munshiganj', '150', '510', '2021-10-31 19:02:40', '2022-12-10 04:22:52'),
(651, 1721, 'Sipahipara (Munshiganj)', 'Munshiganj', '150', '510', '2021-10-31 19:02:40', '2022-12-10 04:22:52'),
(652, 1722, 'Muktarpur (Munshiganj)', 'Munshiganj', '150', '510', '2021-10-31 19:02:40', '2022-12-10 04:22:52'),
(653, 688, 'Gazaria', 'Munshiganj', '150', '510', '2021-10-31 19:02:40', '2022-12-10 04:22:52'),
(654, 690, 'Katakhali (Munshiganj)', 'Munshiganj', '150', '510', '2021-10-31 19:02:40', '2022-12-10 04:22:52'),
(655, 691, 'Serajdikhan', 'Munshiganj', '150', '510', '2021-10-31 19:02:40', '2022-12-10 04:22:52'),
(656, 693, 'Tangibari', 'Munshiganj', '150', '510', '2021-10-31 19:02:40', '2022-12-10 04:22:52'),
(657, 657, 'Bakshiganj', 'Jamalpur', '150', '510', '2021-10-31 19:02:40', '2022-12-10 04:22:52'),
(658, 738, 'Jhenaigati', 'Sherpur', '150', '510', '2021-10-31 19:02:40', '2022-12-10 04:22:52'),
(659, 739, 'Nakla', 'Sherpur', '150', '510', '2021-10-31 19:02:40', '2022-12-10 04:22:52'),
(660, 740, 'Nalitabari', 'Sherpur', '150', '510', '2021-10-31 19:02:40', '2022-12-10 04:22:52'),
(661, 741, 'Sherpur Sadar', 'Sherpur', '150', '510', '2021-10-31 19:02:40', '2022-12-10 04:22:52'),
(662, 742, 'Sribordi', 'Sherpur', '150', '510', '2021-10-31 19:02:40', '2022-12-10 04:22:52'),
(663, 962, 'Zia Nagar (Indurkani)', 'Perojpur', '150', '510', '2021-10-31 19:02:40', '2022-12-10 04:22:52'),
(664, 956, 'Bhandaria', 'Perojpur', '150', '510', '2021-10-31 19:02:40', '2022-12-10 04:22:52'),
(665, 957, 'Kaukhali (Perojpur)', 'Perojpur', '150', '510', '2021-10-31 19:02:40', '2022-12-10 04:22:52'),
(666, 958, 'Mothbaria', 'Perojpur', '150', '510', '2021-10-31 19:02:40', '2022-12-10 04:22:52'),
(667, 959, 'Nesarabad (Shawrupkathi)', 'Perojpur', '150', '510', '2021-10-31 19:02:40', '2022-12-10 04:22:52'),
(668, 960, 'Nazirpur', 'Perojpur', '150', '510', '2021-10-31 19:02:40', '2022-12-10 04:22:52'),
(669, 961, 'Pirojpur Sadar', 'Perojpur', '150', '510', '2021-10-31 19:02:40', '2022-12-10 04:22:52'),
(670, 978, 'Chandpur Sadar', 'Chandpur', '150', '510', '2021-10-31 19:02:40', '2022-12-10 04:22:52'),
(671, 979, 'Faridganj', 'Chandpur', '150', '510', '2021-10-31 19:02:40', '2022-12-10 04:22:52'),
(672, 980, 'Haimchar', 'Chandpur', '150', '510', '2021-10-31 19:02:40', '2022-12-10 04:22:52'),
(673, 983, 'Matlab (South)', 'Chandpur', '150', '510', '2021-10-31 19:02:40', '2022-12-10 04:22:52'),
(674, 984, 'Matlab (North)(Chengarchar)', 'Chandpur', '150', '510', '2021-10-31 19:02:40', '2022-12-10 04:22:52'),
(675, 638, 'Alfadanga', 'Faridpur', '150', '510', '2021-10-31 19:02:40', '2022-12-10 04:22:52'),
(676, 639, 'Bhanga', 'Faridpur', '150', '510', '2021-10-31 19:02:40', '2022-12-10 04:22:52'),
(677, 640, 'Boalmari', 'Faridpur', '150', '510', '2021-10-31 19:02:40', '2022-12-10 04:22:52'),
(678, 641, 'Char Bhadrasan', 'Faridpur', '150', '510', '2021-10-31 19:02:40', '2022-12-10 04:22:52'),
(679, 642, 'Faridpur Sadar', 'Faridpur', '150', '510', '2021-10-31 19:02:40', '2022-12-10 04:22:52'),
(680, 643, 'Madhukhali', 'Faridpur', '150', '510', '2021-10-31 19:02:40', '2022-12-10 04:22:52'),
(681, 644, 'Nagarkanda', 'Faridpur', '150', '510', '2021-10-31 19:02:40', '2022-12-10 04:22:53'),
(682, 645, 'Sadarpur', 'Faridpur', '150', '510', '2021-10-31 19:02:40', '2022-12-10 04:22:53'),
(683, 646, 'Saltha', 'Faridpur', '150', '510', '2021-10-31 19:02:40', '2022-12-10 04:22:53'),
(684, 748, 'Kalihati', 'Tangail', '150', '510', '2021-10-31 19:02:40', '2022-12-10 04:22:53'),
(685, 749, 'Mirzapur', 'Tangail', '150', '510', '2021-10-31 19:02:40', '2022-12-10 04:22:53'),
(686, 751, 'Nagarpur', 'Tangail', '150', '510', '2021-10-31 19:02:40', '2022-12-10 04:22:53'),
(687, 752, 'Shakhipur', 'Tangail', '150', '510', '2021-10-31 19:02:40', '2022-12-10 04:22:53'),
(688, 753, 'Tangail Sadar', 'Tangail', '150', '510', '2021-10-31 19:02:40', '2022-12-10 04:22:53'),
(689, 743, 'Bashail', 'Tangail', '150', '510', '2021-10-31 19:02:40', '2022-12-10 04:22:53'),
(690, 744, 'Bhuapur', 'Tangail', '150', '510', '2021-10-31 19:02:40', '2022-12-10 04:22:53'),
(691, 745, 'Delduar', 'Tangail', '150', '510', '2021-10-31 19:02:40', '2022-12-10 04:22:53'),
(692, 945, 'Jhalokathi Sadar', 'Jhalokathi', '150', '510', '2021-10-31 19:02:40', '2022-12-10 04:22:53'),
(693, 946, 'Kathalia', 'Jhalokathi', '150', '510', '2021-10-31 19:02:40', '2022-12-10 04:22:53'),
(694, 947, 'Nalchiti', 'Jhalokathi', '150', '510', '2021-10-31 19:02:40', '2022-12-10 04:22:53'),
(695, 948, 'Rajapur (Jhalokathi)', 'Jhalokathi', '150', '510', '2021-10-31 19:02:40', '2022-12-10 04:22:53'),
(696, 1711, 'Konokpur (Moulvibazar)', 'Moulvibazar', '150', '510', '2021-10-31 19:02:40', '2022-12-10 04:22:53'),
(697, 1712, 'Adompur Bazar - Kamalganj', 'Moulvibazar', '150', '510', '2021-10-31 19:02:40', '2022-12-10 04:22:53'),
(698, 1715, 'Kazir Bazar (Moulvibazar)', 'Moulvibazar', '150', '510', '2021-10-31 19:02:40', '2022-12-10 04:22:53'),
(699, 894, 'Kamalganj', 'Moulvibazar', '150', '510', '2021-10-31 19:02:40', '2022-12-10 04:22:53'),
(700, 896, 'Moulvibazar Sadar', 'Moulvibazar', '150', '510', '2021-10-31 19:02:40', '2022-12-10 04:22:53'),
(701, 897, 'Rajnagar', 'Moulvibazar', '150', '510', '2021-10-31 19:02:40', '2022-12-10 04:22:53'),
(702, 898, 'Sreemongal', 'Moulvibazar', '150', '510', '2021-10-31 19:02:40', '2022-12-10 04:22:53'),
(703, 1702, 'Sarkar Bazar (Moulvibazar)', 'Moulvibazar', '150', '510', '2021-10-31 19:02:40', '2022-12-10 04:22:53'),
(704, 1703, 'Notun Bridge (Moulvibazar)', 'Moulvibazar', '150', '510', '2021-10-31 19:02:40', '2022-12-10 04:22:53'),
(705, 1622, 'Shamshernagar (Moulvibazar)', 'Moulvibazar', '150', '510', '2021-10-31 19:02:40', '2022-12-10 04:22:53'),
(706, 1623, 'Sherpur (Moulvibazar)', 'Moulvibazar', '150', '510', '2021-10-31 19:02:40', '2022-12-10 04:22:53'),
(707, 1704, 'Tarapasha Bazar - Rajnagar', 'Moulvibazar', '150', '510', '2021-10-31 19:02:40', '2022-12-10 04:22:53'),
(708, 1705, 'Munshibazar - Kamalganj', 'Moulvibazar', '150', '510', '2021-10-31 19:02:40', '2022-12-10 04:22:53'),
(709, 1706, 'Munshibazar - Rajnagar', 'Moulvibazar', '150', '510', '2021-10-31 19:02:40', '2022-12-10 04:22:53'),
(710, 1707, 'Tengra Bazar - Rajnagar', 'Moulvibazar', '150', '510', '2021-10-31 19:02:40', '2022-12-10 04:22:53'),
(711, 1708, 'Mukam Bazar - Radar Unit (Moulvibazar)', 'Moulvibazar', '150', '510', '2021-10-31 19:02:40', '2022-12-10 04:22:53'),
(712, 1710, 'Patanushar - Shamshernagar', 'Moulvibazar', '150', '510', '2021-10-31 19:02:40', '2022-12-10 04:22:53'),
(713, 1515, 'Chowdhury Bazar (Habiganj)', 'Habiganj', '150', '510', '2021-10-31 19:02:40', '2022-12-10 04:22:53'),
(714, 1516, 'Sultanmahmudpur', 'Habiganj', '150', '510', '2021-10-31 19:02:40', '2022-12-10 04:22:53'),
(715, 889, 'Habiganj Sadar', 'Habiganj', '150', '510', '2021-10-31 19:02:40', '2022-12-10 04:22:53'),
(716, 1517, 'Gatiabazar', 'Habiganj', '150', '510', '2021-10-31 19:02:40', '2022-12-10 04:22:53'),
(717, 890, 'Lakhai', 'Habiganj', '150', '510', '2021-10-31 19:02:40', '2022-12-10 04:22:53'),
(718, 1518, 'Mahmudabad', 'Habiganj', '150', '510', '2021-10-31 19:02:40', '2022-12-10 04:22:53'),
(719, 1519, 'Duliakal', 'Habiganj', '150', '510', '2021-10-31 19:02:40', '2022-12-10 04:22:53'),
(720, 892, 'Nabiganj', 'Habiganj', '150', '510', '2021-10-31 19:02:40', '2022-12-10 04:22:53'),
(721, 1520, 'Mohonpur (Habiganj)', 'Habiganj', '150', '510', '2021-10-31 19:02:40', '2022-12-10 04:22:53'),
(722, 885, 'Ajmeriganj', 'Habiganj', '150', '510', '2021-10-31 19:02:40', '2022-12-10 04:22:53'),
(723, 887, 'Baniachang', 'Habiganj', '150', '510', '2021-10-31 19:02:40', '2022-12-10 04:22:53'),
(724, 1514, 'Rajnogor', 'Habiganj', '150', '510', '2021-10-31 19:02:40', '2022-12-10 04:22:53'),
(725, 1107, 'Badarganj', 'Rangpur', '150', '510', '2021-10-31 19:02:40', '2022-12-10 04:22:53'),
(726, 1108, 'Gangachara', 'Rangpur', '150', '510', '2021-10-31 19:02:40', '2022-12-10 04:22:53'),
(727, 1109, 'Kaunia (Rangpur)', 'Rangpur', '150', '510', '2021-10-31 19:02:40', '2022-12-10 04:22:53'),
(728, 1110, 'Mithapukur', 'Rangpur', '150', '510', '2021-10-31 19:02:40', '2022-12-10 04:22:53'),
(729, 1111, 'Pirgacha', 'Rangpur', '150', '510', '2021-10-31 19:02:40', '2022-12-10 04:22:53'),
(730, 1112, 'Pirganj(Rangpur)', 'Rangpur', '150', '510', '2021-10-31 19:02:40', '2022-12-10 04:22:53'),
(731, 1113, 'Rangpur Sadar', 'Rangpur', '150', '510', '2021-10-31 19:02:40', '2022-12-10 04:22:53'),
(732, 1114, 'Taraganj', 'Rangpur', '150', '510', '2021-10-31 19:02:40', '2022-12-10 04:22:53'),
(733, 773, 'Keshabpur', 'Jessore', '150', '510', '2021-10-31 19:02:40', '2022-12-10 04:22:53'),
(734, 774, 'Manirampur', 'Jessore', '150', '510', '2021-10-31 19:02:40', '2022-12-10 04:22:53'),
(735, 775, 'Sharsha', 'Jessore', '150', '510', '2021-10-31 19:02:40', '2022-12-10 04:22:53'),
(736, 769, 'Bagherpara', 'Jessore', '150', '510', '2021-10-31 19:02:40', '2022-12-10 04:22:53'),
(737, 770, 'Chowgacha', 'Jessore', '150', '510', '2021-10-31 19:02:40', '2022-12-10 04:22:53'),
(738, 1129, 'Benapole', 'Jessore', '150', '510', '2021-10-31 19:02:40', '2022-12-10 04:22:53'),
(739, 771, 'Jessore Sadar', 'Jessore', '150', '510', '2021-10-31 19:02:40', '2022-12-10 04:22:53'),
(740, 772, 'Jhikargacha', 'Jessore', '150', '510', '2021-10-31 19:02:40', '2022-12-10 04:22:53'),
(741, 1102, 'Atwari (Panchagarh)', 'Panchagarh', '150', '510', '2021-10-31 19:02:40', '2022-12-10 04:22:53'),
(742, 1103, 'Boda', 'Panchagarh', '150', '510', '2021-10-31 19:02:40', '2022-12-10 04:22:53'),
(743, 1104, 'Debiganj', 'Panchagarh', '150', '510', '2021-10-31 19:02:40', '2022-12-10 04:22:53'),
(744, 1105, 'Panchagarh Sadar', 'Panchagarh', '150', '510', '2021-10-31 19:02:40', '2022-12-10 04:22:53'),
(745, 1106, 'Tetulia', 'Panchagarh', '150', '510', '2021-10-31 19:02:40', '2022-12-10 04:22:53'),
(746, 1099, 'Kishoreganj ( Nilphamari)', 'Nilphamari', '150', '510', '2021-10-31 19:02:40', '2022-12-10 04:22:53'),
(747, 1100, 'Nilphamari Sadar', 'Nilphamari', '150', '510', '2021-10-31 19:02:40', '2022-12-10 04:22:53'),
(748, 1096, 'Dimla', 'Nilphamari', '150', '510', '2021-10-31 19:02:40', '2022-12-10 04:22:53'),
(749, 1097, 'Domar', 'Nilphamari', '150', '510', '2021-10-31 19:02:40', '2022-12-10 04:22:53'),
(750, 1098, 'Jaldhaka', 'Nilphamari', '150', '510', '2021-10-31 19:02:40', '2022-12-10 04:22:53'),
(751, 1021, 'Ramu', 'Cox\'s Bazar', '150', '510', '2021-10-31 19:02:40', '2022-12-10 04:22:53'),
(752, 1023, 'Ukhia', 'Cox\'s Bazar', '150', '510', '2021-10-31 19:02:40', '2022-12-10 04:22:53'),
(753, 1576, 'Kalur Dokan', 'Cox\'s Bazar', '150', '510', '2021-10-31 19:02:40', '2022-12-10 04:22:53'),
(754, 1577, 'Alir Jahal Road', 'Cox\'s Bazar', '150', '510', '2021-10-31 19:02:40', '2022-12-10 04:22:53'),
(755, 966, 'Nakhoyngchari', 'Bandarban', '150', '510', '2021-10-31 19:02:40', '2022-12-10 04:22:53'),
(756, 1578, 'Barmis Market', 'Cox\'s Bazar', '150', '510', '2021-10-31 19:02:40', '2022-12-10 04:22:53'),
(757, 1579, 'Bazar Ghata', 'Cox\'s Bazar', '150', '510', '2021-10-31 19:02:40', '2022-12-10 04:22:53'),
(758, 1580, 'Laldighir Par (Cox\'s Bazar)', 'Cox\'s Bazar', '150', '510', '2021-10-31 19:02:40', '2022-12-10 04:22:53'),
(759, 1581, 'Holiday Mor(Cox\'s Bazar)', 'Cox\'s Bazar', '150', '510', '2021-10-31 19:02:40', '2022-12-10 04:22:53'),
(760, 1582, 'Laboni Point', 'Cox\'s Bazar', '150', '510', '2021-10-31 19:02:40', '2022-12-10 04:22:53'),
(761, 1583, 'Sughandha Point', 'Cox\'s Bazar', '150', '510', '2021-10-31 19:02:40', '2022-12-10 04:22:53'),
(762, 1584, 'Marin Drive Road', 'Cox\'s Bazar', '150', '510', '2021-10-31 19:02:40', '2022-12-10 04:22:53'),
(763, 1585, 'Sonar Tara', 'Cox\'s Bazar', '150', '510', '2021-10-31 19:02:40', '2022-12-10 04:22:53'),
(764, 1586, 'Jilonjha', 'Cox\'s Bazar', '150', '510', '2021-10-31 19:02:40', '2022-12-10 04:22:53'),
(765, 1587, 'Tarabaniyer chora', 'Cox\'s Bazar', '150', '510', '2021-10-31 19:02:40', '2022-12-10 04:22:53'),
(766, 1588, 'Romaliyer chora', 'Cox\'s Bazar', '150', '510', '2021-10-31 19:02:40', '2022-12-10 04:22:53'),
(767, 1589, 'Khurushkul', 'Cox\'s Bazar', '150', '510', '2021-10-31 19:02:40', '2022-12-10 04:22:53'),
(768, 1590, 'P M Khali', 'Cox\'s Bazar', '150', '510', '2021-10-31 19:02:40', '2022-12-10 04:22:53'),
(769, 1591, 'Somity Para', 'Cox\'s Bazar', '150', '510', '2021-10-31 19:02:40', '2022-12-10 04:22:53'),
(770, 1017, 'Kolatoli (Cox\'s Bazar)', 'Cox\'s Bazar', '150', '510', '2021-10-31 19:02:40', '2022-12-10 04:22:53'),
(771, 938, 'Bhola Sadar', 'Bhola', '150', '510', '2021-10-31 19:02:40', '2022-12-10 04:22:53'),
(772, 939, 'Borhanuddin', 'Bhola', '150', '510', '2021-10-31 19:02:40', '2022-12-10 04:22:53'),
(773, 941, 'Daulatkhan', 'Bhola', '150', '510', '2021-10-31 19:02:40', '2022-12-10 04:22:53'),
(774, 944, 'Tajumuddin', 'Bhola', '150', '510', '2021-10-31 19:02:40', '2022-12-10 04:22:53'),
(775, 924, 'Bamna', 'Barguna', '150', '510', '2021-10-31 19:02:40', '2022-12-10 04:22:53'),
(776, 925, 'Barguna Sadar', 'Barguna', '150', '510', '2021-10-31 19:02:40', '2022-12-10 04:22:53'),
(777, 926, 'Betagi', 'Barguna', '150', '510', '2021-10-31 19:02:40', '2022-12-10 04:22:53'),
(778, 927, 'Patharghata (Barguna)', 'Barguna', '150', '510', '2021-10-31 19:02:40', '2022-12-10 04:22:53'),
(779, 876, 'Belkuchi', 'Sirajganj', '150', '510', '2021-10-31 19:02:40', '2022-12-10 04:22:53'),
(780, 877, 'Chowhali', 'Sirajganj', '150', '510', '2021-10-31 19:02:40', '2022-12-10 04:22:53'),
(781, 878, 'Kamarkhanda', 'Sirajganj', '150', '510', '2021-10-31 19:02:40', '2022-12-10 04:22:53'),
(782, 879, 'Kazipur', 'Sirajganj', '150', '510', '2021-10-31 19:02:40', '2022-12-10 04:22:53'),
(783, 880, 'Raiganj', 'Sirajganj', '150', '510', '2021-10-31 19:02:40', '2022-12-10 04:22:53'),
(784, 881, 'Shahajadpur (Sirajganj)', 'Sirajganj', '150', '510', '2021-10-31 19:02:40', '2022-12-10 04:22:53'),
(785, 882, 'Sirajganj Sadar', 'Sirajganj', '150', '510', '2021-10-31 19:02:40', '2022-12-10 04:22:53'),
(786, 883, 'Tarash', 'Sirajganj', '150', '510', '2021-10-31 19:02:40', '2022-12-10 04:22:53'),
(787, 884, 'Ullapara', 'Sirajganj', '150', '510', '2021-10-31 19:02:40', '2022-12-10 04:22:53'),
(788, 857, 'Atgharia', 'Pabna', '150', '510', '2021-10-31 19:02:40', '2022-12-10 04:22:53'),
(789, 858, 'Bera', 'Pabna', '150', '510', '2021-10-31 19:02:40', '2022-12-10 04:22:53'),
(790, 859, 'Bhangura', 'Pabna', '150', '510', '2021-10-31 19:02:40', '2022-12-10 04:22:53'),
(791, 860, 'Chatmohar', 'Pabna', '150', '510', '2021-10-31 19:02:40', '2022-12-10 04:22:53'),
(792, 861, 'Faridpur ( Pabna )', 'Pabna', '150', '510', '2021-10-31 19:02:40', '2022-12-10 04:22:53'),
(793, 863, 'Pabna Sadar', 'Pabna', '150', '510', '2021-10-31 19:02:40', '2022-12-10 04:22:53'),
(794, 864, 'Santhia', 'Pabna', '150', '510', '2021-10-31 19:02:40', '2022-12-10 04:22:53'),
(795, 865, 'Sujanagar', 'Pabna', '150', '510', '2021-10-31 19:02:40', '2022-12-10 04:22:53'),
(796, 1616, 'Banwarinagar (Pabna)', 'Pabna', '150', '510', '2021-10-31 19:02:40', '2022-12-10 04:22:53'),
(797, 1617, 'Debottar (Pabna)', 'Pabna', '150', '510', '2021-10-31 19:02:40', '2022-12-10 04:22:53'),
(798, 1618, 'Kashinathpur (Pabna)', 'Pabna', '150', '510', '2021-10-31 19:02:40', '2022-12-10 04:22:53'),
(799, 1619, 'Nakalia (Pabna)', 'Pabna', '150', '510', '2021-10-31 19:02:40', '2022-12-10 04:22:53'),
(800, 1621, 'Sagarkandi (Pabna)', 'Pabna', '150', '510', '2021-10-31 19:02:40', '2022-12-10 04:22:53'),
(801, 855, 'Natore Sadar', 'Natore', '150', '510', '2021-10-31 19:02:40', '2022-12-10 04:22:53'),
(802, 856, 'Singra', 'Natore', '150', '510', '2021-10-31 19:02:40', '2022-12-10 04:22:53'),
(803, 851, 'Baghatipara', 'Natore', '150', '510', '2021-10-31 19:02:40', '2022-12-10 04:22:53'),
(804, 852, 'Baraigram', 'Natore', '150', '510', '2021-10-31 19:02:40', '2022-12-10 04:22:53'),
(805, 853, 'Gurudaspur', 'Natore', '150', '510', '2021-10-31 19:02:40', '2022-12-10 04:22:53'),
(806, 854, 'Lalpur', 'Natore', '150', '510', '2021-10-31 19:02:40', '2022-12-10 04:22:53'),
(807, 840, 'Atrai', 'Naogaon', '150', '510', '2021-10-31 19:02:40', '2022-12-10 04:22:53'),
(808, 841, 'Badalgachi', 'Naogaon', '150', '510', '2021-10-31 19:02:40', '2022-12-10 04:22:53'),
(809, 845, 'Naogaon Sadar', 'Naogaon', '150', '510', '2021-10-31 19:02:40', '2022-12-10 04:22:53'),
(810, 849, 'Raninagar', 'Naogaon', '150', '510', '2021-10-31 19:02:40', '2022-12-10 04:22:53'),
(811, 835, 'Akkelpur', 'Joypurhat', '150', '510', '2021-10-31 19:02:40', '2022-12-10 04:22:53'),
(812, 836, 'Joypurhat Sadar', 'Joypurhat', '150', '510', '2021-10-31 19:02:40', '2022-12-10 04:22:53'),
(813, 837, 'Kalai', 'Joypurhat', '150', '510', '2021-10-31 19:02:40', '2022-12-10 04:22:53'),
(814, 838, 'Khetlal', 'Joypurhat', '150', '510', '2021-10-31 19:02:40', '2022-12-10 04:22:53'),
(815, 839, 'Panchbibi', 'Joypurhat', '150', '510', '2021-10-31 19:02:40', '2022-12-10 04:22:53'),
(816, 811, 'Assasuni', 'Satkhira', '150', '510', '2021-10-31 19:02:40', '2022-12-10 04:22:53'),
(817, 812, 'Debhata', 'Satkhira', '150', '510', '2021-10-31 19:02:40', '2022-12-10 04:22:53'),
(818, 813, 'Kaliganj(Satkhira)', 'Satkhira', '150', '510', '2021-10-31 19:02:40', '2022-12-10 04:22:53'),
(819, 814, 'Kolaroa', 'Satkhira', '150', '510', '2021-10-31 19:02:40', '2022-12-10 04:22:53'),
(820, 815, 'Satkhira Sadar', 'Satkhira', '150', '510', '2021-10-31 19:02:40', '2022-12-10 04:22:53'),
(821, 816, 'Shyamnagar', 'Satkhira', '150', '510', '2021-10-31 19:02:40', '2022-12-10 04:22:53'),
(822, 817, 'Tala', 'Satkhira', '150', '510', '2021-10-31 19:02:40', '2022-12-10 04:22:53'),
(823, 805, 'Gangni', 'Meherpur', '150', '510', '2021-10-31 19:02:40', '2022-12-10 04:22:53'),
(824, 806, 'Meherpur Sadar', 'Meherpur', '150', '510', '2021-10-31 19:02:40', '2022-12-10 04:22:53'),
(825, 807, 'Mujibnagar', 'Meherpur', '150', '510', '2021-10-31 19:02:40', '2022-12-10 04:22:53'),
(826, 734, 'Gosairhat', 'Shariatpur', '150', '510', '2021-10-31 19:02:40', '2022-12-10 04:22:53'),
(827, 735, 'Zajira', 'Shariatpur', '150', '510', '2021-10-31 19:02:40', '2022-12-10 04:22:53'),
(828, 736, 'Naria', 'Shariatpur', '150', '510', '2021-10-31 19:02:40', '2022-12-10 04:22:53'),
(829, 737, 'Shariatpur Sadar', 'Shariatpur', '150', '510', '2021-10-31 19:02:40', '2022-12-10 04:22:53'),
(830, 732, 'Bhedarganj', 'Shariatpur', '150', '510', '2021-10-31 19:02:40', '2022-12-10 04:22:53'),
(831, 733, 'Damudiya', 'Shariatpur', '150', '510', '2021-10-31 19:02:40', '2022-12-10 04:22:53'),
(832, 727, 'Baliakandi', 'Rajbari', '150', '510', '2021-10-31 19:02:40', '2022-12-10 04:22:53'),
(833, 728, 'Goalunda', 'Rajbari', '150', '510', '2021-10-31 19:02:40', '2022-12-10 04:22:53'),
(834, 729, 'Pangsha', 'Rajbari', '150', '510', '2021-10-31 19:02:40', '2022-12-10 04:22:53'),
(835, 730, 'Rajbari Sadar', 'Rajbari', '150', '510', '2021-10-31 19:02:40', '2022-12-10 04:22:53'),
(836, 731, 'Kalukhali', 'Rajbari', '150', '510', '2021-10-31 19:02:40', '2022-12-10 04:22:53'),
(837, 681, 'Daulatpur(Manikganj)', 'Manikganj', '150', '510', '2021-10-31 19:02:40', '2022-12-10 04:22:53'),
(838, 682, 'Ghior', 'Manikganj', '150', '510', '2021-10-31 19:02:40', '2022-12-10 04:22:53'),
(839, 683, 'Harirampur (Manikganj)', 'Manikganj', '150', '510', '2021-10-31 19:02:40', '2022-12-10 04:22:53'),
(840, 684, 'Manikganj Sadar', 'Manikganj', '150', '510', '2021-10-31 19:02:40', '2022-12-10 04:22:53'),
(841, 685, 'Saturia', 'Manikganj', '150', '510', '2021-10-31 19:02:40', '2022-12-10 04:22:53'),
(842, 686, 'Shibalaya', 'Manikganj', '150', '510', '2021-10-31 19:02:40', '2022-12-10 04:22:53'),
(843, 687, 'Singair', 'Manikganj', '150', '510', '2021-10-31 19:02:40', '2022-12-10 04:22:53'),
(844, 652, 'Gopalganj Sadar', 'Gopalganj', '150', '510', '2021-10-31 19:02:40', '2022-12-10 04:22:53'),
(845, 653, 'Kasiani', 'Gopalganj', '150', '510', '2021-10-31 19:02:40', '2022-12-10 04:22:53'),
(846, 654, 'Kotalipara', 'Gopalganj', '150', '510', '2021-10-31 19:02:40', '2022-12-10 04:22:53'),
(847, 655, 'Maksudpur', 'Gopalganj', '150', '510', '2021-10-31 19:02:40', '2022-12-10 04:22:53'),
(848, 656, 'Tungipara', 'Gopalganj', '150', '510', '2021-10-31 19:02:40', '2022-12-10 04:22:53'),
(849, 1115, 'Baliadangi', 'Thakurgaon', '150', '510', '2021-10-31 19:02:40', '2022-12-10 04:22:53'),
(850, 1134, 'Shibganj (Thakurgaon Sadar)', 'Thakurgaon', '150', '510', '2021-10-31 19:02:40', '2022-12-10 04:22:53'),
(851, 1116, 'Haripur', 'Thakurgaon', '150', '510', '2021-10-31 19:02:40', '2022-12-10 04:22:53'),
(852, 1117, 'Pirganj(Thakurgaon)', 'Thakurgaon', '150', '510', '2021-10-31 19:02:40', '2022-12-10 04:22:53'),
(853, 1118, 'Ranishankail', 'Thakurgaon', '150', '510', '2021-10-31 19:02:40', '2022-12-10 04:22:53'),
(854, 1119, 'Thakurgaon Sadar', 'Thakurgaon', '150', '510', '2021-10-31 19:02:40', '2022-12-10 04:22:53'),
(855, 717, 'Atpara', 'Netrokona', '150', '510', '2021-10-31 19:02:40', '2022-12-10 04:22:53'),
(856, 718, 'Barhatta', 'Netrokona', '150', '510', '2021-10-31 19:02:40', '2022-12-10 04:22:53'),
(857, 719, 'Durgapur(Netrokona)', 'Netrokona', '150', '510', '2021-10-31 19:02:40', '2022-12-10 04:22:53'),
(858, 720, 'Kalmakanda', 'Netrokona', '150', '510', '2021-10-31 19:02:40', '2022-12-10 04:22:53'),
(859, 721, 'Kendua', 'Netrokona', '150', '510', '2021-10-31 19:02:40', '2022-12-10 04:22:53'),
(860, 722, 'Khaliajuri', 'Netrokona', '150', '510', '2021-10-31 19:02:40', '2022-12-10 04:22:53'),
(861, 723, 'Madan', 'Netrokona', '150', '510', '2021-10-31 19:02:40', '2022-12-10 04:22:53'),
(862, 724, 'Mohanganj', 'Netrokona', '150', '510', '2021-10-31 19:02:40', '2022-12-10 04:22:53'),
(863, 725, 'Netrokona Sadar', 'Netrokona', '150', '510', '2021-10-31 19:02:40', '2022-12-10 04:22:53'),
(864, 726, 'Purbadhala (Netrokona)', 'Netrokona', '150', '510', '2021-10-31 19:02:40', '2022-12-10 04:22:53'),
(865, 903, 'Dharmapasha', 'Sunamganj', '150', '510', '2021-10-31 19:02:40', '2022-12-10 04:22:53'),
(866, 712, 'Monohardi', 'Norshingdi', '150', '510', '2021-10-31 19:02:40', '2022-12-10 04:22:53'),
(867, 713, 'Velanogor (Narsingdi)', 'Norshingdi', '150', '510', '2021-10-31 19:02:40', '2022-12-10 04:22:53'),
(868, 714, 'Palash', 'Norshingdi', '150', '510', '2021-10-31 19:02:40', '2022-12-10 04:22:53'),
(869, 716, 'Shibpur', 'Norshingdi', '150', '510', '2021-10-31 19:02:40', '2022-12-10 04:22:53'),
(870, 1505, 'Madhabdi (Narsingdi)', 'Norshingdi', '150', '510', '2021-10-31 19:02:40', '2022-12-10 04:22:53'),
(871, 1506, 'Babur Haat (Narsingdi)', 'Norshingdi', '150', '510', '2021-10-31 19:02:40', '2022-12-10 04:22:53'),
(872, 1507, 'Pachdona More (Narsingdi)', 'Norshingdi', '150', '510', '2021-10-31 19:02:40', '2022-12-10 04:22:53'),
(873, 1508, 'Shaheprotab More (Narsingdi)', 'Norshingdi', '150', '510', '2021-10-31 19:02:40', '2022-12-10 04:22:53'),
(874, 1509, 'West Brammondi (Narsingdi)', 'Norshingdi', '150', '510', '2021-10-31 19:02:40', '2022-12-10 04:22:53'),
(875, 1510, 'East Brammondi (Narsingdi)', 'Norshingdi', '150', '510', '2021-10-31 19:02:40', '2022-12-10 04:22:53'),
(876, 1511, 'Songita Bazar (Narsingdi)', 'Norshingdi', '150', '510', '2021-10-31 19:02:40', '2022-12-10 04:22:53'),
(877, 1512, 'Shatirpara', 'Norshingdi', '150', '510', '2021-10-31 19:02:40', '2022-12-10 04:22:53'),
(878, 1513, 'Hasnabad Bazar (Narsingdi)', 'Norshingdi', '150', '510', '2021-10-31 19:02:40', '2022-12-10 04:22:53'),
(879, 1024, 'Chagalnayya', 'Feni', '150', '510', '2021-10-31 19:02:40', '2022-12-10 04:22:53'),
(880, 1025, 'Daganbhuiyan', 'Feni', '150', '510', '2021-10-31 19:02:40', '2022-12-10 04:22:53'),
(881, 1026, 'Feni Sadar', 'Feni', '150', '510', '2021-10-31 19:02:40', '2022-12-10 04:22:53'),
(882, 1027, 'Parshuram', 'Feni', '150', '510', '2021-10-31 19:02:40', '2022-12-10 04:22:53'),
(883, 1028, 'Fulgazi', 'Feni', '150', '510', '2021-10-31 19:02:40', '2022-12-10 04:22:53'),
(884, 1029, 'Sonagazi', 'Feni', '150', '510', '2021-10-31 19:02:40', '2022-12-10 04:22:53'),
(885, 1072, 'Khanshama', 'Dinajpur', '150', '510', '2021-10-31 19:02:40', '2022-12-10 04:22:53'),
(886, 1074, 'Parbatipur', 'Dinajpur', '150', '510', '2021-10-31 19:02:40', '2022-12-10 04:22:53'),
(887, 1483, 'College mor (Dinajpur)', 'Dinajpur', '150', '510', '2021-10-31 19:02:40', '2022-12-10 04:22:53'),
(888, 1484, 'Boromath (Dinajpur)', 'Dinajpur', '150', '510', '2021-10-31 19:02:40', '2022-12-10 04:22:53'),
(889, 1485, 'Pulhat', 'Dinajpur', '150', '510', '2021-10-31 19:02:40', '2022-12-10 04:22:53'),
(890, 1486, 'Newtown (Dinajpur)', 'Dinajpur', '150', '510', '2021-10-31 19:02:40', '2022-12-10 04:22:53'),
(891, 1487, 'Lilir mor', 'Dinajpur', '150', '510', '2021-10-31 19:02:40', '2022-12-10 04:22:53'),
(892, 1488, 'Modern mor (Dinajpur)', 'Dinajpur', '150', '510', '2021-10-31 19:02:40', '2022-12-10 04:22:53'),
(893, 1063, 'Birganj', 'Dinajpur', '150', '510', '2021-10-31 19:02:40', '2022-12-10 04:22:53'),
(894, 1064, 'Birol', 'Dinajpur', '150', '510', '2021-10-31 19:02:40', '2022-12-10 04:22:53'),
(895, 1065, 'Bochaganj', 'Dinajpur', '150', '510', '2021-10-31 19:02:40', '2022-12-10 04:22:53'),
(896, 1066, 'Chirirbandar', 'Dinajpur', '150', '510', '2021-10-31 19:02:40', '2022-12-10 04:22:53'),
(897, 1067, 'Baluadanga (Dinajpur)', 'Dinajpur', '150', '510', '2021-10-31 19:02:40', '2022-12-10 04:22:53'),
(898, 1071, 'Kaharole', 'Dinajpur', '150', '510', '2021-10-31 19:02:40', '2022-12-10 04:22:53'),
(899, 1075, 'Fulchari', 'Gaibandha', '150', '510', '2021-10-31 19:02:40', '2022-12-10 04:22:53'),
(900, 1076, 'Gaibandha Sadar', 'Gaibandha', '150', '510', '2021-10-31 19:02:40', '2022-12-10 04:22:53'),
(901, 1077, 'Gobindaganj ( Gaibandha )', 'Gaibandha', '150', '510', '2021-10-31 19:02:40', '2022-12-10 04:22:53'),
(902, 1078, 'Palashbari', 'Gaibandha', '150', '510', '2021-10-31 19:02:40', '2022-12-10 04:22:53'),
(903, 1079, 'Sadullapur', 'Gaibandha', '150', '510', '2021-10-31 19:02:40', '2022-12-10 04:22:53'),
(904, 1080, 'Shaghatta', 'Gaibandha', '150', '510', '2021-10-31 19:02:40', '2022-12-10 04:22:53'),
(905, 1081, 'Sundarganj', 'Gaibandha', '150', '510', '2021-10-31 19:02:40', '2022-12-10 04:22:53'),
(906, 764, 'Alamdanga', 'Chuadanga', '150', '510', '2021-10-31 19:02:40', '2022-12-10 04:22:53'),
(907, 765, 'Chuadanga Sadar', 'Chuadanga', '150', '510', '2021-10-31 19:02:40', '2022-12-10 04:22:53'),
(908, 766, 'Damurhuda', 'Chuadanga', '150', '510', '2021-10-31 19:02:40', '2022-12-10 04:22:53'),
(909, 767, 'Jibannagar', 'Chuadanga', '150', '510', '2021-10-31 19:02:40', '2022-12-10 04:22:53'),
(910, 866, 'Bagha', 'Rajshahi', '150', '510', '2021-10-31 19:02:40', '2022-12-10 04:22:53'),
(911, 867, 'Bagmara (Rajshahi)', 'Rajshahi', '150', '510', '2021-10-31 19:02:40', '2022-12-10 04:22:53'),
(912, 868, 'Charghat', 'Rajshahi', '150', '510', '2021-10-31 19:02:40', '2022-12-10 04:22:53'),
(913, 869, 'Durgapur(Rajshahi)', 'Rajshahi', '150', '510', '2021-10-31 19:02:40', '2022-12-10 04:22:53'),
(914, 870, 'Godagari', 'Rajshahi', '150', '510', '2021-10-31 19:02:40', '2022-12-10 04:22:53'),
(915, 871, 'Mohanpur (Rajshahi)', 'Rajshahi', '150', '510', '2021-10-31 19:02:40', '2022-12-10 04:22:53'),
(916, 872, 'Paba', 'Rajshahi', '150', '510', '2021-10-31 19:02:40', '2022-12-10 04:22:53'),
(917, 873, 'Putia', 'Rajshahi', '150', '510', '2021-10-31 19:02:40', '2022-12-10 04:22:53'),
(918, 874, 'Tanore', 'Rajshahi', '150', '510', '2021-10-31 19:02:40', '2022-12-10 04:22:53'),
(919, 875, 'Sadar', 'Rajshahi', '150', '510', '2021-10-31 19:02:40', '2022-12-10 04:22:53'),
(920, 1121, 'Rajshahi Shadar', 'Rajshahi', '150', '510', '2021-10-31 19:02:40', '2022-12-10 04:22:53'),
(921, 801, 'Magura Sadar', 'Magura', '150', '510', '2021-10-31 19:02:40', '2022-12-10 04:22:53'),
(922, 802, 'Mohammadpur (Magura)', 'Magura', '150', '510', '2021-10-31 19:02:40', '2022-12-10 04:22:53'),
(923, 803, 'Shalikha', 'Magura', '150', '510', '2021-10-31 19:02:40', '2022-12-10 04:22:53'),
(924, 804, 'Sreepur (Magura)', 'Magura', '150', '510', '2021-10-31 19:02:40', '2022-12-10 04:22:53'),
(925, 808, 'Kalia', 'Narail', '150', '510', '2021-10-31 19:02:40', '2022-12-10 04:22:53'),
(926, 809, 'Lohagara(Narail)', 'Narail', '150', '510', '2021-10-31 19:02:40', '2022-12-10 04:22:53'),
(927, 810, 'Narail Sadar', 'Narail', '150', '510', '2021-10-31 19:02:40', '2022-12-10 04:22:53'),
(928, 1053, 'Barkal', 'Rangamati', '150', '510', '2021-10-31 19:02:40', '2022-12-10 04:22:53'),
(929, 1054, 'Belaichari', 'Rangamati', '150', '510', '2021-10-31 19:02:40', '2022-12-10 04:22:53'),
(930, 1055, 'Jurachari', 'Rangamati', '150', '510', '2021-10-31 19:02:40', '2022-12-10 04:22:53'),
(931, 1056, 'Kaptai', 'Rangamati', '150', '510', '2021-10-31 19:02:40', '2022-12-10 04:22:53'),
(932, 1057, 'Kawkhali (Rangamati)', 'Rangamati', '150', '510', '2021-10-31 19:02:40', '2022-12-10 04:22:53'),
(933, 1058, 'Langadu', 'Rangamati', '150', '510', '2021-10-31 19:02:40', '2022-12-10 04:22:53'),
(934, 1059, 'Naniarchar', 'Rangamati', '150', '510', '2021-10-31 19:02:40', '2022-12-10 04:22:53'),
(935, 1060, 'Rajasthali', 'Rangamati', '150', '510', '2021-10-31 19:02:40', '2022-12-10 04:22:53'),
(936, 1061, 'Rangamati Sadar', 'Rangamati', '150', '510', '2021-10-31 19:02:40', '2022-12-10 04:22:53'),
(937, 1416, 'Kaptai Kaptai Project', 'Rangamati', '150', '510', '2021-10-31 19:02:40', '2022-12-10 04:22:53'),
(938, 1417, 'Kaptai Nuton Bazar', 'Rangamati', '150', '510', '2021-10-31 19:02:40', '2022-12-10 04:22:53'),
(939, 1418, 'Kaptai Sadar', 'Rangamati', '150', '510', '2021-10-31 19:02:40', '2022-12-10 04:22:53'),
(940, 800, 'Mirpur (Kushtia)', 'Kushtia', '150', '510', '2021-10-31 19:02:40', '2022-12-10 04:22:53'),
(941, 795, 'Bheramara', 'Kushtia', '150', '510', '2021-10-31 19:02:40', '2022-12-10 04:22:53'),
(942, 796, 'Daulatpur (Kushtia)', 'Kushtia', '150', '510', '2021-10-31 19:02:40', '2022-12-10 04:22:53'),
(943, 797, 'Khoksha', 'Kushtia', '150', '510', '2021-10-31 19:02:40', '2022-12-10 04:22:53'),
(944, 798, 'Kumarkhali', 'Kushtia', '150', '510', '2021-10-31 19:02:40', '2022-12-10 04:22:53'),
(945, 799, 'Kushtia Sadar', 'Kushtia', '150', '510', '2021-10-31 19:02:40', '2022-12-10 04:22:53'),
(946, 830, 'Bholahat', 'Chapai Nawabganj', '150', '510', '2021-10-31 19:02:40', '2022-12-10 04:22:53'),
(947, 831, 'Gomastapur', 'Chapai Nawabganj', '150', '510', '2021-10-31 19:02:40', '2022-12-10 04:22:53'),
(948, 832, 'Nachole', 'Chapai Nawabganj', '150', '510', '2021-10-31 19:02:40', '2022-12-10 04:22:53'),
(949, 833, 'Nawabganj Sadar', 'Chapai Nawabganj', '150', '510', '2021-10-31 19:02:40', '2022-12-10 04:22:53'),
(950, 834, 'Shipganj ( Chapai )', 'Chapai Nawabganj', '150', '510', '2021-10-31 19:02:40', '2022-12-10 04:22:53'),
(951, 1126, 'Chapai Nawabganj Sadar', 'Chapai Nawabganj', '150', '510', '2021-10-31 19:02:40', '2022-12-10 04:22:53'),
(952, 776, 'Kotchandpur', 'Jhenaidah', '150', '510', '2021-10-31 19:02:40', '2022-12-10 04:22:53'),
(953, 777, 'Harinakunda', 'Jhenaidah', '150', '510', '2021-10-31 19:02:40', '2022-12-10 04:22:53'),
(954, 778, 'Jhenaidah Sadar', 'Jhenaidah', '150', '510', '2021-10-31 19:02:40', '2022-12-10 04:22:53'),
(955, 779, 'Kaliganj(Jhenaidah)', 'Jhenaidah', '150', '510', '2021-10-31 19:02:40', '2022-12-10 04:22:53'),
(956, 780, 'Moheshpur', 'Jhenaidah', '150', '510', '2021-10-31 19:02:40', '2022-12-10 04:22:53'),
(957, 781, 'Shailkupa', 'Jhenaidah', '150', '510', '2021-10-31 19:02:40', '2022-12-10 04:22:53'),
(958, 1045, 'Companiganj (Noakhali)', 'Noakhali', '150', '510', '2021-10-31 19:02:40', '2022-12-10 04:22:53'),
(959, 1046, 'Hatiya', 'Noakhali', '150', '510', '2021-10-31 19:02:40', '2022-12-10 04:22:53'),
(960, 1047, 'Maijdee (Noakhali)', 'Noakhali', '150', '510', '2021-10-31 19:02:40', '2022-12-10 04:22:53'),
(961, 1048, 'Senbag', 'Noakhali', '150', '510', '2021-10-31 19:02:40', '2022-12-10 04:22:53'),
(962, 1049, 'Sonaimuri', 'Noakhali', '150', '510', '2021-10-31 19:02:40', '2022-12-10 04:22:53'),
(963, 1050, 'Subarnachar', 'Noakhali', '150', '510', '2021-10-31 19:02:40', '2022-12-10 04:22:53'),
(964, 1051, 'Kabir Hat', 'Noakhali', '150', '510', '2021-10-31 19:02:40', '2022-12-10 04:22:53'),
(965, 1043, 'Begumganj', 'Noakhali', '150', '510', '2021-10-31 19:02:40', '2022-12-10 04:22:53'),
(966, 1044, 'Chatkhil', 'Noakhali', '150', '510', '2021-10-31 19:02:40', '2022-12-10 04:22:53'),
(967, 1601, 'Alexandar', 'Laksmipur', '150', '510', '2021-10-31 19:02:40', '2022-12-10 04:22:53'),
(968, 1038, 'Laksmipur Sadar', 'Laksmipur', '150', '510', '2021-10-31 19:02:40', '2022-12-10 04:22:53'),
(969, 1039, 'Ramgati', 'Laksmipur', '150', '510', '2021-10-31 19:02:40', '2022-12-10 04:22:53'),
(970, 1040, 'Ramganj', 'Laksmipur', '150', '510', '2021-10-31 19:02:40', '2022-12-10 04:22:53'),
(971, 1041, 'Raipur (Lakshmipur)', 'Laksmipur', '150', '510', '2021-10-31 19:02:40', '2022-12-10 04:22:53'),
(972, 1042, 'Kamalnagar', 'Laksmipur', '150', '510', '2021-10-31 19:02:40', '2022-12-10 04:22:53'),
(973, 1082, 'Bhurungamari', 'Kurigram', '150', '510', '2021-10-31 19:02:40', '2022-12-10 04:22:53'),
(974, 1083, 'Chilmary', 'Kurigram', '150', '510', '2021-10-31 19:02:40', '2022-12-10 04:22:53'),
(975, 1084, 'Fulbari (Kurigram)', 'Kurigram', '150', '510', '2021-10-31 19:02:40', '2022-12-10 04:22:53'),
(976, 1085, 'Kurigram Sadar', 'Kurigram', '150', '510', '2021-10-31 19:02:40', '2022-12-10 04:22:53'),
(977, 1086, 'Nageswari', 'Kurigram', '150', '510', '2021-10-31 19:02:40', '2022-12-10 04:22:53'),
(978, 1087, 'Rajarhat', 'Kurigram', '150', '510', '2021-10-31 19:02:40', '2022-12-10 04:22:53'),
(979, 1088, 'Rajibpur', 'Kurigram', '150', '510', '2021-10-31 19:02:40', '2022-12-10 04:22:53'),
(980, 1089, 'Rowmari', 'Kurigram', '150', '510', '2021-10-31 19:02:40', '2022-12-10 04:22:53'),
(981, 1090, 'Ulipur', 'Kurigram', '150', '510', '2021-10-31 19:02:40', '2022-12-10 04:22:53'),
(982, 676, 'Tarail', 'Kishoreganj', '150', '510', '2021-10-31 19:02:40', '2022-12-10 04:22:53'),
(983, 668, 'Itna', 'Kishoreganj', '150', '510', '2021-10-31 19:02:40', '2022-12-10 04:22:53'),
(984, 669, 'Karimganj', 'Kishoreganj', '150', '510', '2021-10-31 19:02:40', '2022-12-10 04:22:53'),
(985, 670, 'Katiadi', 'Kishoreganj', '150', '510', '2021-10-31 19:02:40', '2022-12-10 04:22:53'),
(986, 671, 'Kishoreganj Sadar', 'Kishoreganj', '150', '510', '2021-10-31 19:02:40', '2022-12-10 04:22:53'),
(987, 664, 'Austogram', 'Kishoreganj', '150', '510', '2021-10-31 19:02:40', '2022-12-10 04:22:53'),
(988, 665, 'Bajitpur', 'Kishoreganj', '150', '510', '2021-10-31 19:02:40', '2022-12-10 04:22:53'),
(989, 673, 'Mithamain', 'Kishoreganj', '150', '510', '2021-10-31 19:02:40', '2022-12-10 04:22:53'),
(990, 667, 'Hosainpur', 'Kishoreganj', '150', '510', '2021-10-31 19:02:40', '2022-12-10 04:22:53'),
(991, 674, 'Nikli', 'Kishoreganj', '150', '510', '2021-10-31 19:02:40', '2022-12-10 04:22:53'),
(992, 675, 'Pakundia', 'Kishoreganj', '150', '510', '2021-10-31 19:02:40', '2022-12-10 04:22:53'),
(993, 828, 'Sonatola', 'Bogra', '150', '510', '2021-10-31 19:02:40', '2022-12-10 04:22:53'),
(994, 829, 'Shajahanpur (Bogura)', 'Bogra', '150', '510', '2021-10-31 19:02:40', '2022-12-10 04:22:53'),
(995, 818, 'Adamdighi (Bogra)', 'Bogra', '150', '510', '2021-10-31 19:02:40', '2022-12-10 04:22:53'),
(996, 819, 'Bogra Sadar', 'Bogra', '150', '510', '2021-10-31 19:02:40', '2022-12-10 04:22:53'),
(997, 820, 'Dhunot', 'Bogra', '150', '510', '2021-10-31 19:02:40', '2022-12-10 04:22:53'),
(998, 821, 'Dhubchanchia', 'Bogra', '150', '510', '2021-10-31 19:02:40', '2022-12-10 04:22:53'),
(999, 822, 'Gabtali (Bogra)', 'Bogra', '150', '510', '2021-10-31 19:02:40', '2022-12-10 04:22:53'),
(1000, 823, 'Kahaloo', 'Bogra', '150', '510', '2021-10-31 19:02:40', '2022-12-10 04:22:53'),
(1001, 824, 'Nandigram', 'Bogra', '150', '510', '2021-10-31 19:02:40', '2022-12-10 04:22:53'),
(1002, 825, 'Sariakandi', 'Bogra', '150', '510', '2021-10-31 19:02:40', '2022-12-10 04:22:53'),
(1003, 826, 'Sherpur (Bogra)', 'Bogra', '150', '510', '2021-10-31 19:02:40', '2022-12-10 04:22:53'),
(1004, 827, 'Shibganj ( Bogra )', 'Bogra', '150', '510', '2021-10-31 19:02:40', '2022-12-10 04:22:53'),
(1005, 768, 'Noapara (Jessore)', 'Jessore', '150', '510', '2021-10-31 19:02:40', '2022-12-10 04:22:53'),
(1006, 1052, 'Baghaichari', 'Rangamati', '150', '510', '2021-10-31 19:02:40', '2022-12-10 04:22:53'),
(1007, 1030, 'Dighinala', 'Khagrachari', '150', '510', '2021-10-31 19:02:40', '2022-12-10 04:22:53'),
(1008, 1031, 'Khagrachari Sadar', 'Khagrachari', '150', '510', '2021-10-31 19:02:40', '2022-12-10 04:22:53'),
(1009, 1032, 'Laksmichari', 'Khagrachari', '150', '510', '2021-10-31 19:02:40', '2022-12-10 04:22:53'),
(1010, 1033, 'Mohalchari', 'Khagrachari', '150', '510', '2021-10-31 19:02:40', '2022-12-10 04:22:53'),
(1011, 1034, 'Manikchari', 'Khagrachari', '150', '510', '2021-10-31 19:02:40', '2022-12-10 04:22:53'),
(1012, 1035, 'Matiranga', 'Khagrachari', '150', '510', '2021-10-31 19:02:40', '2022-12-10 04:22:53'),
(1013, 1036, 'Panchari', 'Khagrachari', '150', '510', '2021-10-31 19:02:40', '2022-12-10 04:22:53'),
(1014, 1037, 'Ramgor', 'Khagrachari', '150', '510', '2021-10-31 19:02:40', '2022-12-10 04:22:53'),
(1015, 689, 'Lauhajang', 'Munshiganj', '150', '510', '2021-10-31 19:02:40', '2022-12-10 04:22:53'),
(1016, 692, 'Sreenagar', 'Munshiganj', '150', '510', '2021-10-31 19:02:40', '2022-12-10 04:22:53'),
(1017, 359, 'Dohar', 'Dhaka', '80', '200', '2021-10-31 19:02:40', '2022-12-10 04:25:25'),
(1018, 446, 'Nawabgonj (Dhaka)', 'Dhaka', '80', '200', '2021-10-31 19:02:40', '2022-12-10 04:25:25'),
(1019, 1629, 'Chandura (Brahmanbaria)', 'Brahmanbaria', '150', '510', '2021-10-31 19:02:40', '2022-12-10 04:22:53'),
(1020, 1630, 'Singarbil (Brahmanbaria)', 'Brahmanbaria', '150', '510', '2021-10-31 19:02:40', '2022-12-10 04:22:53'),
(1021, 1521, 'Kawtoly (Brahmanbaria)', 'Brahmanbaria', '150', '510', '2021-10-31 19:02:40', '2022-12-10 04:22:53'),
(1022, 1631, 'Awliya Bazar (Brahmanbaria)', 'Brahmanbaria', '150', '510', '2021-10-31 19:02:40', '2022-12-10 04:22:53'),
(1023, 1522, 'T.A Road (Brahmanbaria)', 'Brahmanbaria', '150', '510', '2021-10-31 19:02:40', '2022-12-10 04:22:53'),
(1024, 1632, 'Poirtola (Brahmanbaria)', 'Brahmanbaria', '150', '510', '2021-10-31 19:02:40', '2022-12-10 04:22:53'),
(1025, 1523, 'Sarak bazar (Brahmanbaria)', 'Brahmanbaria', '150', '510', '2021-10-31 19:02:40', '2022-12-10 04:22:53'),
(1026, 1633, 'Ulchapara (Brahmanbaria)', 'Brahmanbaria', '150', '510', '2021-10-31 19:02:40', '2022-12-10 04:22:53'),
(1027, 1524, 'Moddopara (Brahmanbaria)', 'Brahmanbaria', '150', '510', '2021-10-31 19:02:40', '2022-12-10 04:22:53');
INSERT INTO `districts` (`id`, `area_id`, `area_name`, `district`, `shippingfee`, `partialpayment`, `created_at`, `updated_at`) VALUES
(1028, 1634, 'Bhadugor (Brahmanbaria)', 'Brahmanbaria', '150', '510', '2021-10-31 19:02:40', '2022-12-10 04:22:53'),
(1029, 1525, 'Birashar (Brahmanbaria)', 'Brahmanbaria', '150', '510', '2021-10-31 19:02:40', '2022-12-10 04:22:53'),
(1030, 1635, 'Kumarshil more (Brahmanbaria)', 'Brahmanbaria', '150', '510', '2021-10-31 19:02:40', '2022-12-10 04:22:53'),
(1031, 1526, 'Medda (Brahmanbaria)', 'Brahmanbaria', '150', '510', '2021-10-31 19:02:40', '2022-12-10 04:22:53'),
(1032, 1527, 'Gatura- Pirbari (Brahmanbaria)', 'Brahmanbaria', '150', '510', '2021-10-31 19:02:40', '2022-12-10 04:22:53'),
(1033, 970, 'Akhaura', 'Brahmanbaria', '150', '510', '2021-10-31 19:02:40', '2022-12-10 04:22:53'),
(1034, 973, 'Paikpara (Brahmanbaria Sadar)', 'Brahmanbaria', '150', '510', '2021-10-31 19:02:40', '2022-12-10 04:22:53'),
(1035, 1626, 'Bijoynagor (Brahmanbaria)', 'Brahmanbaria', '150', '510', '2021-10-31 19:02:40', '2022-12-10 04:22:53'),
(1036, 1627, 'Shahbajpur (Brahmanbaria)', 'Brahmanbaria', '150', '510', '2021-10-31 19:02:40', '2022-12-10 04:22:53'),
(1037, 1628, 'Sohilpur (Brahmanbaria)', 'Brahmanbaria', '150', '510', '2021-10-31 19:02:40', '2022-12-10 04:22:53'),
(1038, 1101, 'Saidpur', 'Nilphamari', '150', '510', '2021-10-31 19:02:40', '2022-12-10 04:22:53'),
(1039, 755, 'Bagerhat Sadar', 'Bagerhat', '150', '510', '2021-10-31 19:02:40', '2022-12-10 04:22:53'),
(1040, 756, 'Chitalmari', 'Bagerhat', '150', '510', '2021-10-31 19:02:40', '2022-12-10 04:22:53'),
(1041, 757, 'Fakirhat (Bagerhat)', 'Bagerhat', '150', '510', '2021-10-31 19:02:40', '2022-12-10 04:22:53'),
(1042, 758, 'Kachua(Bagerhat)', 'Bagerhat', '150', '510', '2021-10-31 19:02:40', '2022-12-10 04:22:53'),
(1043, 759, 'Mollarhat', 'Bagerhat', '150', '510', '2021-10-31 19:02:40', '2022-12-10 04:22:53'),
(1044, 760, 'Mongla', 'Bagerhat', '150', '510', '2021-10-31 19:02:40', '2022-12-10 04:22:53'),
(1045, 761, 'Morelganj', 'Bagerhat', '150', '510', '2021-10-31 19:02:40', '2022-12-10 04:22:53'),
(1046, 762, 'Rampal', 'Bagerhat', '150', '510', '2021-10-31 19:02:40', '2022-12-10 04:22:53'),
(1047, 763, 'Sarankhola', 'Bagerhat', '150', '510', '2021-10-31 19:02:40', '2022-12-10 04:22:53'),
(1048, 1091, 'Aditmari', 'Lalmonirhat', '150', '510', '2021-10-31 19:02:40', '2022-12-10 04:22:53'),
(1049, 1092, 'Hatibandha (Lalmonirhat)', 'Lalmonirhat', '150', '510', '2021-10-31 19:02:40', '2022-12-10 04:22:53'),
(1050, 1093, 'Kaliganj(Lalmonirhat)', 'Lalmonirhat', '150', '510', '2021-10-31 19:02:40', '2022-12-10 04:22:53'),
(1051, 1094, 'Lalmonirhat Sadar', 'Lalmonirhat', '150', '510', '2021-10-31 19:02:40', '2022-12-10 04:22:53'),
(1052, 1095, 'Patgram', 'Lalmonirhat', '150', '510', '2021-10-31 19:02:40', '2022-12-10 04:22:53'),
(1053, 1489, 'Old bustand (Sunamganj)', 'Sunamganj', '150', '510', '2021-10-31 19:02:40', '2022-12-10 04:22:53'),
(1054, 1490, 'Kazirpoint (Sunamganj)', 'Sunamganj', '150', '510', '2021-10-31 19:02:40', '2022-12-10 04:22:53'),
(1055, 1491, 'Hason Nagar', 'Sunamganj', '150', '510', '2021-10-31 19:02:40', '2022-12-10 04:22:53'),
(1056, 1492, 'Moddho bazar (Sunamganj)', 'Sunamganj', '150', '510', '2021-10-31 19:02:40', '2022-12-10 04:22:53'),
(1057, 1493, 'wazkhali', 'Sunamganj', '150', '510', '2021-10-31 19:02:40', '2022-12-10 04:22:53'),
(1058, 900, 'Biswambharpur', 'Sunamganj', '150', '510', '2021-10-31 19:02:40', '2022-12-10 04:22:53'),
(1059, 902, 'Derai', 'Sunamganj', '150', '510', '2021-10-31 19:02:40', '2022-12-10 04:22:53'),
(1060, 905, 'Jagannathpur', 'Sunamganj', '150', '510', '2021-10-31 19:02:40', '2022-12-10 04:22:53'),
(1061, 906, 'Jamalganj', 'Sunamganj', '150', '510', '2021-10-31 19:02:40', '2022-12-10 04:22:53'),
(1062, 907, 'Sulla', 'Sunamganj', '150', '510', '2021-10-31 19:02:40', '2022-12-10 04:22:53'),
(1063, 908, 'Traffic Point (Sunamganj Sadar)', 'Sunamganj', '150', '510', '2021-10-31 19:02:40', '2022-12-10 04:22:53'),
(1064, 909, 'Taherpur', 'Sunamganj', '150', '510', '2021-10-31 19:02:40', '2022-12-10 04:22:53'),
(1065, 910, 'South Sunamganj', 'Sunamganj', '150', '510', '2021-10-31 19:02:40', '2022-12-10 04:22:53'),
(1066, 964, 'Bandarban Sadar', 'Bandarban', '150', '510', '2021-10-31 19:02:40', '2022-12-10 04:22:53'),
(1067, 967, 'Rawanchari', 'Bandarban', '150', '510', '2021-10-31 19:02:40', '2022-12-10 04:22:53'),
(1068, 968, 'Ruma', 'Bandarban', '150', '510', '2021-10-31 19:02:40', '2022-12-10 04:22:53'),
(1069, 1130, 'soho area', 'Bandarban', '150', '510', '2021-10-31 19:02:40', '2022-12-10 04:22:53'),
(1070, 969, 'Thanchi', 'Bandarban', '150', '510', '2021-10-31 19:02:40', '2022-12-10 04:22:53'),
(1071, 1598, 'SDA', 'Dhaka', '80', '200', '2021-10-31 19:02:40', '2022-12-10 04:25:25'),
(1072, 1391, 'Fatikchhari Harualchhari', 'Chittagong', '150', '510', '2021-10-31 19:02:40', '2022-12-10 04:22:53'),
(1073, 1451, 'Raozan Fatepur', 'Chittagong', '150', '510', '2021-10-31 19:02:40', '2022-12-10 04:22:53'),
(1074, 1392, 'Fatikchhari Najirhat', 'Chittagong', '150', '510', '2021-10-31 19:02:40', '2022-12-10 04:22:53'),
(1075, 990, 'Fatikchari', 'Chittagong', '150', '510', '2021-10-31 19:02:40', '2022-12-10 04:22:54'),
(1076, 1452, 'Raozan Guzra Noapara', 'Chittagong', '150', '510', '2021-10-31 19:02:40', '2022-12-10 04:22:54'),
(1077, 1393, 'Fatikchhari Nanupur', 'Chittagong', '150', '510', '2021-10-31 19:02:40', '2022-12-10 04:22:54'),
(1078, 991, 'Hathazari', 'Chittagong', '150', '510', '2021-10-31 19:02:40', '2022-12-10 04:22:54'),
(1079, 1453, 'Raozan jagannath Hat', 'Chittagong', '150', '510', '2021-10-31 19:02:40', '2022-12-10 04:22:54'),
(1080, 1454, 'Raozan Kundeshwari', 'Chittagong', '150', '510', '2021-10-31 19:02:40', '2022-12-10 04:22:54'),
(1081, 1394, 'Fatikchhari Narayanhat', 'Chittagong', '150', '510', '2021-10-31 19:02:40', '2022-12-10 04:22:54'),
(1082, 1455, 'Raozan Mohamuni', 'Chittagong', '150', '510', '2021-10-31 19:02:40', '2022-12-10 04:22:54'),
(1083, 1456, 'Raozan Pouroshobha', 'Chittagong', '150', '510', '2021-10-31 19:02:40', '2022-12-10 04:22:54'),
(1084, 995, 'Rangunia', 'Chittagong', '150', '510', '2021-10-31 19:02:40', '2022-12-10 04:22:54'),
(1085, 1457, 'Rauzan Gahira', 'Chittagong', '150', '510', '2021-10-31 19:02:40', '2022-12-10 04:22:54'),
(1086, 996, 'Raojan', 'Chittagong', '150', '510', '2021-10-31 19:02:40', '2022-12-10 04:22:54'),
(1087, 1399, 'Chattogram University', 'Chittagong', '150', '510', '2021-10-31 19:02:40', '2022-12-10 04:22:54'),
(1088, 1400, 'Hathazari Fatahabad', 'Chittagong', '150', '510', '2021-10-31 19:02:40', '2022-12-10 04:22:54'),
(1089, 1401, 'Hathazari Gorduara', 'Chittagong', '150', '510', '2021-10-31 19:02:40', '2022-12-10 04:22:54'),
(1090, 1402, 'Hathazari Katirhat', 'Chittagong', '150', '510', '2021-10-31 19:02:40', '2022-12-10 04:22:54'),
(1091, 1403, 'Hathazari Madrasa', 'Chittagong', '150', '510', '2021-10-31 19:02:40', '2022-12-10 04:22:54'),
(1092, 1404, 'Hathazari Mirzapur', 'Chittagong', '150', '510', '2021-10-31 19:02:40', '2022-12-10 04:22:54'),
(1093, 1463, 'Sayad Bari', 'Chittagong', '150', '510', '2021-10-31 19:02:40', '2022-12-10 04:22:54'),
(1094, 1405, 'Hathazari Nuralibari', 'Chittagong', '150', '510', '2021-10-31 19:02:40', '2022-12-10 04:22:54'),
(1095, 1432, 'Muradnagar - Hathazari', 'Chittagong', '150', '510', '2021-10-31 19:02:40', '2022-12-10 04:22:54'),
(1096, 1406, 'Hathazari Yunus Nagar', 'Chittagong', '150', '510', '2021-10-31 19:02:40', '2022-12-10 04:22:54'),
(1097, 1381, 'Dakkhin Ghatchak', 'Chittagong', '150', '510', '2021-10-31 19:02:40', '2022-12-10 04:22:54'),
(1098, 1414, 'Kadeer Nagar', 'Chittagong', '150', '510', '2021-10-31 19:02:40', '2022-12-10 04:22:54'),
(1099, 1415, 'Kaptai Chandraghona', 'Chittagong', '150', '510', '2021-10-31 19:02:40', '2022-12-10 04:22:54'),
(1100, 1472, 'Uttar Gatchak', 'Chittagong', '150', '510', '2021-10-31 19:02:40', '2022-12-10 04:22:54'),
(1101, 1445, 'Rangunia Dhamair', 'Chittagong', '150', '510', '2021-10-31 19:02:40', '2022-12-10 04:22:54'),
(1102, 1446, 'Rangunia Sadar', 'Chittagong', '150', '510', '2021-10-31 19:02:40', '2022-12-10 04:22:54'),
(1103, 1447, 'Ranir Hat', 'Chittagong', '150', '510', '2021-10-31 19:02:40', '2022-12-10 04:22:54'),
(1104, 1448, 'Raozan B.I.T Post Office', 'Chittagong', '150', '510', '2021-10-31 19:02:40', '2022-12-10 04:22:54'),
(1105, 1389, 'Fakirkill', 'Chittagong', '150', '510', '2021-10-31 19:02:40', '2022-12-10 04:22:54'),
(1106, 1449, 'Raozan Beenajuri', 'Chittagong', '150', '510', '2021-10-31 19:02:40', '2022-12-10 04:22:54'),
(1107, 1390, 'Fatikchhari Bhandar Sharif', 'Chittagong', '150', '510', '2021-10-31 19:02:40', '2022-12-10 04:22:54'),
(1108, 1450, 'Raozan Dewanpur', 'Chittagong', '150', '510', '2021-10-31 19:02:40', '2022-12-10 04:22:54'),
(1109, 1424, 'Mirsharai Abutorab', 'Chittagong', '150', '510', '2021-10-31 19:02:40', '2022-12-10 04:22:54'),
(1110, 1425, 'Mirsharai Azampur', 'Chittagong', '150', '510', '2021-10-31 19:02:40', '2022-12-10 04:22:54'),
(1111, 1426, 'Mirsharai Bharawazhat', 'Chittagong', '150', '510', '2021-10-31 19:02:40', '2022-12-10 04:22:54'),
(1112, 1427, 'Mirsharai Darrogahat', 'Chittagong', '150', '510', '2021-10-31 19:02:40', '2022-12-10 04:22:54'),
(1113, 993, 'Mirsarai', 'Chittagong', '150', '510', '2021-10-31 19:02:40', '2022-12-10 04:22:54'),
(1114, 1428, 'Mirsharai Joarganj', 'Chittagong', '150', '510', '2021-10-31 19:02:40', '2022-12-10 04:22:54'),
(1115, 1429, 'Mirsharai Korerhat', 'Chittagong', '150', '510', '2021-10-31 19:02:40', '2022-12-10 04:22:54'),
(1116, 1430, 'Mirsharai Mohazanhat', 'Chittagong', '150', '510', '2021-10-31 19:02:40', '2022-12-10 04:22:54'),
(1117, 1364, 'Boalkhali Sakpura', 'Chittagong', '150', '510', '2021-10-31 19:02:40', '2022-12-10 04:22:54'),
(1118, 994, 'Patiya', 'Chittagong', '150', '510', '2021-10-31 19:02:40', '2022-12-10 04:22:54'),
(1119, 1365, 'Boalkhali Saroatoli', 'Chittagong', '150', '510', '2021-10-31 19:02:40', '2022-12-10 04:22:54'),
(1120, 1138, 'Karnaphuli', 'Chittagong', '150', '510', '2021-10-31 19:02:40', '2022-12-10 04:22:54'),
(1121, 1412, 'Jaldia Marine Academy', 'Chittagong', '150', '510', '2021-10-31 19:02:40', '2022-12-10 04:22:54'),
(1122, 1413, 'Jaldia Merine Accade', 'Chittagong', '150', '510', '2021-10-31 19:02:40', '2022-12-10 04:22:54'),
(1123, 1441, 'Patiya Budhpara', 'Chittagong', '150', '510', '2021-10-31 19:02:40', '2022-12-10 04:22:54'),
(1124, 1442, 'Patiya Sadar', 'Chittagong', '150', '510', '2021-10-31 19:02:40', '2022-12-10 04:22:54'),
(1125, 1356, 'Anawara Battali', 'Chittagong', '150', '510', '2021-10-31 19:02:40', '2022-12-10 04:22:54'),
(1126, 1357, 'Anawara Paroikora', 'Chittagong', '150', '510', '2021-10-31 19:02:40', '2022-12-10 04:22:54'),
(1127, 1359, 'Boalkhali Charandwip', 'Chittagong', '150', '510', '2021-10-31 19:02:40', '2022-12-10 04:22:54'),
(1128, 1360, 'Boalkhali Iqbal Park', 'Chittagong', '150', '510', '2021-10-31 19:02:40', '2022-12-10 04:22:54'),
(1129, 986, 'Anwara', 'Chittagong', '150', '510', '2021-10-31 19:02:40', '2022-12-10 04:22:54'),
(1130, 1361, 'Boalkhali Kadurkhal', 'Chittagong', '150', '510', '2021-10-31 19:02:40', '2022-12-10 04:22:54'),
(1131, 1362, 'Boalkhali Kanungopara', 'Chittagong', '150', '510', '2021-10-31 19:02:40', '2022-12-10 04:22:54'),
(1132, 1363, 'Boalkhali Sadar', 'Chittagong', '150', '510', '2021-10-31 19:02:40', '2022-12-10 04:22:54'),
(1133, 988, 'Boalkhali', 'Chittagong', '150', '510', '2021-10-31 19:02:40', '2022-12-10 04:22:54'),
(1134, 1018, 'Kutubdia', 'Cox\'s Bazar', '150', '510', '2021-10-31 19:02:40', '2022-12-10 04:22:54'),
(1135, 963, 'Ali Kadam', 'Bandarban', '150', '510', '2021-10-31 19:02:40', '2022-12-10 04:22:54'),
(1136, 1019, 'Moheshkhali', 'Cox\'s Bazar', '150', '510', '2021-10-31 19:02:40', '2022-12-10 04:22:54'),
(1137, 1020, 'Pekua', 'Cox\'s Bazar', '150', '510', '2021-10-31 19:02:40', '2022-12-10 04:22:54'),
(1138, 965, 'Lama', 'Bandarban', '150', '510', '2021-10-31 19:02:40', '2022-12-10 04:22:54'),
(1139, 1016, 'Chakoria', 'Cox\'s Bazar', '150', '510', '2021-10-31 19:02:40', '2022-12-10 04:22:54'),
(1140, 919, 'Zakiganj', 'Sylhet', '150', '510', '2021-10-31 19:02:40', '2022-12-10 04:22:54'),
(1141, 893, 'Barlekha', 'Moulvibazar', '150', '510', '2021-10-31 19:02:40', '2022-12-10 04:22:54'),
(1142, 899, 'Juri', 'Moulvibazar', '150', '510', '2021-10-31 19:02:40', '2022-12-10 04:22:54'),
(1143, 912, 'Beanibazar', 'Sylhet', '150', '510', '2021-10-31 19:02:40', '2022-12-10 04:22:54'),
(1144, 972, 'Bancharampur (Nabinagar)', 'Brahmanbaria', '150', '510', '2021-10-31 19:02:40', '2022-12-10 04:22:54'),
(1145, 974, 'Kashba (Nabinagar)', 'Brahmanbaria', '150', '510', '2021-10-31 19:02:40', '2022-12-10 04:22:54'),
(1146, 975, 'Nabinagar (Nabinagar Hub)', 'Brahmanbaria', '150', '510', '2021-10-31 19:02:40', '2022-12-10 04:22:54'),
(1147, 933, 'Gournadi (Barisal)', 'Barisal', '150', '510', '2021-10-31 19:02:40', '2022-12-10 04:22:54'),
(1148, 934, 'Hijla', 'Barisal', '150', '510', '2021-10-31 19:02:40', '2022-12-10 04:22:54'),
(1149, 936, 'Muladi', 'Barisal', '150', '510', '2021-10-31 19:02:40', '2022-12-10 04:22:54'),
(1150, 937, 'Wazirpur', 'Barisal', '150', '510', '2021-10-31 19:02:40', '2022-12-10 04:22:54'),
(1151, 928, 'Agailjhara', 'Barisal', '150', '510', '2021-10-31 19:02:40', '2022-12-10 04:22:54'),
(1152, 1073, 'Nawabganj (Dinajpur)', 'Dinajpur', '150', '510', '2021-10-31 19:02:40', '2022-12-10 04:22:54'),
(1153, 1062, 'Birampur', 'Dinajpur', '150', '510', '2021-10-31 19:02:40', '2022-12-10 04:22:54'),
(1154, 1068, 'Phulbari (Dinajpur)', 'Dinajpur', '150', '510', '2021-10-31 19:02:40', '2022-12-10 04:22:54'),
(1155, 1069, 'Ghoraghat', 'Dinajpur', '150', '510', '2021-10-31 19:02:40', '2022-12-10 04:22:54'),
(1156, 1070, 'Hakimpur', 'Dinajpur', '150', '510', '2021-10-31 19:02:40', '2022-12-10 04:22:54'),
(1157, 711, 'Belabo', 'Norshingdi', '150', '510', '2021-10-31 19:02:40', '2022-12-10 04:22:54'),
(1158, 715, 'Raipura (Bhairab)', 'Norshingdi', '150', '510', '2021-10-31 19:02:40', '2022-12-10 04:22:54'),
(1159, 971, 'Ashuganj (Bhairab)', 'Brahmanbaria', '150', '510', '2021-10-31 19:02:40', '2022-12-10 04:22:54'),
(1160, 976, 'Nasirnagar (Bhairab Hub)', 'Brahmanbaria', '150', '510', '2021-10-31 19:02:40', '2022-12-10 04:22:54'),
(1161, 977, 'Sarail (Bhairab Hub)', 'Brahmanbaria', '150', '510', '2021-10-31 19:02:40', '2022-12-10 04:22:54'),
(1162, 672, 'Kuliarchar', 'Kishoreganj', '150', '510', '2021-10-31 19:02:40', '2022-12-10 04:22:54'),
(1163, 666, 'Bhairab', 'Kishoreganj', '150', '510', '2021-10-31 19:02:40', '2022-12-10 04:22:54'),
(1164, 1482, 'Gouripur (Comilla)', 'Comilla', '150', '510', '2021-10-31 19:02:40', '2022-12-10 04:22:54'),
(1165, 1006, 'Daudkandi', 'Comilla', '150', '510', '2021-10-31 19:02:40', '2022-12-10 04:22:54'),
(1166, 1008, 'Homna', 'Comilla', '150', '510', '2021-10-31 19:02:40', '2022-12-10 04:22:54'),
(1167, 1010, 'Meghna', 'Comilla', '150', '510', '2021-10-31 19:02:40', '2022-12-10 04:22:54'),
(1168, 1013, 'Titas', 'Comilla', '150', '510', '2021-10-31 19:02:40', '2022-12-10 04:22:54'),
(1169, 901, 'Chattak', 'Sunamganj', '150', '510', '2021-10-31 19:02:40', '2022-12-10 04:22:54'),
(1170, 904, 'Dowarabazar', 'Sunamganj', '150', '510', '2021-10-31 19:02:40', '2022-12-10 04:22:54'),
(1171, 709, 'Rupganj', 'Narayanganj', '150', '510', '2021-10-31 19:02:40', '2022-12-10 04:22:54'),
(1172, 175, 'Bawaliapara (Narayangaj)', 'Narayanganj', '150', '510', '2021-10-31 19:02:40', '2022-12-10 04:22:54'),
(1173, 706, 'Araihazar', 'Narayanganj', '150', '510', '2021-10-31 19:02:40', '2022-12-10 04:22:54'),
(1174, 1478, 'Vobanipur Gazipur', 'Gazipur', '150', '510', '2021-10-31 19:02:40', '2022-12-10 04:22:54'),
(1175, 1570, 'Rajabari Sreepur', 'Gazipur', '150', '510', '2021-10-31 19:02:40', '2022-12-10 04:22:54'),
(1176, 1479, 'Barmi Sreepur (Gazipur)', 'Gazipur', '150', '510', '2021-10-31 19:02:40', '2022-12-10 04:22:54'),
(1177, 1480, 'Fulbaria Gazipur', 'Gazipur', '150', '510', '2021-10-31 19:02:40', '2022-12-10 04:22:54'),
(1178, 650, 'Kapasia', 'Gazipur', '150', '510', '2021-10-31 19:02:40', '2022-12-10 04:22:54'),
(1179, 1555, 'Porabari Bazar', 'Gazipur', '150', '510', '2021-10-31 19:02:40', '2022-12-10 04:22:54'),
(1180, 651, 'Sreepur(Gazipur)', 'Gazipur', '150', '510', '2021-10-31 19:02:40', '2022-12-10 04:22:54'),
(1181, 1556, 'Dhaladia Gazipur', 'Gazipur', '150', '510', '2021-10-31 19:02:40', '2022-12-10 04:22:54'),
(1182, 1557, 'Hotapara', 'Gazipur', '150', '510', '2021-10-31 19:02:40', '2022-12-10 04:22:54'),
(1183, 1558, 'Bager bazar', 'Gazipur', '150', '510', '2021-10-31 19:02:40', '2022-12-10 04:22:54'),
(1184, 1559, 'Member Bari Gazipur', 'Gazipur', '150', '510', '2021-10-31 19:02:40', '2022-12-10 04:22:54'),
(1185, 1560, 'Gorgoria masterbari', 'Gazipur', '150', '510', '2021-10-31 19:02:40', '2022-12-10 04:22:54'),
(1186, 1561, 'Mc Bazar', 'Gazipur', '150', '510', '2021-10-31 19:02:40', '2022-12-10 04:22:54'),
(1187, 1562, 'Nayanpur Sreepur', 'Gazipur', '150', '510', '2021-10-31 19:02:40', '2022-12-10 04:22:54'),
(1188, 1475, 'Mawna', 'Gazipur', '150', '510', '2021-10-31 19:02:40', '2022-12-10 04:22:54'),
(1189, 1567, 'Joyna Bazar', 'Gazipur', '150', '510', '2021-10-31 19:02:40', '2022-12-10 04:22:54'),
(1190, 1476, 'Rajendrapur', 'Gazipur', '150', '510', '2021-10-31 19:02:40', '2022-12-10 04:22:54'),
(1191, 1477, 'Bhawal Gazipur', 'Gazipur', '150', '510', '2021-10-31 19:02:40', '2022-12-10 04:22:54'),
(1192, 1004, 'Chowddagram', 'Comilla', '150', '510', '2021-10-31 19:02:40', '2022-12-10 04:22:54'),
(1193, 1009, 'Laksam', 'Comilla', '150', '510', '2021-10-31 19:02:40', '2022-12-10 04:22:54'),
(1194, 1012, 'Nangolkot', 'Comilla', '150', '510', '2021-10-31 19:02:40', '2022-12-10 04:22:54'),
(1195, 1014, 'Monoharganj', 'Comilla', '150', '510', '2021-10-31 19:02:40', '2022-12-10 04:22:54'),
(1196, 787, 'Koira', 'Khulna', '150', '510', '2021-10-31 19:02:40', '2022-12-10 04:22:54'),
(1197, 788, 'Paikgacha', 'Khulna', '150', '510', '2021-10-31 19:02:40', '2022-12-10 04:22:54'),
(1198, 1592, 'Amadee Bazar', 'Khulna', '150', '510', '2021-10-31 19:02:40', '2022-12-10 04:22:54'),
(1199, 1593, 'kopilmuni Bazar', 'Khulna', '150', '510', '2021-10-31 19:02:40', '2022-12-10 04:22:54'),
(1200, 888, 'Chunarughat (Shayestaganj Hub)', 'Habiganj', '150', '510', '2021-10-31 19:02:40', '2022-12-10 04:22:54'),
(1201, 1599, 'Shayestaganj (Shayestaganj Hub)', 'Habiganj', '150', '510', '2021-10-31 19:02:40', '2022-12-10 04:22:54'),
(1202, 891, 'Madhabpur (Shayestaganj Hub)', 'Habiganj', '150', '510', '2021-10-31 19:02:40', '2022-12-10 04:22:54'),
(1203, 1614, 'Ranigaon (Shayestaganj Hub)', 'Habiganj', '150', '510', '2021-10-31 19:02:40', '2022-12-10 04:22:54'),
(1204, 1615, 'Putijuri (Shayestaganj Hub)', 'Habiganj', '150', '510', '2021-10-31 19:02:40', '2022-12-10 04:22:54'),
(1205, 886, 'Bahubal (Shayestaganj Hub)', 'Habiganj', '150', '510', '2021-10-31 19:02:40', '2022-12-10 04:22:54'),
(1206, 746, 'Ghatail', 'Tangail', '150', '510', '2021-10-31 19:02:40', '2022-12-10 04:22:54'),
(1207, 747, 'Gopalpur (Tangail)', 'Tangail', '150', '510', '2021-10-31 19:02:40', '2022-12-10 04:22:54'),
(1208, 750, 'Modhupur', 'Tangail', '150', '510', '2021-10-31 19:02:40', '2022-12-10 04:22:54'),
(1209, 754, 'Dhanbari', 'Tangail', '150', '510', '2021-10-31 19:02:40', '2022-12-10 04:22:54'),
(1210, 694, 'Valuka', 'Mymensingh', '150', '510', '2021-10-31 19:02:40', '2022-12-10 04:22:54'),
(1211, 698, 'Goffargaon', 'Mymensingh', '150', '510', '2021-10-31 19:02:40', '2022-12-10 04:22:54'),
(1212, 705, 'Trishal', 'Mymensingh', '150', '510', '2021-10-31 19:02:40', '2022-12-10 04:22:54'),
(1213, 1022, 'Teknaf', 'Cox\'s Bazar', '150', '510', '2021-10-31 19:02:40', '2022-12-10 04:22:54'),
(1214, 997, 'Sandwip (Guptachara)', 'Chittagong', '150', '510', '2021-10-31 19:02:40', '2022-12-10 04:22:54'),
(1215, 1459, 'Sandwip Shiberhat', 'Chittagong', '150', '510', '2021-10-31 19:02:40', '2022-12-10 04:22:54'),
(1216, 1460, 'Sandwip Urirchar', 'Chittagong', '150', '510', '2021-10-31 19:02:40', '2022-12-10 04:22:54'),
(1217, 1610, 'Sandwip (Enam Nagar)', 'Chittagong', '150', '510', '2021-10-31 19:02:40', '2022-12-10 04:22:54'),
(1218, 1611, 'Sandwip (Complex)', 'Chittagong', '150', '510', '2021-10-31 19:02:40', '2022-12-10 04:22:54'),
(1219, 1612, 'Sandwip (Kalapaniya)', 'Chittagong', '150', '510', '2021-10-31 19:02:40', '2022-12-10 04:22:54'),
(1220, 1613, 'Sandwip (Gasua)', 'Chittagong', '150', '510', '2021-10-31 19:02:40', '2022-12-10 04:22:54'),
(1221, 842, 'Dhamoirhat', 'Naogaon', '150', '510', '2021-10-31 19:02:40', '2022-12-10 04:22:54'),
(1222, 843, 'Manda(Naogaon)', 'Naogaon', '150', '510', '2021-10-31 19:02:40', '2022-12-10 04:22:54'),
(1223, 844, 'Mahadebpur', 'Naogaon', '150', '510', '2021-10-31 19:02:40', '2022-12-10 04:22:54'),
(1224, 846, 'Niamatpur', 'Naogaon', '150', '510', '2021-10-31 19:02:40', '2022-12-10 04:22:54'),
(1225, 847, 'Patnitala', 'Naogaon', '150', '510', '2021-10-31 19:02:40', '2022-12-10 04:22:54'),
(1226, 848, 'Porsha', 'Naogaon', '150', '510', '2021-10-31 19:02:40', '2022-12-10 04:22:54'),
(1227, 850, 'Shapahar', 'Naogaon', '150', '510', '2021-10-31 19:02:40', '2022-12-10 04:22:54'),
(1228, 981, 'Hajiganj (Chandpur)', 'Chandpur', '150', '510', '2021-10-31 19:02:40', '2022-12-10 04:22:54'),
(1229, 982, 'Kachua(Chandpur)', 'Chandpur', '150', '510', '2021-10-31 19:02:40', '2022-12-10 04:22:54'),
(1230, 985, 'Shahrasti', 'Chandpur', '150', '510', '2021-10-31 19:02:40', '2022-12-10 04:22:54'),
(1231, 862, 'Iswardi', 'Pabna', '150', '510', '2021-10-31 19:02:40', '2022-12-10 04:22:54'),
(1232, 1620, 'Pakshi (Pabna)', 'Pabna', '150', '510', '2021-10-31 19:02:40', '2022-12-10 04:22:54'),
(1233, 417, 'Konapara', 'Dhaka', '80', '200', '2021-10-31 19:02:40', '2022-12-10 04:25:25'),
(1234, 278, 'Demra', 'Dhaka', '80', '200', '2021-10-31 19:02:40', '2022-12-10 04:25:26'),
(1235, 1723, 'Basher pull (Demra)', 'Dhaka', '80', '200', '2021-10-31 19:02:40', '2022-12-10 04:25:26'),
(1236, 1724, 'Bamuail (Demra)', 'Dhaka', '80', '200', '2021-10-31 19:02:40', '2022-12-10 04:25:26'),
(1237, 1725, 'Sharuliya (Demra)', 'Dhaka', '80', '200', '2021-10-31 19:02:40', '2022-12-10 04:25:26'),
(1238, 1726, 'Rani mohol (Demra)', 'Dhaka', '80', '200', '2021-10-31 19:02:40', '2022-12-10 04:25:26'),
(1239, 1727, 'Staffquater (Demra)', 'Dhaka', '80', '200', '2021-10-31 19:02:40', '2022-12-10 04:25:26'),
(1240, 1728, 'Demra bazar (Demra)', 'Dhaka', '80', '200', '2021-10-31 19:02:40', '2022-12-10 04:25:26'),
(1241, 1729, 'Hajinogar (Demra)', 'Dhaka', '80', '200', '2021-10-31 19:02:40', '2022-12-10 04:25:26'),
(1242, 1730, 'Boxnagar (Demra)', 'Dhaka', '80', '200', '2021-10-31 19:02:40', '2022-12-10 04:25:26'),
(1243, 1731, 'Badsha mia road (Demra)', 'Dhaka', '80', '200', '2021-10-31 19:02:40', '2022-12-10 04:25:26'),
(1244, 1732, 'Muslimnagar (Demra)', 'Dhaka', '80', '200', '2021-10-31 19:02:40', '2022-12-10 04:25:26'),
(1245, 413, 'Matuail', 'Dhaka', '80', '200', '2021-10-31 19:02:40', '2022-12-10 04:25:26'),
(1246, 1305, 'Mollartek', 'Dhaka', '80', '200', '2021-10-31 19:02:40', '2022-12-10 04:25:26'),
(1247, 1150, 'Mollapara', 'Dhaka', '80', '200', '2021-10-31 19:02:40', '2022-12-10 04:25:26'),
(1248, 68, 'Sonali Bank Staff Quarter', 'Dhaka', '80', '200', '2021-10-31 19:02:40', '2022-12-10 04:25:26'),
(1249, 1306, 'Gawair', 'Dhaka', '80', '200', '2021-10-31 19:02:40', '2022-12-10 04:25:26'),
(1250, 1151, 'Azampur (East)', 'Dhaka', '80', '200', '2021-10-31 19:02:40', '2022-12-10 04:25:26'),
(1251, 1307, 'Kosaibari', 'Dhaka', '80', '200', '2021-10-31 19:02:40', '2022-12-10 04:25:26'),
(1252, 70, 'Kawla', 'Dhaka', '80', '200', '2021-10-31 19:02:40', '2022-12-10 04:25:26'),
(1253, 1308, 'Prembagan', 'Dhaka', '80', '200', '2021-10-31 19:02:40', '2022-12-10 04:25:26'),
(1254, 71, 'Naddapara', 'Dhaka', '80', '200', '2021-10-31 19:02:40', '2022-12-10 04:25:26'),
(1255, 1309, 'Kachkura', 'Dhaka', '80', '200', '2021-10-31 19:02:40', '2022-12-10 04:25:26'),
(1256, 1310, 'Helal Market', 'Dhaka', '80', '200', '2021-10-31 19:02:40', '2022-12-10 04:25:26'),
(1257, 1311, 'Chamur Khan', 'Dhaka', '80', '200', '2021-10-31 19:02:40', '2022-12-10 04:25:26'),
(1258, 1312, 'Society', 'Dhaka', '80', '200', '2021-10-31 19:02:40', '2022-12-10 04:25:26'),
(1259, 1313, 'Ismailkholla', 'Dhaka', '80', '200', '2021-10-31 19:02:40', '2022-12-10 04:25:26'),
(1260, 1292, 'Uttarkhan Mazar', 'Dhaka', '80', '200', '2021-10-31 19:02:40', '2022-12-10 04:25:26'),
(1261, 1314, 'Masterpara', 'Dhaka', '80', '200', '2021-10-31 19:02:40', '2022-12-10 04:25:26'),
(1262, 1159, 'Azampur (West) (Uttara)', 'Dhaka', '80', '200', '2021-10-31 19:02:40', '2022-12-10 04:25:26'),
(1263, 1293, 'Dakshinkhan Bazar', 'Dhaka', '80', '200', '2021-10-31 19:02:40', '2022-12-10 04:25:26'),
(1264, 1315, 'Munda', 'Dhaka', '80', '200', '2021-10-31 19:02:40', '2022-12-10 04:25:26'),
(1265, 1294, 'Hajipara-Dakshinkhan', 'Dhaka', '80', '200', '2021-10-31 19:02:40', '2022-12-10 04:25:26'),
(1266, 1316, 'Barua', 'Dhaka', '80', '200', '2021-10-31 19:02:40', '2022-12-10 04:25:26'),
(1267, 1296, 'Joynal Market', 'Dhaka', '80', '200', '2021-10-31 19:02:40', '2022-12-10 04:25:26'),
(1268, 1297, 'Johura Market', 'Dhaka', '80', '200', '2021-10-31 19:02:40', '2022-12-10 04:25:26'),
(1269, 1298, 'Habib Market', 'Dhaka', '80', '200', '2021-10-31 19:02:40', '2022-12-10 04:25:26'),
(1270, 1319, 'Ainusbag-Dakshinkhan', 'Dhaka', '80', '200', '2021-10-31 19:02:40', '2022-12-10 04:25:26'),
(1271, 46, 'Ainusbag', 'Dhaka', '80', '200', '2021-10-31 19:02:40', '2022-12-10 04:25:26'),
(1272, 47, 'Uttarkhan', 'Dhaka', '80', '200', '2021-10-31 19:02:40', '2022-12-10 04:25:26'),
(1273, 48, 'Dakshinkhan', 'Dhaka', '80', '200', '2021-10-31 19:02:40', '2022-12-10 04:25:26'),
(1274, 49, 'Fayedabad', 'Dhaka', '80', '200', '2021-10-31 19:02:40', '2022-12-10 04:25:26'),
(1275, 1299, 'BDR Market-House Building', 'Dhaka', '80', '200', '2021-10-31 19:02:40', '2022-12-10 04:25:26'),
(1276, 50, 'Ashkona', 'Dhaka', '80', '200', '2021-10-31 19:02:40', '2022-12-10 04:25:26'),
(1277, 1651, 'Uttara Sector - 2', 'Dhaka', '80', '200', '2021-10-31 19:02:40', '2022-12-10 04:25:26'),
(1278, 1300, 'BDR Market-Sector 6', 'Dhaka', '80', '200', '2021-10-31 19:02:40', '2022-12-10 04:25:26'),
(1279, 1652, 'Uttara Sector - 6', 'Dhaka', '80', '200', '2021-10-31 19:02:40', '2022-12-10 04:25:26'),
(1280, 1301, 'Moinartek', 'Dhaka', '80', '200', '2021-10-31 19:02:40', '2022-12-10 04:25:26'),
(1281, 1653, 'Uttara Sector - 8', 'Dhaka', '80', '200', '2021-10-31 19:02:40', '2022-12-10 04:25:26'),
(1282, 1302, 'Atipara', 'Dhaka', '80', '200', '2021-10-31 19:02:40', '2022-12-10 04:25:26'),
(1283, 1147, 'Uttara Sector-4', 'Dhaka', '80', '200', '2021-10-31 19:02:40', '2022-12-10 04:25:26'),
(1284, 1303, 'Kot Bari', 'Dhaka', '80', '200', '2021-10-31 19:02:40', '2022-12-10 04:25:26'),
(1285, 1148, 'Goaltek', 'Dhaka', '80', '200', '2021-10-31 19:02:40', '2022-12-10 04:25:26'),
(1286, 1304, 'Dewan City', 'Dhaka', '80', '200', '2021-10-31 19:02:40', '2022-12-10 04:25:26'),
(1287, 1149, 'Chalabon', 'Dhaka', '80', '200', '2021-10-31 19:02:40', '2022-12-10 04:25:26'),
(1288, 940, 'Charfession', 'Bhola', '150', '510', '2021-10-31 19:02:40', '2022-12-10 04:22:54'),
(1289, 942, 'Lalmohan', 'Bhola', '150', '510', '2021-10-31 19:02:40', '2022-12-10 04:22:54'),
(1290, 943, 'Manpura', 'Bhola', '150', '510', '2021-10-31 19:02:40', '2022-12-10 04:22:54'),
(1291, 1569, 'Chondra Gazipur', 'Gazipur', '150', '510', '2021-10-31 19:02:40', '2022-12-10 04:22:54'),
(1292, 1738, 'Goailbari bazar (Gazipur)', 'Gazipur', '150', '510', '2021-10-31 19:02:40', '2022-12-10 04:22:54'),
(1293, 1739, 'Hatimara (Gazipur)', 'Gazipur', '150', '510', '2021-10-31 19:02:40', '2022-12-10 04:22:54'),
(1294, 1740, 'Sardagonj (Gazipur)', 'Gazipur', '150', '510', '2021-10-31 19:02:40', '2022-12-10 04:22:54'),
(1295, 1741, 'Ambagh (Gazipur)', 'Gazipur', '150', '510', '2021-10-31 19:02:40', '2022-12-10 04:22:54'),
(1296, 1742, 'Fulbaria bazar (Gazipur)', 'Gazipur', '150', '510', '2021-10-31 19:02:40', '2022-12-10 04:22:54'),
(1297, 1743, 'Madhobpur (Gazipur)', 'Gazipur', '150', '510', '2021-10-31 19:02:40', '2022-12-10 04:22:54'),
(1298, 1744, 'Kabirpur (Gazipur)', 'Gazipur', '150', '510', '2021-10-31 19:02:40', '2022-12-10 04:22:54'),
(1299, 1745, 'Walton high-tech (Gazipur)', 'Gazipur', '150', '510', '2021-10-31 19:02:40', '2022-12-10 04:22:54'),
(1300, 1746, 'Walton micro-tech (Gazipur)', 'Gazipur', '150', '510', '2021-10-31 19:02:40', '2022-12-10 04:22:54'),
(1301, 1747, 'Mollapara (Gazipur)', 'Gazipur', '150', '510', '2021-10-31 19:02:40', '2022-12-10 04:22:54'),
(1302, 1748, 'Jalsukha (Gazipur)', 'Gazipur', '150', '510', '2021-10-31 19:02:40', '2022-12-10 04:22:54'),
(1303, 1749, 'Gosatra (Gazipur)', 'Gazipur', '150', '510', '2021-10-31 19:02:40', '2022-12-10 04:22:54'),
(1304, 648, 'Kaliakoir', 'Gazipur', '150', '510', '2021-10-31 19:02:40', '2022-12-10 04:22:54'),
(1305, 1563, 'Konabari', 'Gazipur', '150', '510', '2021-10-31 19:02:40', '2022-12-10 04:22:54'),
(1306, 1564, 'Mouchak Gazipur', 'Gazipur', '150', '510', '2021-10-31 19:02:40', '2022-12-10 04:22:54'),
(1307, 1734, 'Vannara (Gazipur)', 'Gazipur', '150', '510', '2021-10-31 19:02:40', '2022-12-10 04:22:54'),
(1308, 1565, 'Kashempur', 'Gazipur', '150', '510', '2021-10-31 19:02:40', '2022-12-10 04:22:54'),
(1309, 1566, 'Shafipur', 'Gazipur', '150', '510', '2021-10-31 19:02:40', '2022-12-10 04:22:54'),
(1310, 1735, 'Sardarganj (Gazipur)', 'Gazipur', '150', '510', '2021-10-31 19:02:40', '2022-12-10 04:22:54'),
(1311, 1736, 'Sultan Market (Gazipur)', 'Gazipur', '150', '510', '2021-10-31 19:02:40', '2022-12-10 04:22:54'),
(1312, 1568, 'Pollibiddut Gazipur', 'Gazipur', '150', '510', '2021-10-31 19:02:40', '2022-12-10 04:22:54'),
(1313, 1737, 'Baroipara (Gazipur)', 'Gazipur', '150', '510', '2021-10-31 19:02:40', '2022-12-10 04:22:54'),
(1314, 1602, 'Kuakata', 'Patuakhali', '150', '510', '2021-10-31 19:02:40', '2022-12-10 04:22:54'),
(1315, 1604, 'Khepupara', 'Patuakhali', '150', '510', '2021-10-31 19:02:40', '2022-12-10 04:22:54'),
(1316, 1605, 'Payra port', 'Patuakhali', '150', '510', '2021-10-31 19:02:40', '2022-12-10 04:22:54'),
(1317, 923, 'Amtali', 'Barguna', '150', '510', '2021-10-31 19:02:40', '2022-12-10 04:22:54'),
(1318, 1608, 'Mahipur', 'Patuakhali', '150', '510', '2021-10-31 19:02:40', '2022-12-10 04:22:54'),
(1319, 953, 'Kalapara', 'Patuakhali', '150', '510', '2021-10-31 19:02:40', '2022-12-10 04:22:54'),
(1320, 1750, 'Companyganj (Comilla)', 'Comilla', '150', '510', '2021-10-31 19:02:40', '2022-12-10 04:22:54'),
(1321, 1011, 'Muradnagar - Cumilla', 'Comilla', '150', '510', '2021-10-31 19:02:40', '2022-12-10 04:22:54'),
(1322, 1713, 'Tilagao - Kulaura', 'Moulvibazar', '150', '510', '2021-10-31 19:02:40', '2022-12-10 04:22:54'),
(1323, 1714, 'Bhatera - Kulaura', 'Moulvibazar', '150', '510', '2021-10-31 19:02:40', '2022-12-10 04:22:54'),
(1324, 895, 'Kulaura', 'Moulvibazar', '150', '510', '2021-10-31 19:02:40', '2022-12-10 04:22:54'),
(1325, 1624, 'Baramchal (Kulaura)', 'Moulvibazar', '150', '510', '2021-10-31 19:02:40', '2022-12-10 04:22:54'),
(1326, 1625, 'Robir Bazar (Kulaura)', 'Moulvibazar', '150', '510', '2021-10-31 19:02:40', '2022-12-10 04:22:54'),
(1327, 1709, 'Brahman Bazar - Kulaura', 'Moulvibazar', '150', '510', '2021-10-31 19:02:40', '2022-12-10 04:22:54'),
(1328, 989, 'Chandanaish', 'Chittagong', '150', '510', '2021-10-31 19:02:40', '2022-12-10 04:22:54'),
(1329, 992, 'Lohagara', 'Chittagong', '150', '510', '2021-10-31 19:02:40', '2022-12-10 04:22:54'),
(1330, 1461, 'Satkania Baitul Ijjat', 'Chittagong', '150', '510', '2021-10-31 19:02:40', '2022-12-10 04:22:54'),
(1331, 1462, 'Satkania Bazalia', 'Chittagong', '150', '510', '2021-10-31 19:02:40', '2022-12-10 04:22:54'),
(1332, 998, 'Satkania', 'Chittagong', '150', '510', '2021-10-31 19:02:40', '2022-12-10 04:22:54'),
(1333, 1408, 'Jaldi Banigram', 'Chittagong', '150', '510', '2021-10-31 19:02:40', '2022-12-10 04:22:54'),
(1334, 1409, 'Jaldi Gunagari', 'Chittagong', '150', '510', '2021-10-31 19:02:40', '2022-12-10 04:22:54'),
(1335, 1410, 'Jaldi Khan Bahadur', 'Chittagong', '150', '510', '2021-10-31 19:02:40', '2022-12-10 04:22:54'),
(1336, 1411, 'Jaldi Sadar', 'Chittagong', '150', '510', '2021-10-31 19:02:40', '2022-12-10 04:22:54'),
(1337, 1384, 'East Joara Barma', 'Chittagong', '150', '510', '2021-10-31 19:02:40', '2022-12-10 04:22:54'),
(1338, 1385, 'East Joara Dohazari', 'Chittagong', '150', '510', '2021-10-31 19:02:40', '2022-12-10 04:22:54'),
(1339, 1386, 'East Joara East Joara', 'Chittagong', '150', '510', '2021-10-31 19:02:40', '2022-12-10 04:22:54'),
(1340, 1387, 'East Joara Gachbaria', 'Chittagong', '150', '510', '2021-10-31 19:02:40', '2022-12-10 04:22:54'),
(1341, 1421, 'Lohagara Chunti', 'Chittagong', '150', '510', '2021-10-31 19:02:40', '2022-12-10 04:22:54'),
(1342, 1422, 'Lohagara Padua', 'Chittagong', '150', '510', '2021-10-31 19:02:40', '2022-12-10 04:22:54'),
(1343, 987, 'Banshkhali', 'Chittagong', '150', '510', '2021-10-31 19:02:40', '2022-12-10 04:22:54');

-- --------------------------------------------------------

--
-- Table structure for table `ecom_pixels`
--

CREATE TABLE `ecom_pixels` (
  `id` int(10) UNSIGNED NOT NULL,
  `code` varchar(255) NOT NULL,
  `status` tinyint(4) NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `ecom_pixels`
--

INSERT INTO `ecom_pixels` (`id`, `code`, `status`, `created_at`, `updated_at`) VALUES
(22, '807622851431819', 1, '2025-12-09 18:40:21', '2025-12-09 18:40:21');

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
-- Table structure for table `general_settings`
--

CREATE TABLE `general_settings` (
  `id` int(10) UNSIGNED NOT NULL,
  `name` varchar(55) NOT NULL,
  `white_logo` varchar(255) NOT NULL,
  `dark_logo` varchar(255) NOT NULL,
  `favicon` varchar(255) NOT NULL,
  `copyright` varchar(155) DEFAULT NULL,
  `status` tinyint(4) NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `general_settings`
--

INSERT INTO `general_settings` (`id`, `name`, `white_logo`, `dark_logo`, `favicon`, `copyright`, `status`, `created_at`, `updated_at`) VALUES
(2, 'Poshak', 'uploads/settings/1737535279-poshak-(1)-(3).webp', 'uploads/settings/1737535290-poshak-(1)-(3).webp', 'uploads/settings/1737651097-poshak-removebg-preview.webp', NULL, 1, '2023-01-21 12:01:07', '2025-01-23 16:51:37');

-- --------------------------------------------------------

--
-- Table structure for table `ip_blocks`
--

CREATE TABLE `ip_blocks` (
  `id` int(10) UNSIGNED NOT NULL,
  `ip_no` varchar(255) NOT NULL,
  `reason` text NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `magazines`
--

CREATE TABLE `magazines` (
  `id` int(10) UNSIGNED NOT NULL,
  `image` varchar(255) NOT NULL,
  `title` varchar(255) NOT NULL,
  `status` tinyint(1) NOT NULL DEFAULT 0,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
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
(1, '2014_10_12_000000_create_users_table', 1),
(2, '2014_10_12_100000_create_password_resets_table', 1),
(3, '2019_08_19_000000_create_failed_jobs_table', 1),
(4, '2019_12_14_000001_create_personal_access_tokens_table', 1),
(5, '2023_01_11_113936_create_permission_tables', 1),
(8, '2023_01_21_150317_create_general_settings_table', 3),
(9, '2023_01_22_140830_create_social_media_table', 4),
(10, '2023_01_22_153053_create_contacts_table', 5),
(12, '2023_01_22_171430_create_categories_table', 6),
(17, '2023_02_09_082622_create_attributes_table', 7),
(21, '2023_02_11_065126_create_brands_table', 8),
(23, '2023_02_20_022411_create_customers_table', 9),
(24, '2023_02_21_083509_create_banners_table', 8),
(25, '2023_02_21_083647_create_banner_categories_table', 8),
(28, '2023_01_11_114621_create_products_table', 10),
(29, '2023_02_09_091624_create_productimages_table', 10),
(31, '2023_02_22_095626_create_districts_table', 11),
(48, '2023_02_22_150326_create_orders_table', 12),
(49, '2023_02_22_150339_create_order_details_table', 12),
(50, '2023_02_22_150351_create_shippings_table', 12),
(51, '2023_02_22_150400_create_payments_table', 12),
(53, '2023_02_25_022224_create_create_pages_table', 13),
(56, '2023_02_27_095310_create_reviews_table', 14),
(57, '2023_02_27_104954_create_order_types_table', 15),
(58, '2023_03_06_160934_create_campaigns_table', 16),
(59, '2023_03_13_121325_create_productprices_table', 17),
(60, '2023_04_17_125517_create_flavors_table', 18),
(61, '2023_04_17_125843_create_productflavors_table', 18),
(62, '2023_08_04_101452_create_shipping_charges_table', 19),
(64, '2023_08_04_204814_create_order_statuses_table', 20),
(65, '2023_08_06_161254_create_ecom_pixels_table', 21),
(66, '2023_06_04_121934_create_colors_table', 22),
(67, '2023_06_04_122329_create_sizes_table', 22),
(68, '2023_06_04_122459_create_productsizes_table', 22),
(69, '2023_06_04_122542_create_productcolors_table', 22),
(71, '2023_08_17_151949_create_campaign_reviews_table', 23),
(72, '2023_08_21_152844_create_ip_blocks_table', 24);

-- --------------------------------------------------------

--
-- Table structure for table `model_has_permissions`
--

CREATE TABLE `model_has_permissions` (
  `permission_id` bigint(20) UNSIGNED NOT NULL,
  `model_type` varchar(255) NOT NULL,
  `model_id` bigint(20) UNSIGNED NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `model_has_roles`
--

CREATE TABLE `model_has_roles` (
  `role_id` bigint(20) UNSIGNED NOT NULL,
  `model_type` varchar(255) NOT NULL,
  `model_id` bigint(20) UNSIGNED NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `model_has_roles`
--

INSERT INTO `model_has_roles` (`role_id`, `model_type`, `model_id`) VALUES
(1, 'App\\Models\\User', 12),
(1, 'App\\Models\\User', 19),
(3, 'App\\Models\\User', 19),
(4, 'App\\Models\\User', 19);

-- --------------------------------------------------------

--
-- Table structure for table `offercategories`
--

CREATE TABLE `offercategories` (
  `id` int(10) UNSIGNED NOT NULL,
  `name` varchar(255) NOT NULL,
  `slug` varchar(255) NOT NULL,
  `status` tinyint(1) NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `offercategories`
--

INSERT INTO `offercategories` (`id`, `name`, `slug`, `status`, `created_at`, `updated_at`) VALUES
(1, 'Winter Sale', 'winter-sale', 0, '2024-10-03 04:51:25', '2025-02-27 14:30:01'),
(3, 'Offer', 'offer', 1, '2024-10-03 04:55:09', '2025-02-27 14:30:50'),
(6, 'Flash Sale!!', 'flash-sale', 1, '2025-02-27 14:30:19', '2025-02-27 14:30:19');

-- --------------------------------------------------------

--
-- Table structure for table `orders`
--

CREATE TABLE `orders` (
  `id` int(10) UNSIGNED NOT NULL,
  `invoice_id` varchar(55) NOT NULL,
  `amount` int(11) NOT NULL,
  `discount` int(11) NOT NULL,
  `consignment_id` varchar(255) DEFAULT NULL,
  `shipping_charge` int(11) NOT NULL,
  `customer_id` int(11) NOT NULL,
  `admin_note` text DEFAULT NULL,
  `order_status` tinyint(4) NOT NULL,
  `user_id` int(11) DEFAULT NULL,
  `note` varchar(256) DEFAULT NULL,
  `customer_ip` varchar(255) DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `orders`
--

INSERT INTO `orders` (`id`, `invoice_id`, `amount`, `discount`, `consignment_id`, `shipping_charge`, `customer_id`, `admin_note`, `order_status`, `user_id`, `note`, `customer_ip`, `created_at`, `updated_at`) VALUES
(1108, '91003', 2470, 0, '197521156', 70, 1101, NULL, 9, 12, NULL, '103.113.148.28', '2025-03-10 04:18:01', '2025-12-10 08:40:55'),
(1109, '82344', 1050, 0, '197521437', 70, 1101, NULL, 9, NULL, NULL, '103.113.148.28', '2025-03-10 07:42:21', '2025-12-10 08:42:04'),
(1111, '16634', 1970, 0, NULL, 70, 1110, NULL, 7, NULL, 'nopteee', '103.113.148.28', '2025-03-10 09:50:30', '2025-12-01 17:16:36'),
(1112, '15404', 1970, 0, NULL, 70, 1127, NULL, 1, NULL, 'noteeet', '103.113.148.28', '2025-03-10 09:53:25', '2025-03-10 09:53:25'),
(1115, '34085', 5920, 0, NULL, 70, 1132, NULL, 1, NULL, 'test', '103.177.168.71', '2025-03-11 08:02:39', '2025-03-11 08:02:39'),
(1117, '34127', 1270, 0, NULL, 70, 1127, NULL, 1, NULL, 'asasas', '103.113.148.28', '2025-03-13 09:42:36', '2025-03-13 09:42:36'),
(1119, '28129', 1270, 0, NULL, 70, 1099, NULL, 7, NULL, 'sdfvnzl', '103.163.171.189', '2025-06-22 06:53:37', '2025-11-29 04:14:40'),
(1120, '43800', 1040, 0, NULL, 70, 1099, NULL, 7, NULL, NULL, '103.163.171.189', '2025-06-22 06:54:04', '2025-12-01 17:15:16'),
(1126, '24037', 4670, 0, NULL, 70, 1136, NULL, 7, NULL, 'sf', '103.197.206.8', '2025-11-30 08:57:06', '2025-12-01 17:14:07'),
(1127, '41456', 1220, 0, NULL, 70, 1136, NULL, 7, NULL, '', '116.204.151.56', '2025-12-01 08:11:22', '2025-12-01 17:13:14'),
(1128, '34964', 1220, 0, NULL, 70, 1138, NULL, 7, NULL, '', '103.178.73.9', '2025-12-03 01:24:13', '2025-12-10 07:57:58'),
(1129, '68901', 1220, 0, NULL, 70, 1139, NULL, 1, NULL, '39-39', '103.205.69.51', '2025-12-07 18:55:49', '2025-12-07 18:55:49'),
(1130, '29965', 1220, 0, '197516762', 70, 1127, NULL, 9, NULL, 'asasaasasassasa', '116.204.151.56', '2025-12-10 08:24:57', '2025-12-10 08:25:54'),
(1131, '98927', 1220, 0, '197517858', 70, 1127, NULL, 9, NULL, 'assssssssssssssssssssssssassasaassaassasaasassasa', '116.204.151.56', '2025-12-10 08:29:01', '2025-12-10 08:29:14'),
(1132, '84274', 1220, 0, '199657094', 70, 1136, NULL, 9, NULL, 'rrrr', '103.113.148.33', '2025-12-17 06:26:46', '2025-12-17 06:27:38'),
(1133, '12851', 2370, 0, NULL, 70, 1138, NULL, 1, NULL, '01', '119.30.41.227', '2025-12-26 13:19:40', '2025-12-26 13:19:40'),
(1134, '62157', 1220, 0, NULL, 70, 1138, NULL, 1, NULL, '', '103.86.196.194', '2026-01-01 09:05:01', '2026-01-01 09:05:01'),
(1135, '27664', 1220, 0, NULL, 70, 1136, NULL, 1, NULL, '', '103.198.132.86', '2026-01-01 11:04:15', '2026-01-01 11:04:15'),
(1136, '17387', 1180, 0, NULL, 30, 1141, NULL, 1, NULL, '', '180.210.179.201', '2026-01-06 05:58:07', '2026-01-06 05:58:07'),
(1137, '83284', 1220, 0, NULL, 70, 1138, NULL, 1, NULL, '', '103.178.73.56', '2026-03-03 13:05:09', '2026-03-03 13:05:09'),
(1138, '86885', 1180, 0, NULL, 130, 1146, NULL, 1, NULL, 'fast', '103.140.63.150', '2026-04-28 05:48:20', '2026-04-28 05:48:20');

-- --------------------------------------------------------

--
-- Table structure for table `order_details`
--

CREATE TABLE `order_details` (
  `id` int(10) UNSIGNED NOT NULL,
  `order_id` int(11) NOT NULL,
  `product_id` int(11) NOT NULL,
  `product_name` varchar(255) NOT NULL,
  `product_color` varchar(30) DEFAULT NULL,
  `purchase_price` int(11) DEFAULT NULL,
  `sale_price` int(11) NOT NULL,
  `product_discount` int(11) DEFAULT 0,
  `qty` int(11) NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `order_details`
--

INSERT INTO `order_details` (`id`, `order_id`, `product_id`, `product_name`, `product_color`, `purchase_price`, `sale_price`, `product_discount`, `qty`, `created_at`, `updated_at`) VALUES
(1047, 944, 76, 'Trendy Beauties Liquid Matte Lipstick', NULL, 120, 200, 0, 1, '2024-11-28 08:06:26', '2024-11-28 08:06:26'),
(1048, 945, 76, 'Trendy Beauties Liquid Matte Lipstick', NULL, 120, 200, 0, 1, '2024-11-28 11:40:27', '2024-11-28 11:40:27'),
(1049, 945, 76, 'Trendy Beauties Liquid Matte Lipstick', NULL, 120, 200, 0, 1, '2024-11-28 11:40:27', '2024-11-28 11:40:27'),
(1050, 946, 76, 'Trendy Beauties Liquid Matte Lipstick', NULL, 120, 200, 0, 2, '2024-11-30 09:38:54', '2024-11-30 09:38:54'),
(1051, 947, 77, 'Test Product 1', NULL, 100, 250, 0, 1, '2024-11-30 09:47:58', '2024-11-30 09:47:58'),
(1052, 948, 77, 'Test Product 1', NULL, 100, 250, 0, 2, '2024-11-30 10:06:51', '2024-11-30 10:06:51'),
(1053, 949, 77, 'Test Product 1', NULL, 100, 250, 0, 2, '2024-11-30 10:33:07', '2024-11-30 10:33:07'),
(1054, 949, 76, 'Trendy Beauties Liquid Matte Lipstick', NULL, 120, 200, 0, 3, '2024-11-30 10:33:07', '2024-11-30 10:33:07'),
(1055, 950, 77, 'Test Product 1', NULL, 100, 250, 0, 4, '2024-11-30 10:35:21', '2024-11-30 10:35:21'),
(1056, 950, 76, 'Trendy Beauties Liquid Matte Lipstick', NULL, 120, 200, 0, 1, '2024-11-30 10:35:21', '2024-11-30 10:35:21'),
(1057, 951, 77, 'Test Product 1', NULL, 100, 250, 0, 2, '2024-11-30 10:39:58', '2024-11-30 10:39:58'),
(1058, 951, 76, 'Trendy Beauties Liquid Matte Lipstick', NULL, 120, 200, 0, 1, '2024-11-30 10:39:58', '2024-11-30 10:39:58'),
(1059, 952, 77, 'Test Product 1', NULL, 100, 250, 0, 2, '2024-11-30 11:17:13', '2024-11-30 11:17:13'),
(1060, 952, 76, 'Trendy Beauties Liquid Matte Lipstick', NULL, 120, 200, 0, 1, '2024-11-30 11:17:13', '2024-11-30 11:17:13'),
(1061, 953, 76, 'Trendy Beauties Liquid Matte Lipstick', NULL, 120, 200, 0, 2, '2024-11-30 11:19:35', '2024-11-30 11:19:35'),
(1062, 953, 77, 'Test Product 1', NULL, 100, 250, 0, 4, '2024-11-30 11:19:35', '2024-11-30 11:19:35'),
(1063, 954, 77, 'Test Product 1', NULL, 100, 250, 0, 1, '2024-12-31 04:25:14', '2024-12-31 04:25:14'),
(1064, 955, 77, 'Test Product 1', NULL, 100, 250, 0, 1, '2025-01-19 05:41:58', '2025-01-19 05:41:58'),
(1065, 956, 98, 'Test Product A', NULL, 750, 750, 0, 1, '2025-02-11 11:35:59', '2025-02-11 11:35:59'),
(1066, 957, 98, 'Test Product A', NULL, 750, 750, 0, 1, '2025-02-12 17:23:52', '2025-02-12 17:23:52'),
(1067, 958, 98, 'Test Product A', NULL, 750, 750, 0, 1, '2025-02-12 17:34:01', '2025-02-12 17:34:01'),
(1068, 959, 98, 'Test Product A', NULL, 750, 750, 0, 1, '2025-02-12 17:35:03', '2025-02-12 17:35:03'),
(1069, 960, 98, 'Test Product A', NULL, 750, 750, 0, 3, '2025-02-13 05:01:08', '2025-02-13 05:01:08'),
(1070, 961, 98, 'Test Product A', NULL, 750, 750, 0, 1, '2025-02-13 06:43:28', '2025-02-13 06:43:28'),
(1071, 962, 177, 'Poshak multiple product', NULL, 1500, 1200, 0, 1, '2025-02-21 03:41:45', '2025-02-21 03:41:45'),
(1072, 963, 177, 'Poshak multiple product', NULL, 1500, 1200, 0, 1, '2025-02-21 04:54:10', '2025-02-21 04:54:10'),
(1073, 963, 190, '213', NULL, 12, 21, 0, 1, '2025-02-21 04:54:10', '2025-02-21 04:54:10'),
(1074, 964, 190, '213', NULL, 12, 21, 0, 2, '2025-02-22 12:38:09', '2025-02-22 12:38:09'),
(1081, 979, 191, 'American Eagle With Laser Wash - 1032', NULL, 200, 1400, 0, 1, '2025-02-24 09:33:59', '2025-02-24 09:33:59'),
(1082, 980, 192, 'Rookies Jeans', NULL, 1500, 1200, 0, 1, '2025-02-24 10:16:31', '2025-02-24 10:16:31'),
(1083, 981, 194, 'Denim Jacket', NULL, 1500, 1200, 0, 1, '2025-02-24 10:18:28', '2025-02-24 10:18:28'),
(1094, 994, 195, 'Denim Jacket', ' - ', 1200, 1200, 0, 1, '2025-02-24 16:20:53', '2025-02-24 16:20:53'),
(1099, 999, 195, 'Denim Jacket', 'XXL - ', 1200, 1200, 0, 1, '2025-02-24 16:04:33', '2025-02-24 16:04:33'),
(1100, 1000, 203, 'Tom Tailor Denim Joggers', 'XXL - ', 1500, 1200, 0, 1, '2025-02-24 16:06:53', '2025-02-24 16:06:53'),
(1101, 1001, 192, 'Rookies Jeans', 'X - Deep Blue', 1500, 1200, 0, 2, '2025-02-25 03:08:33', '2025-02-25 03:08:33'),
(1102, 1002, 195, 'Denim Jacket', 'X - Jet Black', 1200, 1200, 0, 2, '2025-02-25 03:11:10', '2025-02-25 03:11:10'),
(1103, 1003, 195, 'Denim Jacket', 'X - Jet Black', 1200, 1200, 0, 1, '2025-02-25 03:14:12', '2025-02-25 03:14:12'),
(1104, 1004, 203, 'Tom Tailor Denim Joggers', 'X - ', 1500, 1200, 0, 1, '2025-02-25 03:38:58', '2025-02-25 03:38:58'),
(1105, 1005, 192, 'Rookies Jeans', 'X - Deep Blue', 1500, 1200, 0, 1, '2025-02-25 03:42:29', '2025-02-25 03:42:29'),
(1106, 1005, 195, 'Denim Jacket', 'X - Jet Black', 1200, 1200, 0, 4, '2025-02-25 03:42:29', '2025-02-25 03:42:29'),
(1107, 1006, 192, 'Rookies Jeans', ' - ', 1500, 1200, 0, 2, '2025-02-25 03:48:39', '2025-02-25 03:48:39'),
(1108, 1007, 195, 'Denim Jacket', 'XXL - Jet Black', 1200, 1200, 0, 1, '2025-02-25 03:51:06', '2025-02-25 03:51:06'),
(1109, 1008, 195, 'Denim Jacket', ' - ', 1200, 1200, 0, 1, '2025-02-25 03:52:13', '2025-02-25 03:52:13'),
(1110, 1009, 195, 'Denim Jacket', 'X - ', 1200, 1200, 0, 2, '2025-02-25 03:54:40', '2025-02-25 03:54:40'),
(1111, 1010, 203, 'Tom Tailor Denim Joggers', 'XXL - ', 1500, 1200, 0, 2, '2025-02-25 03:55:34', '2025-02-25 03:55:34'),
(1112, 1011, 195, 'Denim Jacket', 'XXL - Jet Black', 1200, 1200, 0, 2, '2025-02-25 04:12:31', '2025-02-25 04:12:31'),
(1113, 1012, 192, 'Rookies Jeans', 'X - Deep Blue', 1500, 1200, 0, 1, '2025-02-25 04:15:56', '2025-02-25 04:15:56'),
(1114, 1013, 195, 'Denim Jacket', 'X - Jet Black', 1200, 1200, 0, 1, '2025-02-25 04:16:44', '2025-02-25 04:16:44'),
(1115, 1014, 192, 'Rookies Jeans', 'X - Deep Blue', 1500, 1200, 0, 2, '2025-02-25 04:30:59', '2025-02-25 04:30:59'),
(1116, 1015, 192, 'Rookies Jeans', 'X - Deep Blue', 1500, 1200, 0, 1, '2025-02-25 04:46:57', '2025-02-25 04:46:57'),
(1117, 1016, 195, 'Denim Jacket', 'X - Jet Black', 1200, 1200, 0, 1, '2025-02-25 04:47:30', '2025-02-25 04:47:30'),
(1118, 1017, 195, 'Denim Jacket', 'X - Jet Black', 1200, 1200, 0, 1, '2025-02-25 04:48:43', '2025-02-25 04:48:43'),
(1119, 1018, 192, 'Rookies Jeans', 'X - Deep Blue', 1500, 1200, 0, 1, '2025-02-25 04:50:43', '2025-02-25 04:50:43'),
(1120, 1019, 195, 'Denim Jacket', 'X - Jet Black', 1200, 1200, 0, 2, '2025-02-25 04:53:19', '2025-02-25 04:53:19'),
(1121, 1020, 192, 'Rookies Jeans', 'X - Deep Blue', 1500, 1200, 0, 2, '2025-02-25 04:54:00', '2025-02-25 04:54:00'),
(1122, 1021, 192, 'Rookies Jeans', 'X - Deep Blue', 1500, 1200, 0, 1, '2025-02-25 04:56:05', '2025-02-25 04:56:05'),
(1123, 1022, 192, 'Rookies Jeans', 'X - Deep Blue', 1500, 1200, 0, 1, '2025-02-25 04:58:26', '2025-02-25 04:58:26'),
(1124, 1023, 195, 'Denim Jacket', 'X - Jet Black', 1200, 1200, 0, 2, '2025-02-25 05:01:20', '2025-02-25 05:01:20'),
(1125, 1024, 195, 'Denim Jacket', 'X - Jet Black', 1200, 1200, 0, 1, '2025-02-25 05:19:26', '2025-02-25 05:19:26'),
(1126, 1025, 192, 'Rookies Jeans', 'X - Deep Blue', 1500, 1200, 0, 1, '2025-02-25 05:22:49', '2025-02-25 05:22:49'),
(1127, 1027, 195, 'Denim Jacket', 'XXL - Jet Black', 1200, 1200, 0, 1, '2025-02-25 05:33:39', '2025-02-25 05:33:39'),
(1128, 1028, 195, 'Denim Jacket', 'XXL - Deep Blue', 1200, 1200, 0, 1, '2025-02-25 05:40:23', '2025-02-25 05:40:23'),
(1129, 1029, 192, 'Rookies Jeans', 'X - Deep Blue', 1500, 1200, 0, 1, '2025-02-25 05:48:09', '2025-02-25 05:48:09'),
(1130, 1030, 192, 'Rookies Jeans', ' - ', 1500, 1200, 0, 2, '2025-02-25 05:49:01', '2025-02-25 05:49:01'),
(1131, 1031, 204, 'American Eagle With Laser Wash', ' - ', 1500, 1200, 0, 2, '2025-02-25 10:20:01', '2025-02-25 10:20:01'),
(1132, 1031, 195, 'Denim Jacket', 'X - ', 1200, 1200, 0, 1, '2025-02-25 10:20:01', '2025-02-25 10:20:01'),
(1133, 1032, 206, 'Hugo Boss', 'X - Light Green', 1500, 1300, 0, 1, '2025-02-25 10:21:35', '2025-02-25 10:21:35'),
(1134, 1032, 203, 'Tom Tailor Denim Joggers', 'XXL - Deep Blue', 1500, 1200, 0, 1, '2025-02-25 10:21:35', '2025-02-25 10:21:35'),
(1135, 1032, 209, 'Rookies Jeans (knit denim)', 'M - ', 1500, 1200, 0, 1, '2025-02-25 10:21:35', '2025-02-25 10:21:35'),
(1136, 1033, 195, 'Denim Jacket', 'XXL - ', 1200, 1200, 0, 1, '2025-02-25 10:23:51', '2025-02-25 10:23:51'),
(1137, 1034, 192, 'Rookies Jeans', 'X - Deep Blue', 1500, 1200, 0, 1, '2025-02-25 10:25:07', '2025-02-25 10:25:07'),
(1138, 1035, 195, 'Denim Jacket', 'XXL - ', 1200, 1200, 0, 2, '2025-02-25 10:25:54', '2025-02-25 10:25:54'),
(1139, 1036, 203, 'Tom Tailor Denim Joggers', 'XXL - ', 1500, 1200, 0, 1, '2025-02-25 10:26:22', '2025-02-25 10:26:22'),
(1140, 1037, 192, 'Rookies Jeans', 'XXL - ', 1500, 1200, 0, 3, '2025-02-25 11:23:46', '2025-02-25 11:23:46'),
(1141, 1038, 192, 'Rookies Jeans', 'XXL - ', 1500, 1200, 0, 3, '2025-02-25 11:28:32', '2025-02-25 11:28:32'),
(1142, 1039, 195, 'Denim Jacket', 'X - Jet Black', 1200, 1200, 0, 1, '2025-02-25 12:20:41', '2025-02-25 12:20:41'),
(1143, 1040, 195, 'Denim Jacket', 'X - Jet Black', 1200, 1200, 0, 1, '2025-02-25 12:22:33', '2025-02-25 12:22:33'),
(1144, 1041, 195, 'Denim Jacket', 'XXL - Jet Black', 1200, 1200, 0, 1, '2025-02-25 12:25:35', '2025-02-25 12:25:35'),
(1145, 1042, 192, 'Rookies Jeans', 'X - Deep Blue', 1500, 1200, 0, 1, '2025-02-25 12:27:08', '2025-02-25 12:27:08'),
(1146, 1043, 192, 'Rookies Jeans', ' - ', 1500, 1200, 0, 2, '2025-02-25 12:27:54', '2025-02-25 12:27:54'),
(1147, 1044, 195, 'Denim Jacket', 'XXL - Jet Black', 1200, 1200, 0, 3, '2025-02-25 12:36:07', '2025-02-25 12:36:07'),
(1148, 1045, 192, 'Rookies Jeans', 'X - Deep Blue', 1500, 1200, 0, 1, '2025-02-25 12:40:04', '2025-02-25 12:40:04'),
(1149, 1046, 192, 'Rookies Jeans', 'X - ', 1500, 1200, 0, 1, '2025-02-26 03:13:54', '2025-02-26 03:13:54'),
(1150, 1047, 192, 'Rookies Jeans', 'X - Deep Blue', 1500, 1200, 0, 1, '2025-02-26 03:25:18', '2025-02-26 03:25:18'),
(1151, 1048, 192, 'Rookies Jeans', 'X - Deep Blue', 1500, 1200, 0, 1, '2025-02-26 04:01:11', '2025-02-26 04:01:11'),
(1152, 1050, 195, 'Denim Jacket', 'X - Jet Black', 1200, 1200, 0, 1, '2025-02-26 04:03:38', '2025-02-26 04:03:38'),
(1153, 1051, 195, 'Denim Jacket', 'X - Jet Black', 1200, 1200, 0, 1, '2025-02-26 04:11:17', '2025-02-26 04:11:17'),
(1154, 1052, 195, 'Denim Jacket', 'XXL - Jet Black', 1200, 1200, 0, 2, '2025-02-26 04:11:47', '2025-02-26 04:11:47'),
(1155, 1053, 195, 'Denim Jacket', 'X - Jet Black', 1200, 1200, 0, 2, '2025-02-26 04:13:04', '2025-02-26 04:13:04'),
(1156, 1054, 195, 'Denim Jacket', 'X - Jet Black', 1200, 1200, 0, 1, '2025-02-26 04:13:49', '2025-02-26 04:13:49'),
(1157, 1055, 192, 'Rookies Jeans', 'X - Deep Blue', 1500, 1200, 0, 1, '2025-02-26 04:17:42', '2025-02-26 04:17:42'),
(1158, 1056, 203, 'Tom Tailor Denim Joggers', 'XXL - Deep Blue', 1500, 1200, 0, 1, '2025-02-26 04:20:06', '2025-02-26 04:20:06'),
(1159, 1056, 206, 'Hugo Boss', 'X - ', 1500, 1300, 0, 2, '2025-02-26 04:20:06', '2025-02-26 04:20:06'),
(1160, 1057, 195, 'Denim Jacket', 'X - Jet Black', 1200, 1200, 0, 2, '2025-02-26 04:20:49', '2025-02-26 04:20:49'),
(1161, 1058, 203, 'Tom Tailor Denim Joggers', 'M - Jet Black', 1500, 1200, 0, 1, '2025-02-26 04:20:51', '2025-02-26 04:20:51'),
(1162, 1059, 195, 'Denim Jacket', ' - Jet Black', 1200, 1200, 0, 1, '2025-02-26 04:21:50', '2025-02-26 04:21:50'),
(1163, 1060, 195, 'Denim Jacket', 'X - Jet Black', 1200, 1200, 0, 1, '2025-02-26 05:04:03', '2025-02-26 05:04:03'),
(1164, 1061, 210, 'new product', 'XXL - Gray', 1200, 1100, 0, 1, '2025-02-26 06:39:59', '2025-02-26 06:39:59'),
(1165, 1062, 210, 'new product', 'X - ', 1200, 1100, 0, 2, '2025-02-26 06:45:42', '2025-02-26 06:45:42'),
(1166, 1063, 210, 'new product', 'X - Khaki', 1200, 1100, 0, 1, '2025-02-26 06:47:58', '2025-02-26 06:47:58'),
(1167, 1064, 210, 'new product', 'XXL - Gray', 1200, 1100, 0, 1, '2025-02-26 07:12:16', '2025-02-26 07:12:16'),
(1168, 1065, 210, 'new product', 'XXL - Gray', 1200, 1100, 0, 1, '2025-02-26 07:15:11', '2025-02-26 07:15:11'),
(1169, 1066, 210, 'new product', 'XXL - Gray', 1200, 1100, 0, 1, '2025-02-26 07:17:11', '2025-02-26 07:17:11'),
(1170, 1067, 192, 'Rookies Jeans', ' - ', 1500, 1200, 0, 2, '2025-02-26 07:17:33', '2025-02-26 07:17:33'),
(1171, 1068, 210, 'new product', 'XXL - Gray', 1200, 1100, 0, 1, '2025-02-26 07:18:01', '2025-02-26 07:18:01'),
(1172, 1069, 210, 'new product', 'XXL - Gray', 1200, 1100, 0, 1, '2025-02-26 07:18:26', '2025-02-26 07:18:26'),
(1173, 1070, 210, 'new product', 'XXL - Gray', 1200, 1100, 0, 2, '2025-02-26 07:19:58', '2025-02-26 07:19:58'),
(1174, 1071, 210, 'new product', 'XXL - Gray', 1200, 1100, 0, 2, '2025-02-26 07:20:20', '2025-02-26 07:20:20'),
(1177, 1073, 210, 'new product', 'X - Gray', 1200, 1100, 0, 2, '2025-02-26 07:24:51', '2025-02-26 07:24:51'),
(1201, 1092, 212, 'Shirt', 'XL - Black', 1100, 1300, 0, 1, '2025-02-27 10:29:19', '2025-02-27 10:29:19'),
(1202, 1093, 212, 'Shirt', 'XL - Black', 1100, 1300, 0, 2, '2025-02-27 10:30:03', '2025-02-27 10:30:03'),
(1203, 1093, 212, 'Shirt', 'XXL - Black', 1100, 1300, 0, 1, '2025-02-27 10:30:04', '2025-02-27 10:30:04'),
(1226, 1108, 236, 'Tommy Ten', 'S - white', 300, 400, 0, 1, '2025-03-10 04:18:01', '2025-03-10 04:18:01'),
(1227, 1108, 236, 'Tommy Ten', 'M - white', 300, 400, 0, 1, '2025-03-10 04:18:01', '2025-03-10 04:18:01'),
(1228, 1108, 236, 'Tommy Ten', 'L - white', 300, 400, 0, 1, '2025-03-10 04:18:01', '2025-03-10 04:18:01'),
(1229, 1108, 236, 'Tommy Ten', 'M - Black', 300, 400, 0, 1, '2025-03-10 04:18:01', '2025-03-10 04:18:01'),
(1230, 1108, 236, 'Tommy Ten', 'XL - Black', 300, 400, 0, 1, '2025-03-10 04:18:01', '2025-03-10 04:18:01'),
(1231, 1108, 236, 'Tommy Ten', 'XXL - Black', 300, 400, 0, 1, '2025-03-10 04:18:01', '2025-03-10 04:18:01'),
(1232, 1109, 217, 'Tommy Hilfiger', '30 - Light Ash', 550, 980, 0, 1, '2025-03-10 07:42:21', '2025-03-10 07:42:21'),
(1234, 1111, 216, 'American Eagle', '28 - Black', 550, 950, 0, 1, '2025-03-10 09:50:30', '2025-03-10 09:50:30'),
(1235, 1111, 216, 'American Eagle', '32 - Black', 550, 950, 0, 1, '2025-03-10 09:50:30', '2025-03-10 09:50:30'),
(1236, 1112, 216, 'American Eagle', '30 - Black', 550, 950, 0, 1, '2025-03-10 09:53:25', '2025-03-10 09:53:25'),
(1237, 1112, 216, 'American Eagle', 'XL - RED', 550, 950, 0, 1, '2025-03-10 09:53:25', '2025-03-10 09:53:25'),
(1244, 1115, 216, 'American Eagle', '30 - Black', 550, 950, 0, 3, '2025-03-11 08:02:39', '2025-03-11 08:02:39'),
(1245, 1115, 241, 'poshak product', '32 - Gold Brown', 1500, 1000, 0, 3, '2025-03-11 08:02:39', '2025-03-11 08:02:39'),
(1247, 1117, 249, 'Premium Double Pocket Shirt & Pant Set - 1135', 'L - White', 1100, 1200, 0, 1, '2025-03-13 09:42:36', '2025-03-13 09:42:36'),
(1249, 1119, 249, 'Premium Double Pocket Shirt & Pant Set - 1135', 'M - White', 1100, 1200, 0, 1, '2025-06-22 06:53:37', '2025-06-22 06:53:37'),
(1250, 1120, 246, 'Levi\'s Navy Blue', '36 - Navy Blue', 550, 970, 0, 1, '2025-06-22 06:54:04', '2025-06-22 06:54:04'),
(1251, 1121, 216, 'American Eagle', '36 - Black', 550, 950, 0, 1, '2025-07-22 14:13:21', '2025-07-22 14:13:21'),
(1252, 1122, 246, 'Levi\'s Navy Blue', '30 - Navy Blue', 550, 970, 0, 1, '2025-10-13 09:08:53', '2025-10-13 09:08:53'),
(1253, 1123, 248, 'Levi\'s Indigo Blue', '32 - Indigo Blue', 550, 970, 0, 1, '2025-11-14 09:37:07', '2025-11-14 09:37:07'),
(1256, 1126, 269, 'Levis Dusty Blue', ' - Dusty Blue', 600, 1150, 0, 1, '2025-11-30 08:57:06', '2025-11-30 08:57:06'),
(1257, 1126, 277, 'Tommy Hilfiger Light Ash', ' - Light Ash', 600, 1150, 0, 1, '2025-11-30 08:57:06', '2025-11-30 08:57:06'),
(1258, 1126, 277, 'Tommy Hilfiger Light Ash', '34 - Light Ash', 600, 1150, 0, 1, '2025-11-30 08:57:06', '2025-11-30 08:57:06'),
(1259, 1126, 270, 'Levis Deep Blue', ' - Deep Blue', 600, 1150, 0, 1, '2025-11-30 08:57:06', '2025-11-30 08:57:06'),
(1260, 1127, 271, 'Levis Dark Ash', ' - Dark Ash', 600, 1150, 0, 1, '2025-12-01 08:11:22', '2025-12-01 08:11:22'),
(1261, 1128, 269, 'Levis Dusty Blue', '34 - Dusty Blue', 600, 1150, 0, 1, '2025-12-03 01:24:13', '2025-12-03 01:24:13'),
(1262, 1129, 271, 'Levis Dark Ash', '38 - Dark Ash', 600, 1150, 0, 1, '2025-12-07 18:55:49', '2025-12-07 18:55:49'),
(1263, 1130, 269, 'Levis Dusty Blue', ' - Dusty Blue', 600, 1150, 0, 1, '2025-12-10 08:24:57', '2025-12-10 08:24:57'),
(1264, 1131, 269, 'Levis Dusty Blue', '30 - Dusty Blue', 600, 1150, 0, 1, '2025-12-10 08:29:01', '2025-12-10 08:29:01'),
(1265, 1132, 272, 'Levis Navy Blue', '38 - Navy Blue', 600, 1150, 0, 1, '2025-12-17 06:26:46', '2025-12-17 06:26:46'),
(1266, 1133, 278, 'Levis Acid Wash', ' - Acid Wash', 600, 1150, 0, 1, '2025-12-26 13:19:40', '2025-12-26 13:19:40'),
(1267, 1133, 278, 'Levis Acid Wash', '38 - Acid Wash', 600, 1150, 0, 1, '2025-12-26 13:19:40', '2025-12-26 13:19:40'),
(1268, 1134, 270, 'Levis Deep Blue', '34 - Deep Blue', 600, 1150, 0, 1, '2026-01-01 09:05:01', '2026-01-01 09:05:01'),
(1269, 1135, 278, 'Levis Acid Wash', ' - Acid Wash', 600, 1150, 0, 1, '2026-01-01 11:04:15', '2026-01-01 11:04:15'),
(1270, 1136, 281, 'Levis Ash', '32 - Ash', 600, 1150, 0, 1, '2026-01-06 05:58:07', '2026-01-06 05:58:07'),
(1271, 1137, 269, 'Levis Dusty Blue', '34 - Dusty Blue', 600, 1150, 0, 1, '2026-03-03 13:05:09', '2026-03-03 13:05:09'),
(1272, 1138, 282, 'American Eagle Z Black', ' - Z Black', 600, 1050, 0, 1, '2026-04-28 05:48:20', '2026-04-28 05:48:20');

-- --------------------------------------------------------

--
-- Table structure for table `order_statuses`
--

CREATE TABLE `order_statuses` (
  `id` int(10) UNSIGNED NOT NULL,
  `name` varchar(155) NOT NULL,
  `slug` varchar(155) NOT NULL,
  `status` varchar(55) NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `order_statuses`
--

INSERT INTO `order_statuses` (`id`, `name`, `slug`, `status`, `created_at`, `updated_at`) VALUES
(1, 'Pending', 'pending', '1', '2023-08-15 11:28:33', '2023-08-15 11:28:33'),
(2, 'Processing', 'processing', '1', '2023-08-15 11:31:22', '2023-08-15 11:31:22'),
(3, 'On The Way', 'on-the-way', '1', '2023-08-15 11:31:34', '2023-08-15 11:31:34'),
(4, 'On Hold', 'on-hold', '1', '2023-08-15 11:31:45', '2023-08-15 11:31:45'),
(5, 'In Courier', 'in-courier', '1', '2023-08-15 11:31:56', '2023-08-21 05:45:54'),
(6, 'Completed', 'completed', '1', '2023-08-15 11:32:06', '2023-08-21 05:46:06'),
(7, 'Cancelled', 'cancelled', '1', '2023-08-21 05:46:15', '2023-08-21 05:46:15'),
(8, 'Call Not-Receiced', 'call-not-receiced', '1', '2024-01-19 14:24:00', '2024-01-19 14:24:00'),
(9, 'On The way Steadfast', 'on-the-way-steadfast', '1', '2024-01-20 18:16:06', '2024-01-23 11:43:46'),
(11, 'Pathao Courier', 'pathao-courier', '1', '2024-02-27 22:26:30', '2024-02-27 22:26:30');

-- --------------------------------------------------------

--
-- Table structure for table `order_variants`
--

CREATE TABLE `order_variants` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `orderdetails_id` bigint(20) UNSIGNED NOT NULL,
  `variant_name` varchar(255) NOT NULL,
  `attribute_name` varchar(255) NOT NULL,
  `attribute_price` int(10) UNSIGNED NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `order_variants`
--

INSERT INTO `order_variants` (`id`, `orderdetails_id`, `variant_name`, `attribute_name`, `attribute_price`, `created_at`, `updated_at`) VALUES
(5, 990, 'Size', 'XL', 120, '2024-10-02 05:38:19', '2024-10-02 05:38:19'),
(6, 990, 'Color', 'Light Gray', 120, '2024-10-02 05:38:19', '2024-10-02 05:38:19'),
(7, 992, 'Size', 'M', 50, '2024-10-02 07:04:37', '2024-10-02 07:04:37'),
(8, 992, 'Color', 'White', 60, '2024-10-02 07:04:37', '2024-10-02 07:04:37'),
(9, 993, 'Size', 'M', 50, '2024-10-02 07:04:38', '2024-10-02 07:04:38'),
(10, 993, 'Color', 'White', 60, '2024-10-02 07:04:38', '2024-10-02 07:04:38'),
(11, 1005, 'Size', 'M', 50, '2024-11-04 04:35:30', '2024-11-04 04:35:30'),
(12, 1005, 'Color', 'White', 60, '2024-11-04 04:35:30', '2024-11-04 04:35:30'),
(13, 1006, 'Size', 'M', 50, '2024-11-04 04:35:30', '2024-11-04 04:35:30'),
(14, 1006, 'Color', 'White', 60, '2024-11-04 04:35:30', '2024-11-04 04:35:30'),
(15, 1007, 'Size', 'M', 50, '2024-11-04 04:44:13', '2024-11-04 04:44:13'),
(16, 1007, 'Color', 'Black', 90, '2024-11-04 04:44:13', '2024-11-04 04:44:13'),
(17, 1019, 'Size', 'M', 50, '2024-11-04 08:48:41', '2024-11-04 08:48:41'),
(18, 1019, 'Color', 'Red', 30, '2024-11-04 08:48:41', '2024-11-04 08:48:41'),
(19, 1020, 'Size', 'M', 50, '2024-11-04 08:48:41', '2024-11-04 08:48:41'),
(20, 1020, 'Color', 'Red', 30, '2024-11-04 08:48:41', '2024-11-04 08:48:41'),
(21, 1023, 'Size', 'XL', 120, '2024-11-04 09:09:10', '2024-11-04 09:09:10'),
(22, 1023, 'Color', 'Light Gray', 120, '2024-11-04 09:09:10', '2024-11-04 09:09:10'),
(23, 1024, 'Size', 'M', 50, '2024-11-04 09:16:30', '2024-11-04 09:16:30'),
(24, 1024, 'Color', 'Red', 30, '2024-11-04 09:16:30', '2024-11-04 09:16:30'),
(25, 1025, 'Size', 'M', 50, '2024-11-04 09:16:30', '2024-11-04 09:16:30'),
(26, 1025, 'Color', 'Red', 30, '2024-11-04 09:16:30', '2024-11-04 09:16:30'),
(27, 1039, 'Size', 'XL', 120, '2024-11-07 08:19:40', '2024-11-07 08:19:40'),
(28, 1039, 'Color', 'White', 60, '2024-11-07 08:19:40', '2024-11-07 08:19:40'),
(29, 1040, 'Size', 'XL', 120, '2024-11-07 08:19:40', '2024-11-07 08:19:40'),
(30, 1040, 'Color', 'White', 60, '2024-11-07 08:19:40', '2024-11-07 08:19:40'),
(31, 1041, 'Size', 'XL', 120, '2024-11-07 08:19:40', '2024-11-07 08:19:40'),
(32, 1041, 'Color', 'White', 60, '2024-11-07 08:19:40', '2024-11-07 08:19:40'),
(33, 1044, 'Shades', 'Shade 12', 0, '2024-11-27 17:47:53', '2024-11-27 17:47:53'),
(34, 1045, 'Shades', 'Shade 12', 0, '2024-11-27 17:47:53', '2024-11-27 17:47:53'),
(35, 1046, 'Shades', 'Shade 12', 0, '2024-11-27 17:47:53', '2024-11-27 17:47:53'),
(36, 1047, 'Shades', 'Shade 01', 0, '2024-11-28 08:06:26', '2024-11-28 08:06:26'),
(37, 1048, 'Shades', 'Shade 09', 0, '2024-11-28 11:40:27', '2024-11-28 11:40:27'),
(38, 1049, 'Shades', 'Shade 09', 0, '2024-11-28 11:40:27', '2024-11-28 11:40:27'),
(39, 1050, 'Shades', 'Shade 03', 0, '2024-11-30 09:38:54', '2024-11-30 09:38:54'),
(40, 1051, 'Color', 'Red', 200, '2024-11-30 09:47:58', '2024-11-30 09:47:58'),
(41, 1051, 'Size', 'M', 300, '2024-11-30 09:47:58', '2024-11-30 09:47:58'),
(42, 1052, 'Color', 'Red', 200, '2024-11-30 10:06:51', '2024-11-30 10:06:51'),
(43, 1052, 'Size', 'S', 200, '2024-11-30 10:06:51', '2024-11-30 10:06:51'),
(44, 1053, 'Shades', 'Shade 09', 0, '2024-11-30 10:33:07', '2024-11-30 10:33:07'),
(45, 1054, 'Shades', 'Shade 09', 0, '2024-11-30 10:33:07', '2024-11-30 10:33:07'),
(46, 1055, 'Shades', 'Shade 04', 0, '2024-11-30 10:35:21', '2024-11-30 10:35:21'),
(47, 1056, 'Shades', 'Shade 04', 0, '2024-11-30 10:35:21', '2024-11-30 10:35:21'),
(48, 1057, 'Shades', 'Shade 12', 0, '2024-11-30 10:39:58', '2024-11-30 10:39:58'),
(49, 1058, 'Shades', 'Shade 12', 0, '2024-11-30 10:39:58', '2024-11-30 10:39:58'),
(50, 1059, 'Color', 'Red', 200, '2024-11-30 11:17:13', '2024-11-30 11:17:13'),
(51, 1059, 'Size', 'L', 400, '2024-11-30 11:17:13', '2024-11-30 11:17:13'),
(52, 1060, 'Shades', 'Shade 01', 0, '2024-11-30 11:17:13', '2024-11-30 11:17:13'),
(53, 1061, 'Shades', 'Shade 12', 0, '2024-11-30 11:19:35', '2024-11-30 11:19:35'),
(54, 1062, 'Color', 'Purple', 400, '2024-11-30 11:19:35', '2024-11-30 11:19:35'),
(55, 1062, 'Size', 'XL', 500, '2024-11-30 11:19:35', '2024-11-30 11:19:35'),
(56, 1063, 'Color', 'Red', 200, '2024-12-31 04:25:14', '2024-12-31 04:25:14'),
(57, 1063, 'Size', 'M', 300, '2024-12-31 04:25:14', '2024-12-31 04:25:14'),
(58, 1064, 'Color', 'Purple', 400, '2025-01-19 05:41:58', '2025-01-19 05:41:58'),
(59, 1064, 'Size', 'M', 300, '2025-01-19 05:41:58', '2025-01-19 05:41:58');

-- --------------------------------------------------------

--
-- Table structure for table `outletimages`
--

CREATE TABLE `outletimages` (
  `id` int(10) UNSIGNED NOT NULL,
  `outlet_id` int(10) UNSIGNED NOT NULL,
  `image` varchar(255) NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `outletimages`
--

INSERT INTO `outletimages` (`id`, `outlet_id`, `image`, `created_at`, `updated_at`) VALUES
(41, 7, 'uploads/outlet/1737605725-vinm5rdg7m1b5axkr5lpdn23uu8mopmm9bxeevg7.png', '2025-01-23 04:15:25', '2025-01-23 04:15:25'),
(42, 7, 'uploads/outlet/1737605725-pazgqj8lmnjsfcb7ynobjuzrlaewc5es6ftllp3r.png', '2025-01-23 04:15:25', '2025-01-23 04:15:25');

-- --------------------------------------------------------

--
-- Table structure for table `outlets`
--

CREATE TABLE `outlets` (
  `id` int(10) UNSIGNED NOT NULL,
  `name` varchar(255) NOT NULL,
  `phone` varchar(255) NOT NULL,
  `address` varchar(255) NOT NULL,
  `google_map` text NOT NULL,
  `status` tinyint(1) NOT NULL DEFAULT 0,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `outlets`
--

INSERT INTO `outlets` (`id`, `name`, `phone`, `address`, `google_map`, `status`, `created_at`, `updated_at`) VALUES
(7, 'Poshak', '04847744833', 'Shah Ali Plaza', 'https://www.google.com/maps/dir//Mirpur+1,+mukto+bangla+shopping+complex,+1st+floor,+shop+no+124%2F126+Dhaka,+1216/@23.7991953,90.2713207,12z/data=!4m8!4m7!1m0!1m5!1m1!1s0x3755c14b4c48da53:0x274fb1ec1f192657!2m2!1d90.3537223!2d23.7992172?entry=ttu&g_ep=EgoyMDI0MTExNy4wIKXMDSoASAFQAw%3D%3D', 1, '2024-10-08 05:04:31', '2025-01-23 04:15:59');

-- --------------------------------------------------------

--
-- Table structure for table `password_resets`
--

CREATE TABLE `password_resets` (
  `email` varchar(255) NOT NULL,
  `token` varchar(255) NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `payments`
--

CREATE TABLE `payments` (
  `id` int(10) UNSIGNED NOT NULL,
  `order_id` int(11) NOT NULL,
  `customer_id` int(11) NOT NULL,
  `amount` int(11) NOT NULL,
  `trx_id` varchar(55) DEFAULT NULL,
  `sender_number` varchar(55) DEFAULT NULL,
  `payment_method` varchar(55) DEFAULT NULL,
  `payment_status` varchar(55) NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `payments`
--

INSERT INTO `payments` (`id`, `order_id`, `customer_id`, `amount`, `trx_id`, `sender_number`, `payment_method`, `payment_status`, `created_at`, `updated_at`) VALUES
(201, 1, 114, 620, NULL, NULL, 'Cash On Delivery', 'pending', '2024-01-21 12:25:41', '2024-01-21 12:25:41'),
(521, 321, 519, 520, NULL, NULL, 'Cash On Delivery', 'pending', '2024-02-27 22:36:31', '2024-02-27 22:36:31'),
(527, 327, 524, 840, NULL, NULL, 'Cash On Delivery', 'pending', '2024-02-29 13:25:57', '2024-02-29 23:09:43'),
(528, 328, 526, 890, NULL, NULL, 'Cash On Delivery', 'pending', '2024-02-29 13:53:29', '2024-02-29 13:53:29'),
(531, 331, 529, 840, NULL, NULL, 'Cash On Delivery', 'pending', '2024-02-29 15:32:59', '2024-02-29 15:32:59'),
(533, 333, 531, 669, NULL, NULL, 'Cash On Delivery', 'pending', '2024-02-29 16:47:56', '2024-02-29 19:16:25'),
(534, 334, 532, 760, NULL, NULL, 'Cash On Delivery', 'pending', '2024-02-29 17:06:14', '2024-02-29 23:08:37'),
(535, 335, 533, 1349, NULL, NULL, 'Cash On Delivery', 'pending', '2024-02-29 21:39:05', '2024-02-29 21:39:05'),
(538, 338, 536, 749, NULL, NULL, 'Cash On Delivery', 'pending', '2024-03-01 04:38:20', '2024-03-01 04:38:20'),
(539, 339, 537, 840, NULL, NULL, 'Cash On Delivery', 'pending', '2024-03-01 13:49:12', '2024-03-01 13:49:12'),
(540, 340, 538, 840, NULL, NULL, 'Cash On Delivery', 'pending', '2024-03-01 17:43:36', '2024-03-01 17:43:36'),
(541, 341, 539, 840, NULL, NULL, 'Cash On Delivery', 'pending', '2024-03-01 17:50:22', '2024-03-01 17:50:22'),
(542, 342, 540, 740, NULL, NULL, 'Cash On Delivery', 'pending', '2024-03-01 19:17:21', '2024-03-01 19:17:21'),
(544, 344, 542, 660, NULL, NULL, 'Cash On Delivery', 'pending', '2024-03-01 20:07:22', '2024-03-01 20:07:22'),
(546, 346, 544, 660, NULL, NULL, 'Cash On Delivery', 'pending', '2024-03-01 22:51:37', '2024-03-01 22:51:37'),
(547, 347, 545, 1350, NULL, NULL, 'Cash On Delivery', 'pending', '2024-03-02 01:13:33', '2024-03-02 01:13:33'),
(548, 348, 546, 840, NULL, NULL, 'Cash On Delivery', 'pending', '2024-03-02 01:48:22', '2024-03-02 01:48:22'),
(551, 351, 549, 2548, NULL, NULL, 'Cash On Delivery', 'pending', '2024-03-02 02:49:03', '2024-03-02 02:49:03'),
(553, 353, 551, 940, NULL, NULL, 'Cash On Delivery', 'pending', '2024-03-02 15:22:46', '2024-03-02 15:22:46'),
(554, 354, 552, 1530, NULL, NULL, 'Cash On Delivery', 'pending', '2024-03-02 18:58:38', '2024-03-02 18:58:38'),
(555, 355, 553, 860, NULL, NULL, 'Cash On Delivery', 'pending', '2024-03-02 19:16:32', '2024-03-02 19:16:32'),
(556, 356, 554, 760, NULL, NULL, 'Cash On Delivery', 'pending', '2024-03-02 20:35:17', '2024-03-02 20:35:17'),
(557, 357, 555, 1730, NULL, NULL, 'Cash On Delivery', 'pending', '2024-03-02 21:31:06', '2024-03-02 21:31:06'),
(558, 358, 556, 1269, NULL, NULL, 'Cash On Delivery', 'pending', '2024-03-03 02:57:08', '2024-03-03 02:57:08'),
(559, 359, 557, 760, NULL, NULL, 'Cash On Delivery', 'pending', '2024-03-03 03:11:17', '2024-03-03 03:11:17'),
(560, 360, 558, 860, NULL, NULL, 'Cash On Delivery', 'pending', '2024-03-03 07:16:51', '2024-03-03 07:16:51'),
(561, 361, 559, 840, NULL, NULL, 'Cash On Delivery', 'pending', '2024-03-03 07:49:43', '2024-03-03 07:49:43'),
(562, 362, 560, 760, NULL, NULL, 'Cash On Delivery', 'pending', '2024-03-03 09:32:11', '2024-03-03 09:32:11'),
(563, 363, 561, 1730, NULL, NULL, 'Cash On Delivery', 'pending', '2024-03-03 15:23:55', '2024-03-03 15:23:55'),
(565, 365, 563, 740, NULL, NULL, 'Cash On Delivery', 'pending', '2024-03-03 16:40:41', '2024-03-03 16:40:41'),
(566, 366, 564, 840, NULL, NULL, 'Cash On Delivery', 'pending', '2024-03-04 00:28:18', '2024-03-04 00:28:18'),
(568, 368, 566, 790, NULL, NULL, 'Cash On Delivery', 'pending', '2024-03-04 02:04:08', '2024-03-04 02:04:08'),
(569, 369, 567, 860, NULL, NULL, 'Cash On Delivery', 'pending', '2024-03-04 05:51:14', '2024-03-04 05:51:14'),
(570, 370, 568, 840, NULL, NULL, 'Cash On Delivery', 'pending', '2024-03-04 07:13:40', '2024-03-04 07:13:40'),
(571, 371, 569, 940, NULL, NULL, 'Cash On Delivery', 'pending', '2024-03-04 07:54:14', '2024-03-04 07:54:14'),
(572, 372, 570, 860, NULL, NULL, 'Cash On Delivery', 'pending', '2024-03-04 08:11:10', '2024-03-04 08:11:10'),
(573, 373, 571, 940, NULL, NULL, 'Cash On Delivery', 'pending', '2024-03-04 13:25:40', '2024-03-04 13:25:40'),
(574, 374, 572, 760, NULL, NULL, 'Cash On Delivery', 'pending', '2024-03-04 20:32:36', '2024-03-04 20:32:36'),
(575, 375, 573, 840, NULL, NULL, 'Cash On Delivery', 'pending', '2024-03-07 02:48:56', '2024-03-07 02:48:56'),
(576, 376, 574, 760, NULL, NULL, 'Cash On Delivery', 'pending', '2024-03-07 08:18:56', '2024-03-07 08:18:56'),
(577, 377, 575, 1570, NULL, NULL, 'Cash On Delivery', 'pending', '2024-03-09 18:28:51', '2024-03-09 18:28:51'),
(578, 378, 576, 720, NULL, NULL, 'Cash On Delivery', 'pending', '2024-03-09 18:30:11', '2024-03-09 18:30:11'),
(579, 379, 577, 1320, NULL, NULL, 'Cash On Delivery', 'pending', '2024-03-09 18:42:18', '2024-03-09 18:42:18'),
(580, 380, 578, 840, NULL, NULL, 'Cash On Delivery', 'pending', '2024-03-12 17:15:29', '2024-03-12 17:15:29'),
(581, 381, 579, 840, NULL, NULL, 'Cash On Delivery', 'pending', '2024-03-13 17:25:48', '2024-03-13 17:25:48'),
(582, 382, 580, 740, NULL, NULL, 'Cash On Delivery', 'pending', '2024-03-13 17:55:12', '2024-03-13 17:55:12'),
(583, 383, 581, 760, NULL, NULL, 'Cash On Delivery', 'pending', '2024-03-14 21:39:21', '2024-03-14 21:39:21'),
(585, 385, 583, 790, NULL, NULL, 'Cash On Delivery', 'pending', '2024-03-15 00:05:39', '2024-03-15 00:05:39'),
(587, 387, 585, 690, NULL, NULL, 'Cash On Delivery', 'pending', '2024-03-15 07:29:19', '2024-03-15 07:29:19'),
(588, 388, 586, 840, NULL, NULL, 'Cash On Delivery', 'pending', '2024-03-15 14:16:18', '2024-03-15 14:16:18'),
(589, 389, 587, 840, NULL, NULL, 'Cash On Delivery', 'pending', '2024-03-15 14:22:51', '2024-03-15 14:22:51'),
(590, 390, 588, 760, NULL, NULL, 'Cash On Delivery', 'pending', '2024-03-15 16:03:03', '2024-03-15 16:03:03'),
(591, 391, 589, 760, NULL, NULL, 'Cash On Delivery', 'pending', '2024-03-15 19:13:28', '2024-03-15 19:13:28'),
(592, 392, 590, 2650, NULL, NULL, 'Cash On Delivery', 'pending', '2024-03-16 15:19:13', '2024-03-16 15:19:13'),
(593, 393, 591, 840, NULL, NULL, 'Cash On Delivery', 'pending', '2024-03-17 12:00:53', '2024-03-17 12:00:53'),
(596, 396, 594, 840, NULL, NULL, 'Cash On Delivery', 'pending', '2024-03-17 20:42:43', '2024-03-17 20:42:43'),
(597, 397, 595, 790, NULL, NULL, 'Cash On Delivery', 'pending', '2024-03-17 23:10:04', '2024-03-17 23:10:04'),
(598, 398, 596, 1450, NULL, NULL, 'Cash On Delivery', 'pending', '2024-03-18 00:31:26', '2024-03-18 00:31:26'),
(599, 399, 597, 760, NULL, NULL, 'Cash On Delivery', 'pending', '2024-03-18 02:22:46', '2024-03-18 02:22:46'),
(600, 400, 598, 760, NULL, NULL, 'Cash On Delivery', 'pending', '2024-03-18 02:50:22', '2024-03-18 02:50:22'),
(601, 401, 599, 790, NULL, NULL, 'Cash On Delivery', 'pending', '2024-03-18 03:07:09', '2024-03-18 03:07:09'),
(602, 402, 600, 840, NULL, NULL, 'Cash On Delivery', 'pending', '2024-03-18 03:30:36', '2024-03-18 03:30:36'),
(603, 403, 601, 760, NULL, NULL, 'Cash On Delivery', 'pending', '2024-03-18 05:03:11', '2024-03-18 05:03:11'),
(608, 408, 606, 840, NULL, NULL, 'Cash On Delivery', 'pending', '2024-03-18 19:05:10', '2024-03-18 19:05:10'),
(609, 409, 607, 840, NULL, NULL, 'Cash On Delivery', 'pending', '2024-03-18 21:15:22', '2024-03-18 21:15:22'),
(611, 411, 609, 840, NULL, NULL, 'Cash On Delivery', 'pending', '2024-03-19 17:43:36', '2024-03-19 17:43:36'),
(612, 412, 610, 840, NULL, NULL, 'Cash On Delivery', 'pending', '2024-03-19 18:37:37', '2024-03-19 18:37:37'),
(614, 414, 612, 840, NULL, NULL, 'Cash On Delivery', 'pending', '2024-03-19 19:44:15', '2024-03-19 19:44:15'),
(616, 416, 614, 660, NULL, NULL, 'Cash On Delivery', 'pending', '2024-03-20 00:14:00', '2024-03-20 00:14:00'),
(617, 417, 615, 840, NULL, NULL, 'Cash On Delivery', 'pending', '2024-03-20 04:27:59', '2024-03-20 04:27:59'),
(618, 418, 616, 760, NULL, NULL, 'Cash On Delivery', 'pending', '2024-03-20 05:13:57', '2024-03-20 05:13:57'),
(619, 419, 617, 840, NULL, NULL, 'Cash On Delivery', 'pending', '2024-03-20 07:57:17', '2024-03-20 07:57:17'),
(620, 420, 618, 740, NULL, NULL, 'Cash On Delivery', 'pending', '2024-03-20 12:48:13', '2024-03-20 12:48:13'),
(621, 421, 619, 1450, NULL, NULL, 'Cash On Delivery', 'pending', '2024-03-20 13:30:45', '2024-03-20 13:30:45'),
(622, 422, 620, 1530, NULL, NULL, 'Cash On Delivery', 'pending', '2024-03-20 15:00:07', '2024-03-20 15:00:07'),
(623, 423, 621, 1250, NULL, NULL, 'Cash On Delivery', 'pending', '2024-03-20 16:49:11', '2024-03-20 16:49:11'),
(624, 424, 622, 760, NULL, NULL, 'Cash On Delivery', 'pending', '2024-03-20 16:52:10', '2024-03-20 16:52:10'),
(625, 425, 623, 840, NULL, NULL, 'Cash On Delivery', 'pending', '2024-03-20 17:56:03', '2024-03-20 17:56:03'),
(627, 427, 625, 760, NULL, NULL, 'Cash On Delivery', 'pending', '2024-03-20 22:02:13', '2024-03-20 22:02:13'),
(629, 429, 627, 740, NULL, NULL, 'Cash On Delivery', 'pending', '2024-03-20 23:33:47', '2024-03-20 23:33:47'),
(631, 431, 629, 790, NULL, NULL, 'Cash On Delivery', 'pending', '2024-03-21 00:08:48', '2024-03-21 00:08:48'),
(632, 432, 630, 1530, NULL, NULL, 'Cash On Delivery', 'pending', '2024-03-21 01:08:32', '2024-03-21 01:08:32'),
(634, 434, 632, 740, NULL, NULL, 'Cash On Delivery', 'pending', '2024-03-21 05:09:21', '2024-03-21 05:09:21'),
(636, 436, 634, 840, NULL, NULL, 'Cash On Delivery', 'pending', '2024-03-21 08:04:57', '2024-03-21 08:04:57'),
(637, 437, 635, 1430, NULL, NULL, 'Cash On Delivery', 'pending', '2024-03-21 09:26:16', '2024-03-21 09:26:16'),
(638, 438, 636, 740, NULL, NULL, 'Cash On Delivery', 'pending', '2024-03-21 09:31:24', '2024-03-21 09:31:24'),
(639, 439, 637, 690, NULL, NULL, 'Cash On Delivery', 'pending', '2024-03-21 09:37:38', '2024-03-21 09:37:38'),
(640, 440, 638, 1330, NULL, NULL, 'Cash On Delivery', 'pending', '2024-03-21 13:14:09', '2024-03-21 13:14:09'),
(643, 443, 641, 740, NULL, NULL, 'Cash On Delivery', 'pending', '2024-03-21 15:55:04', '2024-03-21 15:55:04'),
(644, 444, 642, 760, NULL, NULL, 'Cash On Delivery', 'pending', '2024-03-21 17:34:36', '2024-03-21 17:34:36'),
(645, 445, 643, 1250, NULL, NULL, 'Cash On Delivery', 'pending', '2024-03-21 20:29:29', '2024-03-21 20:29:29'),
(647, 447, 645, 840, NULL, NULL, 'Cash On Delivery', 'pending', '2024-03-22 02:24:23', '2024-03-22 02:24:23'),
(648, 448, 646, 760, NULL, NULL, 'Cash On Delivery', 'pending', '2024-03-22 03:05:41', '2024-03-22 03:05:41'),
(649, 449, 647, 840, NULL, NULL, 'Cash On Delivery', 'pending', '2024-03-22 04:09:53', '2024-03-22 04:09:53'),
(650, 450, 648, 660, NULL, NULL, 'Cash On Delivery', 'pending', '2024-03-22 04:21:22', '2024-03-22 04:21:22'),
(651, 451, 649, 790, NULL, NULL, 'Cash On Delivery', 'pending', '2024-03-22 04:48:06', '2024-03-22 04:48:06'),
(652, 452, 650, 840, NULL, NULL, 'Cash On Delivery', 'pending', '2024-03-22 18:07:15', '2024-03-22 18:07:15'),
(653, 453, 651, 1430, NULL, NULL, 'Cash On Delivery', 'pending', '2024-03-22 19:48:27', '2024-03-22 19:48:27'),
(654, 454, 652, 740, NULL, NULL, 'Cash On Delivery', 'pending', '2024-03-23 00:01:55', '2024-03-23 00:01:55'),
(655, 455, 653, 840, NULL, NULL, 'Cash On Delivery', 'pending', '2024-03-23 00:52:15', '2024-03-23 00:52:15'),
(657, 457, 655, 840, NULL, NULL, 'Cash On Delivery', 'pending', '2024-03-23 01:47:43', '2024-03-23 01:47:43'),
(658, 458, 656, 740, NULL, NULL, 'Cash On Delivery', 'pending', '2024-03-23 02:12:53', '2024-03-23 02:12:53'),
(659, 459, 657, 790, NULL, NULL, 'Cash On Delivery', 'pending', '2024-03-23 03:06:49', '2024-03-23 03:06:49'),
(660, 460, 658, 840, NULL, NULL, 'Cash On Delivery', 'pending', '2024-03-23 03:15:59', '2024-03-23 03:15:59'),
(661, 461, 659, 1250, NULL, NULL, 'Cash On Delivery', 'pending', '2024-03-23 04:12:37', '2024-03-23 04:12:37'),
(663, 463, 661, 840, NULL, NULL, 'Cash On Delivery', 'pending', '2024-03-23 05:02:43', '2024-03-23 05:02:43'),
(664, 464, 662, 840, NULL, NULL, 'Cash On Delivery', 'pending', '2024-03-23 05:51:06', '2024-03-23 05:51:06'),
(665, 465, 663, 840, NULL, NULL, 'Cash On Delivery', 'pending', '2024-03-23 08:41:48', '2024-03-23 08:41:48'),
(666, 466, 664, 1570, NULL, NULL, 'Cash On Delivery', 'pending', '2024-03-23 14:06:24', '2024-03-23 14:06:24'),
(667, 467, 665, 840, NULL, NULL, 'Cash On Delivery', 'pending', '2024-03-23 15:31:35', '2024-03-23 15:31:35'),
(668, 468, 666, 840, NULL, NULL, 'Cash On Delivery', 'pending', '2024-03-23 15:53:34', '2024-03-23 15:53:34'),
(669, 469, 667, 760, NULL, NULL, 'Cash On Delivery', 'pending', '2024-03-23 19:49:42', '2024-03-23 19:49:42'),
(670, 470, 668, 840, NULL, NULL, 'Cash On Delivery', 'pending', '2024-03-24 01:14:52', '2024-03-24 01:14:52'),
(673, 473, 671, 740, NULL, NULL, 'Cash On Delivery', 'pending', '2024-03-24 02:20:40', '2024-03-24 02:20:40'),
(674, 474, 672, 840, NULL, NULL, 'Cash On Delivery', 'pending', '2024-03-24 05:43:37', '2024-03-24 05:43:37'),
(675, 475, 673, 740, NULL, NULL, 'Cash On Delivery', 'pending', '2024-03-24 05:52:52', '2024-03-24 05:52:52'),
(676, 476, 674, 1450, NULL, NULL, 'Cash On Delivery', 'pending', '2024-03-24 09:45:12', '2024-03-24 09:45:12'),
(677, 477, 675, 790, NULL, NULL, 'Cash On Delivery', 'pending', '2024-03-24 14:45:19', '2024-03-24 14:45:19'),
(678, 478, 676, 840, NULL, NULL, 'Cash On Delivery', 'pending', '2024-03-24 14:47:44', '2024-03-24 14:47:44'),
(680, 480, 678, 660, NULL, NULL, 'Cash On Delivery', 'pending', '2024-03-24 15:28:07', '2024-03-24 15:28:07'),
(681, 481, 679, 760, NULL, NULL, 'Cash On Delivery', 'pending', '2024-03-24 16:00:03', '2024-03-24 16:00:03'),
(682, 482, 680, 740, NULL, NULL, 'Cash On Delivery', 'pending', '2024-03-24 19:15:42', '2024-03-24 19:15:42'),
(683, 483, 681, 660, NULL, NULL, 'Cash On Delivery', 'pending', '2024-03-25 00:28:54', '2024-03-25 00:28:54'),
(684, 484, 682, 760, NULL, NULL, 'Cash On Delivery', 'pending', '2024-03-25 01:25:40', '2024-03-25 01:25:40'),
(685, 485, 683, 2140, NULL, NULL, 'Cash On Delivery', 'pending', '2024-03-25 02:04:52', '2024-03-25 02:04:52'),
(687, 487, 685, 840, NULL, NULL, 'Cash On Delivery', 'pending', '2024-03-25 03:19:09', '2024-03-25 03:19:09'),
(688, 488, 686, 760, NULL, NULL, 'Cash On Delivery', 'pending', '2024-03-25 04:11:59', '2024-03-25 04:11:59'),
(689, 489, 687, 2220, NULL, NULL, 'Cash On Delivery', 'pending', '2024-03-25 04:22:31', '2024-03-25 04:22:31'),
(691, 491, 689, 840, NULL, NULL, 'Cash On Delivery', 'pending', '2024-03-25 05:52:40', '2024-03-25 05:52:40'),
(692, 492, 690, 840, NULL, NULL, 'Cash On Delivery', 'pending', '2024-03-25 05:57:06', '2024-03-25 05:57:06'),
(693, 493, 691, 840, NULL, NULL, 'Cash On Delivery', 'pending', '2024-03-25 12:24:33', '2024-03-25 12:24:33'),
(694, 494, 692, 840, NULL, NULL, 'Cash On Delivery', 'pending', '2024-03-25 15:43:13', '2024-03-25 15:43:13'),
(695, 495, 693, 740, NULL, NULL, 'Cash On Delivery', 'pending', '2024-03-25 16:10:28', '2024-03-25 16:10:28'),
(696, 496, 694, 840, NULL, NULL, 'Cash On Delivery', 'pending', '2024-03-25 16:29:37', '2024-03-25 16:29:37'),
(697, 497, 695, 760, NULL, NULL, 'Cash On Delivery', 'pending', '2024-03-25 16:32:03', '2024-03-25 16:32:03'),
(698, 498, 696, 1450, NULL, NULL, 'Cash On Delivery', 'pending', '2024-03-25 17:41:08', '2024-03-25 17:41:08'),
(699, 499, 697, 1530, NULL, NULL, 'Cash On Delivery', 'pending', '2024-03-25 21:43:20', '2024-03-25 21:43:20'),
(700, 500, 698, 660, NULL, NULL, 'Cash On Delivery', 'pending', '2024-03-26 09:07:13', '2024-03-26 09:07:13'),
(701, 501, 699, 1480, NULL, NULL, 'Cash On Delivery', 'pending', '2024-03-26 23:20:41', '2024-03-26 23:20:41'),
(703, 503, 701, 840, NULL, NULL, 'Cash On Delivery', 'pending', '2024-03-27 00:33:58', '2024-03-27 00:33:58'),
(704, 504, 702, 840, NULL, NULL, 'Cash On Delivery', 'pending', '2024-03-27 01:29:57', '2024-03-27 01:29:57'),
(705, 505, 703, 690, NULL, NULL, 'Cash On Delivery', 'pending', '2024-03-27 02:43:32', '2024-03-27 02:43:32'),
(707, 507, 705, 1530, NULL, NULL, 'Cash On Delivery', 'pending', '2024-03-27 13:20:05', '2024-03-27 13:20:05'),
(708, 508, 706, 840, NULL, NULL, 'Cash On Delivery', 'pending', '2024-03-27 13:39:05', '2024-03-27 13:39:05'),
(709, 509, 707, 840, NULL, NULL, 'Cash On Delivery', 'pending', '2024-03-27 16:48:17', '2024-03-27 16:48:17'),
(711, 511, 708, 1530, NULL, NULL, 'Cash On Delivery', 'pending', '2024-03-27 18:51:43', '2024-03-27 18:51:43'),
(712, 512, 709, 760, NULL, NULL, 'Cash On Delivery', 'pending', '2024-03-27 19:37:25', '2024-03-27 19:37:25'),
(713, 513, 710, 840, NULL, NULL, 'Cash On Delivery', 'pending', '2024-03-27 19:59:28', '2024-03-27 19:59:28'),
(714, 514, 711, 840, NULL, NULL, 'Cash On Delivery', 'pending', '2024-03-27 20:45:29', '2024-03-27 20:45:29'),
(715, 515, 712, 2220, NULL, NULL, 'Cash On Delivery', 'pending', '2024-03-27 22:25:23', '2024-03-27 22:25:23'),
(716, 516, 713, 690, NULL, NULL, 'Cash On Delivery', 'pending', '2024-03-27 22:41:33', '2024-03-27 22:41:33'),
(717, 517, 714, 740, NULL, NULL, 'Cash On Delivery', 'pending', '2024-03-27 22:58:28', '2024-03-27 22:58:28'),
(718, 518, 715, 840, NULL, NULL, 'Cash On Delivery', 'pending', '2024-03-27 23:12:02', '2024-03-27 23:12:02'),
(720, 520, 717, 760, NULL, NULL, 'Cash On Delivery', 'pending', '2024-03-28 01:26:35', '2024-03-28 01:26:35'),
(721, 521, 718, 760, NULL, NULL, 'Cash On Delivery', 'pending', '2024-03-28 02:00:15', '2024-03-28 02:00:15'),
(722, 522, 719, 690, NULL, NULL, 'Cash On Delivery', 'pending', '2024-03-28 02:04:02', '2024-03-28 02:04:02'),
(724, 524, 721, 840, NULL, NULL, 'Cash On Delivery', 'pending', '2024-03-28 04:51:15', '2024-03-28 04:51:15'),
(725, 525, 722, 660, NULL, NULL, 'Cash On Delivery', 'pending', '2024-03-28 11:51:38', '2024-03-28 11:51:38'),
(726, 526, 723, 760, NULL, NULL, 'Cash On Delivery', 'pending', '2024-03-28 15:38:25', '2024-03-28 15:38:25'),
(727, 527, 724, 840, NULL, NULL, 'Cash On Delivery', 'pending', '2024-03-28 16:08:13', '2024-03-28 16:08:13'),
(728, 528, 725, 760, NULL, NULL, 'Cash On Delivery', 'pending', '2024-03-28 17:44:40', '2024-03-28 17:44:40'),
(729, 529, 726, 840, NULL, NULL, 'Cash On Delivery', 'pending', '2024-03-28 18:41:59', '2024-03-28 18:41:59'),
(730, 530, 727, 740, NULL, NULL, 'Cash On Delivery', 'pending', '2024-03-28 19:52:06', '2024-03-28 19:52:06'),
(731, 531, 728, 840, NULL, NULL, 'Cash On Delivery', 'pending', '2024-03-28 20:51:26', '2024-03-28 20:51:26'),
(732, 532, 729, 840, NULL, NULL, 'Cash On Delivery', 'pending', '2024-03-29 00:23:20', '2024-03-29 00:23:20'),
(734, 534, 731, 840, NULL, NULL, 'Cash On Delivery', 'pending', '2024-03-29 00:45:35', '2024-03-29 00:45:35'),
(735, 535, 732, 660, NULL, NULL, 'Cash On Delivery', 'pending', '2024-03-29 02:01:06', '2024-03-29 02:01:06'),
(736, 536, 733, 3910, NULL, NULL, 'Cash On Delivery', 'pending', '2024-03-29 02:05:31', '2024-03-29 02:05:31'),
(737, 537, 734, 840, NULL, NULL, 'Cash On Delivery', 'pending', '2024-03-29 03:19:56', '2024-03-29 03:19:56'),
(738, 538, 735, 760, NULL, NULL, 'Cash On Delivery', 'pending', '2024-03-29 04:48:43', '2024-03-29 04:48:43'),
(739, 539, 736, 760, NULL, NULL, 'Cash On Delivery', 'pending', '2024-03-29 08:40:04', '2024-03-29 08:40:04'),
(740, 540, 737, 740, NULL, NULL, 'Cash On Delivery', 'pending', '2024-03-29 12:54:38', '2024-03-29 12:54:38'),
(741, 541, 738, 840, NULL, NULL, 'Cash On Delivery', 'pending', '2024-03-29 13:25:50', '2024-03-29 13:25:50'),
(742, 542, 739, 760, NULL, NULL, 'Cash On Delivery', 'pending', '2024-03-29 14:09:26', '2024-03-29 14:09:26'),
(743, 543, 740, 790, NULL, NULL, 'Cash On Delivery', 'pending', '2024-03-29 14:42:08', '2024-03-29 14:42:08'),
(744, 544, 741, 840, NULL, NULL, 'Cash On Delivery', 'pending', '2024-03-29 15:07:12', '2024-03-29 15:07:12'),
(745, 545, 742, 760, NULL, NULL, 'Cash On Delivery', 'pending', '2024-03-29 15:15:22', '2024-03-29 15:15:22'),
(746, 546, 743, 840, NULL, NULL, 'Cash On Delivery', 'pending', '2024-03-29 15:22:06', '2024-03-29 15:22:06'),
(747, 547, 744, 660, NULL, NULL, 'Cash On Delivery', 'pending', '2024-03-29 16:00:20', '2024-03-29 16:00:20'),
(748, 548, 745, 760, NULL, NULL, 'Cash On Delivery', 'pending', '2024-03-29 18:33:45', '2024-03-29 18:33:45'),
(749, 549, 746, 760, NULL, NULL, 'Cash On Delivery', 'pending', '2024-03-30 05:31:04', '2024-03-30 05:31:04'),
(751, 551, 748, 760, NULL, NULL, 'Cash On Delivery', 'pending', '2024-03-30 14:41:51', '2024-03-30 14:41:51'),
(752, 552, 749, 840, NULL, NULL, 'Cash On Delivery', 'pending', '2024-03-30 15:51:44', '2024-03-30 15:51:44'),
(753, 553, 750, 790, NULL, NULL, 'Cash On Delivery', 'pending', '2024-04-14 06:49:09', '2024-04-14 06:49:09'),
(754, 554, 751, 840, NULL, NULL, 'Cash On Delivery', 'pending', '2024-04-14 14:34:25', '2024-04-14 14:34:25'),
(755, 555, 752, 740, NULL, NULL, 'Cash On Delivery', 'pending', '2024-04-14 14:43:17', '2024-04-14 14:43:17'),
(756, 556, 753, 790, NULL, NULL, 'Cash On Delivery', 'pending', '2024-04-14 15:22:25', '2024-04-14 15:22:25'),
(757, 557, 754, 740, NULL, NULL, 'Cash On Delivery', 'pending', '2024-04-14 16:21:55', '2024-04-14 16:21:55'),
(758, 558, 755, 740, NULL, NULL, 'Cash On Delivery', 'pending', '2024-04-14 16:41:07', '2024-04-14 16:41:07'),
(759, 559, 756, 840, NULL, NULL, 'Cash On Delivery', 'pending', '2024-04-14 17:12:12', '2024-04-14 17:12:12'),
(760, 560, 757, 840, NULL, NULL, 'Cash On Delivery', 'pending', '2024-04-14 19:09:04', '2024-04-14 19:09:04'),
(761, 561, 758, 740, NULL, NULL, 'Cash On Delivery', 'pending', '2024-04-14 19:34:02', '2024-04-14 19:34:02'),
(762, 562, 759, 740, NULL, NULL, 'Cash On Delivery', 'pending', '2024-04-14 19:49:33', '2024-04-14 19:49:33'),
(763, 563, 760, 840, NULL, NULL, 'Cash On Delivery', 'pending', '2024-04-14 21:26:59', '2024-04-14 21:26:59'),
(764, 564, 761, 760, NULL, NULL, 'Cash On Delivery', 'pending', '2024-04-14 22:35:50', '2024-04-14 22:35:50'),
(765, 565, 762, 840, NULL, NULL, 'Cash On Delivery', 'pending', '2024-04-14 23:01:53', '2024-04-14 23:01:53'),
(766, 566, 763, 840, NULL, NULL, 'Cash On Delivery', 'pending', '2024-04-15 00:36:14', '2024-04-15 00:36:14'),
(767, 567, 764, 840, NULL, NULL, 'Cash On Delivery', 'pending', '2024-04-15 00:39:05', '2024-04-15 00:39:05'),
(769, 569, 766, 840, NULL, NULL, 'Cash On Delivery', 'pending', '2024-04-15 02:14:43', '2024-04-15 02:14:43'),
(770, 570, 767, 760, NULL, NULL, 'Cash On Delivery', 'pending', '2024-04-15 04:22:58', '2024-04-15 04:22:58'),
(772, 572, 769, 2730, NULL, NULL, 'Cash On Delivery', 'pending', '2024-04-15 04:34:27', '2024-04-15 04:34:27'),
(773, 573, 770, 840, NULL, NULL, 'Cash On Delivery', 'pending', '2024-04-15 04:57:07', '2024-04-15 04:57:07'),
(774, 574, 771, 1530, NULL, NULL, 'Cash On Delivery', 'pending', '2024-04-15 08:38:23', '2024-04-15 08:38:23'),
(775, 575, 772, 760, NULL, NULL, 'Cash On Delivery', 'pending', '2024-04-15 11:53:43', '2024-04-15 11:53:43'),
(776, 576, 773, 740, NULL, NULL, 'Cash On Delivery', 'pending', '2024-04-15 12:32:41', '2024-04-15 12:32:41'),
(777, 577, 774, 840, NULL, NULL, 'Cash On Delivery', 'pending', '2024-04-15 15:44:26', '2024-04-15 15:44:26'),
(778, 578, 775, 760, NULL, NULL, 'Cash On Delivery', 'pending', '2024-04-15 20:56:08', '2024-04-15 20:56:08'),
(779, 579, 776, 2100, NULL, NULL, 'Cash On Delivery', 'pending', '2024-04-16 03:06:34', '2024-04-16 03:06:34'),
(780, 580, 777, 6000, NULL, NULL, 'Cash On Delivery', 'pending', '2024-04-16 03:25:57', '2024-04-16 03:25:57'),
(781, 581, 778, 2020, NULL, NULL, 'Cash On Delivery', 'pending', '2024-04-16 11:38:45', '2024-04-16 11:38:45'),
(783, 583, 780, 760, NULL, NULL, 'Cash On Delivery', 'pending', '2024-04-17 04:48:36', '2024-04-17 04:48:36'),
(784, 584, 781, 840, NULL, NULL, 'Cash On Delivery', 'pending', '2024-04-17 14:59:02', '2024-04-17 14:59:02'),
(785, 585, 782, 15700, NULL, NULL, 'Cash On Delivery', 'pending', '2024-04-17 19:31:14', '2024-04-17 19:31:14'),
(786, 586, 783, 840, NULL, NULL, 'Cash On Delivery', 'pending', '2024-04-17 20:07:55', '2024-04-17 20:07:55'),
(787, 587, 784, 2020, NULL, NULL, 'Cash On Delivery', 'pending', '2024-04-17 20:25:19', '2024-04-17 20:25:19'),
(788, 588, 785, 840, NULL, NULL, 'Cash On Delivery', 'pending', '2024-04-18 01:23:57', '2024-04-18 01:23:57'),
(789, 589, 786, 760, NULL, NULL, 'Cash On Delivery', 'pending', '2024-04-18 03:05:25', '2024-04-18 03:05:25'),
(790, 590, 787, 840, NULL, NULL, 'Cash On Delivery', 'pending', '2024-04-18 05:18:39', '2024-04-18 05:18:39'),
(791, 591, 788, 740, NULL, NULL, 'Cash On Delivery', 'pending', '2024-04-18 12:39:39', '2024-04-18 12:39:39'),
(792, 592, 789, 840, NULL, NULL, 'Cash On Delivery', 'pending', '2024-04-18 23:10:00', '2024-04-18 23:10:00'),
(793, 593, 790, 840, NULL, NULL, 'Cash On Delivery', 'pending', '2024-04-19 00:57:14', '2024-04-19 00:57:14'),
(796, 596, 793, 760, NULL, NULL, 'Cash On Delivery', 'pending', '2024-04-19 15:50:47', '2024-04-19 15:50:47'),
(797, 597, 794, 840, NULL, NULL, 'Cash On Delivery', 'pending', '2024-04-19 18:35:16', '2024-04-19 18:35:16'),
(798, 598, 795, 840, NULL, NULL, 'Cash On Delivery', 'pending', '2024-04-19 20:54:17', '2024-04-19 20:54:17'),
(800, 600, 797, 760, NULL, NULL, 'Cash On Delivery', 'pending', '2024-04-19 23:57:43', '2024-04-19 23:57:43'),
(801, 601, 798, 7950, NULL, NULL, 'Cash On Delivery', 'pending', '2024-04-20 01:05:56', '2024-04-20 01:05:56'),
(802, 602, 799, 2100, NULL, NULL, 'Cash On Delivery', 'pending', '2024-04-20 21:50:43', '2024-04-20 21:50:43'),
(803, 603, 800, 2050, NULL, NULL, 'Cash On Delivery', 'pending', '2024-04-20 22:33:51', '2024-04-20 22:33:51'),
(804, 604, 801, 1530, NULL, NULL, 'Cash On Delivery', 'pending', '2024-04-21 01:32:37', '2024-04-21 01:32:37'),
(805, 605, 802, 840, NULL, NULL, 'Cash On Delivery', 'pending', '2024-04-21 04:16:12', '2024-04-21 04:16:12'),
(806, 606, 803, 840, NULL, NULL, 'Cash On Delivery', 'pending', '2024-04-21 04:16:12', '2024-04-21 04:16:12'),
(807, 607, 804, 2100, NULL, NULL, 'Cash On Delivery', 'pending', '2024-04-21 10:21:08', '2024-04-21 10:21:08'),
(808, 608, 805, 840, NULL, NULL, 'Cash On Delivery', 'pending', '2024-04-21 13:08:24', '2024-04-21 13:08:24'),
(809, 609, 806, 840, NULL, NULL, 'Cash On Delivery', 'pending', '2024-04-21 14:23:50', '2024-04-21 14:23:50'),
(810, 610, 807, 1330, NULL, NULL, 'Cash On Delivery', 'pending', '2024-04-21 16:45:36', '2024-04-21 16:45:36'),
(811, 611, 808, 840, NULL, NULL, 'Cash On Delivery', 'pending', '2024-04-22 00:37:29', '2024-04-22 00:37:29'),
(812, 612, 809, 760, NULL, NULL, 'Cash On Delivery', 'pending', '2024-04-22 06:01:27', '2024-04-22 06:01:27'),
(813, 613, 810, 760, NULL, NULL, 'Cash On Delivery', 'pending', '2024-04-22 12:36:29', '2024-04-22 12:36:29'),
(816, 616, 813, 2100, NULL, NULL, 'Cash On Delivery', 'pending', '2024-04-23 23:50:25', '2024-04-23 23:50:25'),
(817, 617, 814, 10850, NULL, NULL, 'Cash On Delivery', 'pending', '2024-04-24 03:37:43', '2024-04-24 03:37:43'),
(819, 619, 816, 2100, NULL, NULL, 'Cash On Delivery', 'pending', '2024-04-24 12:15:07', '2024-04-24 12:15:07'),
(820, 620, 817, 2100, NULL, NULL, 'Cash On Delivery', 'pending', '2024-04-24 12:16:01', '2024-04-24 12:16:01'),
(821, 621, 818, 2100, NULL, NULL, 'Cash On Delivery', 'pending', '2024-04-24 12:16:41', '2024-04-24 12:16:41'),
(823, 623, 820, 2020, NULL, NULL, 'Cash On Delivery', 'pending', '2024-04-29 08:49:58', '2024-04-29 08:49:58'),
(824, 624, 821, 840, NULL, NULL, 'Cash On Delivery', 'pending', '2024-05-03 01:51:13', '2024-05-03 01:51:13'),
(825, 625, 822, 840, NULL, NULL, 'Cash On Delivery', 'pending', '2024-05-14 11:06:28', '2024-05-14 11:06:28'),
(827, 627, 824, 790, NULL, NULL, 'Cash On Delivery', 'pending', '2024-05-14 12:51:07', '2024-05-14 12:51:07'),
(828, 628, 825, 790, NULL, NULL, 'Cash On Delivery', 'pending', '2024-05-14 16:10:33', '2024-05-14 16:10:33'),
(829, 629, 826, 760, NULL, NULL, 'Cash On Delivery', 'pending', '2024-05-14 17:23:11', '2024-05-14 17:23:11'),
(831, 631, 828, 760, NULL, NULL, 'Cash On Delivery', 'pending', '2024-05-14 20:12:32', '2024-05-14 20:12:32'),
(832, 632, 829, 1020, NULL, NULL, 'Cash On Delivery', 'pending', '2024-05-22 13:21:09', '2024-05-22 13:21:09'),
(833, 633, 830, 760, NULL, NULL, 'Cash On Delivery', 'pending', '2024-05-23 15:01:43', '2024-05-23 15:01:43'),
(835, 635, 832, 660, NULL, NULL, 'Cash On Delivery', 'pending', '2024-06-05 10:06:28', '2024-06-05 10:06:28'),
(836, 636, 833, 720, NULL, NULL, 'Cash On Delivery', 'pending', '2024-06-05 12:21:48', '2024-06-05 12:21:48'),
(837, 637, 834, 800, NULL, NULL, 'Cash On Delivery', 'pending', '2024-06-05 15:19:45', '2024-06-05 15:19:45'),
(845, 645, 842, 1060, NULL, NULL, 'Cash On Delivery', 'pending', '2024-06-12 10:59:42', '2024-06-12 10:59:42'),
(846, 646, 843, 2050, NULL, NULL, 'Cash On Delivery', 'pending', '2024-06-12 13:31:00', '2024-06-12 13:31:00'),
(856, 656, 853, 1060, NULL, NULL, 'Cash On Delivery', 'pending', '2024-06-29 22:36:25', '2024-06-29 22:36:25'),
(858, 658, 855, 840, NULL, NULL, 'Cash On Delivery', 'pending', '2024-06-30 07:18:29', '2024-06-30 07:18:29'),
(859, 659, 856, 4980, NULL, NULL, 'Cash On Delivery', 'pending', '2024-06-30 11:08:26', '2024-06-30 11:08:26'),
(860, 660, 857, 1530, NULL, NULL, 'Cash On Delivery', 'pending', '2024-06-30 11:26:40', '2024-06-30 11:26:40'),
(861, 661, 858, 760, NULL, NULL, 'Cash On Delivery', 'pending', '2024-06-30 14:10:33', '2024-06-30 14:10:33'),
(862, 662, 859, 840, NULL, NULL, 'Cash On Delivery', 'pending', '2024-06-30 14:28:20', '2024-06-30 14:28:20'),
(863, 663, 860, 840, NULL, NULL, 'Cash On Delivery', 'pending', '2024-06-30 14:40:12', '2024-06-30 14:40:12'),
(864, 664, 861, 840, NULL, NULL, 'Cash On Delivery', 'pending', '2024-06-30 16:45:16', '2024-06-30 16:45:16'),
(865, 665, 862, 1140, NULL, NULL, 'Cash On Delivery', 'pending', '2024-06-30 17:50:20', '2024-06-30 17:50:20'),
(866, 666, 863, 790, NULL, NULL, 'Cash On Delivery', 'pending', '2024-06-30 18:11:05', '2024-06-30 18:11:05'),
(867, 667, 864, 760, NULL, NULL, 'Cash On Delivery', 'pending', '2024-06-30 19:26:43', '2024-06-30 19:26:43'),
(868, 668, 865, 1140, NULL, NULL, 'Cash On Delivery', 'pending', '2024-06-30 20:14:59', '2024-06-30 20:14:59'),
(869, 669, 866, 840, NULL, NULL, 'Cash On Delivery', 'pending', '2024-06-30 21:07:55', '2024-06-30 21:07:55'),
(871, 671, 868, 2130, NULL, NULL, 'Cash On Delivery', 'pending', '2024-07-01 02:38:51', '2024-07-01 02:38:51'),
(872, 672, 869, 760, NULL, NULL, 'Cash On Delivery', 'pending', '2024-07-01 03:40:27', '2024-07-01 03:40:27'),
(873, 673, 870, 1140, NULL, NULL, 'Cash On Delivery', 'pending', '2024-07-01 04:42:53', '2024-07-01 04:42:53'),
(874, 674, 871, 1140, NULL, NULL, 'Cash On Delivery', 'pending', '2024-07-01 04:48:28', '2024-07-01 04:48:28'),
(875, 675, 872, 840, NULL, NULL, 'Cash On Delivery', 'pending', '2024-07-01 04:55:45', '2024-07-01 04:55:45'),
(876, 676, 873, 1140, NULL, NULL, 'Cash On Delivery', 'pending', '2024-07-01 05:04:02', '2024-07-01 05:04:02'),
(877, 677, 874, 1140, NULL, NULL, 'Cash On Delivery', 'pending', '2024-07-01 05:22:54', '2024-07-01 05:22:54'),
(878, 678, 875, 1140, NULL, NULL, 'Cash On Delivery', 'pending', '2024-07-01 12:19:06', '2024-07-01 12:19:06'),
(879, 679, 876, 660, NULL, NULL, 'Cash On Delivery', 'pending', '2024-07-01 12:53:27', '2024-07-01 12:53:27'),
(881, 681, 44, 1390, NULL, NULL, 'Cash On Delivery', 'pending', '2024-07-01 20:48:53', '2024-07-01 20:48:53'),
(882, 682, 878, 740, NULL, NULL, 'Cash On Delivery', 'pending', '2024-07-02 14:07:53', '2024-07-02 14:07:53'),
(884, 684, 880, 1140, NULL, NULL, 'Cash On Delivery', 'pending', '2024-07-03 09:35:21', '2024-07-03 09:35:21'),
(885, 685, 881, 1140, NULL, NULL, 'Cash On Delivery', 'pending', '2024-07-03 14:57:44', '2024-07-03 14:57:44'),
(886, 686, 882, 1060, NULL, NULL, 'Cash On Delivery', 'pending', '2024-07-03 17:58:42', '2024-07-03 17:58:42'),
(887, 687, 883, 1670, NULL, NULL, 'Cash On Delivery', 'pending', '2024-07-04 14:13:27', '2024-07-04 14:13:27'),
(889, 689, 575, 610, NULL, NULL, 'Cash On Delivery', 'pending', '2024-07-04 17:00:07', '2024-07-04 17:00:07'),
(897, 697, 892, 1060, NULL, NULL, 'Cash On Delivery', 'pending', '2024-07-06 12:42:15', '2024-07-06 12:42:15'),
(898, 698, 893, 1140, NULL, NULL, 'Cash On Delivery', 'pending', '2024-07-06 15:43:58', '2024-07-06 15:43:58'),
(899, 699, 894, 1090, NULL, NULL, 'Cash On Delivery', 'pending', '2024-07-06 16:34:40', '2024-07-06 16:34:40'),
(900, 700, 895, 1140, NULL, NULL, 'Cash On Delivery', 'pending', '2024-07-06 19:17:49', '2024-07-06 19:17:49'),
(901, 701, 896, 1140, NULL, NULL, 'Cash On Delivery', 'pending', '2024-07-06 21:45:08', '2024-07-06 21:45:08'),
(902, 702, 897, 2670, NULL, NULL, 'Cash On Delivery', 'pending', '2024-07-07 01:52:41', '2024-07-07 01:52:41'),
(903, 703, 898, 1060, NULL, NULL, 'Cash On Delivery', 'pending', '2024-07-07 11:21:35', '2024-07-07 11:21:35'),
(904, 704, 899, 1140, NULL, NULL, 'Cash On Delivery', 'pending', '2024-07-07 13:42:32', '2024-07-07 13:42:32'),
(906, 706, 901, 1140, NULL, NULL, 'Cash On Delivery', 'pending', '2024-07-07 15:46:49', '2024-07-07 15:46:49'),
(907, 707, 902, 2130, NULL, NULL, 'Cash On Delivery', 'pending', '2024-07-08 00:50:07', '2024-07-08 00:50:07'),
(908, 708, 903, 1140, NULL, NULL, 'Cash On Delivery', 'pending', '2024-07-08 03:37:07', '2024-07-08 03:37:07'),
(909, 709, 904, 1140, NULL, NULL, 'Cash On Delivery', 'pending', '2024-07-08 03:48:56', '2024-07-08 03:48:56'),
(910, 710, 905, 1060, NULL, NULL, 'Cash On Delivery', 'pending', '2024-07-08 04:51:14', '2024-07-08 04:51:14'),
(911, 711, 906, 1060, NULL, NULL, 'Cash On Delivery', 'pending', '2024-07-08 06:39:32', '2024-07-08 06:39:32'),
(912, 712, 907, 1090, NULL, NULL, 'Cash On Delivery', 'pending', '2024-07-08 11:43:44', '2024-07-08 11:43:44'),
(913, 713, 908, 1060, NULL, NULL, 'Cash On Delivery', 'pending', '2024-07-08 12:56:47', '2024-07-08 12:56:47'),
(914, 714, 909, 8020, NULL, NULL, 'Cash On Delivery', 'pending', '2024-07-08 16:33:22', '2024-07-08 16:33:22'),
(915, 715, 910, 1060, NULL, NULL, 'Cash On Delivery', 'pending', '2024-07-08 23:33:35', '2024-07-08 23:33:35'),
(916, 716, 911, 1140, NULL, NULL, 'Cash On Delivery', 'pending', '2024-07-09 04:19:30', '2024-07-09 04:19:30'),
(917, 717, 912, 2130, NULL, NULL, 'Cash On Delivery', 'pending', '2024-07-09 05:56:30', '2024-07-09 05:56:30'),
(918, 718, 913, 1530, NULL, NULL, 'Cash On Delivery', 'pending', '2024-07-09 06:31:43', '2024-07-09 06:31:43'),
(919, 719, 914, 1060, NULL, NULL, 'Cash On Delivery', 'pending', '2024-07-09 14:59:40', '2024-07-09 14:59:40'),
(920, 720, 915, 3040, NULL, NULL, 'Cash On Delivery', 'pending', '2024-07-09 16:31:44', '2024-07-09 16:31:44'),
(921, 721, 916, 1140, NULL, NULL, 'Cash On Delivery', 'pending', '2024-07-09 22:49:23', '2024-07-09 22:49:23'),
(922, 722, 917, 2050, NULL, NULL, 'Cash On Delivery', 'pending', '2024-07-09 22:58:19', '2024-07-09 22:58:19'),
(924, 724, 919, 2050, NULL, NULL, 'Cash On Delivery', 'pending', '2024-07-10 02:08:07', '2024-07-10 02:08:07'),
(925, 725, 920, 2130, NULL, NULL, 'Cash On Delivery', 'pending', '2024-07-10 03:29:59', '2024-07-10 03:29:59'),
(926, 726, 921, 1140, NULL, NULL, 'Cash On Delivery', 'pending', '2024-07-10 03:45:51', '2024-07-10 03:45:51'),
(927, 727, 922, 1140, NULL, NULL, 'Cash On Delivery', 'pending', '2024-07-10 04:13:14', '2024-07-10 04:13:14'),
(928, 728, 923, 1140, NULL, NULL, 'Cash On Delivery', 'pending', '2024-07-10 13:45:11', '2024-07-10 13:45:11'),
(929, 729, 924, 1140, NULL, NULL, 'Cash On Delivery', 'pending', '2024-07-10 16:26:03', '2024-07-10 16:26:03'),
(930, 730, 925, 740, NULL, NULL, 'Cash On Delivery', 'pending', '2024-07-29 08:05:11', '2024-07-29 08:05:11'),
(933, 733, 928, 7950, NULL, NULL, 'Cash On Delivery', 'pending', '2024-07-29 19:23:45', '2024-07-29 19:23:45'),
(934, 734, 929, 6000, NULL, NULL, 'Cash On Delivery', 'pending', '2024-07-30 00:37:34', '2024-07-30 00:37:34'),
(937, 737, 932, 560, NULL, NULL, 'Cash On Delivery', 'pending', '2024-08-27 06:02:25', '2024-08-27 06:02:25'),
(938, 738, 933, 600, NULL, NULL, 'Cash On Delivery', 'pending', '2024-08-27 06:36:49', '2024-08-27 06:36:49'),
(939, 739, 934, 600, NULL, NULL, 'Cash On Delivery', 'pending', '2024-08-27 14:16:36', '2024-08-27 14:16:36'),
(940, 740, 935, 640, NULL, NULL, 'Cash On Delivery', 'pending', '2024-08-27 16:23:04', '2024-08-27 16:23:04'),
(941, 741, 936, 640, NULL, NULL, 'Cash On Delivery', 'pending', '2024-08-27 16:23:18', '2024-08-27 16:23:18'),
(942, 742, 937, 640, NULL, NULL, 'Cash On Delivery', 'pending', '2024-08-28 04:28:53', '2024-08-28 04:28:53'),
(943, 743, 938, 640, NULL, NULL, 'Cash On Delivery', 'pending', '2024-08-28 04:41:39', '2024-08-28 04:41:39'),
(944, 744, 939, 640, NULL, NULL, 'Cash On Delivery', 'pending', '2024-08-28 05:04:27', '2024-08-28 22:51:33'),
(945, 745, 940, 550, NULL, NULL, 'Cash On Delivery', 'pending', '2024-08-28 05:09:01', '2024-08-28 05:09:01'),
(946, 746, 941, 640, NULL, NULL, 'Cash On Delivery', 'pending', '2024-08-28 05:31:49', '2024-08-28 05:31:49'),
(947, 747, 942, 640, NULL, NULL, 'Cash On Delivery', 'pending', '2024-08-28 05:31:50', '2024-08-28 05:31:50'),
(948, 748, 943, 640, NULL, NULL, 'Cash On Delivery', 'pending', '2024-08-28 06:59:31', '2024-08-28 06:59:31'),
(949, 749, 944, 640, NULL, NULL, 'Cash On Delivery', 'pending', '2024-08-28 07:21:35', '2024-08-28 07:21:35'),
(950, 750, 945, 640, NULL, NULL, 'Cash On Delivery', 'pending', '2024-08-28 10:02:28', '2024-08-28 10:02:28'),
(951, 751, 946, 560, NULL, NULL, 'Cash On Delivery', 'pending', '2024-08-28 11:05:37', '2024-08-28 11:05:37'),
(952, 752, 947, 640, NULL, NULL, 'Cash On Delivery', 'pending', '2024-08-28 11:33:48', '2024-08-28 11:33:48'),
(953, 753, 948, 560, NULL, NULL, 'Cash On Delivery', 'pending', '2024-08-28 18:25:25', '2024-08-28 18:25:25'),
(954, 754, 949, 640, NULL, NULL, 'Cash On Delivery', 'pending', '2024-08-28 18:26:01', '2024-08-28 18:26:01'),
(955, 755, 950, 560, NULL, NULL, 'Cash On Delivery', 'pending', '2024-08-28 18:59:56', '2024-08-28 18:59:56'),
(956, 756, 951, 640, NULL, NULL, 'Cash On Delivery', 'pending', '2024-08-28 20:10:41', '2024-08-28 20:10:41'),
(957, 757, 952, 590, NULL, NULL, 'Cash On Delivery', 'pending', '2024-08-28 20:13:26', '2024-08-28 20:13:26'),
(958, 758, 953, 640, NULL, NULL, 'Cash On Delivery', 'pending', '2024-08-28 20:19:05', '2024-08-28 20:19:05'),
(959, 759, 954, 1050, NULL, NULL, 'Cash On Delivery', 'pending', '2024-08-28 20:24:18', '2024-08-28 20:24:18'),
(960, 760, 955, 640, NULL, NULL, 'Cash On Delivery', 'pending', '2024-08-28 20:27:59', '2024-08-28 20:27:59'),
(961, 761, 956, 640, NULL, NULL, 'Cash On Delivery', 'pending', '2024-08-28 21:43:54', '2024-08-28 21:43:54'),
(962, 762, 957, 640, NULL, NULL, 'Cash On Delivery', 'pending', '2024-08-28 22:41:23', '2024-08-28 22:41:23'),
(963, 763, 958, 560, NULL, NULL, 'Cash On Delivery', 'pending', '2024-08-28 23:20:03', '2024-08-28 23:20:03'),
(964, 764, 959, 640, NULL, NULL, 'Cash On Delivery', 'pending', '2024-08-29 02:28:02', '2024-08-29 02:28:02'),
(965, 765, 960, 560, NULL, NULL, 'Cash On Delivery', 'pending', '2024-08-29 02:35:31', '2024-08-29 02:35:31'),
(966, 766, 961, 640, NULL, NULL, 'Cash On Delivery', 'pending', '2024-08-29 02:37:33', '2024-08-29 02:37:33'),
(967, 767, 962, 600, NULL, NULL, 'Cash On Delivery', 'pending', '2024-08-29 02:50:20', '2024-08-29 21:00:39'),
(968, 768, 963, 560, NULL, NULL, 'Cash On Delivery', 'pending', '2024-08-29 03:03:49', '2024-08-29 03:03:49'),
(969, 769, 964, 640, NULL, NULL, 'Cash On Delivery', 'pending', '2024-08-29 03:17:16', '2024-08-29 03:17:16'),
(970, 770, 965, 620, NULL, NULL, 'Cash On Delivery', 'pending', '2024-08-29 03:27:55', '2024-08-29 23:12:43'),
(971, 771, 966, 640, NULL, NULL, 'Cash On Delivery', 'pending', '2024-08-29 03:36:36', '2024-08-29 03:36:36'),
(972, 772, 967, 640, NULL, NULL, 'Cash On Delivery', 'pending', '2024-08-29 04:32:40', '2024-08-29 04:32:40'),
(973, 773, 968, 600, NULL, NULL, 'Cash On Delivery', 'pending', '2024-08-29 04:35:22', '2024-08-29 04:35:22'),
(974, 774, 969, 560, NULL, NULL, 'Cash On Delivery', 'pending', '2024-08-29 05:09:06', '2024-08-29 05:09:06'),
(975, 775, 970, 640, NULL, NULL, 'Cash On Delivery', 'pending', '2024-08-29 05:48:47', '2024-08-29 05:48:47'),
(976, 776, 971, 600, NULL, NULL, 'Cash On Delivery', 'pending', '2024-08-29 12:26:32', '2024-08-29 12:26:32'),
(977, 777, 972, 590, NULL, NULL, 'Cash On Delivery', 'pending', '2024-08-29 17:07:55', '2024-08-29 17:07:55'),
(978, 778, 973, 600, NULL, NULL, 'Cash On Delivery', 'pending', '2024-08-29 19:03:27', '2024-08-29 19:03:27'),
(981, 781, 976, 560, NULL, NULL, 'Cash On Delivery', 'pending', '2024-08-31 18:58:19', '2024-08-31 18:58:19'),
(982, 782, 977, 600, NULL, NULL, 'Cash On Delivery', 'pending', '2024-08-31 20:32:06', '2024-08-31 20:32:06'),
(983, 783, 978, 520, NULL, NULL, 'Cash On Delivery', 'pending', '2024-09-04 05:37:29', '2024-09-04 05:37:29'),
(984, 784, 979, 550, NULL, NULL, 'Cash On Delivery', 'pending', '2024-09-04 06:07:48', '2024-09-04 06:07:48'),
(985, 785, 980, 600, NULL, NULL, 'Cash On Delivery', 'pending', '2024-09-04 07:36:23', '2024-09-04 20:28:33'),
(986, 786, 981, 600, NULL, NULL, 'Cash On Delivery', 'pending', '2024-09-04 09:30:29', '2024-09-04 09:30:29'),
(987, 787, 982, 520, NULL, NULL, 'Cash On Delivery', 'pending', '2024-09-04 12:36:24', '2024-09-04 12:36:24'),
(988, 788, 983, 600, NULL, NULL, 'Cash On Delivery', 'pending', '2024-09-04 13:25:14', '2024-09-04 13:25:14'),
(989, 789, 984, 640, NULL, NULL, 'Cash On Delivery', 'pending', '2024-09-04 13:32:47', '2024-09-04 13:32:47'),
(990, 790, 985, 600, NULL, NULL, 'Cash On Delivery', 'pending', '2024-09-04 13:46:16', '2024-09-04 20:26:50'),
(991, 791, 986, 640, NULL, NULL, 'Cash On Delivery', 'pending', '2024-09-04 16:27:41', '2024-09-04 20:22:46'),
(992, 792, 987, 600, NULL, NULL, 'Cash On Delivery', 'pending', '2024-09-04 18:37:15', '2024-09-04 20:25:56'),
(993, 793, 988, 520, NULL, NULL, 'Cash On Delivery', 'pending', '2024-09-04 18:54:53', '2024-09-04 18:54:53'),
(994, 794, 989, 560, NULL, NULL, 'Cash On Delivery', 'pending', '2024-09-04 19:42:10', '2024-09-04 19:42:10'),
(995, 795, 990, 520, NULL, NULL, 'Cash On Delivery', 'pending', '2024-09-04 19:52:29', '2024-09-04 19:52:29'),
(996, 796, 991, 600, NULL, NULL, 'Cash On Delivery', 'pending', '2024-09-04 20:03:15', '2024-09-04 20:03:15'),
(997, 797, 992, 600, NULL, NULL, 'Cash On Delivery', 'pending', '2024-09-04 21:12:27', '2024-09-04 21:37:47'),
(998, 798, 993, 1500, NULL, NULL, 'Cash On Delivery', 'pending', '2024-09-04 21:20:14', '2024-09-04 21:20:14'),
(999, 799, 994, 600, NULL, NULL, 'Cash On Delivery', 'pending', '2024-09-04 21:44:27', '2024-09-04 21:44:27'),
(1000, 800, 995, 600, NULL, NULL, 'Cash On Delivery', 'pending', '2024-09-04 21:49:53', '2024-09-04 23:28:15'),
(1001, 801, 996, 520, NULL, NULL, 'Cash On Delivery', 'pending', '2024-09-04 22:16:48', '2024-09-04 22:16:48'),
(1002, 802, 997, 520, NULL, NULL, 'Cash On Delivery', 'pending', '2024-09-04 22:28:50', '2024-09-04 22:28:50'),
(1003, 803, 998, 520, NULL, NULL, 'Cash On Delivery', 'pending', '2024-09-04 22:29:11', '2024-09-04 22:29:11'),
(1004, 804, 999, 520, NULL, NULL, 'Cash On Delivery', 'pending', '2024-09-04 22:37:37', '2024-09-04 22:37:37'),
(1005, 805, 1000, 600, NULL, NULL, 'Cash On Delivery', 'pending', '2024-09-04 22:40:21', '2024-09-04 22:40:21'),
(1006, 806, 1001, 600, NULL, NULL, 'Cash On Delivery', 'pending', '2024-09-04 23:30:54', '2024-09-04 23:30:54'),
(1007, 807, 1002, 520, NULL, NULL, 'Cash On Delivery', 'pending', '2024-09-05 00:12:23', '2024-09-05 00:12:23'),
(1008, 808, 1003, 600, NULL, NULL, 'Cash On Delivery', 'pending', '2024-09-05 00:25:55', '2024-09-05 00:25:55'),
(1009, 809, 1004, 520, NULL, NULL, 'Cash On Delivery', 'pending', '2024-09-05 00:47:00', '2024-09-05 00:47:00'),
(1010, 810, 1005, 1050, NULL, NULL, 'Cash On Delivery', 'pending', '2024-09-05 01:50:42', '2024-09-05 01:50:42'),
(1011, 811, 1006, 550, NULL, NULL, 'Cash On Delivery', 'pending', '2024-09-05 02:28:00', '2024-09-05 02:28:00'),
(1012, 812, 1007, 600, NULL, NULL, 'Cash On Delivery', 'pending', '2024-09-05 04:51:00', '2024-09-05 04:51:00'),
(1013, 813, 1008, 600, NULL, NULL, 'Cash On Delivery', 'pending', '2024-09-05 13:07:15', '2024-09-05 13:07:15'),
(1014, 814, 1009, 550, NULL, NULL, 'Cash On Delivery', 'pending', '2024-09-05 14:31:04', '2024-09-05 14:31:04'),
(1015, 815, 1010, 600, NULL, NULL, 'Cash On Delivery', 'pending', '2024-09-05 14:34:41', '2024-09-05 19:07:55'),
(1016, 816, 1011, 520, NULL, NULL, 'Cash On Delivery', 'pending', '2024-09-05 14:45:30', '2024-09-05 14:45:30'),
(1017, 817, 1012, 520, NULL, NULL, 'Cash On Delivery', 'pending', '2024-09-05 14:52:06', '2024-09-05 14:52:06'),
(1018, 818, 1013, 600, NULL, NULL, 'Cash On Delivery', 'pending', '2024-09-05 16:17:30', '2024-09-05 19:08:39'),
(1019, 819, 1014, 520, NULL, NULL, 'Cash On Delivery', 'pending', '2024-09-05 16:20:50', '2024-09-05 16:20:50'),
(1020, 820, 1015, 600, NULL, NULL, 'Cash On Delivery', 'pending', '2024-09-05 16:37:57', '2024-09-05 16:37:57'),
(1021, 821, 1016, 600, NULL, NULL, 'Cash On Delivery', 'pending', '2024-09-05 17:00:25', '2024-09-05 17:00:25'),
(1022, 822, 1017, 600, NULL, NULL, 'Cash On Delivery', 'pending', '2024-09-05 17:11:17', '2024-09-05 17:11:17'),
(1023, 823, 1018, 600, NULL, NULL, 'Cash On Delivery', 'pending', '2024-09-05 17:23:56', '2024-09-05 17:23:56'),
(1025, 825, 1020, 600, NULL, NULL, 'Cash On Delivery', 'pending', '2024-09-05 17:42:51', '2024-09-05 17:42:51'),
(1026, 826, 1021, 600, NULL, NULL, 'Cash On Delivery', 'pending', '2024-09-05 18:12:38', '2024-09-05 18:12:38'),
(1027, 827, 1022, 600, NULL, NULL, 'Cash On Delivery', 'pending', '2024-09-05 18:28:42', '2024-09-05 18:28:42'),
(1028, 828, 1023, 550, NULL, NULL, 'Cash On Delivery', 'pending', '2024-09-05 19:09:30', '2024-09-05 19:09:30'),
(1029, 829, 1024, 600, NULL, NULL, 'Cash On Delivery', 'pending', '2024-09-05 21:12:53', '2024-09-05 21:12:53'),
(1030, 830, 1025, 600, NULL, NULL, 'Cash On Delivery', 'pending', '2024-09-05 22:38:30', '2024-09-05 22:38:30'),
(1031, 831, 1025, 600, NULL, NULL, 'Cash On Delivery', 'pending', '2024-09-05 22:48:21', '2024-09-06 21:34:27'),
(1032, 832, 1027, 520, NULL, NULL, 'Cash On Delivery', 'pending', '2024-09-05 23:18:46', '2024-09-06 21:33:27'),
(1033, 833, 1028, 600, NULL, NULL, 'Cash On Delivery', 'pending', '2024-09-06 00:30:40', '2024-09-06 00:30:40'),
(1034, 834, 1029, 520, NULL, NULL, 'Cash On Delivery', 'pending', '2024-09-06 02:30:12', '2024-09-06 21:31:44'),
(1035, 835, 1030, 600, NULL, NULL, 'Cash On Delivery', 'pending', '2024-09-06 04:01:46', '2024-09-06 04:01:46'),
(1036, 836, 1031, 1050, NULL, NULL, 'Cash On Delivery', 'pending', '2024-09-06 04:19:11', '2024-09-06 04:19:11'),
(1037, 837, 1032, 550, NULL, NULL, 'Cash On Delivery', 'pending', '2024-09-06 05:24:23', '2024-09-06 16:13:38'),
(1038, 838, 1033, 600, NULL, NULL, 'Cash On Delivery', 'pending', '2024-09-06 05:34:05', '2024-09-06 05:34:05'),
(1039, 839, 1034, 640, NULL, NULL, 'Cash On Delivery', 'pending', '2024-09-06 05:55:22', '2024-09-06 05:55:22'),
(1040, 840, 1035, 520, NULL, NULL, 'Cash On Delivery', 'pending', '2024-09-06 08:14:59', '2024-09-06 21:31:04'),
(1041, 841, 1036, 520, NULL, NULL, 'Cash On Delivery', 'pending', '2024-09-06 08:56:14', '2024-09-06 08:56:14'),
(1042, 842, 1037, 600, NULL, NULL, 'Cash On Delivery', 'pending', '2024-09-06 11:33:21', '2024-09-06 11:33:21'),
(1043, 843, 1038, 520, NULL, NULL, 'Cash On Delivery', 'pending', '2024-09-06 13:41:13', '2024-09-06 13:41:13'),
(1044, 844, 1039, 520, NULL, NULL, 'Cash On Delivery', 'pending', '2024-09-06 14:30:04', '2024-09-06 14:30:04'),
(1045, 845, 1040, 600, NULL, NULL, 'Cash On Delivery', 'pending', '2024-09-06 15:17:02', '2024-09-06 21:30:01'),
(1046, 846, 1041, 600, NULL, NULL, 'Cash On Delivery', 'pending', '2024-09-06 15:36:31', '2024-09-06 15:36:31'),
(1047, 847, 1042, 520, NULL, NULL, 'Cash On Delivery', 'pending', '2024-09-06 16:21:54', '2024-09-06 16:21:54'),
(1048, 848, 1043, 970, NULL, NULL, 'Cash On Delivery', 'pending', '2024-09-06 16:42:45', '2024-09-06 16:42:45'),
(1049, 849, 1044, 600, NULL, NULL, 'Cash On Delivery', 'pending', '2024-09-06 17:01:46', '2024-09-06 17:01:46'),
(1050, 850, 1045, 520, NULL, NULL, 'Cash On Delivery', 'pending', '2024-09-06 17:56:29', '2024-09-06 17:56:29'),
(1051, 851, 1046, 520, NULL, NULL, 'Cash On Delivery', 'pending', '2024-09-06 18:23:27', '2024-09-06 18:23:27'),
(1052, 852, 1047, 520, NULL, NULL, 'Cash On Delivery', 'pending', '2024-09-06 18:42:56', '2024-09-06 21:27:59'),
(1053, 853, 1048, 520, NULL, NULL, 'Cash On Delivery', 'pending', '2024-09-06 18:51:08', '2024-09-06 18:51:08'),
(1054, 854, 1049, 600, NULL, NULL, 'Cash On Delivery', 'pending', '2024-09-06 19:27:40', '2024-09-06 19:27:40'),
(1055, 855, 1050, 600, NULL, NULL, 'Cash On Delivery', 'pending', '2024-09-06 21:00:52', '2024-09-06 21:43:46'),
(1056, 856, 1051, 520, NULL, NULL, 'Cash On Delivery', 'pending', '2024-09-07 04:36:38', '2024-09-07 04:36:38'),
(1057, 857, 1052, 600, NULL, NULL, 'Cash On Delivery', 'pending', '2024-09-07 10:12:22', '2024-09-07 10:12:22'),
(1058, 858, 1053, 4570, NULL, NULL, 'Cash On Delivery', 'pending', '2024-09-07 10:38:17', '2024-09-07 10:38:17'),
(1059, 859, 1054, 520, NULL, NULL, 'Cash On Delivery', 'pending', '2024-09-07 10:50:26', '2024-09-07 10:50:26'),
(1060, 860, 1055, 550, NULL, NULL, 'Cash On Delivery', 'pending', '2024-09-07 11:02:33', '2024-09-07 11:02:33'),
(1061, 861, 1056, 600, NULL, NULL, 'Cash On Delivery', 'pending', '2024-09-07 12:33:45', '2024-09-07 12:33:45'),
(1062, 862, 1057, 2400, NULL, NULL, 'Cash On Delivery', 'pending', '2024-09-07 14:08:11', '2024-09-07 14:08:11'),
(1063, 863, 1058, 600, NULL, NULL, 'Cash On Delivery', 'pending', '2024-09-07 15:42:39', '2024-09-07 15:42:39'),
(1064, 864, 1059, 520, NULL, NULL, 'Cash On Delivery', 'pending', '2024-09-07 23:45:59', '2024-09-08 18:31:08'),
(1065, 865, 1060, 600, NULL, NULL, 'Cash On Delivery', 'pending', '2024-09-08 05:14:37', '2024-09-08 05:14:37'),
(1066, 866, 1061, 600, NULL, NULL, 'Cash On Delivery', 'pending', '2024-09-08 05:59:04', '2024-09-08 05:59:04'),
(1067, 867, 1062, 520, NULL, NULL, 'Cash On Delivery', 'pending', '2024-09-08 07:36:43', '2024-09-08 07:36:43'),
(1068, 868, 1063, 520, NULL, NULL, 'Cash On Delivery', 'pending', '2024-09-08 08:02:16', '2024-09-08 08:02:16'),
(1069, 869, 1064, 600, NULL, NULL, 'Cash On Delivery', 'pending', '2024-09-08 13:56:51', '2024-09-08 13:56:51'),
(1070, 870, 1065, 520, NULL, NULL, 'Cash On Delivery', 'pending', '2024-09-08 14:52:51', '2024-09-08 18:31:37'),
(1071, 871, 1066, 520, NULL, NULL, 'Cash On Delivery', 'pending', '2024-09-08 16:29:09', '2024-09-08 16:29:09'),
(1072, 872, 1067, 600, NULL, NULL, 'Cash On Delivery', 'pending', '2024-09-08 16:30:13', '2024-09-08 16:30:13'),
(1073, 873, 1068, 550, NULL, NULL, 'Cash On Delivery', 'pending', '2024-09-08 16:51:30', '2024-09-08 16:51:30');
INSERT INTO `payments` (`id`, `order_id`, `customer_id`, `amount`, `trx_id`, `sender_number`, `payment_method`, `payment_status`, `created_at`, `updated_at`) VALUES
(1074, 874, 1069, 7350, NULL, NULL, 'Cash On Delivery', 'pending', '2024-09-09 00:26:23', '2024-09-09 00:26:23'),
(1075, 875, 1070, 600, NULL, NULL, 'Cash On Delivery', 'pending', '2024-09-09 01:44:36', '2024-09-09 01:44:36'),
(1076, 876, 1071, 550, NULL, NULL, 'Cash On Delivery', 'pending', '2024-09-09 02:14:21', '2024-09-09 02:14:21'),
(1077, 877, 1072, 520, NULL, NULL, 'Cash On Delivery', 'pending', '2024-09-09 04:46:33', '2024-09-09 18:23:53'),
(1078, 878, 1073, 520, NULL, NULL, 'Cash On Delivery', 'pending', '2024-09-09 06:14:31', '2024-09-09 06:14:31'),
(1079, 879, 1074, 970, NULL, NULL, 'Cash On Delivery', 'pending', '2024-09-09 13:44:50', '2024-09-09 13:44:50'),
(1080, 880, 1075, 520, NULL, NULL, 'Cash On Delivery', 'pending', '2024-09-09 15:46:35', '2024-09-09 15:46:35'),
(1081, 881, 1076, 520, NULL, NULL, 'Cash On Delivery', 'pending', '2024-09-09 17:48:41', '2024-09-09 17:48:41'),
(1082, 882, 1077, 520, NULL, NULL, 'Cash On Delivery', 'pending', '2024-09-09 18:57:22', '2024-09-09 18:57:22'),
(1083, 883, 1078, 600, NULL, NULL, 'Cash On Delivery', 'pending', '2024-09-09 20:07:40', '2024-09-09 20:07:40'),
(1084, 884, 1079, 520, NULL, NULL, 'Cash On Delivery', 'pending', '2024-09-09 21:57:28', '2024-09-09 21:57:28'),
(1085, 885, 1080, 600, NULL, NULL, 'Cash On Delivery', 'pending', '2024-09-10 00:25:47', '2024-09-10 00:25:47'),
(1086, 886, 1081, 970, NULL, NULL, 'Cash On Delivery', 'pending', '2024-09-10 01:17:09', '2024-09-10 01:17:09'),
(1087, 887, 1082, 600, NULL, NULL, 'Cash On Delivery', 'pending', '2024-09-10 04:10:41', '2024-09-10 04:10:41'),
(1088, 888, 1083, 520, NULL, NULL, 'Cash On Delivery', 'pending', '2024-09-10 05:49:27', '2024-09-10 05:49:27'),
(1089, 889, 1084, 1050, NULL, NULL, 'Cash On Delivery', 'pending', '2024-09-10 06:25:10', '2024-09-10 06:25:10'),
(1090, 890, 1085, 520, NULL, NULL, 'Cash On Delivery', 'pending', '2024-09-10 08:04:20', '2024-09-10 08:04:20'),
(1091, 891, 1086, 600, NULL, NULL, 'Cash On Delivery', 'pending', '2024-09-10 15:58:30', '2024-09-10 15:58:30'),
(1095, 895, 1090, 1000, NULL, NULL, 'Cash On Delivery', 'pending', '2024-09-11 04:43:10', '2024-09-11 04:43:10'),
(1096, 896, 1091, 600, NULL, NULL, 'Cash On Delivery', 'pending', '2024-09-11 08:06:33', '2024-09-11 08:06:33'),
(1097, 897, 1092, 920, NULL, NULL, 'Cash On Delivery', 'pending', '2024-09-11 08:13:54', '2024-09-11 08:13:54'),
(1098, 898, 1093, 550, NULL, NULL, 'Cash On Delivery', 'pending', '2024-09-11 09:29:47', '2024-09-11 09:29:47'),
(1099, 899, 1094, 1500, NULL, NULL, 'Cash On Delivery', 'pending', '2024-09-11 10:50:20', '2024-09-11 10:50:20'),
(1112, 912, 1095, 585, NULL, NULL, 'Cash On Delivery', 'pending', '2024-10-02 05:38:19', '2024-10-02 05:38:19'),
(1114, 914, 1095, 1415, NULL, NULL, 'Cash On Delivery', 'pending', '2024-10-02 07:04:37', '2024-10-02 07:04:37'),
(1115, 915, 44, 220, NULL, NULL, 'Cash On Delivery', 'pending', '2024-10-14 04:16:35', '2024-10-14 04:16:35'),
(1116, 916, 1095, 1420, NULL, NULL, 'Cash On Delivery', 'pending', '2024-10-14 05:25:00', '2024-10-14 05:25:00'),
(1117, 917, 44, 570, NULL, NULL, 'Cash On Delivery', 'pending', '2024-10-14 07:48:23', '2024-10-14 07:48:23'),
(1118, 918, 44, 370, NULL, NULL, 'Cash On Delivery', 'pending', '2024-10-14 07:49:40', '2024-10-14 07:49:40'),
(1144, 944, 1099, 260, NULL, NULL, 'Cash On Delivery', 'pending', '2024-11-28 08:06:26', '2024-11-28 08:06:26'),
(1145, 945, 1104, 520, NULL, NULL, 'Cash On Delivery', 'pending', '2024-11-28 11:40:27', '2024-11-28 11:40:27'),
(1146, 946, 1099, 460, NULL, NULL, 'Cash On Delivery', 'pending', '2024-11-30 09:38:54', '2024-11-30 09:38:54'),
(1147, 947, 1099, 810, NULL, NULL, 'Cash On Delivery', 'pending', '2024-11-30 09:47:58', '2024-11-30 09:47:58'),
(1148, 948, 1099, 1360, NULL, NULL, 'Cash On Delivery', 'pending', '2024-11-30 10:06:51', '2024-11-30 10:06:51'),
(1149, 949, 1095, 2160, NULL, NULL, 'Cash On Delivery', 'pending', '2024-11-30 10:33:07', '2024-11-30 10:33:07'),
(1150, 950, 1095, 4060, NULL, NULL, 'Cash On Delivery', 'pending', '2024-11-30 10:35:21', '2024-11-30 10:35:21'),
(1151, 951, 1099, 1960, NULL, NULL, 'Cash On Delivery', 'pending', '2024-11-30 10:39:58', '2024-11-30 10:39:58'),
(1152, 952, 1095, 1960, NULL, NULL, 'Cash On Delivery', 'pending', '2024-11-30 11:17:13', '2024-11-30 11:17:13'),
(1153, 953, 1095, 5120, NULL, NULL, 'Cash On Delivery', 'pending', '2024-11-30 11:19:35', '2024-11-30 11:19:35'),
(1154, 954, 1099, 810, NULL, NULL, 'Cash On Delivery', 'pending', '2024-12-31 04:25:14', '2024-12-31 04:25:14'),
(1155, 955, 1101, 1010, NULL, NULL, 'Cash On Delivery', 'pending', '2025-01-19 05:41:58', '2025-01-19 05:41:58'),
(1156, 956, 1109, 810, NULL, NULL, 'Cash On Delivery', 'pending', '2025-02-11 11:35:59', '2025-02-11 11:35:59'),
(1157, 957, 1096, 810, NULL, NULL, 'Cash On Delivery', 'pending', '2025-02-12 17:23:52', '2025-02-12 17:23:52'),
(1158, 958, 1096, 810, NULL, NULL, 'Cash On Delivery', 'pending', '2025-02-12 17:34:01', '2025-02-12 17:34:01'),
(1159, 959, 1096, 810, NULL, NULL, 'Cash On Delivery', 'pending', '2025-02-12 17:35:03', '2025-02-12 17:35:03'),
(1160, 960, 1109, 2310, NULL, NULL, 'Cash On Delivery', 'pending', '2025-02-13 05:01:08', '2025-02-13 05:01:08'),
(1161, 961, 1109, 810, NULL, NULL, 'Cash On Delivery', 'pending', '2025-02-13 06:43:28', '2025-02-13 06:43:28'),
(1162, 962, 1110, 1260, NULL, NULL, 'Cash On Delivery', 'pending', '2025-02-21 03:41:45', '2025-02-21 03:41:45'),
(1163, 963, 1110, 1281, NULL, NULL, 'Cash On Delivery', 'pending', '2025-02-21 04:54:10', '2025-02-21 04:54:10'),
(1164, 964, 1096, 102, NULL, NULL, 'Cash On Delivery', 'pending', '2025-02-22 12:38:09', '2025-02-22 12:38:09'),
(1179, 979, 1110, 3860, NULL, NULL, 'Cash On Delivery', 'pending', '2025-02-24 09:33:59', '2025-02-24 09:33:59'),
(1180, 980, 1112, 1320, NULL, NULL, 'Cash On Delivery', 'pending', '2025-02-24 10:16:31', '2025-02-24 10:16:31'),
(1181, 981, 1112, 1320, NULL, NULL, 'Cash On Delivery', 'pending', '2025-02-24 10:18:28', '2025-02-24 10:18:28'),
(1193, 994, 1114, 1260, NULL, NULL, 'Cash On Delivery', 'pending', '2025-02-24 16:20:53', '2025-02-24 16:20:53'),
(1198, 999, 1116, 1320, NULL, NULL, 'Cash On Delivery', 'pending', '2025-02-24 16:04:33', '2025-02-24 16:04:33'),
(1199, 1000, 1116, 1320, NULL, NULL, 'Cash On Delivery', 'pending', '2025-02-24 16:06:53', '2025-02-24 16:06:53'),
(1200, 1001, 1117, 2460, NULL, NULL, 'Cash On Delivery', 'pending', '2025-02-25 03:08:33', '2025-02-25 03:08:33'),
(1201, 1002, 1118, 2460, NULL, NULL, 'Cash On Delivery', 'pending', '2025-02-25 03:11:10', '2025-02-25 03:11:10'),
(1202, 1003, 1119, 1260, NULL, NULL, 'Cash On Delivery', 'pending', '2025-02-25 03:14:12', '2025-02-25 03:14:12'),
(1203, 1004, 1116, 1320, NULL, NULL, 'Cash On Delivery', 'pending', '2025-02-25 03:38:58', '2025-02-25 03:38:58'),
(1204, 1005, 1120, 6060, NULL, NULL, 'Cash On Delivery', 'pending', '2025-02-25 03:42:29', '2025-02-25 03:42:29'),
(1205, 1006, 1114, 2460, NULL, NULL, 'Cash On Delivery', 'pending', '2025-02-25 03:48:39', '2025-02-25 03:48:39'),
(1206, 1007, 1099, 1260, NULL, NULL, 'Cash On Delivery', 'pending', '2025-02-25 03:51:06', '2025-02-25 03:51:06'),
(1207, 1008, 1096, 1260, NULL, NULL, 'Cash On Delivery', 'pending', '2025-02-25 03:52:13', '2025-02-25 03:52:13'),
(1208, 1009, 1121, 2460, NULL, NULL, 'Cash On Delivery', 'pending', '2025-02-25 03:54:40', '2025-02-25 03:54:40'),
(1209, 1010, 1122, 2460, NULL, NULL, 'Cash On Delivery', 'pending', '2025-02-25 03:55:34', '2025-02-25 03:55:34'),
(1210, 1011, 1120, 2460, NULL, NULL, 'Cash On Delivery', 'pending', '2025-02-25 04:12:31', '2025-02-25 04:12:31'),
(1211, 1012, 1120, 1260, NULL, NULL, 'Cash On Delivery', 'pending', '2025-02-25 04:15:56', '2025-02-25 04:15:56'),
(1212, 1013, 1120, 1260, NULL, NULL, 'Cash On Delivery', 'pending', '2025-02-25 04:16:44', '2025-02-25 04:16:44'),
(1213, 1014, 1120, 2460, NULL, NULL, 'Cash On Delivery', 'pending', '2025-02-25 04:30:59', '2025-02-25 04:30:59'),
(1214, 1015, 1120, 1260, NULL, NULL, 'Cash On Delivery', 'pending', '2025-02-25 04:46:57', '2025-02-25 04:46:57'),
(1215, 1016, 1120, 1260, NULL, NULL, 'Cash On Delivery', 'pending', '2025-02-25 04:47:30', '2025-02-25 04:47:30'),
(1216, 1017, 1120, 1260, NULL, NULL, 'Cash On Delivery', 'pending', '2025-02-25 04:48:43', '2025-02-25 04:48:43'),
(1217, 1018, 1120, 1260, NULL, NULL, 'Cash On Delivery', 'pending', '2025-02-25 04:50:43', '2025-02-25 04:50:43'),
(1218, 1019, 1123, 2460, NULL, NULL, 'Cash On Delivery', 'pending', '2025-02-25 04:53:19', '2025-02-25 04:53:19'),
(1219, 1020, 1123, 2460, NULL, NULL, 'Cash On Delivery', 'pending', '2025-02-25 04:54:00', '2025-02-25 04:54:00'),
(1220, 1021, 1120, 1260, NULL, NULL, 'Cash On Delivery', 'pending', '2025-02-25 04:56:05', '2025-02-25 04:56:05'),
(1221, 1022, 1123, 1260, NULL, NULL, 'Cash On Delivery', 'pending', '2025-02-25 04:58:26', '2025-02-25 04:58:26'),
(1222, 1023, 1123, 2460, NULL, NULL, 'Cash On Delivery', 'pending', '2025-02-25 05:01:20', '2025-02-25 05:01:20'),
(1223, 1024, 1123, 1260, NULL, NULL, 'Cash On Delivery', 'pending', '2025-02-25 05:19:26', '2025-02-25 05:19:26'),
(1224, 1025, 1123, 1260, NULL, NULL, 'Cash On Delivery', 'pending', '2025-02-25 05:22:49', '2025-02-25 05:22:49'),
(1225, 1027, 1123, 1260, NULL, NULL, 'Cash On Delivery', 'pending', '2025-02-25 05:33:39', '2025-02-25 05:33:39'),
(1226, 1028, 1123, 1260, NULL, NULL, 'Cash On Delivery', 'pending', '2025-02-25 05:40:23', '2025-02-25 05:40:23'),
(1227, 1029, 1120, 1260, NULL, NULL, 'Cash On Delivery', 'pending', '2025-02-25 05:48:09', '2025-02-25 05:48:09'),
(1228, 1030, 1108, 2460, NULL, NULL, 'Cash On Delivery', 'pending', '2025-02-25 05:49:01', '2025-02-25 05:49:01'),
(1229, 1031, 1101, 3660, NULL, NULL, 'Cash On Delivery', 'pending', '2025-02-25 10:20:01', '2025-02-25 10:20:01'),
(1230, 1032, 1101, 3760, NULL, NULL, 'Cash On Delivery', 'pending', '2025-02-25 10:21:35', '2025-02-25 10:21:35'),
(1231, 1033, 1101, 1320, NULL, NULL, 'Cash On Delivery', 'pending', '2025-02-25 10:23:51', '2025-02-25 10:23:51'),
(1232, 1034, 1124, 1260, NULL, NULL, 'Cash On Delivery', 'pending', '2025-02-25 10:25:07', '2025-02-25 10:25:07'),
(1233, 1035, 1124, 2520, NULL, NULL, 'Cash On Delivery', 'pending', '2025-02-25 10:25:54', '2025-02-25 10:25:54'),
(1234, 1036, 1124, 1320, NULL, NULL, 'Cash On Delivery', 'pending', '2025-02-25 10:26:22', '2025-02-25 10:26:22'),
(1235, 1037, 1114, 3660, NULL, NULL, 'Cash On Delivery', 'pending', '2025-02-25 11:23:46', '2025-02-25 11:23:46'),
(1236, 1038, 1114, 3660, NULL, NULL, 'Cash On Delivery', 'pending', '2025-02-25 11:28:32', '2025-02-25 11:28:32'),
(1237, 1039, 1125, 1260, NULL, NULL, 'Cash On Delivery', 'pending', '2025-02-25 12:20:41', '2025-02-25 12:20:41'),
(1238, 1040, 1125, 1260, NULL, NULL, 'Cash On Delivery', 'pending', '2025-02-25 12:22:33', '2025-02-25 12:22:33'),
(1239, 1041, 1110, 1260, NULL, NULL, 'Cash On Delivery', 'pending', '2025-02-25 12:25:35', '2025-02-25 12:25:35'),
(1240, 1042, 1110, 1260, NULL, NULL, 'Cash On Delivery', 'pending', '2025-02-25 12:27:07', '2025-02-25 12:27:07'),
(1241, 1043, 1126, 2460, NULL, NULL, 'Cash On Delivery', 'pending', '2025-02-25 12:27:54', '2025-02-25 12:27:54'),
(1242, 1044, 1110, 3660, NULL, NULL, 'Cash On Delivery', 'pending', '2025-02-25 12:36:07', '2025-02-25 12:36:07'),
(1243, 1045, 1125, 1260, NULL, NULL, 'Cash On Delivery', 'pending', '2025-02-25 12:40:04', '2025-02-25 12:40:04'),
(1244, 1046, 1105, 1260, NULL, NULL, 'Cash On Delivery', 'pending', '2025-02-26 03:13:54', '2025-02-26 03:13:54'),
(1245, 1047, 1120, 1260, NULL, NULL, 'Cash On Delivery', 'pending', '2025-02-26 03:25:18', '2025-02-26 03:25:18'),
(1246, 1048, 1127, 1260, NULL, NULL, 'Cash On Delivery', 'pending', '2025-02-26 04:01:11', '2025-02-26 04:01:11'),
(1247, 1050, 1127, 1260, NULL, NULL, 'Cash On Delivery', 'pending', '2025-02-26 04:03:38', '2025-02-26 04:03:38'),
(1248, 1051, 1127, 1260, NULL, NULL, 'Cash On Delivery', 'pending', '2025-02-26 04:11:17', '2025-02-26 04:11:17'),
(1249, 1052, 1127, 2460, NULL, NULL, 'Cash On Delivery', 'pending', '2025-02-26 04:11:47', '2025-02-26 04:11:47'),
(1250, 1053, 1127, 2460, NULL, NULL, 'Cash On Delivery', 'pending', '2025-02-26 04:13:04', '2025-02-26 04:13:04'),
(1251, 1054, 1127, 1260, NULL, NULL, 'Cash On Delivery', 'pending', '2025-02-26 04:13:49', '2025-02-26 04:13:49'),
(1252, 1055, 1127, 1260, NULL, NULL, 'Cash On Delivery', 'pending', '2025-02-26 04:17:42', '2025-02-26 04:17:42'),
(1253, 1056, 1101, 3920, NULL, NULL, 'Cash On Delivery', 'pending', '2025-02-26 04:20:06', '2025-02-26 04:20:06'),
(1254, 1057, 1128, 2460, NULL, NULL, 'Cash On Delivery', 'pending', '2025-02-26 04:20:49', '2025-02-26 04:20:49'),
(1255, 1058, 1101, 1260, NULL, NULL, 'Cash On Delivery', 'pending', '2025-02-26 04:20:51', '2025-02-26 04:20:51'),
(1256, 1059, 1101, 1260, NULL, NULL, 'Cash On Delivery', 'pending', '2025-02-26 04:21:50', '2025-02-26 04:21:50'),
(1257, 1060, 1127, 1260, NULL, NULL, 'Cash On Delivery', 'pending', '2025-02-26 05:04:03', '2025-02-26 05:04:03'),
(1258, 1061, 1127, 1160, NULL, NULL, 'Cash On Delivery', 'pending', '2025-02-26 06:39:59', '2025-02-26 06:39:59'),
(1259, 1062, 1127, 2260, NULL, NULL, 'Cash On Delivery', 'pending', '2025-02-26 06:45:42', '2025-02-26 06:45:42'),
(1260, 1063, 1127, 1160, NULL, NULL, 'Cash On Delivery', 'pending', '2025-02-26 06:47:58', '2025-02-26 06:47:58'),
(1261, 1064, 1127, 1160, NULL, NULL, 'Cash On Delivery', 'pending', '2025-02-26 07:12:16', '2025-02-26 07:12:16'),
(1262, 1065, 1127, 1160, NULL, NULL, 'Cash On Delivery', 'pending', '2025-02-26 07:15:11', '2025-02-26 07:15:11'),
(1263, 1066, 1127, 1160, NULL, NULL, 'Cash On Delivery', 'pending', '2025-02-26 07:17:11', '2025-02-26 07:17:11'),
(1264, 1067, 1129, 4860, NULL, NULL, 'Cash On Delivery', 'pending', '2025-02-26 07:17:33', '2025-02-26 07:17:33'),
(1265, 1068, 1127, 1160, NULL, NULL, 'Cash On Delivery', 'pending', '2025-02-26 07:18:01', '2025-02-26 07:18:01'),
(1266, 1069, 1127, 1160, NULL, NULL, 'Cash On Delivery', 'pending', '2025-02-26 07:18:26', '2025-02-26 07:18:26'),
(1267, 1070, 1127, 2260, NULL, NULL, 'Cash On Delivery', 'pending', '2025-02-26 07:19:58', '2025-02-26 07:19:58'),
(1268, 1071, 1127, 2260, NULL, NULL, 'Cash On Delivery', 'pending', '2025-02-26 07:20:20', '2025-02-26 07:20:20'),
(1270, 1073, 1127, 2260, NULL, NULL, 'Cash On Delivery', 'pending', '2025-02-26 07:24:51', '2025-02-26 07:24:51'),
(1289, 1092, 1115, 1420, NULL, NULL, 'Cash On Delivery', 'pending', '2025-02-27 10:29:19', '2025-02-27 10:29:19'),
(1290, 1093, 1114, 3960, NULL, NULL, 'Cash On Delivery', 'pending', '2025-02-27 10:30:03', '2025-02-27 10:30:03'),
(1305, 1108, 1101, 2470, NULL, NULL, 'Cash On Delivery', 'pending', '2025-03-10 04:18:01', '2025-03-10 04:18:01'),
(1306, 1109, 1101, 1050, NULL, NULL, 'Cash On Delivery', 'pending', '2025-03-10 07:42:21', '2025-03-10 07:42:21'),
(1308, 1111, 1110, 1970, NULL, NULL, 'Cash On Delivery', 'pending', '2025-03-10 09:50:30', '2025-03-10 09:50:30'),
(1309, 1112, 1127, 1970, NULL, NULL, 'Cash On Delivery', 'pending', '2025-03-10 09:53:25', '2025-03-10 09:53:25'),
(1312, 1115, 1132, 5920, NULL, NULL, 'Cash On Delivery', 'pending', '2025-03-11 08:02:39', '2025-03-11 08:02:39'),
(1314, 1117, 1127, 1270, NULL, NULL, 'Cash On Delivery', 'pending', '2025-03-13 09:42:36', '2025-03-13 09:42:36'),
(1316, 1119, 1099, 1270, NULL, NULL, 'Cash On Delivery', 'pending', '2025-06-22 06:53:37', '2025-06-22 06:53:37'),
(1317, 1120, 1099, 1040, NULL, NULL, 'Cash On Delivery', 'pending', '2025-06-22 06:54:04', '2025-06-22 06:54:04'),
(1318, 1121, 1134, 1020, NULL, NULL, 'Cash On Delivery', 'pending', '2025-07-22 14:13:21', '2025-07-22 14:13:21'),
(1319, 1122, 1135, 1040, NULL, NULL, 'Cash On Delivery', 'pending', '2025-10-13 09:08:53', '2025-10-13 09:08:53'),
(1320, 1123, 1136, 1040, NULL, NULL, 'Cash On Delivery', 'pending', '2025-11-14 09:37:07', '2025-11-14 09:37:07'),
(1323, 1126, 1136, 4670, NULL, NULL, 'Cash On Delivery', 'pending', '2025-11-30 08:57:06', '2025-11-30 08:57:06'),
(1324, 1127, 1136, 1220, NULL, NULL, 'Cash On Delivery', 'pending', '2025-12-01 08:11:22', '2025-12-01 08:11:22'),
(1325, 1128, 1138, 1220, NULL, NULL, 'Cash On Delivery', 'pending', '2025-12-03 01:24:13', '2025-12-03 01:24:13'),
(1326, 1129, 1139, 1220, NULL, NULL, 'Cash On Delivery', 'pending', '2025-12-07 18:55:49', '2025-12-07 18:55:49'),
(1327, 1130, 1127, 1220, NULL, NULL, 'Cash On Delivery', 'pending', '2025-12-10 08:24:57', '2025-12-10 08:24:57'),
(1328, 1131, 1127, 1220, NULL, NULL, 'Cash On Delivery', 'pending', '2025-12-10 08:29:01', '2025-12-10 08:29:01'),
(1329, 1132, 1136, 1220, NULL, NULL, 'Cash On Delivery', 'pending', '2025-12-17 06:26:46', '2025-12-17 06:26:46'),
(1330, 1133, 1138, 2370, NULL, NULL, 'Cash On Delivery', 'pending', '2025-12-26 13:19:40', '2025-12-26 13:19:40'),
(1331, 1134, 1138, 1220, NULL, NULL, 'Cash On Delivery', 'pending', '2026-01-01 09:05:01', '2026-01-01 09:05:01'),
(1332, 1135, 1136, 1220, NULL, NULL, 'Cash On Delivery', 'pending', '2026-01-01 11:04:15', '2026-01-01 11:04:15'),
(1333, 1136, 1141, 1180, NULL, NULL, 'Cash On Delivery', 'pending', '2026-01-06 05:58:07', '2026-01-06 05:58:07'),
(1334, 1137, 1138, 1220, NULL, NULL, 'Cash On Delivery', 'pending', '2026-03-03 13:05:09', '2026-03-03 13:05:09'),
(1335, 1138, 1146, 1180, NULL, NULL, 'Cash On Delivery', 'pending', '2026-04-28 05:48:20', '2026-04-28 05:48:20');

-- --------------------------------------------------------

--
-- Table structure for table `permissions`
--

CREATE TABLE `permissions` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `name` varchar(255) NOT NULL,
  `guard_name` varchar(255) NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `permissions`
--

INSERT INTO `permissions` (`id`, `name`, `guard_name`, `created_at`, `updated_at`) VALUES
(1, 'role-list', 'web', '2023-01-11 06:31:32', '2023-01-11 06:31:32'),
(2, 'role-create', 'web', '2023-01-11 06:31:33', '2023-01-11 06:31:33'),
(3, 'role-edit', 'web', '2023-01-11 06:31:34', '2023-01-11 06:31:34'),
(4, 'role-delete', 'web', '2023-01-11 06:31:34', '2023-01-11 06:31:34'),
(5, 'product-list', 'web', '2023-01-11 06:31:34', '2023-01-11 06:31:34'),
(6, 'product-create', 'web', '2023-01-11 06:31:35', '2023-01-11 06:31:35'),
(7, 'product-edit', 'web', '2023-01-11 06:31:35', '2023-01-11 06:31:35'),
(8, 'product-delete', 'web', '2023-01-11 06:31:35', '2023-01-11 06:31:35'),
(9, 'permission-list', 'web', NULL, NULL),
(10, 'permission-create', 'web', NULL, NULL),
(11, 'setting-delete', 'web', '2023-01-21 10:50:15', '2023-01-21 10:50:15'),
(12, 'setting-edit', 'web', '2023-01-21 10:50:35', '2023-01-21 10:50:35'),
(13, 'setting-create', 'web', '2023-01-21 10:50:50', '2023-01-21 10:50:50'),
(14, 'setting-list', 'web', '2023-01-21 10:51:01', '2023-01-21 10:51:01'),
(15, 'social-list', 'web', '2023-01-22 08:33:54', '2023-01-22 08:33:54'),
(16, 'social-create', 'web', '2023-01-22 08:34:07', '2023-01-22 08:34:07'),
(17, 'social-edit', 'web', '2023-01-22 08:34:17', '2023-01-22 08:34:17'),
(18, 'social-delete', 'web', '2023-01-22 08:34:25', '2023-01-22 08:34:25'),
(19, 'contact-list', 'web', '2023-01-22 10:25:01', '2023-01-22 10:25:01'),
(20, 'contact-create', 'web', '2023-01-22 10:25:16', '2023-01-22 10:28:19'),
(21, 'permission-edit', 'web', '2023-01-22 10:26:28', '2023-01-22 10:26:28'),
(22, 'permission-delete', 'web', '2023-01-22 10:26:39', '2023-01-22 10:26:39'),
(23, 'contact-edit', 'web', '2023-01-22 10:28:34', '2023-01-22 10:28:34'),
(24, 'contact-delete', 'web', '2023-01-22 10:28:45', '2023-01-22 10:28:45'),
(25, 'category-list', 'web', '2023-02-08 10:26:58', '2023-02-08 10:26:58'),
(26, 'category-create', 'web', '2023-02-08 10:27:19', '2023-02-08 10:27:19'),
(27, 'category-edit', 'web', '2023-02-08 10:27:28', '2023-02-08 10:27:28'),
(28, 'category-delete', 'web', '2023-02-08 10:27:38', '2023-02-08 10:27:38'),
(29, 'attribute-list', 'web', '2023-02-09 02:54:47', '2023-02-09 02:54:47'),
(30, 'attribute-create', 'web', '2023-02-09 02:55:02', '2023-02-09 02:55:02'),
(31, 'attribute-edit', 'web', '2023-02-09 02:55:14', '2023-02-09 02:55:14'),
(32, 'attribute-delete', 'web', '2023-02-09 02:55:23', '2023-02-09 02:55:23'),
(33, 'banner-category-list', 'web', '2023-02-21 03:00:08', '2023-02-21 03:00:08'),
(34, 'banner-category-create', 'web', '2023-02-21 03:00:34', '2023-02-21 03:00:34'),
(35, 'banner-category-edit', 'web', '2023-02-21 03:00:45', '2023-02-21 03:00:45'),
(36, 'banner-category-delete', 'web', '2023-02-21 03:00:53', '2023-02-21 03:00:53'),
(37, 'banner-list', 'web', '2023-02-21 03:51:27', '2023-02-21 03:51:27'),
(38, 'banner-create', 'web', '2023-02-21 03:51:50', '2023-02-21 03:51:50'),
(39, 'banner-edit', 'web', '2023-02-21 03:52:18', '2023-02-21 03:52:18'),
(40, 'banner-delete', 'web', '2023-02-21 03:52:32', '2023-02-21 03:52:32'),
(41, 'page-list', 'web', '2023-02-24 20:42:52', '2023-02-24 20:42:52'),
(42, 'page-create', 'web', '2023-02-24 20:43:01', '2023-02-24 20:43:01'),
(43, 'page-edit', 'web', '2023-02-24 20:43:08', '2023-02-24 20:43:08'),
(44, 'page-delete', 'web', '2023-02-24 20:43:15', '2023-02-24 20:43:15'),
(49, 'shipping-list', 'web', '2023-08-04 08:46:28', '2023-08-04 08:46:28'),
(50, 'shipping-create', 'web', '2023-08-04 08:47:09', '2023-08-04 08:47:09'),
(51, 'shipping-edit', 'web', '2023-08-04 08:47:23', '2023-08-04 08:47:23'),
(52, 'shipping-delete', 'web', '2023-08-04 08:47:34', '2023-08-04 08:47:34'),
(53, 'color-list', 'web', '2023-08-15 07:48:52', '2023-08-15 07:48:52'),
(54, 'color-create', 'web', '2023-08-15 07:49:01', '2023-08-15 07:49:01'),
(55, 'color-edit', 'web', '2023-08-15 07:49:12', '2023-08-15 07:49:12'),
(56, 'color-delete', 'web', '2023-08-15 07:49:20', '2023-08-15 07:49:20'),
(57, 'size-list', 'web', '2023-08-15 07:49:28', '2023-08-15 07:49:28'),
(58, 'size-create', 'web', '2023-08-15 07:49:40', '2023-08-15 07:49:40'),
(59, 'size-edit', 'web', '2023-08-15 07:49:50', '2023-08-15 07:49:50'),
(60, 'size-delete', 'web', '2023-08-15 07:49:59', '2023-08-15 07:49:59'),
(61, 'user-list', 'web', '2024-01-21 09:26:26', '2024-01-21 09:26:26'),
(62, 'user-create', 'web', '2024-01-21 09:26:39', '2024-01-21 09:26:39'),
(63, 'user-edit', 'web', '2024-01-21 09:26:51', '2024-01-21 09:26:51'),
(64, 'user-delete', 'web', '2024-01-21 09:27:00', '2024-01-21 09:27:00'),
(65, 'concern-list', 'web', '2024-09-12 04:42:43', '2024-09-12 04:42:43'),
(66, 'concern-create', 'web', '2024-09-12 04:42:59', '2024-09-12 04:42:59'),
(67, 'concern-edit', 'web', '2024-09-12 04:43:10', '2024-09-12 04:43:10'),
(68, 'concern-delete', 'web', '2024-09-12 04:43:20', '2024-09-12 04:43:20'),
(69, 'couponcode-list', 'web', '2024-09-22 11:33:50', '2024-09-22 11:33:50'),
(70, 'couponcode-create', 'web', '2024-09-22 11:34:02', '2024-09-22 11:34:02'),
(71, 'couponcode-edit', 'web', '2024-09-22 11:34:39', '2024-09-22 11:34:39'),
(72, 'couponcode-delete', 'web', '2024-09-22 11:34:48', '2024-09-22 11:34:48'),
(73, 'offercategory-list', 'web', '2024-10-03 04:51:41', '2024-10-03 04:51:41'),
(74, 'offercategory-create', 'web', '2024-10-03 04:51:54', '2024-10-03 04:51:54'),
(75, 'offercategory-edit', 'web', '2024-10-03 04:52:02', '2024-10-03 04:52:02'),
(76, 'offercategory-delete', 'web', '2024-10-03 04:52:11', '2024-10-03 04:52:11'),
(77, 'about-edit', 'web', '2024-10-08 04:26:23', '2024-10-08 04:26:23'),
(78, 'magazine-list', 'web', '2024-10-08 04:49:33', '2024-10-08 04:49:33'),
(79, 'magazine-create', 'web', '2024-10-08 04:50:05', '2024-10-08 04:50:05'),
(80, 'magazine-edit', 'web', '2024-10-08 04:50:16', '2024-10-08 04:50:16'),
(81, 'magazine-delete', 'web', '2024-10-08 04:50:27', '2024-10-08 04:50:27'),
(82, 'outlet-list', 'web', '2024-10-08 04:50:50', '2024-10-08 04:50:50'),
(83, 'outlet-create', 'web', '2024-10-08 04:50:59', '2024-10-08 04:50:59'),
(84, 'outlet-edit', 'web', '2024-10-08 04:51:08', '2024-10-08 04:51:08'),
(85, 'outlet-delete', 'web', '2024-10-08 04:51:16', '2024-10-08 04:51:16'),
(86, 'review-list', 'web', '2024-10-09 09:22:05', '2024-10-09 09:22:05'),
(87, 'review-create', 'web', '2024-10-09 09:22:23', '2024-10-09 09:22:23'),
(88, 'review-edit', 'web', '2024-10-09 09:22:33', '2024-10-09 09:22:33'),
(89, 'review-delete', 'web', '2024-10-09 09:22:42', '2024-10-09 09:22:42'),
(90, 'question-list', 'web', '2024-10-09 11:38:34', '2024-10-09 11:38:34'),
(91, 'question-create', 'web', '2024-10-09 11:38:52', '2024-10-09 11:38:52'),
(92, 'question-edit', 'web', '2024-10-09 11:39:02', '2024-10-09 11:39:02'),
(93, 'question-delete', 'web', '2024-10-09 11:39:12', '2024-10-09 11:39:12');

-- --------------------------------------------------------

--
-- Table structure for table `personal_access_tokens`
--

CREATE TABLE `personal_access_tokens` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `tokenable_type` varchar(255) NOT NULL,
  `tokenable_id` bigint(20) UNSIGNED NOT NULL,
  `name` varchar(255) NOT NULL,
  `token` varchar(64) NOT NULL,
  `abilities` text DEFAULT NULL,
  `last_used_at` timestamp NULL DEFAULT NULL,
  `expires_at` timestamp NULL DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `productcolors`
--

CREATE TABLE `productcolors` (
  `id` int(10) UNSIGNED NOT NULL,
  `product_id` int(11) NOT NULL,
  `color_id` int(11) NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `productcolors`
--

INSERT INTO `productcolors` (`id`, `product_id`, `color_id`, `created_at`, `updated_at`) VALUES
(1, 105, 1, '2023-08-17 17:29:32', '2023-08-17 17:29:32'),
(2, 105, 2, '2023-08-17 17:29:32', '2023-08-17 17:29:32'),
(3, 106, 1, '2023-09-09 07:26:45', '2023-09-09 07:26:45'),
(4, 106, 2, '2023-09-09 07:26:45', '2023-09-09 07:26:45'),
(5, 106, 3, '2023-09-09 07:26:45', '2023-09-09 07:26:45'),
(6, 1, 1, '2023-09-12 11:36:01', '2023-09-12 11:36:01'),
(7, 1, 2, '2023-09-12 11:36:01', '2023-09-12 11:36:01'),
(8, 108, 2, '2023-09-28 04:08:40', '2023-09-28 04:08:40'),
(9, 108, 3, '2023-09-28 04:08:40', '2023-09-28 04:08:40'),
(10, 108, 4, '2023-09-28 04:08:40', '2023-09-28 04:08:40'),
(11, 109, 1, '2023-09-29 07:19:22', '2023-09-29 07:19:22'),
(12, 109, 5, '2023-09-29 07:19:22', '2023-09-29 07:19:22'),
(13, 110, 3, '2023-10-01 09:00:38', '2023-10-01 09:00:38'),
(14, 110, 4, '2023-10-01 09:00:38', '2023-10-01 09:00:38'),
(15, 112, 7, '2023-10-01 23:07:04', '2023-10-01 23:07:04'),
(24, 72, 1, '2023-10-03 07:11:53', '2023-10-03 07:11:53'),
(25, 72, 2, '2023-10-03 07:11:53', '2023-10-03 07:11:53'),
(26, 72, 3, '2023-10-03 07:11:53', '2023-10-03 07:11:53'),
(27, 72, 4, '2023-10-03 07:11:53', '2023-10-03 07:11:53'),
(28, 72, 5, '2023-10-03 07:11:53', '2023-10-03 07:11:53'),
(29, 66, 4, '2023-10-03 07:25:28', '2023-10-03 07:25:28'),
(30, 117, 2, '2023-10-03 22:15:40', '2023-10-03 22:15:40'),
(31, 117, 3, '2023-10-03 22:15:40', '2023-10-03 22:15:40'),
(32, 117, 4, '2023-10-03 22:15:40', '2023-10-03 22:15:40'),
(33, 119, 7, '2023-10-04 00:48:11', '2023-10-04 00:48:11'),
(36, 124, 3, '2023-10-04 01:01:52', '2023-10-04 01:01:52'),
(37, 124, 4, '2023-10-04 01:01:52', '2023-10-04 01:01:52'),
(39, 132, 3, '2023-10-04 21:06:45', '2023-10-04 21:06:45'),
(40, 132, 4, '2023-10-04 21:06:45', '2023-10-04 21:06:45'),
(41, 134, 5, '2023-10-04 22:50:36', '2023-10-04 22:50:36'),
(42, 137, 3, '2023-10-05 05:11:39', '2023-10-05 05:11:39'),
(43, 138, 5, '2023-10-05 05:12:31', '2023-10-05 05:12:31'),
(44, 139, 2, '2023-10-05 05:23:09', '2023-10-05 05:23:09'),
(45, 141, 4, '2023-10-05 05:32:30', '2023-10-05 05:32:30'),
(46, 142, 5, '2023-10-05 05:53:18', '2023-10-05 05:53:18'),
(47, 143, 5, '2023-10-05 05:57:13', '2023-10-05 05:57:13'),
(48, 144, 1, '2023-10-05 06:10:45', '2023-10-05 06:10:45'),
(49, 144, 2, '2023-10-05 06:10:45', '2023-10-05 06:10:45'),
(50, 145, 1, '2023-10-05 06:14:15', '2023-10-05 06:14:15'),
(51, 145, 2, '2023-10-05 06:14:15', '2023-10-05 06:14:15'),
(52, 146, 5, '2023-10-05 06:50:12', '2023-10-05 06:50:12'),
(53, 146, 9, '2023-10-05 06:50:12', '2023-10-05 06:50:12'),
(54, 147, 3, '2023-10-05 07:23:33', '2023-10-05 07:23:33'),
(55, 147, 5, '2023-10-05 07:23:33', '2023-10-05 07:23:33'),
(56, 147, 7, '2023-10-05 07:23:33', '2023-10-05 07:23:33'),
(57, 147, 11, '2023-10-05 07:23:33', '2023-10-05 07:23:33'),
(58, 147, 13, '2023-10-05 07:23:33', '2023-10-05 07:23:33'),
(60, 150, 5, '2023-10-06 03:59:34', '2023-10-06 03:59:34'),
(61, 151, 5, '2023-10-06 04:07:58', '2023-10-06 04:07:58'),
(62, 152, 9, '2023-10-06 04:21:34', '2023-10-06 04:21:34'),
(69, 161, 3, '2023-10-08 08:39:06', '2023-10-08 08:39:06'),
(70, 161, 10, '2023-10-08 08:39:06', '2023-10-08 08:39:06'),
(71, 163, 2, '2023-10-12 06:31:57', '2023-10-12 06:31:57'),
(72, 163, 14, '2023-10-12 06:31:57', '2023-10-12 06:31:57'),
(73, 168, 3, '2023-10-12 08:00:49', '2023-10-12 08:00:49'),
(74, 168, 4, '2023-10-12 08:00:49', '2023-10-12 08:00:49'),
(75, 169, 1, '2023-10-12 08:26:09', '2023-10-12 08:26:09'),
(76, 169, 4, '2023-10-12 08:26:09', '2023-10-12 08:26:09'),
(77, 169, 8, '2023-10-12 08:26:09', '2023-10-12 08:26:09'),
(78, 172, 3, '2023-10-13 08:01:54', '2023-10-13 08:01:54'),
(79, 172, 4, '2023-10-13 08:01:54', '2023-10-13 08:01:54'),
(83, 179, 5, '2023-10-20 03:06:43', '2023-10-20 03:06:43'),
(84, 179, 14, '2023-10-20 03:06:43', '2023-10-20 03:06:43'),
(85, 181, 3, '2023-10-21 00:19:21', '2023-10-21 00:19:21'),
(86, 181, 4, '2023-10-21 00:19:21', '2023-10-21 00:19:21'),
(87, 181, 5, '2023-10-21 00:19:21', '2023-10-21 00:19:21'),
(88, 181, 7, '2023-10-21 00:19:21', '2023-10-21 00:19:21'),
(92, 183, 2, '2023-10-22 06:36:15', '2023-10-22 06:36:15'),
(93, 183, 3, '2023-10-22 06:36:15', '2023-10-22 06:36:15'),
(94, 183, 4, '2023-10-22 06:36:15', '2023-10-22 06:36:15'),
(95, 183, 14, '2023-10-22 06:36:15', '2023-10-22 06:36:15'),
(96, 184, 1, '2023-10-22 07:18:10', '2023-10-22 07:18:10'),
(97, 184, 2, '2023-10-22 07:18:10', '2023-10-22 07:18:10'),
(98, 184, 3, '2023-10-22 07:18:10', '2023-10-22 07:18:10'),
(99, 184, 4, '2023-10-22 07:18:10', '2023-10-22 07:18:10'),
(100, 184, 5, '2023-10-22 07:18:10', '2023-10-22 07:18:10'),
(104, 191, 9, '2023-10-25 05:07:59', '2023-10-25 05:07:59'),
(105, 191, 14, '2023-10-25 05:07:59', '2023-10-25 05:07:59'),
(111, 197, 3, '2023-11-01 05:06:38', '2023-11-01 05:06:38'),
(112, 197, 5, '2023-11-01 05:06:38', '2023-11-01 05:06:38'),
(113, 199, 5, '2023-11-06 06:45:04', '2023-11-06 06:45:04'),
(114, 202, 3, '2023-11-06 07:25:29', '2023-11-06 07:25:29'),
(115, 202, 4, '2023-11-06 07:25:29', '2023-11-06 07:25:29'),
(116, 202, 7, '2023-11-06 07:25:29', '2023-11-06 07:25:29'),
(117, 202, 8, '2023-11-06 07:25:29', '2023-11-06 07:25:29'),
(126, 215, 17, '2023-12-18 23:08:20', '2023-12-18 23:08:20'),
(139, 53, 5, '2024-02-27 22:33:39', '2024-02-27 22:33:39'),
(140, 53, 7, '2024-02-27 22:33:39', '2024-02-27 22:33:39'),
(141, 80, 18, '2025-02-05 04:37:18', '2025-02-05 04:37:18'),
(142, 80, 19, '2025-02-05 04:37:18', '2025-02-05 04:37:18'),
(143, 80, 20, '2025-02-05 04:37:18', '2025-02-05 04:37:18'),
(144, 81, 18, '2025-02-05 04:38:56', '2025-02-05 04:38:56'),
(145, 81, 19, '2025-02-05 04:38:56', '2025-02-05 04:38:56'),
(146, 81, 20, '2025-02-05 04:38:56', '2025-02-05 04:38:56'),
(147, 82, 18, '2025-02-05 04:39:41', '2025-02-05 04:39:41'),
(148, 82, 19, '2025-02-05 04:39:41', '2025-02-05 04:39:41'),
(149, 82, 20, '2025-02-05 04:39:41', '2025-02-05 04:39:41'),
(150, 83, 18, '2025-02-05 04:40:24', '2025-02-05 04:40:24'),
(151, 83, 19, '2025-02-05 04:40:24', '2025-02-05 04:40:24'),
(152, 83, 20, '2025-02-05 04:40:24', '2025-02-05 04:40:24'),
(153, 84, 18, '2025-02-05 04:41:05', '2025-02-05 04:41:05'),
(154, 84, 19, '2025-02-05 04:41:05', '2025-02-05 04:41:05'),
(155, 84, 20, '2025-02-05 04:41:05', '2025-02-05 04:41:05'),
(156, 85, 18, '2025-02-05 04:41:12', '2025-02-05 04:41:12'),
(157, 85, 19, '2025-02-05 04:41:12', '2025-02-05 04:41:12'),
(158, 85, 20, '2025-02-05 04:41:12', '2025-02-05 04:41:12'),
(159, 86, 18, '2025-02-05 04:42:17', '2025-02-05 04:42:17'),
(160, 86, 19, '2025-02-05 04:42:17', '2025-02-05 04:42:17'),
(161, 86, 20, '2025-02-05 04:42:17', '2025-02-05 04:42:17'),
(162, 87, 18, '2025-02-05 04:42:58', '2025-02-05 04:42:58'),
(163, 87, 19, '2025-02-05 04:42:58', '2025-02-05 04:42:58'),
(164, 87, 20, '2025-02-05 04:42:58', '2025-02-05 04:42:58'),
(165, 88, 18, '2025-02-05 04:43:53', '2025-02-05 04:43:53'),
(166, 88, 19, '2025-02-05 04:43:53', '2025-02-05 04:43:53'),
(167, 88, 20, '2025-02-05 04:43:53', '2025-02-05 04:43:53'),
(168, 89, 18, '2025-02-05 04:44:35', '2025-02-05 04:44:35'),
(169, 89, 19, '2025-02-05 04:44:35', '2025-02-05 04:44:35'),
(170, 89, 20, '2025-02-05 04:44:35', '2025-02-05 04:44:35'),
(171, 90, 18, '2025-02-05 04:44:55', '2025-02-05 04:44:55'),
(172, 90, 19, '2025-02-05 04:44:55', '2025-02-05 04:44:55'),
(173, 90, 20, '2025-02-05 04:44:55', '2025-02-05 04:44:55'),
(174, 91, 18, '2025-02-05 04:45:19', '2025-02-05 04:45:19'),
(175, 91, 19, '2025-02-05 04:45:19', '2025-02-05 04:45:19'),
(176, 91, 20, '2025-02-05 04:45:19', '2025-02-05 04:45:19'),
(177, 92, 18, '2025-02-05 04:49:00', '2025-02-05 04:49:00'),
(178, 92, 19, '2025-02-05 04:49:00', '2025-02-05 04:49:00'),
(179, 92, 20, '2025-02-05 04:49:00', '2025-02-05 04:49:00'),
(180, 93, 18, '2025-02-06 08:52:27', '2025-02-06 08:52:27'),
(181, 93, 19, '2025-02-06 08:52:27', '2025-02-06 08:52:27'),
(182, 93, 20, '2025-02-06 08:52:27', '2025-02-06 08:52:27'),
(183, 94, 18, '2025-02-06 08:54:08', '2025-02-06 08:54:08'),
(184, 94, 19, '2025-02-06 08:54:08', '2025-02-06 08:54:08'),
(185, 94, 20, '2025-02-06 08:54:08', '2025-02-06 08:54:08'),
(186, 95, 18, '2025-02-06 08:56:00', '2025-02-06 08:56:00'),
(187, 95, 19, '2025-02-06 08:56:00', '2025-02-06 08:56:00'),
(188, 95, 20, '2025-02-06 08:56:00', '2025-02-06 08:56:00'),
(189, 96, 18, '2025-02-06 09:28:29', '2025-02-06 09:28:29'),
(190, 96, 19, '2025-02-06 09:28:29', '2025-02-06 09:28:29'),
(191, 96, 20, '2025-02-06 09:28:29', '2025-02-06 09:28:29');

-- --------------------------------------------------------

--
-- Table structure for table `productimages`
--

CREATE TABLE `productimages` (
  `id` int(10) UNSIGNED NOT NULL,
  `image` varchar(255) NOT NULL,
  `product_id` int(11) NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `productimages`
--

INSERT INTO `productimages` (`id`, `image`, `product_id`, `created_at`, `updated_at`) VALUES
(1, 'public/uploads/product/1705468169-614brc0tunl.jpg', 4, '2024-01-17 05:09:29', '2024-01-17 05:09:29'),
(2, 'public/uploads/product/1705468195-614brc0tunl.jpg', 5, '2024-01-17 05:09:55', '2024-01-17 05:09:55'),
(3, 'public/uploads/product/1705472668-copy-of-fashion.png', 6, '2024-01-17 06:24:28', '2024-01-17 06:24:28'),
(4, 'public/uploads/product/1705472668-23.jpg', 6, '2024-01-17 06:24:28', '2024-01-17 06:24:28'),
(5, 'public/uploads/product/1705472668-22.jpg', 6, '2024-01-17 06:24:28', '2024-01-17 06:24:28'),
(6, 'public/uploads/product/1705472668-24.jpg', 6, '2024-01-17 06:24:28', '2024-01-17 06:24:28'),
(7, 'public/uploads/product/1705672359-copy-of-fashion.png', 7, '2024-01-19 13:52:39', '2024-01-19 13:52:39'),
(8, 'public/uploads/product/1705672359-22.jpg', 7, '2024-01-19 13:52:39', '2024-01-19 13:52:39'),
(9, 'public/uploads/product/1705672359-23.jpg', 7, '2024-01-19 13:52:39', '2024-01-19 13:52:39'),
(10, 'public/uploads/product/1705672359-24.jpg', 7, '2024-01-19 13:52:39', '2024-01-19 13:52:39'),
(11, 'public/uploads/product/1705693810--original-imagw6s7uwzcps8n.webp', 8, '2024-01-19 19:50:10', '2024-01-19 19:50:10'),
(12, 'public/uploads/product/1705693810-3-225-papaya-soap-morvin-india-original-imagwfazqvhwdzvy.webp', 8, '2024-01-19 19:50:10', '2024-01-19 19:50:10'),
(13, 'public/uploads/product/1705693810-6-450-papaya-whitening-soap-with-kojic-acid-and-shea-butter-original-imagvmfyhvzxwdyd.webp', 8, '2024-01-19 19:50:10', '2024-01-19 19:50:10'),
(14, 'public/uploads/product/1705693810-4-300-soap-for-radience-glow-skin-with-kojic-acid-shea-butter-original-imagvnqexhdhq23t.webp', 8, '2024-01-19 19:50:10', '2024-01-19 19:50:10'),
(15, 'public/uploads/product/1705694100-image-1703884740201.100-face-wash-joy-original-imag3gjstjmy2jvn.webp', 9, '2024-01-19 19:55:00', '2024-01-19 19:55:00'),
(16, 'public/uploads/product/1705694100-200-skin-fruits-spots-tan-clear-papaya-face-wash-pack-of-2-original-imagm8zzfeafhbzh.webp', 9, '2024-01-19 19:55:00', '2024-01-19 19:55:00'),
(17, 'public/uploads/product/1705694100-200-skin-fruits-spots-tan-clear-papaya-face-wash-pack-of-2-original-imagm8zzrwtfsxzg.webp', 9, '2024-01-19 19:55:00', '2024-01-19 19:55:00'),
(18, 'public/uploads/product/1705694100-skin-fruits-spots-tan-clear-papaya-gel-face-wash-joy-original-imagy6mjth8nefty.webp', 9, '2024-01-19 19:55:00', '2024-01-19 19:55:00'),
(19, 'public/uploads/product/1705694415-image-1703886164866.foldable-mini-tripod-selfie.png', 10, '2024-01-19 20:00:15', '2024-01-19 20:00:15'),
(20, 'public/uploads/product/1705694415-200-skin-fruits-spots-tan-clear-papaya-face-wash-pack-of-2-original-imagm8zzrwtfsxzg.webp', 10, '2024-01-19 20:00:15', '2024-01-19 20:00:15'),
(21, 'public/uploads/product/1705694415-image-1703884740201.100-face-wash-joy-original-imag3gjstjmy2jvn.webp', 10, '2024-01-19 20:00:15', '2024-01-19 20:00:15'),
(22, 'public/uploads/product/1705694415--original-imagw6s7uwzcps8n.webp', 10, '2024-01-19 20:00:15', '2024-01-19 20:00:15'),
(23, 'public/uploads/product/1705694415-200-skin-fruits-spots-tan-clear-papaya-face-wash-pack-of-2-original-imagm8zzfeafhbzh.webp', 10, '2024-01-19 20:00:15', '2024-01-19 20:00:15'),
(24, 'public/uploads/product/1705694531-image-1703877123360.81n6gnja5ol._sx679_.jpg', 11, '2024-01-19 20:02:11', '2024-01-19 20:02:11'),
(25, 'public/uploads/product/1705694638-image-1703880834486.505f9f11d1c89be8fc0795d13dca4316-1024x1024.jpg', 12, '2024-01-19 20:03:58', '2024-01-19 20:03:58'),
(26, 'public/uploads/product/1705694720-image-1703880369570.s8dfb13f0450d44449266c3674e95b0f1e.jpg_750x750.jpg_.webp', 13, '2024-01-19 20:05:20', '2024-01-19 20:05:20'),
(27, 'public/uploads/product/1705694802-image-1703878470921.1b4efdeb9053eee677e2da786f627ab1.jpg_750x750.jpg_.webp', 14, '2024-01-19 20:06:42', '2024-01-19 20:06:42'),
(28, 'public/uploads/product/1705694859-image-1703879515232.whatsapp-image-2023-12-30-at-1.40.22-am-(1).jpeg', 15, '2024-01-19 20:07:39', '2024-01-19 20:07:39'),
(29, 'public/uploads/product/1705694915-image-1703878045464.83ca98e3-4975-484f-907b-f12e94f108dd.jpeg', 16, '2024-01-19 20:08:35', '2024-01-19 20:08:35'),
(30, 'public/uploads/product/1705694988-image-1703877470092.353788540_116427384811705_5358721173008581953_n.jpg', 17, '2024-01-19 20:09:48', '2024-01-19 20:09:48'),
(31, 'public/uploads/product/1705695088-image-1703878756952.c05f43cee2bf2e6b8c334c6516cdb149.jpg', 18, '2024-01-19 20:11:28', '2024-01-19 20:11:28'),
(32, 'public/uploads/product/1705695263-image-1703879253408.whatsapp-image-2023-12-30-at-1.40.21-am-(1).jpeg', 19, '2024-01-19 20:14:23', '2024-01-19 20:14:23'),
(33, 'public/uploads/product/1705695383-copy-of-fashion.png', 20, '2024-01-19 20:16:23', '2024-01-19 20:16:23'),
(34, 'public/uploads/product/1705695383-24.jpg', 20, '2024-01-19 20:16:23', '2024-01-19 20:16:23'),
(35, 'public/uploads/product/1705695383-23.jpg', 20, '2024-01-19 20:16:23', '2024-01-19 20:16:23'),
(36, 'public/uploads/product/1705695383-26.jpg', 20, '2024-01-19 20:16:23', '2024-01-19 20:16:23'),
(37, 'public/uploads/product/1705695616-copy-of-fashion.png', 21, '2024-01-19 20:20:16', '2024-01-19 20:20:16'),
(38, 'public/uploads/product/1705695616-24.jpg', 21, '2024-01-19 20:20:16', '2024-01-19 20:20:16'),
(39, 'public/uploads/product/1705695616-22.jpg', 21, '2024-01-19 20:20:16', '2024-01-19 20:20:16'),
(40, 'public/uploads/product/1705807417-png-transparent-line-art-drawing-our-vision-text-hand-logo-thumbnail-removebg-preview.png', 22, '2024-01-21 03:23:37', '2024-01-21 03:23:37'),
(41, 'public/uploads/product/1706044890-copy-of-fashion.png', 23, '2024-01-23 21:21:30', '2024-01-23 21:21:30'),
(42, 'public/uploads/product/1706044890-24.jpg', 23, '2024-01-23 21:21:30', '2024-01-23 21:21:30'),
(43, 'public/uploads/product/1706044890-22.jpg', 23, '2024-01-23 21:21:30', '2024-01-23 21:21:30'),
(44, 'public/uploads/product/1706044890-23.jpg', 23, '2024-01-23 21:21:30', '2024-01-23 21:21:30'),
(45, 'public/uploads/product/1706045171-copy-of-fashion.png', 24, '2024-01-23 21:26:11', '2024-01-23 21:26:11'),
(46, 'public/uploads/product/1706045171-22.jpg', 24, '2024-01-23 21:26:11', '2024-01-23 21:26:11'),
(47, 'public/uploads/product/1706045171-24.jpg', 24, '2024-01-23 21:26:11', '2024-01-23 21:26:11'),
(48, 'public/uploads/product/1706127605-1705694638-image-1703880834486.505f9f11d1c89be8fc0795d13dca4316-1024x1024.jpg', 25, '2024-01-24 20:20:05', '2024-01-24 20:20:05'),
(49, 'public/uploads/product/1706297579-transparent-hook-with-nut-ht-bazar-9.jpg', 26, '2024-01-26 19:32:59', '2024-01-26 19:32:59'),
(50, 'public/uploads/product/1706297579-transparent-hook-with-nut-ht-bazar-13.jpg', 26, '2024-01-26 19:32:59', '2024-01-26 19:32:59'),
(51, 'public/uploads/product/1706297579-transparent-hook-with-nut-ht-bazar-7.webp', 26, '2024-01-26 19:32:59', '2024-01-26 19:32:59'),
(52, 'public/uploads/product/1706297579-transparent-hook-with-nut-ht-bazar-16.jpg', 26, '2024-01-26 19:32:59', '2024-01-26 19:32:59'),
(53, 'public/uploads/product/1706297707-transparent-hook-with-nut-ht-bazar-7.webp', 27, '2024-01-26 19:35:07', '2024-01-26 19:35:07'),
(54, 'public/uploads/product/1706297707-transparent-hook-with-nut-ht-bazar-9.jpg', 27, '2024-01-26 19:35:07', '2024-01-26 19:35:07'),
(55, 'public/uploads/product/1706297707-transparent-hook-with-nut-ht-bazar-17.webp', 27, '2024-01-26 19:35:07', '2024-01-26 19:35:07'),
(56, 'public/uploads/product/1706297707-transparent-hook-with-nut-ht-bazar-9.jpg', 27, '2024-01-26 19:35:07', '2024-01-26 19:35:07'),
(57, 'public/uploads/product/1706297794-transparent-hook-with-nut-ht-bazar-15.webp', 28, '2024-01-26 19:36:34', '2024-01-26 19:36:34'),
(58, 'public/uploads/product/1706297794-transparent-hook-with-nut-ht-bazar-13.jpg', 28, '2024-01-26 19:36:34', '2024-01-26 19:36:34'),
(59, 'public/uploads/product/1706297794-transparent-hook-with-nut-ht-bazar-9.jpg', 28, '2024-01-26 19:36:34', '2024-01-26 19:36:34'),
(60, 'public/uploads/product/1706297794-transparent-hook-with-nut-ht-bazar-12.jpg', 28, '2024-01-26 19:36:34', '2024-01-26 19:36:34'),
(61, 'public/uploads/product/1706297794-transparent-hook-with-nut-ht-bazar-8.webp', 28, '2024-01-26 19:36:34', '2024-01-26 19:36:34'),
(62, 'public/uploads/product/1706300832-product_1671301676_1934.jpg', 29, '2024-01-26 20:27:12', '2024-01-26 20:27:12'),
(63, 'public/uploads/product/1706300832-351120739_289053053475007_8518870944709118243_n.jpg', 29, '2024-01-26 20:27:12', '2024-01-26 20:27:12'),
(64, 'public/uploads/product/1706300832-product_1671301676_1394.jpg', 29, '2024-01-26 20:27:12', '2024-01-26 20:27:12'),
(65, 'public/uploads/product/1706300832-product_1674973324_7672.jpg', 29, '2024-01-26 20:27:12', '2024-01-26 20:27:12'),
(66, 'public/uploads/product/1706300924-409358381_374919514899195_382065520323544570_n-800x800.jpg', 30, '2024-01-26 20:28:44', '2024-01-26 20:28:44'),
(67, 'public/uploads/product/1706300924-351120739_289053053475007_8518870944709118243_n.jpg', 30, '2024-01-26 20:28:44', '2024-01-26 20:28:44'),
(68, 'public/uploads/product/1706301209-313077962_680522543417805_4902651782770648734_n-800x800.jpg', 31, '2024-01-26 20:33:29', '2024-01-26 20:33:29'),
(72, 'public/uploads/product/1708236100-capture.png', 32, '2024-02-18 06:01:40', '2024-02-18 06:01:40'),
(73, 'public/uploads/product/1708236340-capture.png', 33, '2024-02-18 06:05:40', '2024-02-18 06:05:40'),
(74, 'public/uploads/product/1708236522-screenshot_1.png', 34, '2024-02-18 06:08:42', '2024-02-18 06:08:42'),
(75, 'public/uploads/product/1708236652-screenshot_2.png', 35, '2024-02-18 06:10:52', '2024-02-18 06:10:52'),
(76, 'public/uploads/product/1708236760-2-in-1-mini-hotpot-electric-contact-grill-multifunctional-small-hotpot-mini-electric.png', 36, '2024-02-18 06:12:40', '2024-02-18 06:12:40'),
(77, 'public/uploads/product/1708578760-1.jpg', 37, '2024-02-22 05:12:40', '2024-02-22 05:12:40'),
(78, 'public/uploads/product/1708578760-3.jpg', 37, '2024-02-22 05:12:40', '2024-02-22 05:12:40'),
(79, 'public/uploads/product/1708578760-2.jpg', 37, '2024-02-22 05:12:40', '2024-02-22 05:12:40'),
(80, 'public/uploads/product/1708578760-4.jpg', 37, '2024-02-22 05:12:40', '2024-02-22 05:12:40'),
(81, 'public/uploads/product/1708578987-6.jpg', 38, '2024-02-22 05:16:27', '2024-02-22 05:16:27'),
(82, 'public/uploads/product/1708578987-5.jpg', 38, '2024-02-22 05:16:27', '2024-02-22 05:16:27'),
(83, 'public/uploads/product/1708578987-4.jpg', 38, '2024-02-22 05:16:27', '2024-02-22 05:16:27'),
(84, 'public/uploads/product/1708578987-3.jpg', 38, '2024-02-22 05:16:27', '2024-02-22 05:16:27'),
(85, 'public/uploads/product/1708578987-2.jpg', 38, '2024-02-22 05:16:27', '2024-02-22 05:16:27'),
(86, 'public/uploads/product/1708578987-1.jpg', 38, '2024-02-22 05:16:27', '2024-02-22 05:16:27'),
(87, 'public/uploads/product/1708579154-1.png', 39, '2024-02-22 05:19:14', '2024-02-22 05:19:14'),
(88, 'public/uploads/product/1708579154-2.png', 39, '2024-02-22 05:19:14', '2024-02-22 05:19:14'),
(89, 'public/uploads/product/1708579154-3.png', 39, '2024-02-22 05:19:14', '2024-02-22 05:19:14'),
(90, 'public/uploads/product/1708579345-1.png', 40, '2024-02-22 05:22:25', '2024-02-22 05:22:25'),
(91, 'public/uploads/product/1708579560-1.jpg', 41, '2024-02-22 05:26:00', '2024-02-22 05:26:00'),
(92, 'public/uploads/product/1708580073-1.jpg', 42, '2024-02-22 05:34:33', '2024-02-22 05:34:33'),
(93, 'public/uploads/product/1708580073-4.jpg', 42, '2024-02-22 05:34:33', '2024-02-22 05:34:33'),
(94, 'public/uploads/product/1708580073-5.jpg', 42, '2024-02-22 05:34:33', '2024-02-22 05:34:33'),
(95, 'public/uploads/product/1708580073-2.jpg', 42, '2024-02-22 05:34:33', '2024-02-22 05:34:33'),
(96, 'public/uploads/product/1708580073-3.jpg', 42, '2024-02-22 05:34:33', '2024-02-22 05:34:33'),
(97, 'public/uploads/product/1708581728-3.jpg', 43, '2024-02-22 06:02:08', '2024-02-22 06:02:08'),
(98, 'public/uploads/product/1708581728-2.jpg', 43, '2024-02-22 06:02:08', '2024-02-22 06:02:08'),
(99, 'public/uploads/product/1708581728-1.jpg', 43, '2024-02-22 06:02:08', '2024-02-22 06:02:08'),
(100, 'public/uploads/product/1708583173-1.jpg', 44, '2024-02-22 06:26:13', '2024-02-22 06:26:13'),
(101, 'public/uploads/product/1708583173-5.jpg', 44, '2024-02-22 06:26:13', '2024-02-22 06:26:13'),
(102, 'public/uploads/product/1708583173-2.jpg', 44, '2024-02-22 06:26:13', '2024-02-22 06:26:13'),
(103, 'public/uploads/product/1708583173-3.jpg', 44, '2024-02-22 06:26:13', '2024-02-22 06:26:13'),
(104, 'public/uploads/product/1708583173-4.jpg', 44, '2024-02-22 06:26:13', '2024-02-22 06:26:13'),
(105, 'public/uploads/product/1708583361-1.jpg', 45, '2024-02-22 06:29:21', '2024-02-22 06:29:21'),
(106, 'public/uploads/product/1708583361-5.jpg', 45, '2024-02-22 06:29:21', '2024-02-22 06:29:21'),
(107, 'public/uploads/product/1708583361-2.jpg', 45, '2024-02-22 06:29:21', '2024-02-22 06:29:21'),
(108, 'public/uploads/product/1708583361-3.png', 45, '2024-02-22 06:29:21', '2024-02-22 06:29:21'),
(109, 'public/uploads/product/1708583361-4.jpg', 45, '2024-02-22 06:29:21', '2024-02-22 06:29:21'),
(110, 'public/uploads/product/1708583589-1.jpg', 46, '2024-02-22 06:33:09', '2024-02-22 06:33:09'),
(111, 'public/uploads/product/1708583589-2.jpg', 46, '2024-02-22 06:33:09', '2024-02-22 06:33:09'),
(112, 'public/uploads/product/1708583589-3.jpg', 46, '2024-02-22 06:33:09', '2024-02-22 06:33:09'),
(113, 'public/uploads/product/1708583589-4.jpg', 46, '2024-02-22 06:33:09', '2024-02-22 06:33:09'),
(114, 'public/uploads/product/1708583772-1.jpg', 47, '2024-02-22 06:36:12', '2024-02-22 06:36:12'),
(115, 'public/uploads/product/1708583855-1.jpg', 48, '2024-02-22 06:37:35', '2024-02-22 06:37:35'),
(116, 'public/uploads/product/1708583953-2.jpg', 49, '2024-02-22 06:39:13', '2024-02-22 06:39:13'),
(117, 'public/uploads/product/1708584070-3.jpg', 50, '2024-02-22 06:41:10', '2024-02-22 06:41:10'),
(118, 'public/uploads/product/1708584312-1.jpg', 51, '2024-02-22 06:45:12', '2024-02-22 06:45:12'),
(119, 'public/uploads/product/1708584380-1.jpeg', 52, '2024-02-22 06:46:20', '2024-02-22 06:46:20'),
(120, 'public/uploads/product/1709033619-t_shirt_mockup-(1).png', 53, '2024-02-27 22:33:39', '2024-02-27 22:33:39'),
(129, 'public/uploads/product/1709143968-instant-&-pain-free-hair-remover-(2).jpg', 57, '2024-02-29 05:12:48', '2024-02-29 05:12:48'),
(130, 'public/uploads/product/1709143968-instant-&-pain-free-hair-remover-(1).jpg', 57, '2024-02-29 05:12:48', '2024-02-29 05:12:48'),
(131, 'public/uploads/product/1709143968-instant-&-pain-free-hair-remover-(4).jpg', 57, '2024-02-29 05:12:48', '2024-02-29 05:12:48'),
(132, 'public/uploads/product/1709144048-instant-&-pain-free-hair-remover-(2).jpg', 58, '2024-02-29 05:14:08', '2024-02-29 05:14:08'),
(133, 'public/uploads/product/1709144048-instant-&-pain-free-hair-remover-(2).jpg', 58, '2024-02-29 05:14:08', '2024-02-29 05:14:08'),
(134, 'public/uploads/product/1709144048-instant-&-pain-free-hair-remover-(1).jpg', 58, '2024-02-29 05:14:08', '2024-02-29 05:14:08'),
(135, 'public/uploads/product/1709144048-instant-&-pain-free-hair-remover-(4).jpg', 58, '2024-02-29 05:14:08', '2024-02-29 05:14:08'),
(136, 'public/uploads/product/1709146677-teeth-4.jpg', 59, '2024-02-29 05:57:57', '2024-02-29 05:57:57'),
(137, 'public/uploads/product/1709146677-images-1-2-300x300-1.jpg', 59, '2024-02-29 05:57:57', '2024-02-29 05:57:57'),
(138, 'public/uploads/product/1709146677-20101183_b0c55378-893e-45c0-8028-743a29109b7d_1080_1080-300x300-1.jpeg', 59, '2024-02-29 05:57:57', '2024-02-29 05:57:57'),
(139, 'public/uploads/product/1709146677-70011438d8c0ea8b3cff064d9cc3bd5a-1-300x300-1.jpg', 59, '2024-02-29 05:57:57', '2024-02-29 05:57:57'),
(140, 'public/uploads/product/1709146677-teeth-2.jpg', 59, '2024-02-29 05:57:57', '2024-02-29 05:57:57'),
(141, 'public/uploads/product/1709146677-teeth-1.jpg', 59, '2024-02-29 05:57:57', '2024-02-29 05:57:57'),
(142, 'public/uploads/product/1709146939-teeth-8.jpg', 60, '2024-02-29 06:02:19', '2024-02-29 06:02:19'),
(143, 'public/uploads/product/1709146939-teeth-9.jpg', 60, '2024-02-29 06:02:19', '2024-02-29 06:02:19'),
(144, 'public/uploads/product/1709146939-teeth-11.jpg', 60, '2024-02-29 06:02:19', '2024-02-29 06:02:19'),
(145, 'public/uploads/product/1709146939-teeth-12.jpg', 60, '2024-02-29 06:02:19', '2024-02-29 06:02:19'),
(146, 'public/uploads/product/1713190254-message-gun-10-1024x1024.jpg', 61, '2024-04-16 00:10:54', '2024-04-16 00:10:54'),
(147, 'public/uploads/product/1713190254-message-gun-3.jpg', 61, '2024-04-16 00:10:54', '2024-04-16 00:10:54'),
(148, 'public/uploads/product/1713190254-message-gun-11-1024x1024.jpg', 61, '2024-04-16 00:10:54', '2024-04-16 00:10:54'),
(149, 'public/uploads/product/1713190254-message-gun-11-1024x1024.jpg', 61, '2024-04-16 00:10:54', '2024-04-16 00:10:54'),
(150, 'public/uploads/product/1713190254-message-gun-2.jpg', 61, '2024-04-16 00:10:54', '2024-04-16 00:10:54'),
(151, 'public/uploads/product/1713190254-message-gun-8.jpg', 61, '2024-04-16 00:10:54', '2024-04-16 00:10:54'),
(152, 'public/uploads/product/1713190254-message-gun-7-1024x576.jpg', 61, '2024-04-16 00:10:54', '2024-04-16 00:10:54'),
(153, 'public/uploads/product/1713190254-message-gun-6.jpg', 61, '2024-04-16 00:10:54', '2024-04-16 00:10:54'),
(154, 'public/uploads/product/1713190254-message-gun-5.jpg', 61, '2024-04-16 00:10:54', '2024-04-16 00:10:54'),
(155, 'public/uploads/product/1713190254-message-gun-4.jpg', 61, '2024-04-16 00:10:54', '2024-04-16 00:10:54'),
(156, 'public/uploads/product/1713190254-message-gun-9-1024x1024.jpg', 61, '2024-04-16 00:10:54', '2024-04-16 00:10:54'),
(157, 'public/uploads/product/1713190734-message-gun-9-1024x1024.jpg', 61, '2024-04-16 00:18:54', '2024-04-16 00:18:54'),
(159, 'public/uploads/product/1718124611-snapon-samile-1.jpg', 62, '2024-06-12 02:50:11', '2024-06-12 02:50:11'),
(160, 'public/uploads/product/1718124611-snapon-samile-2.jpg', 62, '2024-06-12 02:50:11', '2024-06-12 02:50:11'),
(161, 'public/uploads/product/1718124611-snapon-samile-4.jpg', 62, '2024-06-12 02:50:11', '2024-06-12 02:50:11'),
(162, 'public/uploads/product/1718124611-snapon-samile-5.jpg', 62, '2024-06-12 02:50:11', '2024-06-12 02:50:11'),
(163, 'public/uploads/product/1718124611-snapon-samile-6.jpg', 62, '2024-06-12 02:50:11', '2024-06-12 02:50:11'),
(164, 'public/uploads/product/1718124611-snapon-samile-8.jpg', 62, '2024-06-12 02:50:11', '2024-06-12 02:50:11'),
(165, 'public/uploads/product/1718124611-snapon-samile-7.jpg', 62, '2024-06-12 02:50:11', '2024-06-12 02:50:11'),
(166, 'public/uploads/product/1718124611-snapon-smile-9.jpg', 62, '2024-06-12 02:50:11', '2024-06-12 02:50:11'),
(167, 'public/uploads/product/1718124807-snapon-samile-5.jpg', 62, '2024-06-12 02:53:27', '2024-06-12 02:53:27'),
(168, 'public/uploads/product/1724519033-massage-gun-3.jpg', 63, '2024-08-25 03:03:53', '2024-08-25 03:03:53'),
(169, 'public/uploads/product/1724519033-massage-gun-5.jpg', 63, '2024-08-25 03:03:53', '2024-08-25 03:03:53'),
(170, 'public/uploads/product/1724519033-massage-gun-4.jpg', 63, '2024-08-25 03:03:53', '2024-08-25 03:03:53'),
(171, 'public/uploads/product/1724519033-massage-gun-1.jpg', 63, '2024-08-25 03:03:53', '2024-08-25 03:03:53'),
(172, 'public/uploads/product/1724519033-massage-gun-2.jpg', 63, '2024-08-25 03:03:53', '2024-08-25 03:03:53'),
(173, 'public/uploads/product/1724522633-massage-gun-8.jpg', 63, '2024-08-25 04:03:53', '2024-08-25 04:03:53'),
(174, 'public/uploads/product/1724522699-massage-gun-8.jpg', 63, '2024-08-25 04:04:59', '2024-08-25 04:04:59'),
(175, 'public/uploads/product/1724522699-massage-gun-9.jpg', 63, '2024-08-25 04:04:59', '2024-08-25 04:04:59'),
(176, 'public/uploads/product/1724522699-massage-gun-6.jpg', 63, '2024-08-25 04:04:59', '2024-08-25 04:04:59'),
(185, 'public/uploads/product/1725873187-bcl-1.jpg', 55, '2024-09-09 19:13:07', '2024-09-09 19:13:07'),
(186, 'public/uploads/product/1725873187-bcl-4.jpg', 55, '2024-09-09 19:13:07', '2024-09-09 19:13:07'),
(187, 'public/uploads/product/1725873187-bcl-3.jpg', 55, '2024-09-09 19:13:07', '2024-09-09 19:13:07'),
(188, 'public/uploads/product/1725873187-bcl-2.jpg', 55, '2024-09-09 19:13:07', '2024-09-09 19:13:07'),
(189, 'public/uploads/product/1725873227-bcl-1.jpg', 54, '2024-09-09 19:13:47', '2024-09-09 19:13:47'),
(190, 'public/uploads/product/1725873227-bcl-2.jpg', 54, '2024-09-09 19:13:47', '2024-09-09 19:13:47'),
(191, 'public/uploads/product/1725873227-bcl-3.jpg', 54, '2024-09-09 19:13:47', '2024-09-09 19:13:47'),
(192, 'public/uploads/product/1725873227-bcl-4.jpg', 54, '2024-09-09 19:13:47', '2024-09-09 19:13:47'),
(193, 'public/uploads/product/1725873423-bcl-1.jpg', 56, '2024-09-09 19:17:03', '2024-09-09 19:17:03'),
(194, 'public/uploads/product/1725873423-bcl-2.jpg', 56, '2024-09-09 19:17:03', '2024-09-09 19:17:03'),
(195, 'public/uploads/product/1725873423-bcl-3.jpg', 56, '2024-09-09 19:17:03', '2024-09-09 19:17:03'),
(196, 'public/uploads/product/1725873423-bcl-4.jpg', 56, '2024-09-09 19:17:03', '2024-09-09 19:17:03'),
(197, 'public/uploads/product/1725947080-lr-2018-12.jpg', 64, '2024-09-10 15:44:40', '2024-09-10 15:44:40'),
(198, 'public/uploads/product/1725947080-lr-2018-1.jpg', 64, '2024-09-10 15:44:40', '2024-09-10 15:44:40'),
(199, 'public/uploads/product/1725947080-lr-2018-4.jpg', 64, '2024-09-10 15:44:40', '2024-09-10 15:44:40'),
(200, 'public/uploads/product/1725947080-lr-2018-3.jpg', 64, '2024-09-10 15:44:40', '2024-09-10 15:44:40'),
(201, 'public/uploads/product/1725947080-lr-2018-2.jpg', 64, '2024-09-10 15:44:40', '2024-09-10 15:44:40'),
(202, 'public/uploads/product/1725947080-lr-2018-11.jpg', 64, '2024-09-10 15:44:40', '2024-09-10 15:44:40'),
(203, 'public/uploads/product/1725947080-lr-2018-10.jpg', 64, '2024-09-10 15:44:40', '2024-09-10 15:44:40'),
(204, 'public/uploads/product/1725947080-lr-2018-9.jpg', 64, '2024-09-10 15:44:40', '2024-09-10 15:44:40'),
(205, 'public/uploads/product/1725947080-lr-2018-8.jpg', 64, '2024-09-10 15:44:40', '2024-09-10 15:44:40'),
(206, 'public/uploads/product/1725947080-lr-2018-7.jpg', 64, '2024-09-10 15:44:40', '2024-09-10 15:44:40'),
(207, 'public/uploads/product/1725947080-lr-2018-6.jpg', 64, '2024-09-10 15:44:40', '2024-09-10 15:44:40'),
(208, 'public/uploads/product/1725947080-lr-2018-5.jpg', 64, '2024-09-10 15:44:40', '2024-09-10 15:44:40'),
(209, 'public/uploads/product/1725975751-mft-1.jpg', 65, '2024-09-10 23:42:31', '2024-09-10 23:42:31'),
(210, 'public/uploads/product/1725975751-mft-2.jpg', 65, '2024-09-10 23:42:31', '2024-09-10 23:42:31'),
(211, 'public/uploads/product/1725975751-mft-3.jpg', 65, '2024-09-10 23:42:31', '2024-09-10 23:42:31'),
(212, 'public/uploads/product/1725975751-mft-4.jpg', 65, '2024-09-10 23:42:31', '2024-09-10 23:42:31'),
(213, 'public/uploads/product/1725975751-mft-5.jpg', 65, '2024-09-10 23:42:31', '2024-09-10 23:42:31'),
(214, 'public/uploads/product/1725975751-mft-6.jpg', 65, '2024-09-10 23:42:31', '2024-09-10 23:42:31'),
(215, 'public/uploads/product/1725975751-mft-7.jpg', 65, '2024-09-10 23:42:31', '2024-09-10 23:42:31'),
(216, 'public/uploads/product/1725975751-mft-8.jpg', 65, '2024-09-10 23:42:31', '2024-09-10 23:42:31'),
(217, 'public/uploads/product/1726551756-8.jpg', 66, '2024-09-17 05:42:37', '2024-09-17 05:42:37'),
(218, 'public/uploads/product/1726551893-1.webp', 67, '2024-09-17 05:44:53', '2024-09-17 05:44:53'),
(219, 'public/uploads/product/1726631319-1.webp', 68, '2024-09-18 03:48:39', '2024-09-18 03:48:39'),
(220, 'public/uploads/product/1727934516-aa.jpg', 69, '2024-10-03 05:48:36', '2024-10-03 05:48:36'),
(221, 'public/uploads/product/1727934516-1.webp', 69, '2024-10-03 05:48:36', '2024-10-03 05:48:36'),
(222, 'public/uploads/product/1728553167-whatsapp-image-2024-08-15-at-6.19.27-pm.jpeg', 70, '2024-10-10 09:39:27', '2024-10-10 09:39:27'),
(223, 'uploads/product/1728569532-best1.webp', 71, '2024-10-10 14:12:12', '2024-10-10 14:12:12'),
(224, 'uploads/product/1732084569-4.jpg', 72, '2024-11-20 06:36:09', '2024-11-20 06:36:09'),
(226, 'uploads/product/1732087336-3.jpg', 74, '2024-11-20 07:22:16', '2024-11-20 07:22:16'),
(227, 'uploads/product/1732088083-3.jpg', 73, '2024-11-20 07:34:43', '2024-11-20 07:34:43'),
(228, 'uploads/product/1732105879-cosrx-face-wash-price-in-bangladesh-(1).png', 75, '2024-11-20 12:31:19', '2024-11-20 12:31:19'),
(246, 'uploads/product/1737535692-download-(2).jpg', 78, '2025-01-22 08:48:12', '2025-01-22 08:48:12'),
(247, 'uploads/product/1737537258-download-(2).jpg', 77, '2025-01-22 09:14:18', '2025-01-22 09:14:18'),
(250, 'uploads/product/1737538443-download-(2).jpg', 79, '2025-01-22 09:34:03', '2025-01-22 09:34:03'),
(251, 'uploads/product/1737642906-38-1_e91eb11d-29a0-498c-9f8a-c2ef259ce698.webp', 76, '2025-01-23 14:35:06', '2025-01-23 14:35:06'),
(252, 'uploads/product/1737642906-653b4be936138146b54c2af8-junge-denim-jacket-men-fleece-jacket.jpg', 76, '2025-01-23 14:35:06', '2025-01-23 14:35:06'),
(253, 'uploads/product/1737642971-easy-to-follow-tips-to-wear-a-denim-jacket-like-a-big-shot-celebrity-500-2_5f2d458334ee7.webp', 76, '2025-01-23 14:36:11', '2025-01-23 14:36:11'),
(254, 'uploads/product/1737642971-f1ff6568601445f99c9220a74df027f9.webp', 76, '2025-01-23 14:36:11', '2025-01-23 14:36:11'),
(255, 'uploads/product/1737642971-514444f8b97e32a376aed6477dc30784.jpg_720x720q80.jpg', 76, '2025-01-23 14:36:11', '2025-01-23 14:36:11'),
(256, 'uploads/product/1738730238-a.webp', 80, '2025-02-05 04:37:18', '2025-02-05 04:37:18'),
(257, 'uploads/product/1738730238-apple.jpg', 80, '2025-02-05 04:37:18', '2025-02-05 04:37:18'),
(258, 'uploads/product/1738730238-phone.jpg', 80, '2025-02-05 04:37:18', '2025-02-05 04:37:18'),
(259, 'uploads/product/1738730336-a.webp', 81, '2025-02-05 04:38:56', '2025-02-05 04:38:56'),
(260, 'uploads/product/1738730336-apple.jpg', 81, '2025-02-05 04:38:56', '2025-02-05 04:38:56'),
(261, 'uploads/product/1738730336-phone.jpg', 81, '2025-02-05 04:38:56', '2025-02-05 04:38:56'),
(262, 'uploads/product/1738730381-a.webp', 82, '2025-02-05 04:39:41', '2025-02-05 04:39:41'),
(263, 'uploads/product/1738730381-apple.jpg', 82, '2025-02-05 04:39:41', '2025-02-05 04:39:41'),
(264, 'uploads/product/1738730381-phone.jpg', 82, '2025-02-05 04:39:41', '2025-02-05 04:39:41'),
(265, 'uploads/product/1738730424-a.webp', 83, '2025-02-05 04:40:24', '2025-02-05 04:40:24'),
(266, 'uploads/product/1738730424-apple.jpg', 83, '2025-02-05 04:40:24', '2025-02-05 04:40:24'),
(267, 'uploads/product/1738730424-phone.jpg', 83, '2025-02-05 04:40:24', '2025-02-05 04:40:24'),
(268, 'uploads/product/1738730465-a.webp', 84, '2025-02-05 04:41:05', '2025-02-05 04:41:05'),
(269, 'uploads/product/1738730465-apple.jpg', 84, '2025-02-05 04:41:05', '2025-02-05 04:41:05'),
(270, 'uploads/product/1738730465-phone.jpg', 84, '2025-02-05 04:41:05', '2025-02-05 04:41:05'),
(271, 'uploads/product/1738730472-a.webp', 85, '2025-02-05 04:41:12', '2025-02-05 04:41:12'),
(272, 'uploads/product/1738730472-apple.jpg', 85, '2025-02-05 04:41:12', '2025-02-05 04:41:12'),
(273, 'uploads/product/1738730472-phone.jpg', 85, '2025-02-05 04:41:12', '2025-02-05 04:41:12'),
(274, 'uploads/product/1738730537-a.webp', 86, '2025-02-05 04:42:17', '2025-02-05 04:42:17'),
(275, 'uploads/product/1738730537-apple.jpg', 86, '2025-02-05 04:42:17', '2025-02-05 04:42:17'),
(276, 'uploads/product/1738730537-phone.jpg', 86, '2025-02-05 04:42:17', '2025-02-05 04:42:17'),
(277, 'uploads/product/1738730578-a.webp', 87, '2025-02-05 04:42:58', '2025-02-05 04:42:58'),
(278, 'uploads/product/1738730578-apple.jpg', 87, '2025-02-05 04:42:58', '2025-02-05 04:42:58'),
(279, 'uploads/product/1738730578-phone.jpg', 87, '2025-02-05 04:42:58', '2025-02-05 04:42:58'),
(280, 'uploads/product/1738730633-a.webp', 88, '2025-02-05 04:43:53', '2025-02-05 04:43:53'),
(281, 'uploads/product/1738730633-apple.jpg', 88, '2025-02-05 04:43:53', '2025-02-05 04:43:53'),
(282, 'uploads/product/1738730633-phone.jpg', 88, '2025-02-05 04:43:53', '2025-02-05 04:43:53'),
(283, 'uploads/product/1738730675-a.webp', 89, '2025-02-05 04:44:35', '2025-02-05 04:44:35'),
(284, 'uploads/product/1738730675-apple.jpg', 89, '2025-02-05 04:44:35', '2025-02-05 04:44:35'),
(285, 'uploads/product/1738730675-phone.jpg', 89, '2025-02-05 04:44:35', '2025-02-05 04:44:35'),
(286, 'uploads/product/1738730695-a.webp', 90, '2025-02-05 04:44:55', '2025-02-05 04:44:55'),
(287, 'uploads/product/1738730695-apple.jpg', 90, '2025-02-05 04:44:55', '2025-02-05 04:44:55'),
(288, 'uploads/product/1738730695-phone.jpg', 90, '2025-02-05 04:44:55', '2025-02-05 04:44:55'),
(289, 'uploads/product/1738730722-a.webp', 91, '2025-02-05 04:45:22', '2025-02-05 04:45:22'),
(290, 'uploads/product/1738730722-apple.jpg', 91, '2025-02-05 04:45:22', '2025-02-05 04:45:22'),
(291, 'uploads/product/1738730722-phone.jpg', 91, '2025-02-05 04:45:22', '2025-02-05 04:45:22'),
(292, 'uploads/product/1738730940-a.webp', 92, '2025-02-05 04:49:00', '2025-02-05 04:49:00'),
(293, 'uploads/product/1738730940-apple.jpg', 92, '2025-02-05 04:49:00', '2025-02-05 04:49:00'),
(294, 'uploads/product/1738730940-phone.jpg', 92, '2025-02-05 04:49:00', '2025-02-05 04:49:00'),
(295, 'uploads/product/1738832048-apple.jpg', 94, '2025-02-06 08:54:08', '2025-02-06 08:54:08'),
(296, 'uploads/product/1738832160-apple.jpg', 95, '2025-02-06 08:56:00', '2025-02-06 08:56:00'),
(297, 'uploads/product/1738834109-pexels-anete-lusina-7256868-684x1024.jpg', 96, '2025-02-06 09:28:29', '2025-02-06 09:28:29'),
(298, 'uploads/product/1739254095-a1.jpg', 97, '2025-02-11 06:08:15', '2025-02-11 06:08:15'),
(299, 'uploads/product/1739254095-generator.png', 97, '2025-02-11 06:08:15', '2025-02-11 06:08:15'),
(300, 'uploads/product/1739254095-trans.jpg', 97, '2025-02-11 06:08:15', '2025-02-11 06:08:15'),
(301, 'uploads/product/1739265530-trans.jpg', 98, '2025-02-11 09:18:50', '2025-02-11 09:18:50'),
(302, 'uploads/product/1739265530-generator.png', 98, '2025-02-11 09:18:50', '2025-02-11 09:18:50'),
(303, 'uploads/product/1739265530-a1.jpg', 98, '2025-02-11 09:18:50', '2025-02-11 09:18:50'),
(304, 'uploads/product/1739676237-phone.jpg', 99, '2025-02-16 03:23:57', '2025-02-16 03:23:57'),
(305, 'uploads/product/1739676593-phone.jpg', 100, '2025-02-16 03:29:53', '2025-02-16 03:29:53'),
(306, 'uploads/product/1739678211-phone.jpg', 101, '2025-02-16 03:56:51', '2025-02-16 03:56:51'),
(307, 'uploads/product/1739678241-phone.jpg', 102, '2025-02-16 03:57:21', '2025-02-16 03:57:21'),
(308, 'uploads/product/1739678620-phone.jpg', 103, '2025-02-16 04:03:40', '2025-02-16 04:03:40'),
(309, 'uploads/product/1739678995-phone.jpg', 104, '2025-02-16 04:09:55', '2025-02-16 04:09:55'),
(310, 'uploads/product/1739679353-apple.jpg', 105, '2025-02-16 04:15:53', '2025-02-16 04:15:53'),
(311, 'uploads/product/1739679429-apple.jpg', 106, '2025-02-16 04:17:09', '2025-02-16 04:17:09'),
(312, 'uploads/product/1739680039-apple.jpg', 107, '2025-02-16 04:27:19', '2025-02-16 04:27:19'),
(313, 'uploads/product/1739680136-apple.jpg', 108, '2025-02-16 04:28:56', '2025-02-16 04:28:56'),
(314, 'uploads/product/1739680550-phone.jpg', 109, '2025-02-16 04:35:50', '2025-02-16 04:35:50'),
(315, 'uploads/product/1739680629-phone.jpg', 110, '2025-02-16 04:37:09', '2025-02-16 04:37:09'),
(316, 'uploads/product/1739680690-phone.jpg', 111, '2025-02-16 04:38:10', '2025-02-16 04:38:10'),
(317, 'uploads/product/1739680794-phone.jpg', 112, '2025-02-16 04:39:54', '2025-02-16 04:39:54'),
(318, 'uploads/product/1739680835-phone.jpg', 113, '2025-02-16 04:40:35', '2025-02-16 04:40:35'),
(319, 'uploads/product/1739680849-phone.jpg', 114, '2025-02-16 04:40:49', '2025-02-16 04:40:49'),
(320, 'uploads/product/1739680894-phone.jpg', 115, '2025-02-16 04:41:34', '2025-02-16 04:41:34'),
(321, 'uploads/product/1739680908-phone.jpg', 116, '2025-02-16 04:41:48', '2025-02-16 04:41:48'),
(322, 'uploads/product/1739681089-phone.jpg', 117, '2025-02-16 04:44:49', '2025-02-16 04:44:49'),
(323, 'uploads/product/1739695063-product_1738497512_4329.jpg', 118, '2025-02-16 08:37:43', '2025-02-16 08:37:43'),
(324, 'uploads/product/1739695155-main_image_1738497511_1145.jpg', 119, '2025-02-16 08:39:15', '2025-02-16 08:39:15'),
(325, 'uploads/product/1739695278-product_1738497512_4329.jpg', 120, '2025-02-16 08:41:18', '2025-02-16 08:41:18'),
(326, 'uploads/product/1739695599-1739254095-a1.jpg', 121, '2025-02-16 08:46:39', '2025-02-16 08:46:39'),
(327, 'uploads/product/1739695719-1739254095-a1.jpg', 122, '2025-02-16 08:48:39', '2025-02-16 08:48:39'),
(328, 'uploads/product/1739704625-1739254095-a1.jpg', 123, '2025-02-16 11:17:05', '2025-02-16 11:17:05'),
(329, 'uploads/product/1739793975-1739254095-a1.jpg', 125, '2025-02-17 12:06:15', '2025-02-17 12:06:15'),
(330, 'uploads/product/1739849289-product_1738497511_7661.jpg', 126, '2025-02-18 03:28:10', '2025-02-18 03:28:10'),
(331, 'uploads/product/1739857981-product_1738497511_7661.jpg', 132, '2025-02-18 05:53:02', '2025-02-18 05:53:02'),
(332, 'uploads/product/1739858268-product_1738497511_7661.jpg', 133, '2025-02-18 05:57:49', '2025-02-18 05:57:49'),
(333, 'uploads/product/1739858563-product_1738497511_7661.jpg', 134, '2025-02-18 06:02:44', '2025-02-18 06:02:44'),
(334, 'uploads/product/1739858724-product_1738497511_7661.jpg', 135, '2025-02-18 06:05:25', '2025-02-18 06:05:25'),
(335, 'uploads/product/1739858866-product_1738497511_7661.jpg', 136, '2025-02-18 06:07:47', '2025-02-18 06:07:47'),
(336, 'uploads/product/1739858974-product_1738497511_7661.jpg', 137, '2025-02-18 06:09:35', '2025-02-18 06:09:35'),
(337, 'uploads/product/1739859149-product_1738497511_7661.jpg', 138, '2025-02-18 06:12:31', '2025-02-18 06:12:31'),
(338, 'uploads/product/1739859440-product_1738497511_7661.jpg', 139, '2025-02-18 06:17:21', '2025-02-18 06:17:21'),
(339, 'uploads/product/1739859568-product_1738497511_7661.jpg', 140, '2025-02-18 06:19:30', '2025-02-18 06:19:30'),
(340, 'uploads/product/1739859881-product_1738497511_7661.jpg', 141, '2025-02-18 06:24:42', '2025-02-18 06:24:42'),
(341, 'uploads/product/1739860012-product_1738497511_7661.jpg', 142, '2025-02-18 06:26:54', '2025-02-18 06:26:54'),
(342, 'uploads/product/1739860330-product_1738497511_7661.jpg', 143, '2025-02-18 06:32:11', '2025-02-18 06:32:11'),
(343, 'uploads/product/1739860694-product_1738497511_7661.jpg', 144, '2025-02-18 06:38:15', '2025-02-18 06:38:15'),
(344, 'uploads/product/1739861597-product_1738497511_7661.jpg', 145, '2025-02-18 06:53:18', '2025-02-18 06:53:18'),
(345, 'uploads/product/1739862841-product_1738497511_7661.jpg', 147, '2025-02-18 07:14:02', '2025-02-18 07:14:02'),
(346, 'uploads/product/1739862857-product_1738497511_7661.jpg', 148, '2025-02-18 07:14:19', '2025-02-18 07:14:19'),
(347, 'uploads/product/1739862870-product_1738497511_7661.jpg', 149, '2025-02-18 07:14:31', '2025-02-18 07:14:31'),
(348, 'uploads/product/1739863477-product_1738497511_7661.jpg', 150, '2025-02-18 07:24:38', '2025-02-18 07:24:38'),
(349, 'uploads/product/1739863588-product_1738497511_7661.jpg', 151, '2025-02-18 07:26:30', '2025-02-18 07:26:30'),
(350, 'uploads/product/1739863659-product_1738497511_7661.jpg', 152, '2025-02-18 07:27:41', '2025-02-18 07:27:41'),
(351, 'uploads/product/1739863868-product_1738497511_7661.jpg', 153, '2025-02-18 07:31:09', '2025-02-18 07:31:09'),
(352, 'uploads/product/1739864118-product_1738497511_7661.jpg', 154, '2025-02-18 07:35:20', '2025-02-18 07:35:20'),
(353, 'uploads/product/1739864387-product_1738497511_7661.jpg', 155, '2025-02-18 07:39:48', '2025-02-18 07:39:48'),
(354, 'uploads/product/1739864415-product_1738497511_7661.jpg', 156, '2025-02-18 07:40:16', '2025-02-18 07:40:16'),
(355, 'uploads/product/1739865377-product_1738497511_7661.jpg', 157, '2025-02-18 07:56:18', '2025-02-18 07:56:18'),
(356, 'uploads/product/1739865610-product_1738497511_7661.jpg', 158, '2025-02-18 08:00:11', '2025-02-18 08:00:11'),
(357, 'uploads/product/1739866042-product_1738497511_7661.jpg', 159, '2025-02-18 08:07:23', '2025-02-18 08:07:23'),
(358, 'uploads/product/1739866283-product_1738497511_7661.jpg', 160, '2025-02-18 08:11:25', '2025-02-18 08:11:25'),
(359, 'uploads/product/1739866531-product_1738497511_7661.jpg', 161, '2025-02-18 08:15:32', '2025-02-18 08:15:32'),
(360, 'uploads/product/1739866844-product_1738497511_7661.jpg', 162, '2025-02-18 08:20:45', '2025-02-18 08:20:45'),
(361, 'uploads/product/1739866993-product_1738497511_7661.jpg', 163, '2025-02-18 08:23:14', '2025-02-18 08:23:14'),
(362, 'uploads/product/1739867017-product_1738497511_7661.jpg', 164, '2025-02-18 08:23:38', '2025-02-18 08:23:38'),
(363, 'uploads/product/1739867097-product_1738497511_7661.jpg', 165, '2025-02-18 08:24:58', '2025-02-18 08:24:58'),
(364, 'uploads/product/1739867431-product_1738497511_7661.jpg', 166, '2025-02-18 08:30:32', '2025-02-18 08:30:32'),
(365, 'uploads/product/1739867458-product_1738497511_7661.jpg', 167, '2025-02-18 08:30:59', '2025-02-18 08:30:59'),
(366, 'uploads/product/1739867701-product_1738497511_7661.jpg', 168, '2025-02-18 08:35:02', '2025-02-18 08:35:02'),
(367, 'uploads/product/1739867817-product_1738497511_7661.jpg', 169, '2025-02-18 08:36:59', '2025-02-18 08:36:59'),
(368, 'uploads/product/1739868398-product_1738497511_7661.jpg', 170, '2025-02-18 08:46:39', '2025-02-18 08:46:39'),
(369, 'uploads/product/1739869749-product_1738497511_7661.jpg', 171, '2025-02-18 09:09:11', '2025-02-18 09:09:11'),
(370, 'uploads/product/1739870367-product_1738497512_4329.jpg', 172, '2025-02-18 09:19:30', '2025-02-18 09:19:30'),
(371, 'uploads/product/1739870586-product_1738497512_4329.jpg', 173, '2025-02-18 09:23:08', '2025-02-18 09:23:08'),
(372, 'uploads/product/1739874508-product_1738992185_5970.jpg', 174, '2025-02-18 10:28:29', '2025-02-18 10:28:29'),
(373, 'uploads/product/1739874811-product_1738497512_1930.jpg', 175, '2025-02-18 10:33:33', '2025-02-18 10:33:33'),
(374, 'uploads/product/1739878085-main_image_1738497511_1145.jpg', 176, '2025-02-18 11:28:07', '2025-02-18 11:28:07'),
(375, 'uploads/product/1739936456-product_1738497512_4329.jpg', 177, '2025-02-19 03:40:59', '2025-02-19 03:40:59'),
(377, 'uploads/product/1740075136-isabelpink_d5fe881f-cf74-4466-a8e8-87d007d5d462_1200x1200.webp', 180, '2025-02-20 18:12:16', '2025-02-20 18:12:16'),
(378, 'uploads/product/1740075341-1.jpg', 181, '2025-02-20 18:15:41', '2025-02-20 18:15:41'),
(379, 'uploads/product/1740075445-1.jpg', 182, '2025-02-20 18:17:25', '2025-02-20 18:17:25'),
(380, 'uploads/product/1740075780-1.jpg', 183, '2025-02-20 18:23:00', '2025-02-20 18:23:00'),
(381, 'uploads/product/1740076340-1.jpg', 184, '2025-02-20 18:32:20', '2025-02-20 18:32:20'),
(382, 'uploads/product/1740076468-3.jpg', 185, '2025-02-20 18:34:28', '2025-02-20 18:34:28'),
(383, 'uploads/product/1740076478-3.jpg', 186, '2025-02-20 18:34:38', '2025-02-20 18:34:38'),
(384, 'uploads/product/1740077385-11.avif', 187, '2025-02-20 18:49:45', '2025-02-20 18:49:45'),
(385, 'uploads/product/1740077488-1.jpg', 188, '2025-02-20 18:51:28', '2025-02-20 18:51:28'),
(386, 'uploads/product/1740077726-3.jpg', 189, '2025-02-20 18:55:26', '2025-02-20 18:55:26'),
(387, 'uploads/product/1740078208-1.jpg', 190, '2025-02-20 19:03:28', '2025-02-20 19:03:28'),
(388, 'uploads/product/1740244936-product_1733676721_1406.jpg', 191, '2025-02-22 23:22:16', '2025-02-22 23:22:16'),
(389, 'uploads/product/1740244936-product_1733676721_1406-(1).jpg', 191, '2025-02-22 23:22:16', '2025-02-22 23:22:16'),
(390, 'uploads/product/1740244936-product_1733676721_7754.jpg', 191, '2025-02-22 23:22:16', '2025-02-22 23:22:16'),
(391, 'uploads/product/1740244936-product_1733676720_2297.jpg', 191, '2025-02-22 23:22:16', '2025-02-22 23:22:16'),
(392, 'uploads/product/1740244936-main_image_1733676719_5126.jpg', 191, '2025-02-22 23:22:16', '2025-02-22 23:22:16'),
(393, 'uploads/product/1740282433-product_1738497511_7661.jpg', 192, '2025-02-23 09:47:13', '2025-02-23 09:47:13'),
(394, 'uploads/product/1740293988-main_image_1739701331_9829.jpg', 193, '2025-02-23 12:59:48', '2025-02-23 12:59:48'),
(395, 'uploads/product/1740293988-product_1739701332_1739.jpg', 193, '2025-02-23 12:59:48', '2025-02-23 12:59:48'),
(396, 'uploads/product/1740293988-product_1739701332_2703.jpg', 193, '2025-02-23 12:59:48', '2025-02-23 12:59:48'),
(397, 'uploads/product/1740337828-main_image_1733605712_2904.jpg', 194, '2025-02-24 01:10:28', '2025-02-24 01:10:28'),
(398, 'uploads/product/1740384650-product_1733605707_6165.jpg', 195, '2025-02-24 14:10:50', '2025-02-24 14:10:50'),
(399, 'uploads/product/1740385133-whatsapp-image-2025-02-18-at-12.51.55-pm.jpeg', 196, '2025-02-24 14:18:53', '2025-02-24 14:18:53'),
(400, 'uploads/product/1740385152-whatsapp-image-2025-02-18-at-12.51.55-pm.jpeg', 197, '2025-02-24 14:19:12', '2025-02-24 14:19:12'),
(401, 'uploads/product/1740385168-whatsapp-image-2025-02-18-at-12.51.55-pm.jpeg', 198, '2025-02-24 14:19:28', '2025-02-24 14:19:28'),
(402, 'uploads/product/1740385195-whatsapp-image-2025-02-18-at-12.51.55-pm.jpeg', 199, '2025-02-24 14:19:55', '2025-02-24 14:19:55'),
(403, 'uploads/product/1740385304-বিড়ালের-জন্য-ঘরে-তৈরি-শীতকালীন-খাবার-768-.webp', 200, '2025-02-24 14:21:44', '2025-02-24 14:21:44'),
(404, 'uploads/product/1740385319-বিড়ালের-জন্য-ঘরে-তৈরি-শীতকালীন-খাবার-768-.webp', 201, '2025-02-24 14:21:59', '2025-02-24 14:21:59'),
(405, 'uploads/product/1740385363-11.webp', 202, '2025-02-24 14:22:43', '2025-02-24 14:22:43'),
(406, 'uploads/product/1740385963-main_image_1733570928_6371.jpg', 203, '2025-02-24 14:32:43', '2025-02-24 14:32:43'),
(407, 'uploads/product/1740386409-main_image_1733676719_5126.jpg', 204, '2025-02-24 14:40:09', '2025-02-24 14:40:09'),
(408, 'uploads/product/1740386905-product_1734782720_8549.jpg', 205, '2025-02-24 14:48:25', '2025-02-24 14:48:25'),
(409, 'uploads/product/1740388009-product_1735713145_7811-(1).jpg', 206, '2025-02-24 15:06:49', '2025-02-24 15:06:49'),
(410, 'uploads/product/1740397667-product_1738040464_7231.jpg', 208, '2025-02-24 11:47:47', '2025-02-24 11:47:47'),
(411, 'uploads/product/1740397950-product_1738040464_7231.jpg', 209, '2025-02-24 11:52:30', '2025-02-24 11:52:30'),
(413, 'uploads/product/1740650192-product_1739701332_1739.jpg', 211, '2025-02-27 09:56:32', '2025-02-27 09:56:32'),
(414, 'uploads/product/1740651765-main_image_1739701331_9829.jpg', 212, '2025-02-27 10:22:45', '2025-02-27 10:22:45'),
(415, 'uploads/product/1740655834-product_1739701332_9314.jpg', 213, '2025-02-27 11:30:34', '2025-02-27 11:30:34'),
(416, 'uploads/product/1740657107-product_1739701331_8100.jpg', 214, '2025-02-27 11:51:47', '2025-02-27 11:51:47'),
(417, 'uploads/product/1740659009-product_1738497512_4329.jpg', 215, '2025-02-27 12:23:29', '2025-02-27 12:23:29'),
(418, 'uploads/product/1740667694-img_2793.jpg', 216, '2025-02-27 14:48:14', '2025-02-27 14:48:14'),
(419, 'uploads/product/1740894574-tommy-light-ash.jpg', 217, '2025-03-02 05:49:34', '2025-03-02 05:49:34'),
(420, 'uploads/product/1741251034-whatsapp-image-2025-02-09-at-3.04.24-pm.jpeg', 218, '2025-03-06 08:50:34', '2025-03-06 08:50:34'),
(421, 'uploads/product/1741251119-product_1733676720_2297.jpg', 219, '2025-03-06 08:51:59', '2025-03-06 08:51:59'),
(422, 'uploads/product/1741499336-product_1734782718_9688.jpg', 220, '2025-03-09 05:48:56', '2025-03-09 05:48:56'),
(423, 'uploads/product/1741499530-product_1733676715_8932.jpg', 221, '2025-03-09 05:52:10', '2025-03-09 05:52:10'),
(424, 'uploads/product/1741502550-product_1737182204_2712-(1).jpg', 222, '2025-03-09 06:42:30', '2025-03-09 06:42:30'),
(425, 'uploads/product/1741511201-product_1734782718_9688-(1).jpg', 224, '2025-03-09 09:06:41', '2025-03-09 09:06:41'),
(426, 'uploads/product/1741512072-product_1737182204_2712-(1).jpg', 225, '2025-03-09 09:21:12', '2025-03-09 09:21:12'),
(427, 'uploads/product/1741529525-product_1740933518_3932.jpg', 226, '2025-03-09 14:12:05', '2025-03-09 14:12:05'),
(428, 'uploads/product/1741533547-product_1740933518_2561.jpg', 228, '2025-03-09 15:19:07', '2025-03-09 15:19:07'),
(429, 'uploads/product/1741533880-product_1740933518_3932.jpg', 229, '2025-03-09 15:24:40', '2025-03-09 15:24:40'),
(430, 'uploads/product/1741533897-product_1740933518_3932.jpg', 230, '2025-03-09 15:24:57', '2025-03-09 15:24:57'),
(431, 'uploads/product/1741534345-product_1740933518_3932.jpg', 231, '2025-03-09 15:32:25', '2025-03-09 15:32:25'),
(432, 'uploads/product/1741534875-product_1740933518_1692.jpg', 232, '2025-03-09 15:41:15', '2025-03-09 15:41:15'),
(433, 'uploads/product/1741535659-product_1740933518_3932.jpg', 233, '2025-03-09 15:54:19', '2025-03-09 15:54:19'),
(434, 'uploads/product/1741535791-product_1740933518_3932.jpg', 234, '2025-03-09 15:56:31', '2025-03-09 15:56:31'),
(435, 'uploads/product/1741577948-product_1733600429_5393.jpg', 235, '2025-03-10 03:39:08', '2025-03-10 03:39:08'),
(436, 'uploads/product/1741579499-1740042066-product_1738497511_7661.jpg', 236, '2025-03-10 04:04:59', '2025-03-10 04:04:59'),
(437, 'uploads/product/1741583568-tommy-deep-ash.jpg', 237, '2025-03-10 05:12:48', '2025-03-10 05:12:48'),
(438, 'uploads/product/1741673914-levis-grey-(2).jpg', 238, '2025-03-11 06:18:34', '2025-03-11 06:18:34'),
(439, 'uploads/product/1741676838-product_1738497511_7661.jpg', 239, '2025-03-11 07:07:18', '2025-03-11 07:07:18'),
(440, 'uploads/product/1741676979-img_0896.jpg', 240, '2025-03-11 07:09:39', '2025-03-11 07:09:39'),
(441, 'uploads/product/1741677924-product_1734782718_9688.jpg', 241, '2025-03-11 07:25:24', '2025-03-11 07:25:24'),
(442, 'uploads/product/1741679752-img_0902-(1).jpg', 242, '2025-03-11 07:55:52', '2025-03-11 07:55:52'),
(443, 'uploads/product/1741685224-product_1738497511_1273.jpg', 243, '2025-03-11 09:27:04', '2025-03-11 09:27:04'),
(444, 'uploads/product/1741686777-supervision.png', 244, '2025-03-11 09:52:57', '2025-03-11 09:52:57'),
(445, 'uploads/product/1741687320-img_0882-compressed.jpg', 245, '2025-03-11 10:02:00', '2025-03-11 10:02:00'),
(446, 'uploads/product/1741687710-img_0882-compressed.jpg', 246, '2025-03-11 10:08:30', '2025-03-11 10:08:30'),
(447, 'uploads/product/1741688405-img_0902-(1).jpg', 247, '2025-03-11 10:20:05', '2025-03-11 10:20:05'),
(448, 'uploads/product/1741688678-img_0896-(1).jpg', 248, '2025-03-11 10:24:38', '2025-03-11 10:24:38'),
(449, 'uploads/product/1741770982-main_image_1741730512_2491.jpg', 249, '2025-03-12 09:16:22', '2025-03-12 09:16:22'),
(450, 'uploads/product/1741858808-1740042066-product_1738497511_7661.jpg', 250, '2025-03-13 09:40:08', '2025-03-13 09:40:08'),
(451, 'uploads/product/1752743220-download-(6).jpeg', 251, '2025-07-17 09:07:00', '2025-07-17 09:07:00'),
(452, 'uploads/product/1752815638-celebrat-sw2pro-01-500x500.webp', 252, '2025-07-18 05:13:58', '2025-07-18 05:13:58'),
(453, 'uploads/product/1753624434-whatsapp-image-2025-07-21-at-06.08.00_1ee9903f.jpg', 253, '2025-07-27 13:53:54', '2025-07-27 13:53:54'),
(454, 'uploads/product/1753624684-whatsapp-image-2025-07-21-at-06.08.02_35663514.jpg', 254, '2025-07-27 13:58:04', '2025-07-27 13:58:04'),
(455, 'uploads/product/1753624867-whatsapp-image-2025-07-21-at-06.08.05_e0318e1c.jpg', 255, '2025-07-27 14:01:07', '2025-07-27 14:01:07'),
(456, 'uploads/product/1763279255-whatsapp-image-2025-11-16-at-12.49.51_d81d9103.jpg', 256, '2025-11-16 07:47:35', '2025-11-16 07:47:35'),
(457, 'uploads/product/1763309497-whatsapp-image-2025-11-16-at-12.49.53_a6de717b.jpg', 257, '2025-11-16 16:11:37', '2025-11-16 16:11:37'),
(458, 'uploads/product/1763310116-whatsapp-image-2025-11-16-at-12.49.53_14c81fa0.jpg', 258, '2025-11-16 16:21:56', '2025-11-16 16:21:56'),
(459, 'uploads/product/1763311111-whatsapp-image-2025-11-16-at-22.30.16_c0a6f61c.jpg', 259, '2025-11-16 16:38:31', '2025-11-16 16:38:31'),
(460, 'uploads/product/1763313654-whatsapp-image-2025-11-16-at-23.02.16_b4fe1485.jpg', 260, '2025-11-16 17:20:54', '2025-11-16 17:20:54'),
(461, 'uploads/product/1763314121-whatsapp-image-2025-11-16-at-23.02.15_6f265a09.jpg', 261, '2025-11-16 17:28:41', '2025-11-16 17:28:41'),
(462, 'uploads/product/1763314391-whatsapp-image-2025-11-16-at-23.02.16_4ccf2b0e.jpg', 262, '2025-11-16 17:33:11', '2025-11-16 17:33:11'),
(463, 'uploads/product/1763314752-whatsapp-image-2025-11-16-at-23.02.16_e8c62107.jpg', 263, '2025-11-16 17:39:12', '2025-11-16 17:39:12'),
(464, 'uploads/product/1764005928-whatsapp-image-2025-11-24-at-23.32.27_5a434523.jpg', 264, '2025-11-24 17:38:48', '2025-11-24 17:38:48'),
(465, 'uploads/product/1764007418-whatsapp-image-2025-11-24-at-23.54.58_7f724b3a.jpg', 265, '2025-11-24 18:03:38', '2025-11-24 18:03:38'),
(466, 'uploads/product/1764010078-whatsapp-image-2025-11-25-at-00.14.11_fb6b4ffa.jpg', 266, '2025-11-24 18:47:58', '2025-11-24 18:47:58'),
(467, 'uploads/product/1764067490-1741603064-product_1737539080_6757.webp', 267, '2025-11-25 10:44:51', '2025-11-25 10:44:51'),
(468, 'uploads/product/1764145024-levi\'s-dusty-blue.jpg', 268, '2025-11-26 08:17:04', '2025-11-26 08:17:04'),
(469, 'uploads/product/1764147610-levi\'s-dusty-blue.jpg', 269, '2025-11-26 09:00:10', '2025-11-26 09:00:10'),
(470, 'uploads/product/1764227019-levi\'s-blue.jpg', 270, '2025-11-27 07:03:39', '2025-11-27 07:03:39'),
(471, 'uploads/product/1764236359-levi\'s-dark-ash.jpg', 271, '2025-11-27 09:39:19', '2025-11-27 09:39:19'),
(472, 'uploads/product/1764236705-levi\'s-navy-blue.jpg', 272, '2025-11-27 09:45:05', '2025-11-27 09:45:05'),
(473, 'uploads/product/1764237125-levi\'s-indigo-blue.jpg', 273, '2025-11-27 09:52:05', '2025-11-27 09:52:05'),
(474, 'uploads/product/1764237540-levi\'s-black-wash.jpg', 274, '2025-11-27 09:59:00', '2025-11-27 09:59:00'),
(475, 'uploads/product/1764237981-levi\'s-z-black.jpg', 275, '2025-11-27 10:06:21', '2025-11-27 10:06:21'),
(476, 'uploads/product/1764238724-th-dark-ash.jpg', 276, '2025-11-27 10:18:44', '2025-11-27 10:18:44'),
(477, 'uploads/product/1764239167-th-light-ash.jpg', 277, '2025-11-27 10:26:07', '2025-11-27 10:26:07'),
(478, 'uploads/product/1764248611-levis-acid-blue.jpeg', 278, '2025-11-27 13:03:31', '2025-11-27 13:03:31'),
(479, 'uploads/product/1764252256-levi\'s-grey.jpeg', 279, '2025-11-27 14:04:16', '2025-11-27 14:04:16'),
(480, 'uploads/product/1764253072-levi\'s-grey-wash.jpeg', 280, '2025-11-27 14:17:52', '2025-11-27 14:17:52'),
(481, 'uploads/product/1764253357-levi\'s-ash.jpeg', 281, '2025-11-27 14:22:37', '2025-11-27 14:22:37'),
(482, 'uploads/product/1764253751-ae-z-black.jpg', 282, '2025-11-27 14:29:11', '2025-11-27 14:29:11'),
(483, 'uploads/product/1764254116-ae-light-blue.jpeg', 283, '2025-11-27 14:35:16', '2025-11-27 14:35:16'),
(484, 'uploads/product/1764301456-ae-blue.jpeg', 284, '2025-11-28 03:44:16', '2025-11-28 03:44:16'),
(485, 'uploads/product/1764301735-ae-navy-blue.jpeg', 285, '2025-11-28 03:48:55', '2025-11-28 03:48:55'),
(486, 'uploads/product/1772546647-levis-blue.jpeg', 286, '2026-03-03 14:04:07', '2026-03-03 14:04:07'),
(487, 'uploads/product/1772546969-levis-mid-blue.jpeg', 287, '2026-03-03 14:09:29', '2026-03-03 14:09:29'),
(488, 'uploads/product/1772547148-levis-light-blue.jpeg', 288, '2026-03-03 14:12:28', '2026-03-03 14:12:28');

-- --------------------------------------------------------

--
-- Table structure for table `products`
--

CREATE TABLE `products` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `name` varchar(255) NOT NULL,
  `slug` varchar(255) DEFAULT NULL,
  `category_id` int(11) NOT NULL,
  `brand_id` int(11) DEFAULT NULL,
  `product_code` varchar(155) DEFAULT NULL,
  `purchase_price` int(11) DEFAULT 0,
  `old_price` int(11) DEFAULT NULL,
  `new_price` int(11) NOT NULL,
  `product_weight` varchar(255) DEFAULT NULL,
  `stock` int(11) NOT NULL,
  `short_description` text NOT NULL,
  `description` longtext DEFAULT NULL,
  `meta_description` text DEFAULT NULL,
  `ingredients` longtext DEFAULT NULL,
  `how_to_use` longtext DEFAULT NULL,
  `topsale` tinyint(4) DEFAULT NULL,
  `feature_product` tinyint(4) DEFAULT NULL,
  `new_arival` tinyint(1) NOT NULL DEFAULT 1,
  `trending` tinyint(1) NOT NULL DEFAULT 0,
  `campaign_id` int(11) DEFAULT NULL,
  `status` tinyint(4) NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `products`
--

INSERT INTO `products` (`id`, `name`, `slug`, `category_id`, `brand_id`, `product_code`, `purchase_price`, `old_price`, `new_price`, `product_weight`, `stock`, `short_description`, `description`, `meta_description`, `ingredients`, `how_to_use`, `topsale`, `feature_product`, `new_arival`, `trending`, `campaign_id`, `status`, `created_at`, `updated_at`) VALUES
(269, 'Levis Dusty Blue', 'levis-dusty-blue-268', 202, 45, 'PK0268', 600, 1550, 1150, NULL, 62, '<p>Item - Levis Jeans Pants&nbsp;</p><p>Fabric - 98% Cotton 2% Spandex&nbsp;</p><p>Style - Slim Fit&nbsp;</p><p>Stretch - Stretchable&nbsp;</p><p>Color - As per picture</p>', '<p>Levis Dusty Blue</p>', 'Item - Levis Jeans Pants \r\n\r\nFabric - 98% Cotton 2% Spandex \r\n\r\nStyle - Slim Fit \r\n\r\nStretch - Stretchable \r\n\r\nColor - As per picture', NULL, NULL, 1, 0, 1, 0, NULL, 1, '2025-11-26 09:00:10', '2026-03-03 13:05:09'),
(270, 'Levis Deep Blue', 'levis-deep-blue-270', 202, 45, 'PK0270', 600, 1550, 1150, NULL, 53, '<p>Item - Levis Deep Blue&nbsp;</p><p>Fabric - 98% Cotton 2% Spandex&nbsp;</p><p>Style - Slim Fit&nbsp;</p><p>Stretch - Stretchable&nbsp;</p><p>Color - As per picture</p>', '<p>Levis deep blue jeans pants</p>', 'Levis deep blue jeans pants', NULL, NULL, 1, 0, 1, 0, NULL, 1, '2025-11-27 07:03:39', '2026-01-01 09:05:01'),
(271, 'Levis Dark Ash', 'levis-dark-ash-271', 202, 45, 'PK0271', 600, 1550, 1150, NULL, 58, '<p>Item - Levis Dark Ash&nbsp;</p><p>Fabric - 98% Cotton 2% Spandex&nbsp;</p><p>Style - Slim Fit&nbsp;</p><p>Stretch - Stretchable&nbsp;</p><p>Color - As per picture</p>', '<p>Levis Dark Ash Jeans Pants</p>', 'Levis Dark Ash', NULL, NULL, 1, 0, 1, 0, NULL, 1, '2025-11-27 09:39:19', '2025-12-07 18:55:49'),
(272, 'Levis Navy Blue', 'levis-navy-blue-272', 202, 45, 'PK0272', 600, 1550, 1150, NULL, 11, '<p>Item - Levis Jeans Pants&nbsp;</p><p>Fabric - 98% Cotton 2% spendex&nbsp;</p><p>Style - Slim Fit&nbsp;</p><p>Stretch - Stretchable&nbsp;</p><p>Color - As per picture</p>', '<p>Levis Navy Blue Jeans Pant</p>', 'Levis Navy Blue Jeans Pant', NULL, NULL, 1, 0, 1, 0, NULL, 1, '2025-11-27 09:45:05', '2025-12-17 06:26:46'),
(273, 'Levis Indigo Blue', 'levis-indigo-blue-273', 202, 45, 'PK0273', 600, 1550, 1150, NULL, 24, '<p>Item - Levis Indigo Blue&nbsp;</p><p>Fabric - 98% Cotton 2% spandex&nbsp;</p><p>Style - Slim Fit&nbsp;</p><p>Stretch - Stretchable&nbsp;</p><p>Color - As per picture</p>', '<p>Levis Indigo Blue Jeans Pants</p>', 'Levis Indigo Blue Jeans Pants', NULL, NULL, 1, 0, 1, 0, NULL, 1, '2025-11-27 09:52:05', '2025-11-27 09:52:05'),
(274, 'Levis Black Wash', 'levis-black-wash-274', 202, 45, 'PK0274', 600, 1550, 1150, NULL, 18, '<p>Item - Levis Black Wash&nbsp;</p><p>Fabric - 98% Cotton 2% Spandex&nbsp;</p><p>Style - Slim Fit&nbsp;</p><p>Stretch - Stretchable&nbsp;</p><p>Color - As per picture</p>', '<p>Levis Black Wash Jeans Pants</p>', 'Levis Black Wash Jeans Pants', NULL, NULL, 1, 0, 1, 0, NULL, 1, '2025-11-27 09:59:00', '2025-11-27 09:59:00'),
(275, 'Levis Z Black', 'levis-z-black-275', 202, 45, 'PK0275', 600, 1550, 1150, NULL, 25, '<p>Item - Levis Z Black&nbsp;</p><p>Fabric - 98% Cotton 2% Spandex&nbsp;</p><p>Style - Slim Fit&nbsp;</p><p>Stretch - Stretchable&nbsp;</p><p>Color - As per picture</p>', '<p>Levis Z Black Jeans Pants</p>', 'Levis Z Black Jeans Pants', NULL, NULL, 1, 0, 1, 0, NULL, 1, '2025-11-27 10:06:21', '2025-11-27 10:06:21'),
(276, 'Tommy Hilfiger Dark Ash', 'tommy-hilfiger-dark-ash-276', 200, 44, 'PK0276', 600, 1850, 1150, NULL, 12, '<p>Item - Tommy Hilfiger Dark Ash&nbsp;</p><p>Fabric - 98% Cotton 2% Spandex&nbsp;</p><p>Style - Slim Fit&nbsp;</p><p>Stretch - Stretchable&nbsp;</p><p>Color - As per picture</p>', 'Tommy Hilfiger Dark Ash', 'Tommy Hilfiger Dark Ash', NULL, NULL, 1, 1, 1, 1, NULL, 1, '2025-11-27 10:18:44', '2025-11-27 10:20:16'),
(277, 'Tommy Hilfiger Light Ash', 'tommy-hilfiger-light-ash-277', 200, 44, 'PK0277', 600, 1850, 1150, NULL, 34, '<p>Item - Tommy Hilfiger Light Ash&nbsp;</p><p>Fabric - 99% Cotton 1% Spandex&nbsp;</p><p>Style - Slim Fit&nbsp;</p><p>Stretch - Stretchable&nbsp;</p><p>Color - As per Picture</p>', '<p>Tommy Hilfiger Light Ash Jeans Pants</p>', 'Tommy Hilfiger Light Ash', NULL, NULL, 1, 1, 1, 1, NULL, 1, '2025-11-27 10:26:07', '2025-12-01 17:14:07'),
(278, 'Levis Acid Wash', 'levis-acid-wash-278', 202, 45, 'PK0278', 600, 1550, 1150, NULL, 27, '<p>Item - Levis Acid Wash Blue&nbsp;</p><p>Fabric - 98% Cotton 2% Spandex&nbsp;</p><p>Style - Slim fit&nbsp;</p><p>stretch - Stretchable&nbsp;</p><p>Color - As per picture</p>', '<p>Levis acid wash blue</p>', 'Levis acid wash blue', NULL, NULL, 1, 1, 0, 1, NULL, 1, '2025-11-27 13:03:31', '2026-01-01 11:04:15'),
(279, 'Levis Grey', 'levis-grey-279', 202, 45, 'PK0279', 600, 1550, 1150, NULL, 25, '<p>Item - Levis Grey&nbsp;</p><p>Fabric - 98% Cotton 2% spandex&nbsp;</p><p>Style - Slim Fit&nbsp;</p><p>Stretch - Stretchable&nbsp;</p><p>Color - As per picture</p>', '<p>Levis Grey Jeans Pants</p>', 'Levis Grey Jeans Pants', NULL, NULL, 1, 0, 1, 0, NULL, 1, '2025-11-27 14:04:16', '2025-11-27 14:04:16'),
(280, 'Levis Grey Wash', 'levis-grey-wash-280', 202, 45, 'PK0280', 600, 1550, 1150, NULL, 14, '<p>Item - Levis Grey Wash&nbsp;</p><p>Fabric - 98% Cotton 2% Spandex&nbsp;</p><p>Style - Slim Fit&nbsp;</p><p>Stretch - Stretchable&nbsp;</p><p>Color - As per picture</p>', '<p>Levis Grey Wash</p>', 'Levis Grey Wash', NULL, NULL, 1, 1, 0, 1, NULL, 1, '2025-11-27 14:17:52', '2025-11-27 14:17:52'),
(281, 'Levis Ash', 'levis-ash-281', 202, 45, 'PK0281', 600, 1550, 1150, NULL, 10, '<p>Item - Levis Ash&nbsp;</p><p>Fabric - 98% Cotton 2% Spandex&nbsp;</p><p>Style - Slim Fit&nbsp;</p><p>Stretch - Stretchable&nbsp;</p><p>Color - As per picture</p>', '<p>Levis Ash</p>', 'Levis Ash', NULL, NULL, 1, 1, 0, 1, NULL, 1, '2025-11-27 14:22:37', '2026-01-06 05:58:07'),
(282, 'American Eagle Z Black', 'american-eagle-z-black-282', 201, 42, 'PK0282', 600, 1450, 1050, NULL, 18, '<p>Item - AE Z Black&nbsp;</p><p>Fabric - 98% Cotton 2% Spandex&nbsp;</p><p>Style - Slim Fit&nbsp;</p><p>Stretch - Stretchable&nbsp;</p><p>Color - As per picture</p>', '<p>AE Z Black</p>', 'AE Z Black', NULL, NULL, 1, 1, 1, 1, NULL, 1, '2025-11-27 14:29:11', '2026-04-28 05:48:20'),
(283, 'American Eagle Light Blue', 'american-eagle-light-blue-283', 201, 42, 'PK0283', 600, 1550, 1150, NULL, 23, '<p>Item - American Eagle Light Blue&nbsp;</p><p>Fabric - 98% Cotton 2% Spandex&nbsp;</p><p>Style - Slim Fit&nbsp;</p><p>Stretch - Stretchable&nbsp;</p><p>Color - As per picture</p>', '<p>AE Light Blue</p>', 'AE Light Blue', NULL, NULL, 1, 1, 1, 1, NULL, 1, '2025-11-27 14:35:16', '2025-11-27 14:35:16'),
(284, 'American Eagle Blue', 'american-eagle-blue-284', 201, 42, 'PK0284', 600, 1450, 1050, NULL, 17, '<p>Item - American Eagle Blue&nbsp;</p><p>Fabric - 98% Cotton 2% Spandex&nbsp;</p><p>Style - Slim Fit&nbsp;</p><p>Stretch - Stretchable&nbsp;</p><p>Color - As per picture</p>', '<p>American Eagle Blue</p>', 'American Eagle Blue', NULL, NULL, 1, 0, 0, 1, NULL, 1, '2025-11-28 03:44:16', '2025-11-28 03:49:17'),
(285, 'American Eagle Navy Blue', 'american-eagle-navy-blue-285', 201, 42, 'PK0285', 600, 1450, 1050, NULL, 15, '<p>Item - American Eagle Navy Blue&nbsp;</p><p>Fabric - 98% Cotton 2% Spandex&nbsp;</p><p>Style - Slim Fit&nbsp;</p><p>Stretch - Stretchable&nbsp;</p><p>Color - As per picture</p>', '<p>AE Navy Blue</p>', 'AE Navy Blue', NULL, NULL, 1, 1, 1, 1, NULL, 1, '2025-11-28 03:48:55', '2025-11-28 03:48:55'),
(286, 'levis blue', 'levis-blue-286', 202, 45, 'PK0286', 600, 1550, 1150, NULL, 36, '<p>Brand - Levis Blue</p><p>Fabric - 98% Cotton 2% Spandex</p><p>Stretch - Streatchable</p><p>Color - As per picture</p>', '<p>Brand - Levis Blue</p><p>Fabric - 98% Cotton 2% Spandex</p><p>Stretch - Streatchable</p><p>Color - As per picture</p>', 'Brand - Levis Blue\r\n\r\nFabric - 98% Cotton 2% Spandex\r\n\r\nStretch - Streatchable\r\n\r\nColor - As per picture', NULL, NULL, 1, 0, 1, 1, NULL, 1, '2026-03-03 14:04:07', '2026-03-03 14:04:07'),
(287, 'levis Mid Blue', 'levis-mid-blue-287', 202, 45, 'PK0287', 600, 1550, 1150, NULL, 40, '<p>Brand - Levis Mid Blue</p><p>Fabric - 98% Cotton 2% Spandex</p><p>Streach - Streatchable</p><p>Color - As per picture</p>', '<p>Brand - Levis Mid Blue</p><p>Fabric - 98% Cotton 2% Spandex</p><p>Streach - Streatchable</p><p>Color - As per picture</p>', 'Brand - Levis Mid Blue\r\n\r\nFabric - 98% Cotton 2% Spandex\r\n\r\nStreach - Streatchable\r\n\r\nColor - As per picture', NULL, NULL, 1, 0, 1, 1, NULL, 1, '2026-03-03 14:09:29', '2026-03-03 14:09:29'),
(288, 'Levis light Blue', 'levis-light-blue-288', 202, 45, 'PK0288', 600, 1550, 1150, NULL, 32, '<p>Brand - Levis Light Blue</p><p>Fabric - 98% Cotton 2% Spandex</p><p>Streach - Streatchable</p><p>Color - As per picture</p>', '<p>Brand - Levis Light Blue</p><p>Fabric - 98% Cotton 2% Spandex</p><p>Streach - Streatchable</p><p>Color - As per picture</p>', 'Brand - Levis Light Blue\r\n\r\nFabric - 98% Cotton 2% Spandex\r\n\r\nStreach - Streatchable\r\n\r\nColor - As per picture', NULL, NULL, 1, 0, 1, 1, NULL, 1, '2026-03-03 14:12:28', '2026-03-03 14:12:28');

-- --------------------------------------------------------

--
-- Table structure for table `productsizes`
--

CREATE TABLE `productsizes` (
  `id` int(10) UNSIGNED NOT NULL,
  `product_id` int(11) NOT NULL,
  `size_id` int(11) NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `productsizes`
--

INSERT INTO `productsizes` (`id`, `product_id`, `size_id`, `created_at`, `updated_at`) VALUES
(1, 105, 1, '2023-08-17 17:29:32', '2023-08-17 17:29:32'),
(4, 106, 1, '2023-09-09 07:26:45', '2023-09-09 07:26:45'),
(5, 106, 2, '2023-09-09 07:26:45', '2023-09-09 07:26:45'),
(6, 106, 3, '2023-09-09 07:26:45', '2023-09-09 07:26:45'),
(7, 1, 1, '2023-09-12 11:36:01', '2023-09-12 11:36:01'),
(8, 1, 2, '2023-09-12 11:36:01', '2023-09-12 11:36:01'),
(9, 108, 1, '2023-09-28 04:08:40', '2023-09-28 04:08:40'),
(10, 108, 3, '2023-09-28 04:08:40', '2023-09-28 04:08:40'),
(11, 112, 3, '2023-10-01 23:07:04', '2023-10-01 23:07:04'),
(13, 72, 4, '2023-10-03 07:11:53', '2023-10-03 07:11:53'),
(14, 114, 3, '2023-10-03 22:02:35', '2023-10-03 22:02:35'),
(15, 115, 3, '2023-10-03 22:05:15', '2023-10-03 22:05:15'),
(16, 116, 3, '2023-10-03 22:07:51', '2023-10-03 22:07:51'),
(17, 117, 3, '2023-10-03 22:15:40', '2023-10-03 22:15:40'),
(18, 119, 3, '2023-10-04 00:48:11', '2023-10-04 00:48:11'),
(23, 124, 6, '2023-10-04 01:01:52', '2023-10-04 01:01:52'),
(25, 126, 4, '2023-10-04 10:33:12', '2023-10-04 10:33:12'),
(26, 128, 4, '2023-10-04 10:37:24', '2023-10-04 10:37:24'),
(27, 165, 2, '2023-10-11 22:30:04', '2023-10-11 22:30:04'),
(28, 165, 3, '2023-10-11 22:30:04', '2023-10-11 22:30:04'),
(29, 165, 4, '2023-10-11 22:30:04', '2023-10-11 22:30:04'),
(30, 191, 2, '2023-11-24 01:31:17', '2023-11-24 01:31:17'),
(31, 191, 3, '2023-11-24 01:31:17', '2023-11-24 01:31:17'),
(32, 191, 4, '2023-11-24 01:31:17', '2023-11-24 01:31:17'),
(35, 53, 1, '2024-02-27 22:33:39', '2024-02-27 22:33:39'),
(36, 53, 3, '2024-02-27 22:33:39', '2024-02-27 22:33:39'),
(37, 53, 4, '2024-02-27 22:33:39', '2024-02-27 22:33:39'),
(38, 80, 3, '2025-02-05 04:37:18', '2025-02-05 04:37:18'),
(39, 80, 4, '2025-02-05 04:37:18', '2025-02-05 04:37:18'),
(40, 80, 6, '2025-02-05 04:37:18', '2025-02-05 04:37:18'),
(41, 81, 3, '2025-02-05 04:38:56', '2025-02-05 04:38:56'),
(42, 81, 4, '2025-02-05 04:38:56', '2025-02-05 04:38:56'),
(43, 81, 6, '2025-02-05 04:38:56', '2025-02-05 04:38:56'),
(44, 82, 3, '2025-02-05 04:39:41', '2025-02-05 04:39:41'),
(45, 82, 4, '2025-02-05 04:39:41', '2025-02-05 04:39:41'),
(46, 82, 6, '2025-02-05 04:39:41', '2025-02-05 04:39:41'),
(47, 83, 3, '2025-02-05 04:40:24', '2025-02-05 04:40:24'),
(48, 83, 4, '2025-02-05 04:40:24', '2025-02-05 04:40:24'),
(49, 83, 6, '2025-02-05 04:40:24', '2025-02-05 04:40:24'),
(50, 84, 3, '2025-02-05 04:41:05', '2025-02-05 04:41:05'),
(51, 84, 4, '2025-02-05 04:41:05', '2025-02-05 04:41:05'),
(52, 84, 6, '2025-02-05 04:41:05', '2025-02-05 04:41:05'),
(53, 85, 3, '2025-02-05 04:41:12', '2025-02-05 04:41:12'),
(54, 85, 4, '2025-02-05 04:41:12', '2025-02-05 04:41:12'),
(55, 85, 6, '2025-02-05 04:41:12', '2025-02-05 04:41:12'),
(56, 86, 3, '2025-02-05 04:42:17', '2025-02-05 04:42:17'),
(57, 86, 4, '2025-02-05 04:42:17', '2025-02-05 04:42:17'),
(58, 86, 6, '2025-02-05 04:42:17', '2025-02-05 04:42:17'),
(59, 87, 3, '2025-02-05 04:42:58', '2025-02-05 04:42:58'),
(60, 87, 4, '2025-02-05 04:42:58', '2025-02-05 04:42:58'),
(61, 87, 6, '2025-02-05 04:42:58', '2025-02-05 04:42:58'),
(62, 88, 3, '2025-02-05 04:43:52', '2025-02-05 04:43:52'),
(63, 88, 4, '2025-02-05 04:43:52', '2025-02-05 04:43:52'),
(64, 88, 6, '2025-02-05 04:43:52', '2025-02-05 04:43:52'),
(65, 89, 3, '2025-02-05 04:44:35', '2025-02-05 04:44:35'),
(66, 89, 4, '2025-02-05 04:44:35', '2025-02-05 04:44:35'),
(67, 89, 6, '2025-02-05 04:44:35', '2025-02-05 04:44:35'),
(68, 90, 3, '2025-02-05 04:44:55', '2025-02-05 04:44:55'),
(69, 90, 4, '2025-02-05 04:44:55', '2025-02-05 04:44:55'),
(70, 90, 6, '2025-02-05 04:44:55', '2025-02-05 04:44:55'),
(71, 91, 3, '2025-02-05 04:45:19', '2025-02-05 04:45:19'),
(72, 91, 4, '2025-02-05 04:45:19', '2025-02-05 04:45:19'),
(73, 91, 6, '2025-02-05 04:45:19', '2025-02-05 04:45:19'),
(74, 92, 3, '2025-02-05 04:49:00', '2025-02-05 04:49:00'),
(75, 92, 4, '2025-02-05 04:49:00', '2025-02-05 04:49:00'),
(76, 92, 6, '2025-02-05 04:49:00', '2025-02-05 04:49:00'),
(77, 93, 3, '2025-02-06 08:52:27', '2025-02-06 08:52:27'),
(78, 93, 4, '2025-02-06 08:52:27', '2025-02-06 08:52:27'),
(79, 93, 6, '2025-02-06 08:52:27', '2025-02-06 08:52:27'),
(80, 94, 3, '2025-02-06 08:54:08', '2025-02-06 08:54:08'),
(81, 94, 4, '2025-02-06 08:54:08', '2025-02-06 08:54:08'),
(82, 94, 6, '2025-02-06 08:54:08', '2025-02-06 08:54:08'),
(83, 95, 3, '2025-02-06 08:56:00', '2025-02-06 08:56:00'),
(84, 95, 4, '2025-02-06 08:56:00', '2025-02-06 08:56:00'),
(85, 95, 6, '2025-02-06 08:56:00', '2025-02-06 08:56:00'),
(86, 96, 3, '2025-02-06 09:28:29', '2025-02-06 09:28:29'),
(87, 96, 4, '2025-02-06 09:28:29', '2025-02-06 09:28:29'),
(88, 96, 6, '2025-02-06 09:28:29', '2025-02-06 09:28:29');

-- --------------------------------------------------------

--
-- Table structure for table `product_offercategories`
--

CREATE TABLE `product_offercategories` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `product_id` bigint(20) UNSIGNED NOT NULL,
  `offercategory_id` bigint(20) UNSIGNED NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `product_offercategories`
--

INSERT INTO `product_offercategories` (`id`, `product_id`, `offercategory_id`, `created_at`, `updated_at`) VALUES
(23, 70, 1, '2024-10-10 09:41:49', '2024-10-10 09:41:49'),
(24, 70, 3, '2024-10-10 09:41:49', '2024-10-10 09:41:49'),
(36, 71, 1, '2024-11-04 10:15:23', '2024-11-04 10:15:23'),
(37, 71, 3, '2024-11-04 10:15:23', '2024-11-04 10:15:23'),
(38, 69, 1, '2024-11-04 10:15:48', '2024-11-04 10:15:48'),
(39, 69, 3, '2024-11-04 10:15:48', '2024-11-04 10:15:48'),
(40, 68, 3, '2024-11-04 10:16:26', '2024-11-04 10:16:26'),
(41, 72, 1, '2024-11-20 06:36:09', '2024-11-20 06:36:09'),
(42, 72, 3, '2024-11-20 06:36:09', '2024-11-20 06:36:09'),
(45, 74, 1, '2024-11-20 07:22:16', '2024-11-20 07:22:16'),
(46, 74, 3, '2024-11-20 07:22:16', '2024-11-20 07:22:16'),
(47, 73, 1, '2024-11-20 07:34:43', '2024-11-20 07:34:43'),
(48, 73, 3, '2024-11-20 07:34:43', '2024-11-20 07:34:43'),
(51, 77, 1, '2025-01-22 09:14:18', '2025-01-22 09:14:18'),
(52, 77, 3, '2025-01-22 09:14:18', '2025-01-22 09:14:18'),
(53, 80, 1, '2025-02-05 04:37:18', '2025-02-05 04:37:18'),
(54, 81, 1, '2025-02-05 04:38:56', '2025-02-05 04:38:56'),
(55, 82, 1, '2025-02-05 04:39:41', '2025-02-05 04:39:41'),
(56, 83, 1, '2025-02-05 04:40:24', '2025-02-05 04:40:24'),
(57, 84, 1, '2025-02-05 04:41:05', '2025-02-05 04:41:05'),
(58, 85, 1, '2025-02-05 04:41:12', '2025-02-05 04:41:12'),
(59, 86, 1, '2025-02-05 04:42:17', '2025-02-05 04:42:17'),
(60, 87, 1, '2025-02-05 04:42:58', '2025-02-05 04:42:58'),
(61, 88, 1, '2025-02-05 04:43:53', '2025-02-05 04:43:53'),
(62, 89, 1, '2025-02-05 04:44:35', '2025-02-05 04:44:35'),
(63, 90, 1, '2025-02-05 04:44:55', '2025-02-05 04:44:55'),
(64, 91, 1, '2025-02-05 04:45:21', '2025-02-05 04:45:21'),
(65, 92, 1, '2025-02-05 04:49:00', '2025-02-05 04:49:00'),
(66, 93, 1, '2025-02-06 08:52:27', '2025-02-06 08:52:27'),
(67, 94, 1, '2025-02-06 08:54:08', '2025-02-06 08:54:08'),
(68, 95, 1, '2025-02-06 08:56:00', '2025-02-06 08:56:00'),
(69, 96, 1, '2025-02-06 09:28:29', '2025-02-06 09:28:29'),
(71, 98, 1, '2025-02-11 09:18:50', '2025-02-11 09:18:50'),
(72, 100, 1, '2025-02-16 03:29:53', '2025-02-16 03:29:53'),
(73, 101, 1, '2025-02-16 03:56:51', '2025-02-16 03:56:51'),
(74, 102, 1, '2025-02-16 03:57:21', '2025-02-16 03:57:21'),
(75, 103, 1, '2025-02-16 04:03:40', '2025-02-16 04:03:40'),
(76, 104, 1, '2025-02-16 04:09:55', '2025-02-16 04:09:55'),
(77, 97, 1, '2025-02-16 08:50:05', '2025-02-16 08:50:05'),
(78, 149, 1, '2025-02-18 07:17:40', '2025-02-18 07:17:40'),
(79, 149, 3, '2025-02-18 07:17:40', '2025-02-18 07:17:40'),
(80, 157, 1, '2025-02-18 07:56:44', '2025-02-18 07:56:44'),
(81, 157, 3, '2025-02-18 07:56:44', '2025-02-18 07:56:44'),
(82, 168, 1, '2025-02-18 08:35:01', '2025-02-18 08:35:01'),
(83, 168, 3, '2025-02-18 08:35:01', '2025-02-18 08:35:01'),
(84, 169, 1, '2025-02-18 08:36:57', '2025-02-18 08:36:57'),
(85, 170, 1, '2025-02-18 08:46:38', '2025-02-18 08:46:38'),
(87, 171, 1, '2025-02-18 09:10:09', '2025-02-18 09:10:09'),
(88, 174, 1, '2025-02-18 10:28:28', '2025-02-18 10:28:28'),
(89, 176, 1, '2025-02-18 11:28:05', '2025-02-18 11:28:05'),
(100, 186, 1, '2025-02-20 18:34:38', '2025-02-20 18:34:38'),
(105, 177, 1, '2025-02-20 19:01:46', '2025-02-20 19:01:46'),
(106, 177, 3, '2025-02-20 19:01:46', '2025-02-20 19:01:46'),
(107, 190, 1, '2025-02-20 19:06:03', '2025-02-20 19:06:03'),
(108, 190, 3, '2025-02-20 19:06:03', '2025-02-20 19:06:03'),
(109, 191, 1, '2025-02-22 23:22:16', '2025-02-22 23:22:16'),
(110, 191, 3, '2025-02-22 23:22:16', '2025-02-22 23:22:16'),
(114, 193, 1, '2025-02-24 00:46:57', '2025-02-24 00:46:57'),
(115, 193, 3, '2025-02-24 00:46:57', '2025-02-24 00:46:57'),
(116, 194, 1, '2025-02-24 01:10:28', '2025-02-24 01:10:28'),
(117, 194, 3, '2025-02-24 01:10:28', '2025-02-24 01:10:28'),
(124, 196, 1, '2025-02-24 14:18:53', '2025-02-24 14:18:53'),
(125, 196, 3, '2025-02-24 14:18:53', '2025-02-24 14:18:53'),
(126, 197, 1, '2025-02-24 14:19:12', '2025-02-24 14:19:12'),
(127, 197, 3, '2025-02-24 14:19:12', '2025-02-24 14:19:12'),
(128, 198, 1, '2025-02-24 14:19:28', '2025-02-24 14:19:28'),
(129, 198, 3, '2025-02-24 14:19:28', '2025-02-24 14:19:28'),
(130, 199, 3, '2025-02-24 14:19:55', '2025-02-24 14:19:55'),
(131, 200, 3, '2025-02-24 14:21:44', '2025-02-24 14:21:44'),
(132, 201, 3, '2025-02-24 14:21:59', '2025-02-24 14:21:59'),
(133, 202, 1, '2025-02-24 14:22:43', '2025-02-24 14:22:43'),
(155, 207, 3, '2025-02-24 11:41:11', '2025-02-24 11:41:11'),
(156, 208, 1, '2025-02-24 11:47:47', '2025-02-24 11:47:47'),
(157, 208, 3, '2025-02-24 11:47:47', '2025-02-24 11:47:47'),
(188, 206, 1, '2025-02-26 08:49:24', '2025-02-26 08:49:24'),
(189, 206, 3, '2025-02-26 08:49:24', '2025-02-26 08:49:24'),
(190, 204, 1, '2025-02-26 08:49:51', '2025-02-26 08:49:51'),
(191, 204, 3, '2025-02-26 08:49:51', '2025-02-26 08:49:51'),
(192, 203, 1, '2025-02-26 08:50:13', '2025-02-26 08:50:13'),
(193, 203, 3, '2025-02-26 08:50:13', '2025-02-26 08:50:13'),
(194, 195, 1, '2025-02-26 08:50:27', '2025-02-26 08:50:27'),
(195, 195, 3, '2025-02-26 08:50:27', '2025-02-26 08:50:27'),
(196, 192, 1, '2025-02-26 08:50:44', '2025-02-26 08:50:44'),
(197, 192, 3, '2025-02-26 08:50:44', '2025-02-26 08:50:44'),
(200, 209, 1, '2025-02-27 09:53:43', '2025-02-27 09:53:43'),
(201, 209, 3, '2025-02-27 09:53:43', '2025-02-27 09:53:43'),
(202, 211, 3, '2025-02-27 09:56:32', '2025-02-27 09:56:32'),
(209, 212, 1, '2025-02-27 10:40:19', '2025-02-27 10:40:19'),
(210, 212, 3, '2025-02-27 10:40:19', '2025-02-27 10:40:19'),
(215, 210, 1, '2025-02-27 10:54:00', '2025-02-27 10:54:00'),
(216, 210, 3, '2025-02-27 10:54:00', '2025-02-27 10:54:00'),
(217, 213, 1, '2025-02-27 11:30:34', '2025-02-27 11:30:34'),
(218, 213, 3, '2025-02-27 11:30:34', '2025-02-27 11:30:34'),
(223, 214, 1, '2025-02-27 12:08:14', '2025-02-27 12:08:14'),
(224, 214, 3, '2025-02-27 12:08:14', '2025-02-27 12:08:14'),
(225, 215, 1, '2025-02-27 12:23:29', '2025-02-27 12:23:29'),
(226, 215, 3, '2025-02-27 12:23:29', '2025-02-27 12:23:29'),
(285, 219, 3, '2025-03-06 09:31:47', '2025-03-06 09:31:47'),
(286, 219, 6, '2025-03-06 09:31:47', '2025-03-06 09:31:47'),
(313, 220, 3, '2025-03-09 05:48:56', '2025-03-09 05:48:56'),
(314, 220, 6, '2025-03-09 05:48:56', '2025-03-09 05:48:56'),
(323, 221, 3, '2025-03-09 06:13:27', '2025-03-09 06:13:27'),
(337, 223, 3, '2025-03-09 08:48:41', '2025-03-09 08:48:41'),
(338, 223, 6, '2025-03-09 08:48:41', '2025-03-09 08:48:41'),
(367, 224, 3, '2025-03-09 10:14:06', '2025-03-09 10:14:06'),
(368, 224, 6, '2025-03-09 10:14:06', '2025-03-09 10:14:06'),
(371, 205, 3, '2025-03-09 13:25:41', '2025-03-09 13:25:41'),
(372, 226, 3, '2025-03-09 14:12:05', '2025-03-09 14:12:05'),
(373, 226, 6, '2025-03-09 14:12:05', '2025-03-09 14:12:05'),
(374, 227, 3, '2025-03-09 15:15:21', '2025-03-09 15:15:21'),
(375, 228, 3, '2025-03-09 15:19:07', '2025-03-09 15:19:07'),
(376, 229, 3, '2025-03-09 15:24:40', '2025-03-09 15:24:40'),
(377, 230, 3, '2025-03-09 15:24:57', '2025-03-09 15:24:57'),
(378, 231, 3, '2025-03-09 15:32:25', '2025-03-09 15:32:25'),
(379, 232, 3, '2025-03-09 15:41:15', '2025-03-09 15:41:15'),
(380, 233, 3, '2025-03-09 15:54:19', '2025-03-09 15:54:19'),
(419, 234, 3, '2025-03-10 03:34:56', '2025-03-10 03:34:56'),
(424, 235, 3, '2025-03-10 03:51:21', '2025-03-10 03:51:21'),
(425, 235, 6, '2025-03-10 03:51:21', '2025-03-10 03:51:21'),
(434, 216, 3, '2025-03-10 10:12:35', '2025-03-10 10:12:35'),
(435, 216, 6, '2025-03-10 10:12:35', '2025-03-10 10:12:35'),
(438, 239, 3, '2025-03-11 07:07:42', '2025-03-11 07:07:42'),
(439, 239, 6, '2025-03-11 07:07:42', '2025-03-11 07:07:42'),
(444, 241, 3, '2025-03-11 07:42:14', '2025-03-11 07:42:14'),
(445, 241, 6, '2025-03-11 07:42:14', '2025-03-11 07:42:14'),
(446, 243, 3, '2025-03-11 09:27:04', '2025-03-11 09:27:04'),
(447, 243, 6, '2025-03-11 09:27:04', '2025-03-11 09:27:04'),
(448, 244, 3, '2025-03-11 09:52:57', '2025-03-11 09:52:57'),
(451, 246, 3, '2025-03-11 10:13:36', '2025-03-11 10:13:36'),
(452, 249, 3, '2025-03-12 09:16:22', '2025-03-12 09:16:22'),
(453, 251, 3, '2025-07-17 09:06:59', '2025-07-17 09:06:59'),
(454, 251, 6, '2025-07-17 09:06:59', '2025-07-17 09:06:59'),
(457, 267, 3, '2025-11-25 10:46:27', '2025-11-25 10:46:27'),
(458, 267, 6, '2025-11-25 10:46:27', '2025-11-25 10:46:27'),
(469, 264, 3, '2025-11-25 10:59:27', '2025-11-25 10:59:27'),
(470, 264, 6, '2025-11-25 10:59:27', '2025-11-25 10:59:27');

-- --------------------------------------------------------

--
-- Table structure for table `questions`
--

CREATE TABLE `questions` (
  `id` int(10) UNSIGNED NOT NULL,
  `customer_id` bigint(20) UNSIGNED DEFAULT NULL,
  `user_id` bigint(20) UNSIGNED DEFAULT NULL,
  `question` text DEFAULT NULL,
  `answer` text DEFAULT NULL,
  `product_id` bigint(20) UNSIGNED NOT NULL,
  `status` varchar(55) NOT NULL DEFAULT 'pending',
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `reviews`
--

CREATE TABLE `reviews` (
  `id` int(10) UNSIGNED NOT NULL,
  `name` varchar(255) NOT NULL,
  `email` varchar(55) NOT NULL,
  `rating` varchar(4) NOT NULL,
  `review` text NOT NULL,
  `product_id` int(11) NOT NULL,
  `image` varchar(255) DEFAULT NULL,
  `status` varchar(55) NOT NULL DEFAULT 'pending',
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `roles`
--

CREATE TABLE `roles` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `name` varchar(255) NOT NULL,
  `guard_name` varchar(255) NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `roles`
--

INSERT INTO `roles` (`id`, `name`, `guard_name`, `created_at`, `updated_at`) VALUES
(1, 'Admin', 'web', '2023-01-11 06:33:09', '2023-01-11 06:33:09'),
(3, 'Editor', 'web', '2023-01-19 06:41:33', '2023-01-19 06:41:33'),
(4, 'Salesman', 'web', '2023-01-19 06:42:28', '2023-01-19 06:42:28');

-- --------------------------------------------------------

--
-- Table structure for table `role_has_permissions`
--

CREATE TABLE `role_has_permissions` (
  `permission_id` bigint(20) UNSIGNED NOT NULL,
  `role_id` bigint(20) UNSIGNED NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `role_has_permissions`
--

INSERT INTO `role_has_permissions` (`permission_id`, `role_id`) VALUES
(1, 1),
(2, 1),
(3, 1),
(4, 1),
(5, 1),
(5, 4),
(6, 1),
(7, 1),
(7, 3),
(8, 1),
(8, 3),
(9, 1),
(9, 3),
(10, 1),
(11, 1),
(12, 1),
(13, 1),
(14, 1),
(15, 1),
(16, 1),
(17, 1),
(18, 1),
(19, 1),
(20, 1),
(21, 1),
(22, 1),
(23, 1),
(24, 1),
(25, 1),
(26, 1),
(27, 1),
(27, 3),
(28, 1),
(29, 1),
(30, 1),
(31, 1),
(32, 1),
(33, 1),
(34, 1),
(35, 1),
(36, 1),
(37, 1),
(38, 1),
(39, 1),
(40, 1),
(41, 1),
(42, 1),
(43, 1),
(44, 1),
(49, 1),
(50, 1),
(51, 1),
(51, 3),
(52, 1),
(53, 1),
(54, 1),
(55, 1),
(56, 1),
(57, 1),
(58, 1),
(59, 1),
(60, 1),
(61, 1),
(62, 1),
(63, 1),
(64, 1),
(65, 1),
(66, 1),
(67, 1),
(68, 1),
(69, 1),
(70, 1),
(71, 1),
(72, 1),
(73, 1),
(74, 1),
(75, 1),
(76, 1),
(77, 1),
(78, 1),
(79, 1),
(80, 1),
(81, 1),
(82, 1),
(83, 1),
(84, 1),
(85, 1),
(86, 1),
(87, 1),
(88, 1),
(89, 1),
(90, 1),
(91, 1),
(92, 1),
(93, 1);

-- --------------------------------------------------------

--
-- Table structure for table `sections`
--

CREATE TABLE `sections` (
  `id` int(11) NOT NULL,
  `title` varchar(255) NOT NULL,
  `slug` varchar(250) DEFAULT NULL,
  `status` tinyint(1) NOT NULL DEFAULT 1,
  `created_at` timestamp NOT NULL DEFAULT current_timestamp(),
  `updated_at` timestamp NOT NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=latin1 COLLATE=latin1_swedish_ci;

--
-- Dumping data for table `sections`
--

INSERT INTO `sections` (`id`, `title`, `slug`, `status`, `created_at`, `updated_at`) VALUES
(1, 'Shop By Categories', 'shop-by-categories', 1, '2025-02-04 07:17:36', '2025-02-10 08:03:25'),
(2, 'Shop By Sub-Categories', 'shop-by-sub-categories', 1, '2025-02-04 07:17:54', '2025-02-10 10:59:39'),
(3, 'NEW ARRIVAL PRODUCTS', 'new-arrival-products', 1, '2025-02-04 07:18:13', '2025-02-10 10:59:36'),
(4, 'BEST SELLING PRODUCTS', 'best-selling-products', 1, '2025-02-04 07:18:27', '2025-02-10 10:59:34'),
(5, 'TRENDING PRODUCTS', 'trending-products', 1, '2025-02-04 07:18:43', '2025-02-10 10:59:30'),
(6, 'FEATURED PRODUCTS', 'featured-products', 1, '2025-02-04 07:19:05', '2025-02-10 10:59:09');

-- --------------------------------------------------------

--
-- Table structure for table `shippings`
--

CREATE TABLE `shippings` (
  `id` int(10) UNSIGNED NOT NULL,
  `order_id` int(11) NOT NULL,
  `customer_id` int(11) NOT NULL,
  `name` varchar(155) NOT NULL,
  `phone` varchar(55) NOT NULL,
  `email` varchar(255) DEFAULT NULL,
  `address` varchar(256) DEFAULT NULL,
  `thana` varchar(255) DEFAULT NULL,
  `zilla` varchar(255) DEFAULT NULL,
  `area` varchar(256) DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `shippings`
--

INSERT INTO `shippings` (`id`, `order_id`, `customer_id`, `name`, `phone`, `email`, `address`, `thana`, `zilla`, `area`, `created_at`, `updated_at`) VALUES
(321, 321, 519, 'Dev Test', '01862131292', '', 'Shah Ali Plaza (Level 9), Lift-8, Plot 913, Mirpur-10, Dhaka 1216, Bangladesh.', NULL, NULL, 'ঢাকার ভিতরে ডেলিভারি ৭০ টাকা', '2024-02-27 22:36:31', '2024-02-27 22:36:31'),
(327, 327, 524, 'আজাহারুল', '01739929104', '', 'SM Garments, গড়গড়িয়া নতুন বাজার মাওনা গাজীপুর', NULL, NULL, 'ঢাকার বাহিরে ডেলিভারি (অগ্রিম) ১৫০ টাকা', '2024-02-29 13:25:57', '2024-03-01 05:36:49'),
(328, 328, 526, 'Faiyaz rahman', '01317477323', '', 'Road-18, house-42 sector-7 uttara', NULL, NULL, 'ঢাকার ভিতরে ডেলিভারি ৭০ টাকা', '2024-02-29 13:53:29', '2024-03-01 05:34:01'),
(331, 331, 529, 'শাহাদত', '01601579932', '', 'Cantonment,Jashore', NULL, NULL, 'ঢাকার বাহিরে ডেলিভারি (অগ্রিম) ১৫০ টাকা', '2024-02-29 15:32:59', '2024-03-01 20:59:50'),
(333, 333, 531, 'KABIR AHAMAD', '01315095177', '', '245 motalib plaza hatirpool shahbag dhaka', NULL, NULL, 'ঢাকার ভিতরে ডেলিভারি ৭০ টাকা', '2024-02-29 16:47:56', '2024-03-01 05:36:15'),
(334, 334, 532, 'BM Shahiduzzaman', '01727760300', '', 'Room No 280 Maulana Vhashani Hockey Stadium paltan Dhaka', NULL, NULL, 'ঢাকার ভিতরে ডেলিভারি ৭০ টাকা', '2024-02-29 17:06:14', '2024-03-01 05:32:54'),
(335, 335, 533, 'Keerty / ok', '01536494428', '', 'polli sanchay bank. Laksmichari. Dist- khagrachari.', NULL, NULL, 'ঢাকার বাহিরে ডেলিভারি (অগ্রিম) ১৫০ টাকা', '2024-02-29 21:39:05', '2024-02-29 22:20:19'),
(338, 338, 536, 'তাপস সরকার', '01631292924', '', 'Awamilegue office,Fultola,Khulna', NULL, NULL, 'ঢাকার বাহিরে ডেলিভারি (অগ্রিম) ১৫০ টাকা', '2024-03-01 04:38:20', '2024-03-01 20:56:37'),
(339, 339, 537, 'Sayem Chowdhury', '01868581448', '', 'Bisic volail,Fatulla,Narayanganj', NULL, NULL, 'ঢাকার বাহিরে ডেলিভারি (অগ্রিম) ১৫০ টাকা', '2024-03-01 13:49:12', '2024-03-01 20:49:27'),
(340, 340, 538, 'Mahafuz', '01758239479', '', 'Mohganj College Mor Bagmara Rajshahi', NULL, NULL, 'ঢাকার বাহিরে ডেলিভারি (অগ্রিম) ১৫০ টাকা', '2024-03-01 17:43:36', '2024-03-01 17:43:36'),
(341, 341, 539, 'Kamroul', '01715517889', '', 'Bramon baria', NULL, NULL, 'ঢাকার বাহিরে ডেলিভারি (অগ্রিম) ১৫০ টাকা', '2024-03-01 17:50:22', '2024-03-01 17:50:22'),
(342, 342, 540, 'Masud', '01797110655', '', 'নাইক্ষ্যংছড়ি ১১ বিজিবি,Bandorbon', NULL, NULL, 'ঢাকার বাহিরে ডেলিভারি (অগ্রিম) ১৫০ টাকা', '2024-03-01 19:17:21', '2024-03-01 20:38:49'),
(344, 344, 542, 'নুরুজ্জামান', '01816617327', '', 'নীলফামারী জেলা টেক্সটাইল বাজার', NULL, NULL, 'ঢাকার বাহিরে ডেলিভারি (অগ্রিম) ১৫০ টাকা', '2024-03-01 20:07:22', '2024-03-01 20:32:42'),
(346, 346, 544, 'Mizan', '01720309553', '', '24/1 shaan tower,Shantinagar dhaka 1217', NULL, NULL, 'ঢাকার ভিতরে ডেলিভারি ৭০ টাকা', '2024-03-01 22:51:37', '2024-03-01 22:51:37'),
(347, 347, 545, 'Ruman hossain', '01735089530', '', 'বারিধারা ডিএসএস তিন নাম্বার রোড ২৩০ নম্বর হাউস', NULL, NULL, 'ঢাকার ভিতরে ডেলিভারি ৭০ টাকা', '2024-03-02 01:13:33', '2024-03-02 01:13:33'),
(348, 348, 546, 'বুশরা খানম হেরা', '01845306053', '', 'ভোলা চরফ্যাশন শশীভূষন-6 নং ওয়ার্ড ।এছহাক হাওলাদার ব্রিজ , জামাতি বাড়ি।', NULL, NULL, 'ঢাকার বাহিরে ডেলিভারি (অগ্রিম) ১৫০ টাকা', '2024-03-02 01:48:22', '2024-03-02 01:48:22'),
(351, 351, 549, 'আক্তার হোসেন', '01826115240', '', 'মোগলটুলি শাহ সুজা মসজিদ মমতাজ গার্ডেন কুমিল্লা সদর', NULL, NULL, 'ঢাকার বাহিরে ডেলিভারি (অগ্রিম) ১৫০ টাকা', '2024-03-02 02:49:03', '2024-03-02 15:28:38'),
(353, 353, 551, 'Ibrahim', '01928168651', '', 'voirob', NULL, NULL, 'ঢাকার বাহিরে ডেলিভারি (অগ্রিম) ১৫০ টাকা', '2024-03-02 15:22:46', '2024-03-02 15:22:46'),
(354, 354, 552, 'মনা সাহা', '01795830524', '', 'পৃর্বধলা বাজার, নেএকোনা', NULL, NULL, 'ঢাকার বাহিরে ডেলিভারি (অগ্রিম) ১৫০ টাকা', '2024-03-02 18:58:38', '2024-03-02 19:15:14'),
(355, 355, 553, 'MD ASIF ULLAH', '01609487738', '', 'Lotus kamal tower - 2,  Gulshan - 1, Dhaka Level - 16', NULL, NULL, 'ঢাকার ভিতরে ডেলিভারি ৭০ টাকা', '2024-03-02 19:16:32', '2024-03-02 19:16:32'),
(356, 356, 554, 'Sk Topon', '01943705551', '', 'Kalma,savar,dhaka', NULL, NULL, 'ঢাকা সাব এরিয়া ( ১০০ টাকা)', '2024-03-02 20:35:17', '2024-03-02 21:30:22'),
(357, 357, 555, 'মনা সাহা', '01795830524', '', 'Purbodhola Bazar,Netrokona', NULL, NULL, 'ঢাকার বাহিরে ডেলিভারি (অগ্রিম) ১৫০ টাকা', '2024-03-02 21:31:06', '2024-03-02 21:48:39'),
(358, 358, 556, 'Md.Al-amin khandakar', '01972404897', '', 'Dist:Narayanganj, Thana:Rupgang,vill:Gandarbpur Taltola mor.', NULL, NULL, 'ঢাকার ভিতরে ডেলিভারি ৭০ টাকা', '2024-03-03 02:57:08', '2024-03-03 02:57:08'),
(359, 359, 557, 'Faysal', '01766843562', '', 'Kalachadpur school road gulshan dhaka 1212', NULL, NULL, 'ঢাকার ভিতরে ডেলিভারি ৭০ টাকা', '2024-03-03 03:11:17', '2024-03-03 03:11:17'),
(360, 360, 558, 'Mina akter', '01319765551', '', 'Murpur1', NULL, NULL, 'ঢাকার ভিতরে ডেলিভারি ৭০ টাকা', '2024-03-03 07:16:51', '2024-03-03 07:16:51'),
(361, 361, 559, 'Joy', '01617604838', '', 'Patuakhali.rangabali.baherchar', NULL, NULL, 'ঢাকার বাহিরে ডেলিভারি (অগ্রিম) ১৫০ টাকা', '2024-03-03 07:49:43', '2024-03-03 07:49:43'),
(362, 362, 560, 'MD ridoy hossan', '01609690705', '', 'Nodda kalachandpur bowbazar .gushan Dhaka 1212', NULL, NULL, 'ঢাকার ভিতরে ডেলিভারি ৭০ টাকা', '2024-03-03 09:32:11', '2024-03-03 09:32:11'),
(363, 363, 561, 'তালহা আহমদ', '01318507667', '', '৪০ নং ওয়ার্ড কুচাই, দক্ষিণ সুরমা, সিলেট।', NULL, NULL, 'ঢাকার বাহিরে ডেলিভারি (অগ্রিম) ১৫০ টাকা', '2024-03-03 15:23:55', '2024-03-03 15:23:55'),
(365, 365, 563, 'Jisa', '01759109186', '', 'পটুয়াখালী হেতালিয়া বাধঘাট', NULL, NULL, 'ঢাকার বাহিরে ডেলিভারি (অগ্রিম) ১৫০ টাকা', '2024-03-03 16:40:41', '2024-03-03 16:40:41'),
(366, 366, 564, 'মোহাম্মদ  শাওন', '01904922388', '', 'Kandirpar Cumilla', NULL, NULL, 'ঢাকার বাহিরে ডেলিভারি (অগ্রিম) ১৫০ টাকা', '2024-03-04 00:28:18', '2024-03-04 00:28:18'),
(368, 368, 566, 'Md Shohag', '01616912838', '', 'Asa University,Shyamoli', NULL, NULL, 'ঢাকা সাব এরিয়া ( ১০০ টাকা)', '2024-03-04 02:04:08', '2024-03-04 02:08:28'),
(369, 369, 567, 'হান্নান', '01715412711', '', 'Durum Bazar,Kutubdia,Coxs Bazar', NULL, NULL, 'ঢাকার বাহিরে ডেলিভারি (অগ্রিম) ১৫০ টাকা', '2024-03-04 05:51:14', '2024-03-05 22:54:38'),
(370, 370, 568, 'বিজয় আহমেদ', '01792385200', '', 'চট্টগ্রাম, বাঁশখালী, জলদি', NULL, NULL, 'ঢাকার বাহিরে ডেলিভারি (অগ্রিম) ১৫০ টাকা', '2024-03-04 07:13:40', '2024-03-04 07:13:40'),
(371, 371, 569, 'ferdous', '01911838781', '', 'khalishpur khulna', NULL, NULL, 'ঢাকার বাহিরে ডেলিভারি (অগ্রিম) ১৫০ টাকা', '2024-03-04 07:54:14', '2024-03-04 07:54:14'),
(372, 372, 570, 'ONIk rahman', '01725957455', '', 'TEJGAON Shilpa anchal BABLEE Mosjid -house 20/6', NULL, NULL, 'ঢাকার ভিতরে ডেলিভারি ৭০ টাকা', '2024-03-04 08:11:10', '2024-03-04 08:11:10'),
(373, 373, 571, 'Rana', '01880663370', '', 'Narayanganj rupganj Rupshi bus stand', NULL, NULL, 'ঢাকার বাহিরে ডেলিভারি (অগ্রিম) ১৫০ টাকা', '2024-03-04 13:25:40', '2024-03-04 13:25:40'),
(374, 374, 572, 'Santo Roy', '01767449049', '', 'Baroupara,asuliya savar', NULL, NULL, 'ঢাকার ভিতরে ডেলিভারি ৭০ টাকা', '2024-03-04 20:32:36', '2024-03-04 20:44:13'),
(375, 375, 573, 'Juthy', '01789761826', '', 'Pabla Banik Para, Daulathpur, Khulna', NULL, NULL, 'ঢাকার বাহিরে ডেলিভারি (অগ্রিম) ১৫০ টাকা', '2024-03-07 02:48:56', '2024-03-07 02:48:56'),
(376, 376, 574, 'Habibur Rahman', '01316722993', '', '382/a/1 east nakhalpara,mohakhali ,Dhaka', NULL, NULL, 'ঢাকার ভিতরে ডেলিভারি ৭০ টাকা', '2024-03-07 08:18:56', '2024-03-07 08:18:56'),
(377, 377, 575, 'test gtm', '01993335988', '', 'ddd', NULL, NULL, 'ঢাকার ভিতরে ডেলিভারি ৭০ টাকা', '2024-03-09 18:28:51', '2024-03-09 18:28:51'),
(378, 378, 576, 'test fr gtm', '01955249001', '', 'ssss', NULL, NULL, 'ঢাকার ভিতরে ডেলিভারি ৭০ টাকা', '2024-03-09 18:30:11', '2024-03-09 18:30:11'),
(379, 379, 577, 'sass', '01955249001', '', '01955249001', NULL, NULL, 'ঢাকার ভিতরে ডেলিভারি ৭০ টাকা', '2024-03-09 18:42:18', '2024-03-09 18:42:18'),
(380, 380, 578, 'গাজী রাশেদ আলম', '01719906605', '', 'রামগঞ্জ থানা জেলা লক্ষীপুর', NULL, NULL, 'ঢাকার বাহিরে ডেলিভারি (অগ্রিম) ১৫০ টাকা', '2024-03-12 17:15:29', '2024-03-12 17:15:29'),
(381, 381, 579, 'Raifu', '01681883018', '', 'Kishorganj sodor gaital pakkar mata', NULL, NULL, 'ঢাকার বাহিরে ডেলিভারি (অগ্রিম) ১৫০ টাকা', '2024-03-13 17:25:48', '2024-03-13 17:25:48'),
(382, 382, 580, 'Md munna', '01828201714', '', 'গহিরা রাউজান চট্টগ্রাম', NULL, NULL, 'ঢাকার বাহিরে ডেলিভারি (অগ্রিম) ১৫০ টাকা', '2024-03-13 17:55:12', '2024-03-13 17:55:12'),
(383, 383, 581, 'Robin Talukder', '01933869912', '', 'Ponchoboti Habibullar Birig,Fatulla,Narayanganj', NULL, NULL, 'ঢাকার ভিতরে ডেলিভারি ৭০ টাকা', '2024-03-14 21:39:21', '2024-03-15 19:56:33'),
(385, 385, 583, 'Shoylein Rajbongshi', '01892479939', '', 'বোয়ালমারী,ফরিদপুর', NULL, NULL, 'ঢাকা সাব এরিয়া ( ১০০ টাকা)', '2024-03-15 00:05:39', '2024-03-15 00:05:39'),
(387, 387, 585, 'Rafsan Ahmed', '01778441920', '', 'Kanaighat Bazar,Kanaighat sylhet', NULL, NULL, 'ঢাকার বাহিরে ডেলিভারি (অগ্রিম) ১৫০ টাকা', '2024-03-15 07:29:19', '2024-03-15 19:50:37'),
(388, 388, 586, 'নুরউদ্দিন', '01768597933', '', 'জেলাঃভোলা, উপজেলাঃমনপুরা, বাসা,রামনেওয়াজ বাজার।', NULL, NULL, 'ঢাকার বাহিরে ডেলিভারি (অগ্রিম) ১৫০ টাকা', '2024-03-15 14:16:18', '2024-03-15 14:16:18'),
(389, 389, 587, 'SHAKIL AHAMMED SUMON', '01950292898', '', 'Petrol Pump,Bakshiganj,Jamalpur', NULL, NULL, 'ঢাকার বাহিরে ডেলিভারি (অগ্রিম) ১৫০ টাকা', '2024-03-15 14:22:51', '2024-03-15 19:46:07'),
(390, 390, 588, 'Fairooz Faiza', '01924169385', '', 'House no 103, road no. 4, block D, Mahanagar project, Rampura Dhaka', NULL, NULL, 'ঢাকার ভিতরে ডেলিভারি ৭০ টাকা', '2024-03-15 16:03:03', '2024-03-15 16:03:03'),
(391, 391, 589, 'Nowshad Rahman', '01670667056', '', 'Dcc-1110 dokkhin Ibrahimpur thana Kafrul Dhaka 1206', NULL, NULL, 'ঢাকার ভিতরে ডেলিভারি ৭০ টাকা', '2024-03-15 19:13:28', '2024-03-15 19:13:28'),
(392, 392, 590, 'Test shishir', '01862131292', '', 'Shah Ali Plaza (Level 9), Lift-8, Plot 913, Mirpur-10, Dhaka 1216, Bangladesh.', NULL, NULL, 'ঢাকার ভিতরে ডেলিভারি ৭০ টাকা', '2024-03-16 15:19:13', '2024-03-16 15:19:13'),
(393, 393, 591, 'আবুল কালাম আজাদ', '01715929520', '', 'সিলেট ক‍্যাডেট কলেজ। সিলেট', NULL, NULL, 'ঢাকার বাহিরে ডেলিভারি (অগ্রিম) ১৫০ টাকা', '2024-03-17 12:00:53', '2024-03-17 12:00:53'),
(396, 396, 594, 'Apon Howlader', '01743416365', '', '1 Tontor kukutia road.Bibundi. Sreenagar. Munshiganj', NULL, NULL, 'ঢাকার বাহিরে ডেলিভারি (অগ্রিম) ১৫০ টাকা', '2024-03-17 20:42:43', '2024-03-17 20:42:43'),
(397, 397, 595, 'মোহাম্মদ ইসমাইল', '01851577450', '', 'আদমজী ইপিজেড সিদ্ধিরগঞ্জ থানা', NULL, NULL, 'ঢাকা সাব এরিয়া ( ১০০ টাকা)', '2024-03-17 23:10:04', '2024-03-17 23:10:04'),
(398, 398, 596, 'Md Aminul Islam', '01712098553', '', 'Hafiz Uddin Bepari road, Station Road, Tongi,Gazipur.', NULL, NULL, 'ঢাকার ভিতরে ডেলিভারি ৭০ টাকা', '2024-03-18 00:31:26', '2024-03-18 00:31:26'),
(399, 399, 597, 'Mehedi Hasan Adnan', '01908649288', '', 'Flat 5B, House 32, Road 8, Block A, Mirpur 12, Dhaka 1216', NULL, NULL, 'ঢাকার ভিতরে ডেলিভারি ৭০ টাকা', '2024-03-18 02:22:46', '2024-03-18 02:22:46'),
(400, 400, 598, 'Piam Fuad', '01534917471', '', '81/1 East Kazipara,Mirpur,Dhaka-1216', NULL, NULL, 'ঢাকার ভিতরে ডেলিভারি ৭০ টাকা', '2024-03-18 02:50:22', '2024-03-18 02:50:22'),
(401, 401, 599, 'Ayun mahamud', '01575791143', '', 'Chittagong road, housing, shiddirgonj, Narayanganj', NULL, NULL, 'ঢাকা সাব এরিয়া ( ১০০ টাকা)', '2024-03-18 03:07:09', '2024-03-18 03:07:09'),
(402, 402, 600, 'Shimanto Saha', '01638627454', '', 'Cumilla, sadar', NULL, NULL, 'ঢাকার বাহিরে ডেলিভারি (অগ্রিম) ১৫০ টাকা', '2024-03-18 03:30:36', '2024-03-18 03:30:36'),
(403, 403, 601, 'Mohammad', '01893442561', '', '18/3 km das len Dhaka tikatuli', NULL, NULL, 'ঢাকার ভিতরে ডেলিভারি ৭০ টাকা', '2024-03-18 05:03:11', '2024-03-18 05:03:11'),
(408, 408, 606, 'মশফিকুর রহমান', '01741985107', '', 'সদর, গাইবান্ধা', NULL, NULL, 'ঢাকার বাহিরে ডেলিভারি (অগ্রিম) ১৫০ টাকা', '2024-03-18 19:05:10', '2024-03-18 19:05:10'),
(409, 409, 607, 'Tamim', '01771978078', '', 'Meherpur sadar ,kola', NULL, NULL, 'ঢাকার বাহিরে ডেলিভারি (অগ্রিম) ১৫০ টাকা', '2024-03-18 21:15:22', '2024-03-18 21:28:17'),
(411, 411, 609, 'MD SALAUDDIN', '01634346625', '', 'Kazitula,Bazar sylhet sadar', NULL, NULL, 'ঢাকার বাহিরে ডেলিভারি (অগ্রিম) ১৫০ টাকা', '2024-03-19 17:43:36', '2024-03-19 18:57:58'),
(412, 412, 610, 'Kabbir islam', '01983924738', '', 'narail sodor', NULL, NULL, 'ঢাকার বাহিরে ডেলিভারি (অগ্রিম) ১৫০ টাকা', '2024-03-19 18:37:37', '2024-03-19 18:37:37'),
(414, 414, 612, 'Obaidul Islam Ovi', '01865420889', '', '৬ নাম্বার রোড় কক্সবাজার', NULL, NULL, 'ঢাকার বাহিরে ডেলিভারি (অগ্রিম) ১৫০ টাকা', '2024-03-19 19:44:15', '2024-03-19 19:44:15'),
(416, 416, 614, 'মো:ছাদেকুর রহমান', '01711269392', '', 'কেরানীগঞ্জ কদমতলি ঢাকা ১৩১০', NULL, NULL, 'ঢাকার ভিতরে ডেলিভারি ৭০ টাকা', '2024-03-20 00:14:00', '2024-03-20 00:14:00'),
(417, 417, 615, 'Md mahfujur', '01834453621', '', 'ময়মনসিংহ মুক্তাগাছা নতুন বাজার স্কুল', NULL, NULL, 'ঢাকার বাহিরে ডেলিভারি (অগ্রিম) ১৫০ টাকা', '2024-03-20 04:27:59', '2024-03-20 04:27:59'),
(418, 418, 616, 'Sujon', '01889305566', '', 'narinda moor, saidabad jatrabari Dhaka', NULL, NULL, 'ঢাকার ভিতরে ডেলিভারি ৭০ টাকা', '2024-03-20 05:13:57', '2024-03-20 20:00:12'),
(419, 419, 617, 'Omit Hasan', '01605001644', '', 'rajshahi choumohony katakhali', NULL, NULL, 'ঢাকার বাহিরে ডেলিভারি (অগ্রিম) ১৫০ টাকা', '2024-03-20 07:57:17', '2024-03-20 07:57:17'),
(420, 420, 618, 'মোঃ ইয়ামিন মোল্লা', '01953372360', '', 'নড়াইল সদর ,শিন্দিয়া অভখালী', NULL, NULL, 'ঢাকার বাহিরে ডেলিভারি (অগ্রিম) ১৫০ টাকা', '2024-03-20 12:48:13', '2024-03-20 15:05:19'),
(421, 421, 619, 'Liza', '01844844793', '', 'Uttra ajompur 4 no sector forid market', NULL, NULL, 'ঢাকার ভিতরে ডেলিভারি ৭০ টাকা', '2024-03-20 13:30:45', '2024-03-20 13:30:45'),
(422, 422, 620, 'নেছার উদ্দিন', '01977088508', '', 'পৌর ৪নং ওয়ার্ড ডাইভার্শন রোড বোরহানউদ্দিন ভোলা', NULL, NULL, 'ঢাকার বাহিরে ডেলিভারি (অগ্রিম) ১৫০ টাকা', '2024-03-20 15:00:07', '2024-03-20 15:00:07'),
(423, 423, 621, 'Moli Akter', '01859847375', '', 'Uttora Ajimpur 14 namber sector, pakuriya tara mosjid', NULL, NULL, 'ঢাকার ভিতরে ডেলিভারি ৭০ টাকা', '2024-03-20 16:49:11', '2024-03-20 16:49:11'),
(424, 424, 622, 'Ashrafi', '01711148401', '', 'Dhaka ,Banani road 5. House 90 flat 10b.', NULL, NULL, 'ঢাকার ভিতরে ডেলিভারি ৭০ টাকা', '2024-03-20 16:52:10', '2024-03-20 18:55:41'),
(425, 425, 623, 'Md Nijam', '01307505163', '', 'শ্রীমঙ্গল, মেইন চৌহমুনা, মৌলভিবাজার', NULL, NULL, 'ঢাকার বাহিরে ডেলিভারি (অগ্রিম) ১৫০ টাকা', '2024-03-20 17:56:03', '2024-03-20 18:44:33'),
(427, 427, 625, 'Jihad', '01730916533', '', 'বাবুবাজার ব্রিজের নিচে মাজারের', NULL, NULL, 'ঢাকার ভিতরে ডেলিভারি ৭০ টাকা', '2024-03-20 22:02:13', '2024-03-20 22:02:13'),
(429, 429, 627, 'Rana', '01826121142', '', 'পঞ্চগড়. হাড়িবাসা. সাহেব বাজার. নারাগঞ্জ', NULL, NULL, 'ঢাকার বাহিরে ডেলিভারি (অগ্রিম) ১৫০ টাকা', '2024-03-20 23:33:47', '2024-03-20 23:33:47'),
(431, 431, 629, 'md razu', '01930303078', '', 'সাভার রেডিও কলোনী জামসিং ঢাকা', NULL, NULL, 'ঢাকা সাব এরিয়া ( ১০০ টাকা)', '2024-03-21 00:08:48', '2024-03-21 00:08:48'),
(432, 432, 630, 'Tarin Jahan', '01810061068', '', '32 love lane shirin villa ctg. kotoali thana', NULL, NULL, 'ঢাকার বাহিরে ডেলিভারি (অগ্রিম) ১৫০ টাকা', '2024-03-21 01:08:32', '2024-03-21 01:08:32'),
(434, 434, 632, 'Siyam/ 019933226095', '01613237797', '', 'কুমিল্লা, কতওয়ালি, চাঁনপুর, নাজির মসজিদ সংলগ্ন', NULL, NULL, 'ঢাকার বাহিরে ডেলিভারি (অগ্রিম) ১৫০ টাকা', '2024-03-21 05:09:21', '2024-03-21 15:30:18'),
(436, 436, 634, 'Md arif', '01926774678', '', 'তায়েপ হোটেল, সিলেট বন্দর', NULL, NULL, 'ঢাকার বাহিরে ডেলিভারি (অগ্রিম) ১৫০ টাকা', '2024-03-21 08:04:57', '2024-03-21 15:25:45'),
(437, 437, 635, 'Mujib', '01782716385', '', 'সিলেট জেলা জকিগঙজ উপজেলা কালিগঙ্গজ বাজার', NULL, NULL, 'ঢাকার বাহিরে ডেলিভারি (অগ্রিম) ১৫০ টাকা', '2024-03-21 09:26:16', '2024-03-21 09:26:16'),
(438, 438, 636, 'Mohammad Farhadul Islam/ 01617786324', '01853069869', '', 'suger mill, dokkhin pase moulovi para,  karnaphuli chattagram', NULL, NULL, 'ঢাকার বাহিরে ডেলিভারি (অগ্রিম) ১৫০ টাকা', '2024-03-21 09:31:24', '2024-03-21 16:48:59'),
(439, 439, 637, 'আকাশ', '01727315590', '', 'টাঙ্গাইল নাগরপুর পানান বাজার', NULL, NULL, 'ঢাকা সাব এরিয়া ( ১০০ টাকা)', '2024-03-21 09:37:38', '2024-03-21 15:03:19'),
(440, 440, 638, 'Shuvo', '01878459185', '', 'Alongker Daraz Office', NULL, NULL, 'ঢাকার বাহিরে ডেলিভারি (অগ্রিম) ১৫০ টাকা', '2024-03-21 13:14:09', '2024-03-21 13:14:09'),
(443, 443, 641, 'Fahim', '01861500430', '', 'Mulogram kasba Bramanbaria', NULL, NULL, 'ঢাকার বাহিরে ডেলিভারি (অগ্রিম) ১৫০ টাকা', '2024-03-21 15:55:04', '2024-03-21 15:55:04'),
(444, 444, 642, 'জেসিয়া মিম', '01307107410', '', 'ঢাকা, মিরপুর, ৬০ ফিট, পাবনার গলি, পীরেরবাগ (ঝীলপার রোড-২) বাসা নং: 299/10', NULL, NULL, 'ঢাকার ভিতরে ডেলিভারি ৭০ টাকা', '2024-03-21 17:34:36', '2024-03-21 17:34:36'),
(445, 445, 643, 'Sanjida', '01760405768', '', 'Sec 9 road 1 house12 uttata dhaka', NULL, NULL, 'ঢাকার ভিতরে ডেলিভারি ৭০ টাকা', '2024-03-21 20:29:29', '2024-03-21 20:29:29'),
(447, 447, 645, 'জীবন', '01964114216', '', 'স্কয়ার মাস্টার বাড়ি স্কয়ার কোম্পানির সামনে,Valuka,Gazipur', NULL, NULL, 'ঢাকার বাহিরে ডেলিভারি (অগ্রিম) ১৫০ টাকা', '2024-03-22 02:24:23', '2024-03-22 21:30:34'),
(448, 448, 646, 'Anik Yeakin', '01620132532', '', '5A/16,Razia Sultana road,Mohammadpur, Dhaka.', NULL, NULL, 'ঢাকার ভিতরে ডেলিভারি ৭০ টাকা', '2024-03-22 03:05:41', '2024-03-22 21:27:59'),
(449, 449, 647, 'NurMohammed', '01604343872', '', 'Brahmanbari KauToli purv bhasha', NULL, NULL, 'ঢাকার বাহিরে ডেলিভারি (অগ্রিম) ১৫০ টাকা', '2024-03-22 04:09:53', '2024-03-22 04:09:53'),
(450, 450, 648, 'লাভলী', '01617396828', '', 'আদজী ইপিজেড  থানা সিদ্ধীরগজ জেলা  নারায়ণগঞ্জ', NULL, NULL, 'ঢাকার ভিতরে ডেলিভারি ৭০ টাকা', '2024-03-22 04:21:22', '2024-03-22 04:21:22'),
(451, 451, 649, 'Joy Ck', '01537667784', '', 'Amoyara dipumoni,Anowara, Chittagong Bangladesh', NULL, NULL, 'ঢাকার বাহিরে ডেলিভারি (অগ্রিম) ১৫০ টাকা', '2024-03-22 04:48:06', '2024-03-22 21:12:41'),
(452, 452, 650, 'Emon', '01709220073', '', 'Mollik Store,Srikol Bazar,Pabna', NULL, NULL, 'ঢাকার বাহিরে ডেলিভারি (অগ্রিম) ১৫০ টাকা', '2024-03-22 18:07:15', '2024-03-22 21:05:21'),
(453, 453, 651, 'মাফিয়া', '01304417361', '', 'দিনাজপুর', NULL, NULL, 'ঢাকার বাহিরে ডেলিভারি (অগ্রিম) ১৫০ টাকা', '2024-03-22 19:48:27', '2024-03-22 19:48:27'),
(454, 454, 652, 'Mizbah / 01602776141', '01333730107', '', 'Satkania bazar, ctg', NULL, NULL, 'ঢাকার বাহিরে ডেলিভারি (অগ্রিম) ১৫০ টাকা', '2024-03-23 00:01:55', '2024-03-23 19:12:34'),
(455, 455, 653, 'Jabir Mahmud', '01873838632', '', 'Tahsin tower, 3rd floor, Road-6, Surma Residential area, Akhalia, Sylhet.', NULL, NULL, 'ঢাকার বাহিরে ডেলিভারি (অগ্রিম) ১৫০ টাকা', '2024-03-23 00:52:15', '2024-03-23 00:52:15'),
(457, 457, 655, 'Ashraful', '01648404183', '', 'Gazipur, kapasia amrait', NULL, NULL, 'ঢাকার বাহিরে ডেলিভারি (অগ্রিম) ১৫০ টাকা', '2024-03-23 01:47:43', '2024-03-23 16:38:52'),
(458, 458, 656, 'Azizur Rahman', '01753847154', '', 'মৌলভীবাজার, আমতৈল, মাসকান্দি (শরিফভাই এর দোকান)', NULL, NULL, 'ঢাকার বাহিরে ডেলিভারি (অগ্রিম) ১৫০ টাকা', '2024-03-23 02:12:53', '2024-03-23 02:12:53'),
(459, 459, 657, 'AZIBOR ROHMAN RANA', '01604236165', '', 'জামালপুর কাউনিয়া চর, দেওয়ানগঞ্জ', NULL, NULL, 'ঢাকা সাব এরিয়া ( ১০০ টাকা)', '2024-03-23 03:06:49', '2024-03-23 16:32:58'),
(460, 460, 658, 'Sowrav', '01910054745', '', 'Syhelt sadar park view madical college', NULL, NULL, 'ঢাকার বাহিরে ডেলিভারি (অগ্রিম) ১৫০ টাকা', '2024-03-23 03:15:59', '2024-03-23 16:26:17'),
(461, 461, 659, 'Farhan', '01817283521', '', 'Mohomadpur Rayer Bazar', NULL, NULL, 'ঢাকার ভিতরে ডেলিভারি ৭০ টাকা', '2024-03-23 04:12:37', '2024-03-23 04:12:37'),
(463, 463, 661, 'মো তারেক', '01966349393', '', 'চট্রগ্রাম পতেঙ্গা হাদী পাড়া ইষ্টার্ন  রিফানারী গের্ইট নং২ গল্লি', NULL, NULL, 'ঢাকার বাহিরে ডেলিভারি (অগ্রিম) ১৫০ টাকা', '2024-03-23 05:02:43', '2024-03-23 05:02:43'),
(464, 464, 662, 'জহির আহাম্মদ', '01860889199', '', 'সুগার মিল আদশ গ্রাম কাউ খালী থানা জেলা রাঙামাটি', NULL, NULL, 'ঢাকার বাহিরে ডেলিভারি (অগ্রিম) ১৫০ টাকা', '2024-03-23 05:51:06', '2024-03-23 05:51:06'),
(465, 465, 663, 'Nahid Hasan', '01793570052', '', 'Atmul bazar,Shibgonj,Bogura', NULL, NULL, 'ঢাকার বাহিরে ডেলিভারি (অগ্রিম) ১৫০ টাকা', '2024-03-23 08:41:48', '2024-03-23 08:41:48'),
(466, 466, 664, 'Dev Test', '01862131292', '', 'Shah Ali Plaza (Level 9), Lift-8, Plot 913, Mirpur-10, Dhaka 1216, Bangladesh.', NULL, NULL, 'ঢাকার ভিতরে ডেলিভারি ৭০ টাকা', '2024-03-23 14:06:24', '2024-03-23 14:06:24'),
(467, 467, 665, 'তানভীর', '01317169390', '', 'জেলা ফরিদপুর থানা মধুখালী কামারখালী ডুমাইন', NULL, NULL, 'ঢাকার বাহিরে ডেলিভারি (অগ্রিম) ১৫০ টাকা', '2024-03-23 15:31:35', '2024-03-23 15:52:42'),
(468, 468, 666, 'Abdus samad', '01603157760', '', 'সিলেট মোগলা বাজার Dakkhin surma', NULL, NULL, 'ঢাকার বাহিরে ডেলিভারি (অগ্রিম) ১৫০ টাকা', '2024-03-23 15:53:34', '2024-03-23 16:30:26'),
(469, 469, 667, 'Md Kamrul islam', '01930189441', '', 'Gazipura27,bus stand.er uttar pase...  Tmss germents er samne.', NULL, NULL, 'ঢাকার ভিতরে ডেলিভারি ৭০ টাকা', '2024-03-23 19:49:42', '2024-03-23 19:49:42'),
(470, 470, 668, 'ইকরাম', '01960607250', '', 'সিরাজদিখান মুন্সীগঞ্জ বালুচর বাজার', NULL, NULL, 'ঢাকার বাহিরে ডেলিভারি (অগ্রিম) ১৫০ টাকা', '2024-03-24 01:14:52', '2024-03-24 01:14:52'),
(473, 473, 671, 'সম্রাট', '01636011814', '', 'নড়াইল, কালিয়া, রঘুনাথপুর', NULL, NULL, 'ঢাকার বাহিরে ডেলিভারি (অগ্রিম) ১৫০ টাকা', '2024-03-24 02:20:40', '2024-03-24 02:20:40'),
(474, 474, 672, 'হুমায়ুন আহমেদ', '01409087040', '', 'নাম:হুমায়ুন  আহমেদ  জেলা:চট্টগ্রাম  থানা:পতেংগা এরিয়া:কাটগড় এরিয়া', NULL, NULL, 'ঢাকার বাহিরে ডেলিভারি (অগ্রিম) ১৫০ টাকা', '2024-03-24 05:43:37', '2024-03-24 05:43:37'),
(475, 475, 673, 'মায়নুল', '01327852174', '', 'পিরোজপুর জেলা নাজিরপুর বইঠাকাটা বাজার', NULL, NULL, 'ঢাকার বাহিরে ডেলিভারি (অগ্রিম) ১৫০ টাকা', '2024-03-24 05:52:52', '2024-03-24 05:52:52'),
(476, 476, 674, 'সজিব', '01725453826', '', 'টঙ্গিপুর  আরিশপুর সরকারবাড়ি রোড', NULL, NULL, 'ঢাকার ভিতরে ডেলিভারি ৭০ টাকা', '2024-03-24 09:45:12', '2024-03-24 19:07:24'),
(477, 477, 675, 'Tusher sarker', '01727142513', '', 'Saver bank town,Dhaka', NULL, NULL, 'ঢাকা সাব এরিয়া ( ১০০ টাকা)', '2024-03-24 14:45:19', '2024-03-24 14:53:56'),
(478, 478, 676, 'Titash roy', '01324134464', '', 'Dinajpur sodor full bari bas stend', NULL, NULL, 'ঢাকার বাহিরে ডেলিভারি (অগ্রিম) ১৫০ টাকা', '2024-03-24 14:47:44', '2024-03-24 14:47:44'),
(480, 480, 678, 'অন্তরা', '01855458021', '', 'ঢাকা খিলখেত ডুমনি বাজার', NULL, NULL, 'ঢাকার ভিতরে ডেলিভারি ৭০ টাকা', '2024-03-24 15:28:07', '2024-03-24 15:28:07'),
(481, 481, 679, 'Abdullah-Al Masum', '01988303763', '', 'H: 422 (Flat 1B), Road: 04, Block: I, Bashundhara R/A, Dhaka', NULL, NULL, 'ঢাকার ভিতরে ডেলিভারি ৭০ টাকা', '2024-03-24 16:00:03', '2024-03-24 16:00:03'),
(482, 482, 680, 'ইমন', '01825119863', '', 'বরুড়া বাজার, কুমিল্লা', NULL, NULL, 'ঢাকার বাহিরে ডেলিভারি (অগ্রিম) ১৫০ টাকা', '2024-03-24 19:15:42', '2024-03-24 19:28:45'),
(483, 483, 681, 'Ismile', '01915841462', '', 'Notun nogor sripur nobinogor dhaka', NULL, NULL, 'ঢাকার ভিতরে ডেলিভারি ৭০ টাকা', '2024-03-25 00:28:54', '2024-03-25 00:28:54'),
(484, 484, 682, 'মোঃ সাগর ইসলাম/01986768238', '01740625219', '', 'সিরাজগঞ্জ জেলা শাহজাদপুর  থানা পাচিল বাজার', NULL, NULL, 'ঢাকার ভিতরে ডেলিভারি ৭০ টাকা', '2024-03-25 01:25:40', '2024-03-25 15:17:31'),
(485, 485, 683, 'আবুল কালাম', '01602796683', '', 'কুমিল্লা চৌদ্দগ্রাম মুন্সিরহাট', NULL, NULL, 'ঢাকার ভিতরে ডেলিভারি ৭০ টাকা', '2024-03-25 02:04:52', '2024-03-25 02:04:52'),
(487, 487, 685, 'Rocky bhai', '01994757160', '', 'Morjal bus stand Narsinghdi sadar', NULL, NULL, 'ঢাকার বাহিরে ডেলিভারি (অগ্রিম) ১৫০ টাকা', '2024-03-25 03:19:09', '2024-03-25 14:49:59'),
(488, 488, 686, 'Md monir hussian', '01327380143', '', 'Purbarampura Dhaka 1219 basa number 43/D', NULL, NULL, 'ঢাকার ভিতরে ডেলিভারি ৭০ টাকা', '2024-03-25 04:11:59', '2024-03-25 04:11:59'),
(489, 489, 687, 'মোঃ সাকিব আল হাসান', '01620960326', '', 'হাতিয়া নিঝুমদ্বীপ নোয়াখালী', NULL, NULL, 'ঢাকার বাহিরে ডেলিভারি (অগ্রিম) ১৫০ টাকা', '2024-03-25 04:22:31', '2024-03-25 14:46:20'),
(491, 491, 689, 'Anamul haque', '01300769447', '', 'জেলা হবিগঞ্জ থানা নবীগঞ্জ আউশ কান্দি জালাল পুর', NULL, NULL, 'ঢাকার বাহিরে ডেলিভারি (অগ্রিম) ১৫০ টাকা', '2024-03-25 05:52:40', '2024-03-25 05:52:40'),
(492, 492, 690, 'শওকত', '01883968538', '', 'চট্টগ্রাম, চাদগাও, বদ্দারহাট', NULL, NULL, 'ঢাকার বাহিরে ডেলিভারি (অগ্রিম) ১৫০ টাকা', '2024-03-25 05:57:06', '2024-03-26 16:20:43'),
(493, 493, 691, 'Badhon sha', '01712094548', '', 'jom jom market, Srinagar,munsigong', NULL, NULL, 'ঢাকার বাহিরে ডেলিভারি (অগ্রিম) ১৫০ টাকা', '2024-03-25 12:24:33', '2024-03-25 14:10:32'),
(494, 494, 692, 'Saimon', '01824219489', '', 'Ranguiya sharafbata ghudawon', NULL, NULL, 'ঢাকার বাহিরে ডেলিভারি (অগ্রিম) ১৫০ টাকা', '2024-03-25 15:43:13', '2024-03-25 15:43:13'),
(495, 495, 693, 'Ashik', '01318427754', '', 'গেটপাড়,জামালপুর সদর', NULL, NULL, 'ঢাকার বাহিরে ডেলিভারি (অগ্রিম) ১৫০ টাকা', '2024-03-25 16:10:28', '2024-03-25 16:21:56'),
(496, 496, 694, 'Nargis akter', '01622517385', '', 'Saidpara school, almost Ali rood, south halishahar, kepz, Chittagong', NULL, NULL, 'ঢাকার বাহিরে ডেলিভারি (অগ্রিম) ১৫০ টাকা', '2024-03-25 16:29:37', '2024-03-25 16:29:37'),
(497, 497, 695, 'মনির হোসেন', '01797053899', '', 'মালিবাগ সোহাগ কাউন্ডাটার পাশের গলি ডাক্তার গলি', NULL, NULL, 'ঢাকার ভিতরে ডেলিভারি ৭০ টাকা', '2024-03-25 16:32:03', '2024-03-25 16:39:15'),
(498, 498, 696, 'PERVEZ', '01778133437', '', 'NASIRUDDIN TOWER,  FLAT-6C,  104/1 KAKRAIL,DHAKA-1000', NULL, NULL, 'ঢাকার ভিতরে ডেলিভারি ৭০ টাকা', '2024-03-25 17:41:08', '2024-03-25 17:41:08'),
(499, 499, 697, 'মো:শাহাদাত হোসাইন বিপ্লব', '01869578602', '', 'জমিদারহাট বাজার, বেগমগঞ্জ, নোয়াখালী', NULL, NULL, 'ঢাকার বাহিরে ডেলিভারি (অগ্রিম) ১৫০ টাকা', '2024-03-25 21:43:20', '2024-03-25 21:43:20'),
(500, 500, 698, 'মাহিব পাটোয়ারী', '01963072356', '', 'ঢাকা গেন্ডারীয়া,৪৯,ডি আই টি প্লট পুকুর পাড়', NULL, NULL, 'ঢাকার ভিতরে ডেলিভারি ৭০ টাকা', '2024-03-26 09:07:13', '2024-03-26 09:07:13'),
(501, 501, 699, 'Azim', '01727745507', '', 'Manik gong', NULL, NULL, 'ঢাকা সাব এরিয়া ( ১০০ টাকা)', '2024-03-26 23:20:41', '2024-03-26 23:20:41'),
(503, 503, 701, 'Mykel', '01575471398', '', 'Chittagong', NULL, NULL, 'ঢাকার বাহিরে ডেলিভারি (অগ্রিম) ১৫০ টাকা', '2024-03-27 00:33:58', '2024-03-27 00:33:58'),
(504, 504, 702, 'Reza', '01711959281', '', 'Natunbazar Khulna sadar', NULL, NULL, 'ঢাকার বাহিরে ডেলিভারি (অগ্রিম) ১৫০ টাকা', '2024-03-27 01:29:57', '2024-03-27 16:16:32'),
(505, 505, 703, 'মোঃ আশিকুর রহমান', '01714948358', '', 'তারগাছ, বাস স্ট্যান্ড, গাছা,গাজীপুর', NULL, NULL, 'ঢাকা সাব এরিয়া ( ১০০ টাকা)', '2024-03-27 02:43:32', '2024-03-27 16:04:03'),
(507, 507, 705, 'মুরাদ ভাই', '01812967070', '', 'ফয়\'স লেক আনসার ব্যাটালিয়ন ক্যান্টিন, খুলসি থানা, ফয়\'স লেক, চট্টগ্রাম জেলা।', NULL, NULL, 'ঢাকার বাহিরে ডেলিভারি (অগ্রিম) ১৫০ টাকা', '2024-03-27 13:20:05', '2024-03-27 13:20:05'),
(508, 508, 706, 'রাকিবুল ইসলাম', '01716962150', '', 'বালাগঞ্জ রোড মুরাতল্লি, দেবীগঞ্জ পঞ্চগড়', NULL, NULL, 'ঢাকার বাহিরে ডেলিভারি (অগ্রিম) ১৫০ টাকা', '2024-03-27 13:39:05', '2024-03-27 15:51:33'),
(509, 509, 707, 'নছিব', '01706165484', '', 'ভান্ডারিয়া উপজেলা ধাওয়া ইউনিয়ন  নতুন বাজার', NULL, NULL, 'ঢাকার বাহিরে ডেলিভারি (অগ্রিম) ১৫০ টাকা', '2024-03-27 16:48:17', '2024-03-27 16:48:17'),
(511, 511, 708, 'মোঃ নয়ন মিয়া', '01606390707', '', 'জেলাঃনেএকোনাঃথানাঃকেদুয়া', NULL, NULL, 'ঢাকার বাহিরে ডেলিভারি (অগ্রিম) ১৫০ টাকা', '2024-03-27 18:51:43', '2024-03-27 18:51:43'),
(512, 512, 709, 'Uzzol', '01928991766', '', '121/23 dhaka mirpur', NULL, NULL, 'ঢাকার ভিতরে ডেলিভারি ৭০ টাকা', '2024-03-27 19:37:25', '2024-03-27 19:37:25'),
(513, 513, 710, 'নূর নবী', '01839745921', '', 'কুমিল্লা চৌদ্দগ্রাম কাদৈর', NULL, NULL, 'ঢাকার বাহিরে ডেলিভারি (অগ্রিম) ১৫০ টাকা', '2024-03-27 19:59:28', '2024-03-27 19:59:28'),
(514, 514, 711, 'Md sobuz', '01824450947', '', 'Parker More,Rungpur sodor', NULL, NULL, 'ঢাকার বাহিরে ডেলিভারি (অগ্রিম) ১৫০ টাকা', '2024-03-27 20:45:29', '2024-03-27 20:55:47'),
(515, 515, 712, 'sabbir', '01848475420', '', 'হিলপিও ৯ নম্বর রোড,Bayzid,Chittagong', NULL, NULL, 'ঢাকার বাহিরে ডেলিভারি (অগ্রিম) ১৫০ টাকা', '2024-03-27 22:25:23', '2024-03-28 20:15:46'),
(516, 516, 713, 'অহিদুল ইসলাম বাবু', '01753415196', '', 'লাহারহাট ফেরিঘাট', NULL, NULL, 'ঢাকা সাব এরিয়া ( ১০০ টাকা)', '2024-03-27 22:41:33', '2024-03-27 22:41:33'),
(517, 517, 714, 'Sahibur', '01736239496', '', 'সিলেট, জগন্নাথপুর বিমান  মার্কেট', NULL, NULL, 'ঢাকার বাহিরে ডেলিভারি (অগ্রিম) ১৫০ টাকা', '2024-03-27 22:58:28', '2024-03-28 16:31:51'),
(518, 518, 715, 'মোঃ মাননান', '01777045772', '', 'জেলা বি-বাড়িয়া, সদর ,গ্রাম ভাদুঘর', NULL, NULL, 'ঢাকার বাহিরে ডেলিভারি (অগ্রিম) ১৫০ টাকা', '2024-03-27 23:12:02', '2024-03-28 16:12:13'),
(520, 520, 717, 'আনিকা', '01852963749', '', 'রাজধানী', NULL, NULL, 'ঢাকার ভিতরে ডেলিভারি ৭০ টাকা', '2024-03-28 01:26:35', '2024-03-28 01:26:35'),
(521, 521, 718, 'Sagor', '01748248137', '', 'Baypail norsimpur banglabazar', NULL, NULL, 'ঢাকার ভিতরে ডেলিভারি ৭০ টাকা', '2024-03-28 02:00:15', '2024-03-28 02:00:15'),
(522, 522, 719, 'Shakil', '01876447169', '', '1', NULL, NULL, 'ঢাকা সাব এরিয়া ( ১০০ টাকা)', '2024-03-28 02:04:02', '2024-03-28 02:04:02'),
(524, 524, 721, 'মোঃ মাসুদুজ্জান রুবেল', '01711715075', '', 'উপজেলা বাজার, দৌলতপুর, কুষ্ঠিয়া।', NULL, NULL, 'ঢাকার বাহিরে ডেলিভারি (অগ্রিম) ১৫০ টাকা', '2024-03-28 04:51:15', '2024-03-28 04:51:15'),
(525, 525, 722, 'MD Anwar Hussain', '01712968371', '', 'মোঃ আনোয়ার হোসেন বাংলাদেশ ক্রিকেট বোর্ড মিরপুর ঢাকা মিরপুর ২', NULL, NULL, 'ঢাকার ভিতরে ডেলিভারি ৭০ টাকা', '2024-03-28 11:51:38', '2024-03-28 11:51:38'),
(526, 526, 723, 'ইভা', '01930770028', '', 'উওর বাড্ডা থানা রোড', NULL, NULL, 'ঢাকার ভিতরে ডেলিভারি ৭০ টাকা', '2024-03-28 15:38:25', '2024-03-28 15:38:25'),
(527, 527, 724, 'Swpon', '01620937993', '', 'Kgc', NULL, NULL, 'ঢাকার বাহিরে ডেলিভারি (অগ্রিম) ১৫০ টাকা', '2024-03-28 16:08:13', '2024-03-28 16:08:13'),
(528, 528, 725, 'আল মনসুর', '01616969319', '', 'বর্তমান তেজগাঁও বিটাক ভবন সংলগ্ন, বেগুন বাড়ি সিদ্দিক মাষ্টারের।ডাল।', NULL, NULL, 'ঢাকার ভিতরে ডেলিভারি ৭০ টাকা', '2024-03-28 17:44:40', '2024-03-28 17:44:40'),
(529, 529, 726, 'Alamin', '01755281253', '', '3508 Akhaura', NULL, NULL, 'ঢাকার বাহিরে ডেলিভারি (অগ্রিম) ১৫০ টাকা', '2024-03-28 18:41:59', '2024-03-28 18:41:59'),
(530, 530, 727, 'Maruf billah', '01712308390', '', 'Mandar Tola,Gopalganj', NULL, NULL, 'ঢাকার বাহিরে ডেলিভারি (অগ্রিম) ১৫০ টাকা', '2024-03-28 19:52:06', '2024-03-28 20:10:21'),
(531, 531, 728, 'Zihad', '01968314057', '', 'Chottogram, fatikchari, Najirhat, malak-koloni', NULL, NULL, 'ঢাকার বাহিরে ডেলিভারি (অগ্রিম) ১৫০ টাকা', '2024-03-28 20:51:26', '2024-03-28 21:32:43'),
(532, 532, 729, 'নাহিদ', '01703525263', '', 'cumilla sadar kandirpar', NULL, NULL, 'ঢাকার বাহিরে ডেলিভারি (অগ্রিম) ১৫০ টাকা', '2024-03-29 00:23:20', '2024-03-29 19:19:10'),
(534, 534, 731, 'Yusub kazi/01946137879', '01935298285', '', 'Munshiganj, tongibari', NULL, NULL, 'ঢাকার বাহিরে ডেলিভারি (অগ্রিম) ১৫০ টাকা', '2024-03-29 00:45:35', '2024-03-29 20:38:40'),
(535, 535, 732, 'তামিম', '01831702889', '', 'বই কুলি', NULL, NULL, 'ঢাকার ভিতরে ডেলিভারি ৭০ টাকা', '2024-03-29 02:01:06', '2024-03-29 02:01:06'),
(536, 536, 733, 'ওমর', '01771855385', '', 'ঢাকা বৌবাজার', NULL, NULL, 'ঢাকার ভিতরে ডেলিভারি ৭০ টাকা', '2024-03-29 02:05:31', '2024-03-29 02:05:31'),
(537, 537, 734, 'Abdur Rashid', '01870040437', '', 'রাঙ্গামাটি সদর পৌরসভা', NULL, NULL, 'ঢাকার বাহিরে ডেলিভারি (অগ্রিম) ১৫০ টাকা', '2024-03-29 03:19:56', '2024-03-29 19:07:18'),
(538, 538, 735, 'রাকিব', '01972661781', '', 'ঢাকা  টাউন হল', NULL, NULL, 'ঢাকার ভিতরে ডেলিভারি ৭০ টাকা', '2024-03-29 04:48:43', '2024-03-29 19:04:09'),
(539, 539, 736, 'Sharmin Jahan', '01769101045', '', '62/C Shaheed Moinul Road Dhaka cantonment', NULL, NULL, 'ঢাকার ভিতরে ডেলিভারি ৭০ টাকা', '2024-03-29 08:40:04', '2024-03-29 08:40:04'),
(540, 540, 737, 'Md momin', '01783039186', '', 'রংপুর নীলফামারী, জলঢাকা মীরগঞ্জ', NULL, NULL, 'ঢাকার বাহিরে ডেলিভারি (অগ্রিম) ১৫০ টাকা', '2024-03-29 12:54:38', '2024-03-29 19:00:17'),
(541, 541, 738, 'মোঃ ফরিদ মিয়া', '01972875729', '', 'ময়মনসিংহ সদর পোস্ট ফিস বিদ্যার গঞ্জ বাজার', NULL, NULL, 'ঢাকার বাহিরে ডেলিভারি (অগ্রিম) ১৫০ টাকা', '2024-03-29 13:25:50', '2024-03-29 13:25:50'),
(542, 542, 739, 'নুশরাত জাহান', '01401530398', '', 'থানা ইন্দুরকানি জেলা পিরোজপুর গ্রাম বালিপাডা', NULL, NULL, 'ঢাকার ভিতরে ডেলিভারি ৭০ টাকা', '2024-03-29 14:09:26', '2024-03-29 14:09:26'),
(543, 543, 740, 'Muhammad Masum', '01876420472', '', 'ধর্মশুর, রো‌হিতপুর, কেরানীগঞ্জ, ঢাকা-১৩১০।', NULL, NULL, 'ঢাকা সাব এরিয়া ( ১০০ টাকা)', '2024-03-29 14:42:08', '2024-03-29 14:42:08'),
(544, 544, 741, 'জুনায়েদ', '01718231758', '', 'হবিগঞ্জ সদর  পইল', NULL, NULL, 'ঢাকার বাহিরে ডেলিভারি (অগ্রিম) ১৫০ টাকা', '2024-03-29 15:07:12', '2024-03-29 20:02:43'),
(545, 545, 742, 'Tusar', '01234732753', '', 'Munshiganj 36/9', NULL, NULL, 'ঢাকার ভিতরে ডেলিভারি ৭০ টাকা', '2024-03-29 15:15:22', '2024-03-29 15:15:22'),
(546, 546, 743, 'শরীফ শরীফ', '01917422734', '', 'নোভা হসপিটাল মাইক পট্টি যশোর সদর', NULL, NULL, 'ঢাকার বাহিরে ডেলিভারি (অগ্রিম) ১৫০ টাকা', '2024-03-29 15:22:06', '2024-03-29 18:44:05'),
(547, 547, 744, 'রাজু', '01703768103', '', 'montajgonj , কানাই ঘাট , সিলেট জেলা', NULL, NULL, 'ঢাকার ভিতরে ডেলিভারি ৭০ টাকা', '2024-03-29 16:00:20', '2024-03-29 18:39:57'),
(548, 548, 745, 'মোঃ বাহার উদ্দিন', '01818146107', '', 'মদিনা ট্যাংক পশ্চিম বক্স নগর, সানার পাড়, ড়েমরা ঢাকা', NULL, NULL, 'ঢাকার ভিতরে ডেলিভারি ৭০ টাকা', '2024-03-29 18:33:45', '2024-03-29 18:33:45'),
(549, 549, 746, 'Osmun goni', '01403881788', '', '12 no goali, কামরাঙ্গিরচর ঢাকা', NULL, NULL, 'ঢাকার ভিতরে ডেলিভারি ৭০ টাকা', '2024-03-30 05:31:04', '2024-04-01 18:28:35'),
(551, 551, 748, 'Hasan Maruf', '01316949823', '', 'Marwah Travels 121, DIT Ext Road, Fakirerpool, Motijheel, Dhaka-1000', NULL, NULL, 'ঢাকার ভিতরে ডেলিভারি ৭০ টাকা', '2024-03-30 14:41:51', '2024-03-30 14:57:33'),
(552, 552, 749, 'Ripon', '01315110256', '', 'Dinajpur  sadar Tarminal', NULL, NULL, 'ঢাকার বাহিরে ডেলিভারি (অগ্রিম) ১৫০ টাকা', '2024-03-30 15:51:44', '2024-04-01 18:24:08'),
(553, 553, 750, 'Faruk', '01957692379', '', 'Dhaka dhamrai thana rod', NULL, NULL, 'ঢাকার বাহিরে ডেলিভারি (অগ্রিম) ১৫০ টাকা', '2024-04-14 06:49:09', '2024-04-15 17:01:21'),
(554, 554, 751, 'tamjid', '01915667019', '', 'সিলেট কদমতলী আলমপুর এলাকা আবাসিক', NULL, NULL, 'ঢাকার বাহিরে ডেলিভারি (অগ্রিম) ১৫০ টাকা', '2024-04-14 14:34:25', '2024-04-14 14:34:25'),
(555, 555, 752, 'Srabonti', '01609109759', '', 'Balarbajar, Rudrakar,Palong, Shariatpur', NULL, NULL, 'ঢাকার বাহিরে ডেলিভারি (অগ্রিম) ১৫০ টাকা', '2024-04-14 14:43:17', '2024-04-14 19:24:14'),
(556, 556, 753, 'ঢ়ণথ', '01712416353', '', 'ঢতরমব', NULL, NULL, 'ঢাকা সাব এরিয়া ( ১০০ টাকা)', '2024-04-14 15:22:25', '2024-04-14 15:22:25'),
(557, 557, 754, 'Bodrul alom', '01858905492', '', 'sunaj gonj,santi gonj', NULL, NULL, 'ঢাকার বাহিরে ডেলিভারি (অগ্রিম) ১৫০ টাকা', '2024-04-14 16:21:55', '2024-04-14 16:21:55'),
(558, 558, 755, 'Faruk', '01741870968', '', 'Borisal', NULL, NULL, 'ঢাকার বাহিরে ডেলিভারি (অগ্রিম) ১৫০ টাকা', '2024-04-14 16:41:07', '2024-04-14 16:41:07'),
(559, 559, 756, 'MD Rakib Ahmed', '01748559606', '', 'Kurigram.Ulipur,Durgapur', NULL, NULL, 'ঢাকার বাহিরে ডেলিভারি (অগ্রিম) ১৫০ টাকা', '2024-04-14 17:12:12', '2024-04-14 19:16:55'),
(560, 560, 757, 'majidul', '01941014554', '', 'Gazipur,tongi,Mitali Pump', NULL, NULL, 'ঢাকার বাহিরে ডেলিভারি (অগ্রিম) ১৫০ টাকা', '2024-04-14 19:09:04', '2024-04-14 20:08:06'),
(561, 561, 758, 'আ: সামাদ', '01938150499', '', 'জেলা ময়মনসিংহ থানা ফুলপুর থেকে ভাইটকান্দি আসতে হবে', NULL, NULL, 'ঢাকার বাহিরে ডেলিভারি (অগ্রিম) ১৫০ টাকা', '2024-04-14 19:34:02', '2024-04-14 19:34:02'),
(562, 562, 759, 'অনবাদু ভাই', '01827762646', '', 'খুলনা পলিটেকনিক খালেশপু', NULL, NULL, 'ঢাকার বাহিরে ডেলিভারি (অগ্রিম) ১৫০ টাকা', '2024-04-14 19:49:33', '2024-04-14 19:49:33'),
(563, 563, 760, 'সাকিব আল হাসান', '01831840276', '', 'Eliatgong,Gangina,Cumilla', NULL, NULL, 'ঢাকার বাহিরে ডেলিভারি (অগ্রিম) ১৫০ টাকা', '2024-04-14 21:26:59', '2024-04-15 16:48:33'),
(564, 564, 761, 'Koly Dashai', '01745505325', '', '106/3Monipuripara, Dhaka-1215', NULL, NULL, 'ঢাকার ভিতরে ডেলিভারি ৭০ টাকা', '2024-04-14 22:35:50', '2024-04-14 22:35:50'),
(565, 565, 762, 'মাহদী হাসান', '01983395642', '', 'ময়মনসিংহ', NULL, NULL, 'ঢাকার বাহিরে ডেলিভারি (অগ্রিম) ১৫০ টাকা', '2024-04-14 23:01:53', '2024-04-14 23:01:53'),
(566, 566, 763, 'মারুফ', '01978912548', '', 'চাঁদপুর সদর চাঁদপুর', NULL, NULL, 'ঢাকার বাহিরে ডেলিভারি (অগ্রিম) ১৫০ টাকা', '2024-04-15 00:36:14', '2024-04-15 00:36:14'),
(567, 567, 764, 'Rakib', '01642290323', '', 'Gonosastho medical,honda road ,tongi,gazpur', NULL, NULL, 'ঢাকার বাহিরে ডেলিভারি (অগ্রিম) ১৫০ টাকা', '2024-04-15 00:39:05', '2024-04-15 00:39:05'),
(569, 569, 766, 'Md shorif / 01820048093', '01817787175', '', 'Pudhwar Bazaar,Sadar Dakshin,Comilla', NULL, NULL, 'ঢাকার বাহিরে ডেলিভারি (অগ্রিম) ১৫০ টাকা', '2024-04-15 02:14:43', '2024-04-16 17:34:51'),
(570, 570, 767, 'Md juwel khan', '01927455981', '', 'Anser camp, khilgaon', NULL, NULL, 'ঢাকার ভিতরে ডেলিভারি ৭০ টাকা', '2024-04-15 04:22:58', '2024-04-15 04:22:58'),
(572, 572, 769, 'Ramon', '01617253324', '', 'Dahaka mirpur 11 bas sten(Rabbani Hotel)', NULL, NULL, 'ঢাকার ভিতরে ডেলিভারি ৭০ টাকা', '2024-04-15 04:34:27', '2024-04-16 20:54:58'),
(573, 573, 770, 'Jubair Hosen', '01891518772', '', 'বহদ্দারহাট চাঁদগাঁও থানা বারি পাড়া', NULL, NULL, 'ঢাকার বাহিরে ডেলিভারি (অগ্রিম) ১৫০ টাকা', '2024-04-15 04:57:07', '2024-04-15 04:57:07'),
(574, 574, 771, 'রাহায', '01816781645', '', 'চট্টগ্রাম ই পি জেড কলসি দিগি রোড দুমপাড়া কমিশনার বিল্ডিং বিতরে', NULL, NULL, 'ঢাকার বাহিরে ডেলিভারি (অগ্রিম) ১৫০ টাকা', '2024-04-15 08:38:23', '2024-04-15 08:38:23'),
(575, 575, 772, 'sakib miah', '01791947626', '', 'deldoar thana giram pahar por haiskol get', NULL, NULL, 'ঢাকার ভিতরে ডেলিভারি ৭০ টাকা', '2024-04-15 11:53:43', '2024-04-15 11:53:43'),
(576, 576, 773, 'মোঃ তরিকুল ইসলাম', '01315845375', '', 'নওগাঁ পলী বিদ্যুৎ সমেতি 2 বোয়ালি ওয়ারি ইসলামীয়া দঃ দাখিল মাদ্রাসা', NULL, NULL, 'ঢাকার বাহিরে ডেলিভারি (অগ্রিম) ১৫০ টাকা', '2024-04-15 12:32:41', '2024-04-15 12:32:41'),
(577, 577, 774, 'আফজল হোসেন', '01322275154', '', 'কোম্পানি গঞ্জ', NULL, NULL, 'ঢাকার বাহিরে ডেলিভারি (অগ্রিম) ১৫০ টাকা', '2024-04-15 15:44:26', '2024-04-15 15:44:26'),
(578, 578, 775, 'shafiq islam', '01729712270', '', 'Unimart building. Road-90,house-23-26,Gulshan-2', NULL, NULL, 'ঢাকার ভিতরে ডেলিভারি ৭০ টাকা', '2024-04-15 20:56:08', '2024-04-16 15:41:04'),
(579, 579, 776, 'Omarfaruk', '01755002939', '', 'মুরাদনগর কুমিল্লা দক্ষিণবঙ্গারা বাজার থানা রোড', NULL, NULL, 'ঢাকার বাহিরে ডেলিভারি (অগ্রিম) ১৫০ টাকা', '2024-04-16 03:06:34', '2024-04-16 03:06:34'),
(580, 580, 777, 'সুমন রহমান', '01732904013', '', 'Rangpur sador,Rangpur', NULL, NULL, 'ঢাকার বাহিরে ডেলিভারি (অগ্রিম) ১৫০ টাকা', '2024-04-16 03:25:57', '2024-04-16 03:25:57'),
(581, 581, 778, 'Saiful islam', '01311603277', '', '59/5 dholpur notun rasta saydabadh dhaka', NULL, NULL, 'ঢাকার ভিতরে ডেলিভারি ৭০ টাকা', '2024-04-16 11:38:45', '2024-04-16 11:38:45'),
(583, 583, 780, 'Sakib', '01611464343', '', 'Khilkhet mohammadiya garmens ar samne, Dhaka', NULL, NULL, 'ঢাকার ভিতরে ডেলিভারি ৭০ টাকা', '2024-04-17 04:48:36', '2024-04-17 16:02:44'),
(584, 584, 781, 'কাউছার', '01314660094', '', 'দেওয়ানগঞ্জ  থানার সামনে,Jamalpur', NULL, NULL, 'ঢাকার বাহিরে ডেলিভারি (অগ্রিম) ১৫০ টাকা', '2024-04-17 14:59:02', '2024-04-19 21:40:25'),
(585, 585, 782, 'Md Monirul', '01723621881', '', 'kushtia', NULL, NULL, 'ঢাকা সাব এরিয়া ( ১০০ টাকা)', '2024-04-17 19:31:14', '2024-04-17 19:31:14'),
(586, 586, 783, 'জাহিদ হাসান', '01738942338', '', 'নোয়াখালী সোনাইমুড়ী বাজার', NULL, NULL, 'ঢাকার বাহিরে ডেলিভারি (অগ্রিম) ১৫০ টাকা', '2024-04-17 20:07:55', '2024-04-17 20:07:55'),
(587, 587, 784, 'Md Shariful Islam Hazrot Shariful islam hazrot', '01711178366', '', '3 dit ext Haque chamber Motijheel Dhaka', NULL, NULL, 'ঢাকার ভিতরে ডেলিভারি ৭০ টাকা', '2024-04-17 20:25:19', '2024-04-17 20:25:19'),
(588, 588, 785, 'মিমি দাস', '01723601829', '', 'Sylhet. Moulvibazar. Ragnogor horinachon.', NULL, NULL, 'ঢাকার বাহিরে ডেলিভারি (অগ্রিম) ১৫০ টাকা', '2024-04-18 01:23:57', '2024-04-18 01:23:57'),
(589, 589, 786, 'Tanjila', '01931251652', '', 'Dhaka, Keraniganj, Jinjira,  Moni Bepari Dhal', NULL, NULL, 'ঢাকার ভিতরে ডেলিভারি ৭০ টাকা', '2024-04-18 03:05:25', '2024-04-18 03:05:25'),
(590, 590, 787, 'হাফিজ উদ্দিন', '01332673921', '', 'খুলনা বাগমারা', NULL, NULL, 'ঢাকার বাহিরে ডেলিভারি (অগ্রিম) ১৫০ টাকা', '2024-04-18 05:18:39', '2024-04-18 05:18:39'),
(591, 591, 788, 'তানিয়া আক্তার', '01744707972', '', 'জেলা কিশোরগজ থানা অষ্টগ্রাম  গ্রাম কদম চাল', NULL, NULL, 'ঢাকার বাহিরে ডেলিভারি (অগ্রিম) ১৫০ টাকা', '2024-04-18 12:39:39', '2024-04-18 12:39:39'),
(592, 592, 789, 'রাকিব', '01845230884', '', 'চট্টগ্রাম.বোয়ালখালী.শাকপুরা', NULL, NULL, 'ঢাকার বাহিরে ডেলিভারি (অগ্রিম) ১৫০ টাকা', '2024-04-18 23:10:00', '2024-04-19 21:31:37'),
(593, 593, 790, 'Shah Zalal', '01797961209', '', 'ডিমলা থানা ডাঙ্গার হাট শোভানগন্জবালাপারা', NULL, NULL, 'ঢাকার বাহিরে ডেলিভারি (অগ্রিম) ১৫০ টাকা', '2024-04-19 00:57:14', '2024-04-19 00:57:14'),
(596, 596, 793, 'Md usama', '01923269997', '', 'মিরপুর১১বাংলা ইস্কুলের ঢালে।', NULL, NULL, 'ঢাকার ভিতরে ডেলিভারি ৭০ টাকা', '2024-04-19 15:50:47', '2024-04-19 15:50:47'),
(597, 597, 794, 'Md Sujon', '01716922575', '', 'Masinpur,Pirojpur Sador', NULL, NULL, 'ঢাকার বাহিরে ডেলিভারি (অগ্রিম) ১৫০ টাকা', '2024-04-19 18:35:16', '2024-04-19 21:24:06'),
(598, 598, 795, 'Md.Rakibul Islam', '01770001159', '', 'Bhola Borhanuddin,Bazar', NULL, NULL, 'ঢাকার বাহিরে ডেলিভারি (অগ্রিম) ১৫০ টাকা', '2024-04-19 20:54:17', '2024-04-19 21:21:46'),
(600, 600, 797, 'শামিম', '01826011843', '', 'Gopalpur', NULL, NULL, 'ঢাকার ভিতরে ডেলিভারি ৭০ টাকা', '2024-04-19 23:57:43', '2024-04-19 23:57:43'),
(601, 601, 798, 'Ajgor', '01866267951', '', 'Chottogram sadar', NULL, NULL, 'ঢাকার বাহিরে ডেলিভারি (অগ্রিম) ১৫০ টাকা', '2024-04-20 01:05:56', '2024-04-20 01:05:56'),
(602, 602, 799, 'আয়নাল', '01680572904', '', 'গোপালগঞ্জ কোটালীপাড়া', NULL, NULL, 'ঢাকার বাহিরে ডেলিভারি (অগ্রিম) ১৫০ টাকা', '2024-04-20 21:50:43', '2024-04-20 21:50:43'),
(603, 603, 800, 'Bimol', '01815650286', '', 'Dhaka', NULL, NULL, 'ঢাকা সাব এরিয়া ( ১০০ টাকা)', '2024-04-20 22:33:51', '2024-04-20 22:33:51'),
(604, 604, 801, 'আরিফ', '01931270074', '', 'Brishal Babugang', NULL, NULL, 'ঢাকার বাহিরে ডেলিভারি (অগ্রিম) ১৫০ টাকা', '2024-04-21 01:32:37', '2024-04-21 01:32:37'),
(605, 605, 802, 'Abu Hasnat Mohammad Saiem', '01616275588', '', 'চট্টগ্রাম,Chandgaon,কালুরঘাট, সি এন বি ,Smart jeans ltd', NULL, NULL, 'ঢাকার বাহিরে ডেলিভারি (অগ্রিম) ১৫০ টাকা', '2024-04-21 04:16:12', '2024-04-21 18:15:17'),
(606, 606, 803, 'Abu Hasnat Mohammad Saiem', '01616275588', '', 'চট্টগ্রাম, কালুরঘাট, সি এন বি ,Smart jeans ltd', NULL, NULL, 'ঢাকার বাহিরে ডেলিভারি (অগ্রিম) ১৫০ টাকা', '2024-04-21 04:16:12', '2024-04-21 04:16:12'),
(607, 607, 804, 'Lablu fakir', '01753542871', '', 'Betgary bogura', NULL, NULL, 'ঢাকার বাহিরে ডেলিভারি (অগ্রিম) ১৫০ টাকা', '2024-04-21 10:21:08', '2024-04-21 10:21:08'),
(608, 608, 805, 'মো: সুলতান', '01885071597', '', 'মিঠাছড়া পানতারপুকুর,Joralganj,চট্টগ্রাম', NULL, NULL, 'ঢাকার বাহিরে ডেলিভারি (অগ্রিম) ১৫০ টাকা', '2024-04-21 13:08:24', '2024-04-22 20:27:45'),
(609, 609, 806, 'Kowshik roy', '01312151029', '', 'Bandarpara.tepukuria.boda.panchagarh', NULL, NULL, 'ঢাকার বাহিরে ডেলিভারি (অগ্রিম) ১৫০ টাকা', '2024-04-21 14:23:50', '2024-04-21 14:23:50'),
(610, 610, 807, 'আছাদুর রহমান আগড়া বাজার বাঘারপাড়া যশোর', '01729712527', '', 'আগড়া না পিতা বাড়ি বট তলা', NULL, NULL, 'ঢাকার বাহিরে ডেলিভারি (অগ্রিম) ১৫০ টাকা', '2024-04-21 16:45:36', '2024-04-21 16:45:36'),
(611, 611, 808, 'সোহাগ', '01644221319', '', 'উওর কাশিমপুর।২নং পাঁচগাছিয়া বাজার ফেনী', NULL, NULL, 'ঢাকার বাহিরে ডেলিভারি (অগ্রিম) ১৫০ টাকা', '2024-04-22 00:37:29', '2024-04-22 00:37:29'),
(612, 612, 809, 'Sebly Shadik', '01613493640', '', 'House no 19, road no 3, Block C, Mirpur 12', NULL, NULL, 'ঢাকার ভিতরে ডেলিভারি ৭০ টাকা', '2024-04-22 06:01:27', '2024-04-22 06:01:27'),
(613, 613, 810, 'Afsana azad', '01935733572', '', 'Tejgaon kunipara nur pharmacy ektu samne pataton mosjid Ashe call korben', NULL, NULL, 'ঢাকার ভিতরে ডেলিভারি ৭০ টাকা', '2024-04-22 12:36:29', '2024-04-24 19:49:15'),
(616, 616, 813, 'লাল মিয়া হাওলাদার', '01722221037', '', 'পটুয়াখালী জেলা রাঙ্গাবালী উপজেলা চরমোন্তাজ ইউনিয়ন', NULL, NULL, 'ঢাকার বাহিরে ডেলিভারি (অগ্রিম) ১৫০ টাকা', '2024-04-23 23:50:25', '2024-04-23 23:50:25'),
(617, 617, 814, 'Hamid Jabbar', '01727451674', '', 'Savar,', NULL, NULL, 'ঢাকা সাব এরিয়া ( ১০০ টাকা)', '2024-04-24 03:37:43', '2024-04-24 03:37:43'),
(619, 619, 816, 'Robel', '01754475923', '', 'Narsingdi', NULL, NULL, 'ঢাকার বাহিরে ডেলিভারি (অগ্রিম) ১৫০ টাকা', '2024-04-24 12:15:07', '2024-04-24 12:15:07'),
(620, 620, 817, 'Roman Shikder', '01303580764', '', 'Narsingdi', NULL, NULL, 'ঢাকার বাহিরে ডেলিভারি (অগ্রিম) ১৫০ টাকা', '2024-04-24 12:16:01', '2024-04-24 12:16:01'),
(621, 621, 818, 'Ali', '01626511045', '', 'Narsingdi', NULL, NULL, 'ঢাকার বাহিরে ডেলিভারি (অগ্রিম) ১৫০ টাকা', '2024-04-24 12:16:41', '2024-04-24 12:16:41'),
(623, 623, 820, 'Masum', '01792088033', '', '38 north basabo, Dhaka', NULL, NULL, 'ঢাকার ভিতরে ডেলিভারি ৭০ টাকা', '2024-04-29 08:49:58', '2024-04-29 16:29:53'),
(624, 624, 821, 'Sumayia tawhid', '01849191701', '', 'Khulshi garden view housing society, road/1,plot no-16', NULL, NULL, 'ঢাকার বাহিরে ডেলিভারি (অগ্রিম) ১৫০ টাকা', '2024-05-03 01:51:13', '2024-05-03 01:51:13'),
(625, 625, 822, 'Eakub Fakir Apurbo', '01602102525', '', 'Village :Nischintapur. Upazila : Birhatta.Zilla : Netrokona', NULL, NULL, 'ঢাকার বাহিরে ডেলিভারি (অগ্রিম) ১৫০ টাকা', '2024-05-14 11:06:28', '2024-05-14 11:06:28'),
(627, 627, 824, 'ahammod', '01309949685', '', 'manikganj singair bazar', NULL, NULL, 'ঢাকা সাব এরিয়া ( ১০০ টাকা)', '2024-05-14 12:51:07', '2024-05-14 12:51:07'),
(628, 628, 825, 'Kamrul', '01777597918', '', 'Mir Mosharraf Hossain Hall, Jahangirnagar University, savar Dhaka', NULL, NULL, 'ঢাকা সাব এরিয়া ( ১০০ টাকা)', '2024-05-14 16:10:33', '2024-05-14 16:10:33'),
(629, 629, 826, 'Makhan Kumar Chowdhury', '01710089007', '', '33. Medowlark. Navana tower.  2nd Floor- A-2. Segunbagicha. Dhaka..', NULL, NULL, 'ঢাকার ভিতরে ডেলিভারি ৭০ টাকা', '2024-05-14 17:23:11', '2024-05-14 17:23:11'),
(631, 631, 828, 'ইকবাল', '01538152738', '', 'উত্তরা সেক্টর ১৪, রোড নাম্বার ২১, আহালিয়া মাঠ', NULL, NULL, 'ঢাকার ভিতরে ডেলিভারি ৭০ টাকা', '2024-05-14 20:12:32', '2024-05-14 20:12:32'),
(632, 632, 829, 'Dev Test', '01862131292', '', 'Shah Ali Plaza (Level 9), Lift-8, Plot 913, Mirpur-10, Dhaka 1216, Bangladesh.', NULL, NULL, 'ঢাকার ভিতরে ডেলিভারি ৭০ টাকা', '2024-05-22 13:21:09', '2024-05-22 13:21:09'),
(633, 633, 830, 'Samira Siraj', '01781360989', '', '15 B1 Twin Towers concord Shantinagar Dhaka', NULL, NULL, 'ঢাকার ভিতরে ডেলিভারি ৭০ টাকা', '2024-05-23 15:01:43', '2024-05-23 15:01:43'),
(635, 635, 832, 'আনোয়ার হোসেন', '01712968371', '', 'বাংলাদেশ ক্রিকেট বোর্ড মিরপুর 2', NULL, NULL, 'ঢাকার ভিতরে ডেলিভারি ৭০ টাকা', '2024-06-05 10:06:28', '2024-06-05 14:26:31'),
(636, 636, 833, 'Alvi', '01325593978', '', 'টঙ্গী পাগার জেলা গাজীপুর', NULL, NULL, 'ঢাকার ভিতরে ডেলিভারি ৭০ টাকা', '2024-06-05 12:21:48', '2024-06-05 12:21:48'),
(637, 637, 834, 'Shariful', '01307909186', '', 'Square,3 no gate,Masterbari/Sistore, valoka maymenshing', NULL, NULL, 'ঢাকার বাহিরে ডেলিভারি (অগ্রিম) ১৫০ টাকা', '2024-06-05 15:19:45', '2024-06-06 17:38:39'),
(645, 645, 842, 'Md Asad mia', '01568430266', '', 'Agamasilen', NULL, NULL, 'ঢাকার ভিতরে ডেলিভারি ৭০ টাকা', '2024-06-12 10:59:42', '2024-06-12 20:13:48'),
(646, 646, 843, 'Md. Ishtiak Hossain', '01916435560', '', 'H 10, Road 7/1, Block B, Section 12, Pallabi', NULL, NULL, 'ঢাকার ভিতরে ডেলিভারি ৭০ টাকা', '2024-06-12 13:31:00', '2024-06-12 13:31:00'),
(656, 656, 853, 'সাইফুল', '01749064283', '', 'কেরানিগঞ্জে,Hasnaad', NULL, NULL, 'ঢাকার ভিতরে ডেলিভারি ৭০ টাকা', '2024-06-29 22:36:25', '2024-06-30 16:12:38'),
(658, 658, 855, 'সামিম হোসেন', '01935248105', '', '১৮৯/২, নেহারিপারা, মদিনা মার্কেট, সিলেট।', NULL, NULL, 'ঢাকার বাহিরে ডেলিভারি (অগ্রিম) ১৫০ টাকা', '2024-06-30 07:18:29', '2024-06-30 07:18:29'),
(659, 659, 856, 'সজিব রায়', '01330701893', '', 'থানা বিরল জেলা দিনাজপুর গ্ৰাম ধুকুরঝাড়ী', NULL, NULL, 'ঢাকার বাহিরে ডেলিভারি (অগ্রিম) ১৫০ টাকা', '2024-06-30 11:08:26', '2024-06-30 11:08:26'),
(660, 660, 857, 'সজিব রায়', '01330701893', '', 'থানা বিরল জেলা দিনাজপুর গ্ৰাম ধুকুরঝাড়ী', NULL, NULL, 'ঢাকার বাহিরে ডেলিভারি (অগ্রিম) ১৫০ টাকা', '2024-06-30 11:26:40', '2024-06-30 11:26:40'),
(661, 661, 858, 'হাসান', '01705409484', '', 'কারওয়ান বাজার  ( টিসিবি ভবন,  ১০ম ফ্লোর)', NULL, NULL, 'ঢাকার ভিতরে ডেলিভারি ৭০ টাকা', '2024-06-30 14:10:33', '2024-06-30 14:10:33'),
(662, 662, 859, 'বাবলু বিশ্বাস', '01812849722', '', 'বড়ইছড়ি, কাপ্তাই, রাংগামাটি', NULL, NULL, 'ঢাকার বাহিরে ডেলিভারি (অগ্রিম) ১৫০ টাকা', '2024-06-30 14:28:20', '2024-06-30 14:28:20'),
(663, 663, 860, 'Mehedi Hassan', '01718299374', '', 'Jahidpur, dularbazar, chhatak, Sunamganj', NULL, NULL, 'ঢাকার বাহিরে ডেলিভারি (অগ্রিম) ১৫০ টাকা', '2024-06-30 14:40:12', '2024-06-30 14:40:12'),
(664, 664, 861, 'Rubel', '01744911499', '', 'Thanar Samne,Pathorgata, Barguna', NULL, NULL, 'ঢাকার বাহিরে ডেলিভারি (অগ্রিম) ১৫০ টাকা', '2024-06-30 16:45:16', '2024-06-30 18:50:34'),
(665, 665, 862, 'Alauddin', '01729181950', '', 'Baganbari,konabari, gazipur', NULL, NULL, 'ঢাকার বাহিরে ডেলিভারি (অগ্রিম) ১৫০ টাকা', '2024-06-30 17:50:20', '2024-06-30 17:50:20'),
(666, 666, 863, 'রাজ', '01932148543', '', 'Janani Mansion,Patuatuli,Dhaka', NULL, NULL, 'ঢাকা সাব এরিয়া ( ১০০ টাকা)', '2024-06-30 18:11:05', '2024-06-30 18:46:43'),
(667, 667, 864, 'Saria afrin', '01726007706', '', '4/20 humayun road mohammadpur dhaka', NULL, NULL, 'ঢাকার ভিতরে ডেলিভারি ৭০ টাকা', '2024-06-30 19:26:43', '2024-06-30 19:26:43'),
(668, 668, 865, 'Subas Das', '01744419080', '', 'Golap gonj bazar, birgonj, dinajpur', NULL, NULL, 'ঢাকার বাহিরে ডেলিভারি (অগ্রিম) ১৫০ টাকা', '2024-06-30 20:14:59', '2024-06-30 20:14:59'),
(669, 669, 866, 'Md saifullah.ডেলিভারি চর্জ  সহকারে ৬০০ টাকা রাখতে পারলে কনফার্ম করবেন', '01604869468', '', 'Gram.,,, bagsitarampur,,,,, thana homna ,,, jela comilla', NULL, NULL, 'ঢাকার বাহিরে ডেলিভারি (অগ্রিম) ১৫০ টাকা', '2024-06-30 21:07:55', '2024-06-30 21:07:55'),
(671, 671, 868, 'Rekha Islam', '01849772995', '', 'Shantibag 8 nong rod ,mosjid goli,Halishahar,Chittagong', NULL, NULL, 'ঢাকার বাহিরে ডেলিভারি (অগ্রিম) ১৫০ টাকা', '2024-07-01 02:38:51', '2024-07-01 02:45:28'),
(672, 672, 869, 'Farhana Chaity', '01713065713', '', 'House 75 rd 7 block H apt a4 Banani Dhaka', NULL, NULL, 'ঢাকার ভিতরে ডেলিভারি ৭০ টাকা', '2024-07-01 03:40:27', '2024-07-01 03:40:27'),
(673, 673, 870, 'Md. Eyaheya khan', '01816806888', '', 'Vill: Borodesh, Thana: Beanibazar, Dist: sylhet.', NULL, NULL, 'ঢাকার বাহিরে ডেলিভারি (অগ্রিম) ১৫০ টাকা', '2024-07-01 04:42:53', '2024-07-01 04:42:53');
INSERT INTO `shippings` (`id`, `order_id`, `customer_id`, `name`, `phone`, `email`, `address`, `thana`, `zilla`, `area`, `created_at`, `updated_at`) VALUES
(674, 674, 871, 'Nayeem Reza', '01921562696', '', 'Rekabi Bazar ,Munshigonj', NULL, NULL, 'ঢাকার বাহিরে ডেলিভারি (অগ্রিম) ১৫০ টাকা', '2024-07-01 04:48:28', '2024-07-01 04:48:28'),
(675, 675, 872, 'Md Aziz', '01878584691', '', 'চকবাজার চট্টগ্রাম', NULL, NULL, 'ঢাকার বাহিরে ডেলিভারি (অগ্রিম) ১৫০ টাকা', '2024-07-01 04:55:45', '2024-07-01 04:55:45'),
(676, 676, 873, 'Rumana Akter Rima', '01874396900', '', '446,RFH razia pathergata brickfield road, ctg', NULL, NULL, 'ঢাকার বাহিরে ডেলিভারি (অগ্রিম) ১৫০ টাকা', '2024-07-01 05:04:02', '2024-07-01 05:04:02'),
(677, 677, 874, 'Anowarul Azim', '01766912085', '', 'একলাশপুর, বেগমগঞ্জ, নোয়াখালী।', NULL, NULL, 'ঢাকার বাহিরে ডেলিভারি (অগ্রিম) ১৫০ টাকা', '2024-07-01 05:22:54', '2024-07-01 05:22:54'),
(678, 678, 875, 'Md.Monir', '01313030253', '', 'Tangail kagmari', NULL, NULL, 'ঢাকার বাহিরে ডেলিভারি (অগ্রিম) ১৫০ টাকা', '2024-07-01 12:19:06', '2024-07-01 12:19:06'),
(679, 679, 876, 'Sabiha', '01641060511', '', 'Agargaon lions eye hospital', NULL, NULL, 'ঢাকার ভিতরে ডেলিভারি ৭০ টাকা', '2024-07-01 12:53:27', '2024-07-01 12:53:27'),
(681, 681, 44, 'Dev Test', '01862131292', '', 'Shah Ali Plaza (Level 9), Lift-8, Plot 913, Mirpur-10, Dhaka 1216, Bangladesh.', NULL, NULL, 'ঢাকা সাব এরিয়া ( ১০০ টাকা)', '2024-07-01 20:48:53', '2024-07-01 20:48:53'),
(682, 682, 878, 'ridoy', '01934137828', '', 'Narayon gonj', NULL, NULL, 'ঢাকার বাহিরে ডেলিভারি (অগ্রিম) ১৫০ টাকা', '2024-07-02 14:07:53', '2024-07-02 14:07:53'),
(684, 684, 880, 'Ridoy', '01998209592', '', 'Sherpur,Jenaigati,Dhanshailbazar', NULL, NULL, 'ঢাকার বাহিরে ডেলিভারি (অগ্রিম) ১৫০ টাকা', '2024-07-03 09:35:21', '2024-07-08 17:01:39'),
(685, 685, 881, 'shahed', '01711476928', '', 'সিরাজগঞ্জ শাহাদাত পুর', NULL, NULL, 'ঢাকার বাহিরে ডেলিভারি (অগ্রিম) ১৫০ টাকা', '2024-07-03 14:57:44', '2024-07-03 14:57:44'),
(686, 686, 882, 'Shawkat Pulok', '01716411860', '', 'Road 8 A house 280 West Dhanmondi Navana Apt #C2 building 2. Dhaka', NULL, NULL, 'ঢাকার ভিতরে ডেলিভারি ৭০ টাকা', '2024-07-03 17:58:42', '2024-07-03 17:58:42'),
(687, 687, 883, 'Dev Test', '01862131292', '', 'Shah Ali Plaza (Level 9), Lift-8, Plot 913, Mirpur-10, Dhaka 1216, Bangladesh.', NULL, NULL, 'ঢাকার ভিতরে ডেলিভারি ৭০ টাকা', '2024-07-04 14:13:27', '2024-07-04 14:13:27'),
(689, 689, 575, 'Test', '01993335988', '', 'ddd', NULL, NULL, 'ঢাকার ভিতরে ডেলিভারি ৭০ টাকা', '2024-07-04 17:00:07', '2024-07-04 17:00:07'),
(697, 697, 892, 'Anwar hossain', '01957436968', '', 'Sarulia Bazar,demra,dhaka', NULL, NULL, 'ঢাকার ভিতরে ডেলিভারি ৭০ টাকা', '2024-07-06 12:42:15', '2024-07-06 12:42:15'),
(698, 698, 893, 'মোঃ মনির হোসেন', '01759571462', '', 'টাংগাইল ঘাটাইল কদমতলী', NULL, NULL, 'ঢাকার বাহিরে ডেলিভারি (অগ্রিম) ১৫০ টাকা', '2024-07-06 15:43:58', '2024-07-06 19:09:53'),
(699, 699, 894, 'Shahadat', '01882151590', '', 'Nawabgonj, patiljhap,Dhaka1320', NULL, NULL, 'ঢাকা সাব এরিয়া ( ১০০ টাকা)', '2024-07-06 16:34:40', '2024-07-06 16:34:40'),
(700, 700, 895, 'Nandini', '01829443614', '', 'Oxygen greenview abasik , chittagong', NULL, NULL, 'ঢাকার বাহিরে ডেলিভারি (অগ্রিম) ১৫০ টাকা', '2024-07-06 19:17:49', '2024-07-06 19:29:54'),
(701, 701, 896, 'শরীফুল আলম', '01882853824', '', 'চাঁদ পুরু মতলব নওগাঁ বাজার', NULL, NULL, 'ঢাকার বাহিরে ডেলিভারি (অগ্রিম) ১৫০ টাকা', '2024-07-06 21:45:08', '2024-07-06 21:45:08'),
(702, 702, 897, 'রিনা', '01540101331', '', 'খাগড়াছড়ি ইসলাম পুর ওয়াটার নামবার ৫', NULL, NULL, 'ঢাকা সাব এরিয়া ( ১০০ টাকা)', '2024-07-07 01:52:41', '2024-07-07 01:52:41'),
(703, 703, 898, 'গাজী মোঃ টিপু', '01966551388', '', '১৩০/২ মাটি কাটা (শীতল ছায়া), Dhaka', NULL, NULL, 'ঢাকার ভিতরে ডেলিভারি ৭০ টাকা', '2024-07-07 11:21:35', '2024-07-07 15:27:31'),
(704, 704, 899, 'মোঃ শহিদুল ইসলাম', '01714548721', '', 'একদন্ত আটঘরিয়া পাবনা', NULL, NULL, 'ঢাকার বাহিরে ডেলিভারি (অগ্রিম) ১৫০ টাকা', '2024-07-07 13:42:32', '2024-07-07 13:42:32'),
(706, 706, 901, 'Joynal', '01712173017', '', 'jaflong,goinghat,Sylhet', NULL, NULL, 'ঢাকার বাহিরে ডেলিভারি (অগ্রিম) ১৫০ টাকা', '2024-07-07 15:46:49', '2024-07-07 18:55:46'),
(707, 707, 902, 'মোঃ লুৎফুর রহমান', '01725297888', '', 'লেবাস,শেরপুর রোড, কলোনি,জামিল মাদ্রাসার ৫০ গজ উত্তরে, বগুড়া।', NULL, NULL, 'ঢাকার বাহিরে ডেলিভারি (অগ্রিম) ১৫০ টাকা', '2024-07-08 00:50:07', '2024-07-08 00:50:07'),
(708, 708, 903, 'Nasir Uddin', '01916148487', '', 'Gazipur kasimpur Dbl office', NULL, NULL, 'ঢাকার বাহিরে ডেলিভারি (অগ্রিম) ১৫০ টাকা', '2024-07-08 03:37:07', '2024-07-08 03:37:07'),
(709, 709, 904, 'Sohag', '01787337208', '', 'Setabjonj,Bocagonjthana,Dinajpur', NULL, NULL, 'ঢাকার বাহিরে ডেলিভারি (অগ্রিম) ১৫০ টাকা', '2024-07-08 03:48:56', '2024-07-08 16:46:53'),
(710, 710, 905, 'md jibon Ahmed', '01978147055', '', 'Motijheel city center Dhaka', NULL, NULL, 'ঢাকার ভিতরে ডেলিভারি ৭০ টাকা', '2024-07-08 04:51:14', '2024-07-08 16:42:45'),
(711, 711, 906, 'Enamul hoq', '01789966028', '', 'Nodda..shohid abdul aziz shorok.. Vatara.. Dhaka', NULL, NULL, 'ঢাকার ভিতরে ডেলিভারি ৭০ টাকা', '2024-07-08 06:39:32', '2024-07-08 06:39:32'),
(712, 712, 907, 'Kamruzzaman', '01713521274', '', 'Kodalia Tangail Sadar', NULL, NULL, 'ঢাকা সাব এরিয়া ( ১০০ টাকা)', '2024-07-08 11:43:44', '2024-07-08 11:43:44'),
(713, 713, 908, 'সেলিনা ভুইয়া শেলী', '01717206813', '', '১৫১/২ জোনাকি রোড নয়নতারা লেন আহম্মেদ নগর মিরপুর -১ ঢাকা', NULL, NULL, 'ঢাকার ভিতরে ডেলিভারি ৭০ টাকা', '2024-07-08 12:56:47', '2024-07-08 12:56:47'),
(714, 714, 909, 'Md Shamim Ahmed', '01718355391', '', 'sanarpar bus stop ctg road siddirganj', NULL, NULL, 'ঢাকা সাব এরিয়া ( ১০০ টাকা)', '2024-07-08 16:33:22', '2024-07-09 21:35:47'),
(715, 715, 910, 'Imran', '01300666160', '', 'Highway homes, 32/6,2nd tower , lift 6 c6 subasto sopingmol , Dhaka', NULL, NULL, 'ঢাকার ভিতরে ডেলিভারি ৭০ টাকা', '2024-07-08 23:33:35', '2024-07-10 19:58:21'),
(716, 716, 911, 'রাসেল মালিক', '01745968252', '', 'আজিমগঞ্জ  বাজার, ডাকঃ ৯ নং সুজানগর, থানা বড়লেখাঃ- মোলভীবাজার', NULL, NULL, 'ঢাকার বাহিরে ডেলিভারি (অগ্রিম) ১৫০ টাকা', '2024-07-09 04:19:30', '2024-07-09 04:19:30'),
(717, 717, 912, 'Md,mostafizur rahman', '01774548444', '', 'Narupara khalgram bagmara rajshahi', NULL, NULL, 'ঢাকার বাহিরে ডেলিভারি (অগ্রিম) ১৫০ টাকা', '2024-07-09 05:56:30', '2024-07-09 05:56:30'),
(718, 718, 913, 'Mehedi', '01321454646', '', '76/77 k.m tower Agrabad commercial area Agrabad Chittagong', NULL, NULL, 'ঢাকার বাহিরে ডেলিভারি (অগ্রিম) ১৫০ টাকা', '2024-07-09 06:31:43', '2024-07-09 06:31:43'),
(719, 719, 914, 'Raisa maliha', '01911087153', '', 'Adabor 16,baburchi barir pise,1042 (ekannoborti),dhaka north,dhaka', NULL, NULL, 'ঢাকার ভিতরে ডেলিভারি ৭০ টাকা', '2024-07-09 14:59:40', '2024-07-09 14:59:40'),
(720, 720, 915, 'শাহনাজ ইসলাম', '01609887056', '', 'ঢাকা লালবাগ,শহিদ নগর ২ নং গলি বউ বাজার (সংলগ্ন)', NULL, NULL, 'ঢাকার ভিতরে ডেলিভারি ৭০ টাকা', '2024-07-09 16:31:44', '2024-07-09 16:31:44'),
(721, 721, 916, 'sonjoy roy', '01735194777', '', 'Jalokathi, rajapur,brack office samne', NULL, NULL, 'ঢাকার বাহিরে ডেলিভারি (অগ্রিম) ১৫০ টাকা', '2024-07-09 22:49:23', '2024-07-10 20:09:36'),
(722, 722, 917, 'মোঃ গালিব', '01580365288', '', 'নিল খেতে সিটি কর্পেশন মার্কেট দোকান নং 44  বিকেল ৩ টায় দিবেন', NULL, NULL, 'ঢাকার ভিতরে ডেলিভারি ৭০ টাকা', '2024-07-09 22:58:19', '2024-07-09 22:58:19'),
(724, 724, 919, 'Ahmad hossain', '01828349723', '', 'Aftabnagar H block 3 road 45house', NULL, NULL, 'ঢাকার ভিতরে ডেলিভারি ৭০ টাকা', '2024-07-10 02:08:07', '2024-07-10 02:08:07'),
(725, 725, 920, 'Abab miah', '01947998950', '', 'Akhalia surmagate sylhet', NULL, NULL, 'ঢাকার বাহিরে ডেলিভারি (অগ্রিম) ১৫০ টাকা', '2024-07-10 03:29:59', '2024-07-10 03:29:59'),
(726, 726, 921, 'সোহাগ', '01734011347', '', 'জামালগঞ্জ', NULL, NULL, 'ঢাকার বাহিরে ডেলিভারি (অগ্রিম) ১৫০ টাকা', '2024-07-10 03:45:51', '2024-07-10 03:45:51'),
(727, 727, 922, 'খালেদা বেগম', '01719577026', '', 'মৌলভীবাজার জেলা,বড়লেখা থানা,কাঠাল তলী গ্রাম, গোয়ালা বাড়ি', NULL, NULL, 'ঢাকার বাহিরে ডেলিভারি (অগ্রিম) ১৫০ টাকা', '2024-07-10 04:13:14', '2024-07-10 04:13:14'),
(728, 728, 923, 'Rejoan Ahmed', '01301056950', '', 'পিরোজপুর মঠবাড়িয়া সাপলেজা', NULL, NULL, 'ঢাকার বাহিরে ডেলিভারি (অগ্রিম) ১৫০ টাকা', '2024-07-10 13:45:11', '2024-07-10 13:45:11'),
(729, 729, 924, 'রিংকু', '01619363620', '', 'House 27 road +lane 1. Block H. Halishahar. Chittagong', NULL, NULL, 'ঢাকার বাহিরে ডেলিভারি (অগ্রিম) ১৫০ টাকা', '2024-07-10 16:26:03', '2024-07-10 16:26:03'),
(730, 730, 925, 'MahfuzShahria', '01601720823', '', 'ময়মনসিংহ জেলার গফরগাঁওয়ে', NULL, NULL, 'ঢাকার বাহিরে ডেলিভারি (অগ্রিম) ১৫০ টাকা', '2024-07-29 08:05:11', '2024-07-29 08:05:11'),
(733, 733, 928, 'Mozammel', '01818338007', '', 'Mukti medical centre, gouripur,daudkandi,cumilla', NULL, NULL, 'ঢাকার বাহিরে ডেলিভারি (অগ্রিম) ১৫০ টাকা', '2024-07-29 19:23:45', '2024-07-29 19:23:45'),
(734, 734, 929, 'Nadiya Hossain tiya', '01717529034', '', 'Kishoreganj. Pakundiya. Motkhola. Kagachor eitkhola', NULL, NULL, 'ঢাকার বাহিরে ডেলিভারি (অগ্রিম) ১৫০ টাকা', '2024-07-30 00:37:34', '2024-07-30 00:37:34'),
(737, 737, 932, 'Nur', '01787050737', '', 'Kawlar,Dhaka', NULL, NULL, 'ঢাকার ভিতরে ডেলিভারি ৭০ টাকা', '2024-08-27 06:02:25', '2024-08-27 19:30:42'),
(738, 738, 933, 'Faria hafsa', '01707285120', '', 'Uzirpur barishal', NULL, NULL, 'ঢাকার বাহিরে ডেলিভারি (অগ্রিম) ১৫০ টাকা', '2024-08-27 06:36:49', '2024-08-27 06:36:49'),
(739, 739, 934, 'Sultana', '01729313623', '', 'Amborkana point golden tower,Sylhet', NULL, NULL, 'ঢাকার বাহিরে ডেলিভারি (অগ্রিম) ১৫০ টাকা', '2024-08-27 14:16:36', '2024-08-27 19:16:58'),
(740, 740, 935, 'Nirob Mojumdar', '01870385392', '', 'Cumilla,Laksam bipulasher', NULL, NULL, 'ঢাকার বাহিরে ডেলিভারি (অগ্রিম) ১৫০ টাকা', '2024-08-27 16:23:04', '2024-08-27 16:23:04'),
(741, 741, 936, 'Nandini', '01750772879', '', 'Green View R/A,Oxygen,Chittagong', NULL, NULL, 'ঢাকার বাহিরে ডেলিভারি (অগ্রিম) ১৫০ টাকা', '2024-08-27 16:23:18', '2024-08-27 23:45:46'),
(742, 742, 937, 'রাফসান আহমেদ', '01791354593', '', 'বাড়ি নম্বর-৮ ,আল আমিন রোড ,পাঠানটুলা পয়েন্ট ,সিলেট', NULL, NULL, 'ঢাকার বাহিরে ডেলিভারি (অগ্রিম) ১৫০ টাকা', '2024-08-28 04:28:53', '2024-08-28 16:37:08'),
(743, 743, 938, 'Nahid', '01707433840', '', 'Helipad, Phulbari, Kurigram', NULL, NULL, 'ঢাকার বাহিরে ডেলিভারি (অগ্রিম) ১৫০ টাকা', '2024-08-28 04:41:39', '2024-08-28 16:33:04'),
(744, 744, 939, 'Antor', '01785682240', '', 'Jamaldi bus stand ,City Gate,Meghna, Comolla', NULL, NULL, 'ঢাকার বাহিরে ডেলিভারি (অগ্রিম) ১৫০ টাকা', '2024-08-28 05:04:27', '2024-08-28 22:51:33'),
(745, 745, 940, 'Juwel chakma', '01854806977', '', 'Cumilla......Yeasin market', NULL, NULL, 'ঢাকার বাহিরে ডেলিভারি (অগ্রিম) ১৫০ টাকা', '2024-08-28 05:09:01', '2024-08-28 16:25:43'),
(746, 746, 941, 'Muhammad ayub', '01827545544', '', 'চেচুরিয়া বটতল', NULL, NULL, 'ঢাকার বাহিরে ডেলিভারি (অগ্রিম) ১৫০ টাকা', '2024-08-28 05:31:49', '2024-08-28 05:31:49'),
(747, 747, 942, 'Rabbi', '01763596129', '', 'কিশোরগঞ্জ,Puran Thana,Popular MultiCare hospital', NULL, NULL, 'ঢাকার বাহিরে ডেলিভারি (অগ্রিম) ১৫০ টাকা', '2024-08-28 05:31:50', '2024-08-28 16:19:08'),
(748, 748, 943, 'Nazmul', '01897309370', '', 'Thana:Ghatail ,Dist:Tangail ,Area:Jamuria.', NULL, NULL, 'ঢাকার বাহিরে ডেলিভারি (অগ্রিম) ১৫০ টাকা', '2024-08-28 06:59:31', '2024-08-28 17:08:22'),
(749, 749, 944, 'নাহিম', '01868344514', '', 'বাংডডা বাজার হেসিয়ারা গ্রাম থানা:নাঙ্গলকোট,জেলা:কুমিল্লা', NULL, NULL, 'ঢাকার বাহিরে ডেলিভারি (অগ্রিম) ১৫০ টাকা', '2024-08-28 07:21:35', '2024-08-28 16:07:49'),
(750, 750, 945, 'Amir uddin', '01798499765', '', 'সিলেট,Chondipur,South Surma Thana,লালাবাজার', NULL, NULL, 'ঢাকার বাহিরে ডেলিভারি (অগ্রিম) ১৫০ টাকা', '2024-08-28 10:02:28', '2024-08-28 16:05:08'),
(751, 751, 946, 'শিউলি আক্তার', '01680609214', '', '৪৩, আক্কেল আলীর গলি, চান মসজিদ রোড, কামরাঙ্গীরচর, ঢাকা।', NULL, NULL, 'ঢাকার ভিতরে ডেলিভারি ৭০ টাকা', '2024-08-28 11:05:37', '2024-08-28 16:00:08'),
(752, 752, 947, 'মেহেদী ভাই', '01764620640', '', 'চাঁদপুর', NULL, NULL, 'ঢাকার বাহিরে ডেলিভারি (অগ্রিম) ১৫০ টাকা', '2024-08-28 11:33:48', '2024-08-28 11:33:48'),
(753, 753, 948, 'Robin Talukder', '01933869912', '', 'Narayanganj, Fotullah, Ponchoboti, Habibullar Biriz.', NULL, NULL, 'ঢাকার বাহিরে ডেলিভারি (অগ্রিম) ১৫০ টাকা', '2024-08-28 18:25:25', '2024-08-28 18:43:42'),
(754, 754, 949, 'Rahat', '01891682124', '', 'Bonoful centre,Chandpur,Banskali,Chittgong', NULL, NULL, 'ঢাকার বাহিরে ডেলিভারি (অগ্রিম) ১৫০ টাকা', '2024-08-28 18:26:01', '2024-09-04 15:55:00'),
(755, 755, 950, 'Hira-A2', '01616278272', '', 'আদাবর, আদাবর বাজার,শ্যামলী,ঢাকা', NULL, NULL, 'ঢাকার ভিতরে ডেলিভারি ৭০ টাকা', '2024-08-28 18:59:56', '2024-09-04 20:29:17'),
(756, 756, 951, 'Manik', '01934337220', '', 'Tangail Zela, modhupur thana ,gram bhutia', NULL, NULL, 'ঢাকার বাহিরে ডেলিভারি (অগ্রিম) ১৫০ টাকা', '2024-08-28 20:10:41', '2024-08-28 21:23:04'),
(757, 757, 952, 'SAKIBALL HASSAN', '01610458670', '', 'Cumilla, Meghna ,lokonkola', NULL, NULL, 'ঢাকার বাহিরে ডেলিভারি (অগ্রিম) ১৫০ টাকা', '2024-08-28 20:13:26', '2024-08-28 21:20:45'),
(758, 758, 953, 'Afsana', '01868549635', '', 'Bhuapur,', NULL, NULL, 'ঢাকার বাহিরে ডেলিভারি (অগ্রিম) ১৫০ টাকা', '2024-08-28 20:19:05', '2024-08-28 20:19:05'),
(759, 759, 954, 'আবির', '01915530506', '', 'মদনপুর ইছপাহানি বাজার,থানা: বন্দর ,জেলা: নারায়ণগঞ্জ', NULL, NULL, 'ঢাকার বাহিরে ডেলিভারি (অগ্রিম) ১৫০ টাকা', '2024-08-28 20:24:18', '2024-09-04 15:48:14'),
(760, 760, 955, 'Faruk khan', '01798669554', '', 'জায়গীর, মিঠাপুকুর, রংপুর', NULL, NULL, 'ঢাকার বাহিরে ডেলিভারি (অগ্রিম) ১৫০ টাকা', '2024-08-28 20:27:59', '2024-08-28 20:27:59'),
(761, 761, 956, 'মোঃ আব্দুল্লাহ', '01837139824', '', 'শাহজালাল পাড়া খোরশেদ বিল্ডিং নিচ তলায়,Hathazari,Chittagong', NULL, NULL, 'ঢাকার বাহিরে ডেলিভারি (অগ্রিম) ১৫০ টাকা', '2024-08-28 21:43:54', '2024-08-28 22:49:59'),
(762, 762, 957, 'md rabbi', '01406435709', '', 'Mymensingh,Nandail,Modhupur bazar', NULL, NULL, 'ঢাকার বাহিরে ডেলিভারি (অগ্রিম) ১৫০ টাকা', '2024-08-28 22:41:23', '2024-08-29 00:51:35'),
(763, 763, 958, 'Sk. Rohan', '01331227926', '', 'জেলা নারায়ণগঞ্জ, থানা রুপগঞ্জ ,চনপাড়া', NULL, NULL, 'ঢাকার ভিতরে ডেলিভারি ৭০ টাকা', '2024-08-28 23:20:03', '2024-08-29 00:42:42'),
(764, 764, 959, 'Mark Apu Biswas', '01711117991', '', 'Church of Bangladesh,Muslim para,Mongla Port,Bagherhat', NULL, NULL, 'ঢাকার বাহিরে ডেলিভারি (অগ্রিম) ১৫০ টাকা', '2024-08-29 02:28:02', '2024-08-29 16:42:29'),
(765, 765, 960, 'Md Shaidul Islam', '01707457310', '', 'Khilgao police fari', NULL, NULL, 'ঢাকার ভিতরে ডেলিভারি ৭০ টাকা', '2024-08-29 02:35:31', '2024-08-29 02:35:31'),
(766, 766, 961, 'ROBI', '01912038597', '', 'Sundorbon kuriar sarvis, pailgacha upojala sodor, psikgachc,Khulna। যে যত', NULL, NULL, 'ঢাকার বাহিরে ডেলিভারি (অগ্রিম) ১৫০ টাকা', '2024-08-29 02:37:33', '2024-08-29 02:37:33'),
(767, 767, 962, 'Sajib', '01913700361', '', 'Narshingdi, Madhobdi, Algi Monoharpur', NULL, NULL, 'ঢাকার বাহিরে ডেলিভারি (অগ্রিম) ১৫০ টাকা', '2024-08-29 02:50:20', '2024-08-29 16:22:38'),
(768, 768, 963, 'Md Jony Hasan', '01859811041', '', 'Kamrangirchar,borogram ,3no goli,Lalbagh,Dhaka', NULL, NULL, 'ঢাকার ভিতরে ডেলিভারি ৭০ টাকা', '2024-08-29 03:03:48', '2024-08-29 21:01:49'),
(769, 769, 964, 'mahabub', '01896178506', '', 'কুমিল্লা ,চান্দিনা, বদরপুর বাজার', NULL, NULL, 'ঢাকার বাহিরে ডেলিভারি (অগ্রিম) ১৫০ টাকা', '2024-08-29 03:17:16', '2024-08-29 16:05:52'),
(770, 770, 965, 'নূর নবী', '01722077921', '', 'বরাব,রূপগঞ্জ, নারায়ণগঞ্জ', NULL, NULL, 'ঢাকার বাহিরে ডেলিভারি (অগ্রিম) ১৫০ টাকা', '2024-08-29 03:27:55', '2024-08-29 16:13:26'),
(771, 771, 966, 'Tasnim', '01628687863', '', 'Halishahar L block, gate-01, building -03(in front of pizzaburg Halishahar branch),Chittagong', NULL, NULL, 'ঢাকার বাহিরে ডেলিভারি (অগ্রিম) ১৫০ টাকা', '2024-08-29 03:36:36', '2024-08-29 03:36:36'),
(772, 772, 967, 'Sakib Vai', '01302809151', '', 'ঝড়কা বাজার মাহবুব গেট, শহীদ সালাউদ্দিন সেনানিবাস, ঘাটাইল , টাঙ্গাইল,', NULL, NULL, 'ঢাকার বাহিরে ডেলিভারি (অগ্রিম) ১৫০ টাকা', '2024-08-29 04:32:40', '2024-08-29 04:32:40'),
(773, 773, 968, 'Sakib Vai', '01302809151', '', 'মাহবুব গেট ঝড়কা বাজার, শহীদ সালাউদ্দিন সেনানিবাস, ঘাটাইল, টাঙ্গাইল।', NULL, NULL, 'ঢাকার বাহিরে ডেলিভারি (অগ্রিম) ১৫০ টাকা', '2024-08-29 04:35:22', '2024-08-29 04:35:22'),
(774, 774, 969, 'ARIYAN MIZAN', '01609222298', '', 'নারায়ণগঞ্জ ,সাইনবোর্ড, Shahebpara', NULL, NULL, 'ঢাকার বাহিরে ডেলিভারি (অগ্রিম) ১৫০ টাকা', '2024-08-29 05:09:06', '2024-08-29 15:55:52'),
(775, 775, 970, 'তোহিদ', '01872186576', '', 'চট্টগ্রাম আনোয়ার বরুমচাড়া', NULL, NULL, 'ঢাকার বাহিরে ডেলিভারি (অগ্রিম) ১৫০ টাকা', '2024-08-29 05:48:47', '2024-08-29 05:48:47'),
(776, 776, 971, 'Rana', '01776024469', '', 'Lotifpur bogura', NULL, NULL, 'ঢাকার বাহিরে ডেলিভারি (অগ্রিম) ১৫০ টাকা', '2024-08-29 12:26:32', '2024-08-29 12:26:32'),
(777, 777, 972, 'Mst afsana', '01986785887', '', 'IBBL ,Kaliakoir bazar,Gazipur', NULL, NULL, 'ঢাকার বাহিরে ডেলিভারি (অগ্রিম) ১৫০ টাকা', '2024-08-29 17:07:55', '2024-08-29 18:00:26'),
(778, 778, 973, 'Shahinur Shahin', '01860642770', '', 'thakugaon, ruia,', NULL, NULL, 'ঢাকার বাহিরে ডেলিভারি (অগ্রিম) ১৫০ টাকা', '2024-08-29 19:03:27', '2024-08-29 21:35:04'),
(781, 781, 976, 'Md Sajib', '01910656729', '', 'বাড্ডা নতুন বাজার বাসতলা', NULL, NULL, 'ঢাকার ভিতরে ডেলিভারি ৭০ টাকা', '2024-08-31 18:58:19', '2024-08-31 18:58:19'),
(782, 782, 977, 'Mahbub Zaman Jemi', '01911885751', '', 'মোতালেব ভবন, বাড়ি নম্বর ৭১১ চতুর্থ তলা, রোড নম্বর ২১,; সিডিএ আবাসিক এলাকা, আগ্রাবাদ,চট্টগ্রাম', NULL, NULL, 'ঢাকার বাহিরে ডেলিভারি (অগ্রিম) ১৫০ টাকা', '2024-08-31 20:32:06', '2024-08-31 20:32:06'),
(783, 783, 978, 'Md. Manik-SS', '01922524290', '', '50 new Eskaton Road Dhaka', NULL, NULL, 'ঢাকার ভিতরে ডেলিভারি ৭০ টাকা', '2024-09-04 05:37:29', '2024-09-04 20:28:48'),
(784, 784, 979, 'Abdur Rouf', '01707006085', '', 'Matir mosjid,chokroboti,kashimpur,Gazipur', NULL, NULL, 'ঢাকার বাহিরে ডেলিভারি (অগ্রিম) ১৫০ টাকা', '2024-09-04 06:07:48', '2024-09-04 15:45:31'),
(785, 785, 980, 'Dipa mazhar hoque-SS', '01794076546', '', 'B-3 saifa summit,shibganj,sylhet', NULL, NULL, 'ঢাকার বাহিরে ডেলিভারি (অগ্রিম) ১৫০ টাকা', '2024-09-04 07:36:23', '2024-09-04 20:28:33'),
(786, 786, 981, 'Numan Ahmed', '01715045058', '', 'Sylhet biswonath bazar', NULL, NULL, 'ঢাকার বাহিরে ডেলিভারি (অগ্রিম) ১৫০ টাকা', '2024-09-04 09:30:29', '2024-09-06 20:37:01'),
(787, 787, 982, 'Asaduzzaman', '01715907895', '', 'Balorgat,dhaka Cantonment, dhaka', NULL, NULL, 'ঢাকার ভিতরে ডেলিভারি ৭০ টাকা', '2024-09-04 12:36:24', '2024-09-04 12:36:24'),
(788, 788, 983, 'আব্দূল মালেক-SS', '01711008529', '', 'খাদিম নগর, শাহপরাণ,সিলেট', NULL, NULL, 'ঢাকার বাহিরে ডেলিভারি (অগ্রিম) ১৫০ টাকা', '2024-09-04 13:25:14', '2024-09-04 20:27:51'),
(789, 789, 984, 'Md Mustakim-A2', '01642064034', '', 'Kishoreganj, thana, pakundia, pakundia,bazar,', NULL, NULL, 'ঢাকার বাহিরে ডেলিভারি (অগ্রিম) ১৫০ টাকা', '2024-09-04 13:32:47', '2024-09-04 20:27:18'),
(790, 790, 985, 'মোঃ শওকত হোসেন-SS', '01758897388', '', 'বনমালা, কলেজ গেইট, চেরাগ আলী, গাজীপুর', NULL, NULL, 'ঢাকার বাহিরে ডেলিভারি (অগ্রিম) ১৫০ টাকা', '2024-09-04 13:46:16', '2024-09-04 20:26:50'),
(791, 791, 986, 'সুনির্মল-A2', '01557430308', '', 'গ্রাম বনযোগীছড়া, জেলা রাঙ্গামাটি, থানা জুরাছড়ি', NULL, NULL, 'ঢাকার বাহিরে ডেলিভারি (অগ্রিম) ১৫০ টাকা', '2024-09-04 16:27:41', '2024-09-04 20:26:30'),
(792, 792, 987, 'Shariful-SS', '01980680666', '', 'Delta Knit Composite ltd, South Jarun, Kashimpur, Gazipur.', NULL, NULL, 'ঢাকার বাহিরে ডেলিভারি (অগ্রিম) ১৫০ টাকা', '2024-09-04 18:37:15', '2024-09-04 20:25:56'),
(793, 793, 988, 'Ruram-SS', '01729896545', '', 'Mostofa Goli, Farmgate, Tejgaon', NULL, NULL, 'ঢাকার ভিতরে ডেলিভারি ৭০ টাকা', '2024-09-04 18:54:53', '2024-09-04 20:25:23'),
(794, 794, 989, 'shirso-A2', '01734631608', '', 'dhaka bushundrara  kalacadpur paka mosjid', NULL, NULL, 'ঢাকার ভিতরে ডেলিভারি ৭০ টাকা', '2024-09-04 19:42:10', '2024-09-04 20:25:11'),
(795, 795, 990, 'Shaikat-SS', '01611307301', '', 'Uttor kazla, halotpar, jatrabari, DHAKA', NULL, NULL, 'ঢাকার ভিতরে ডেলিভারি ৭০ টাকা', '2024-09-04 19:52:29', '2024-09-04 20:24:52'),
(796, 796, 991, 'মো: রাসেল-SS', '01738338129', '', 'মহির খারুয়া, গফরগাঁও, ময়মনসিংহ।', NULL, NULL, 'ঢাকার বাহিরে ডেলিভারি (অগ্রিম) ১৫০ টাকা', '2024-09-04 20:03:15', '2024-09-04 20:24:30'),
(797, 797, 992, 'জুলি আক্তার', '01533030359', '', 'মৌসুমী আবাসিক রোড-02, বাড়ি-35 নয়াবাজার, হালিশহর চট্টগ্রাম', NULL, NULL, 'ঢাকার বাহিরে ডেলিভারি (অগ্রিম) ১৫০ টাকা', '2024-09-04 21:12:27', '2024-09-04 21:12:27'),
(798, 798, 993, 'Faruk', '01843649594', '', 'Halishahar k block, kornofully', NULL, NULL, 'ঢাকার বাহিরে ডেলিভারি (অগ্রিম) ১৫০ টাকা', '2024-09-04 21:20:14', '2024-09-04 21:20:14'),
(799, 799, 994, 'এস এম  মনোজ', '01797070777', '', 'কেরানী হাঁট সাতকানিয়া চট্টগ্রাম', NULL, NULL, 'ঢাকার বাহিরে ডেলিভারি (অগ্রিম) ১৫০ টাকা', '2024-09-04 21:44:27', '2024-09-04 21:44:27'),
(800, 800, 995, 'subal nath', '01715746508', '', 'Taltola,Kotwali,Sylhet.', NULL, NULL, 'ঢাকার বাহিরে ডেলিভারি (অগ্রিম) ১৫০ টাকা', '2024-09-04 21:49:53', '2024-09-04 23:26:18'),
(801, 801, 996, 'Ahsan', '01712523497', '', 'Shawon Tower 6th floor, 2/c Purana Paltan, Dhaka', NULL, NULL, 'ঢাকার ভিতরে ডেলিভারি ৭০ টাকা', '2024-09-04 22:16:48', '2024-09-04 22:16:48'),
(802, 802, 997, 'Mohammad shovo', '01757318957', '', 'Jhawlahati Chourasta, Kamrangir Char, dhaka....', NULL, NULL, 'ঢাকার ভিতরে ডেলিভারি ৭০ টাকা', '2024-09-04 22:28:50', '2024-09-04 22:28:50'),
(803, 803, 998, 'Mizam', '01712732400', '', 'ROAD NO.01 HOUSE NO.01 BLOCK E, RAMPURA BANASREE, DHAKA, BANGLADESH.', NULL, NULL, 'ঢাকার ভিতরে ডেলিভারি ৭০ টাকা', '2024-09-04 22:29:11', '2024-09-04 22:29:11'),
(804, 804, 999, 'Nirob Ahmed Noman', '01768420676', '', 'Sector 13, Road, 12, House 1, Uttara, Dhaka', NULL, NULL, 'ঢাকার ভিতরে ডেলিভারি ৭০ টাকা', '2024-09-04 22:37:37', '2024-09-04 22:37:37'),
(805, 805, 1000, 'মো:জাহেদুল ইসলাম রিজভী', '01622366696', '', 'ভেদবেদী বাজার,রাঙ্গামাটি', NULL, NULL, 'ঢাকার বাহিরে ডেলিভারি (অগ্রিম) ১৫০ টাকা', '2024-09-04 22:40:21', '2024-09-04 22:40:21'),
(806, 806, 1001, 'হুমায়ুন রশিদ', '01755864564', '', 'নয়াটিলা,মুন্সি বাজার,রাজনগর, মৌলভীবাজার।', NULL, NULL, 'ঢাকার বাহিরে ডেলিভারি (অগ্রিম) ১৫০ টাকা', '2024-09-04 23:30:54', '2024-09-04 23:30:54'),
(807, 807, 1002, 'Nazmul Islam', '01715005758', '', 'House-143, Road-5, Block-B, Bashundhara Res. Area', NULL, NULL, 'ঢাকার ভিতরে ডেলিভারি ৭০ টাকা', '2024-09-05 00:12:23', '2024-09-05 00:12:23'),
(808, 808, 1003, 'নাজমা', '01317382668', '', 'বরগুনা ,থানা পাথরঘাটা ,তালতলা বাজার', NULL, NULL, 'ঢাকার বাহিরে ডেলিভারি (অগ্রিম) ১৫০ টাকা', '2024-09-05 00:25:55', '2024-09-05 00:25:55'),
(809, 809, 1004, 'Abdul Karim', '01720110136', '', 'Gulshan ২ Road 104 house no 3g Apt.C2', NULL, NULL, 'ঢাকার ভিতরে ডেলিভারি ৭০ টাকা', '2024-09-05 00:47:00', '2024-09-05 00:47:00'),
(810, 810, 1005, 'খালেদ', '01776546431', '', 'সিলেট, মৌলভীবাজার শহরে কুলাউড়া থানা', NULL, NULL, 'ঢাকার বাহিরে ডেলিভারি (অগ্রিম) ১৫০ টাকা', '2024-09-05 01:50:42', '2024-09-05 01:50:42'),
(811, 811, 1006, 'Aminul Islam', '01727948665', '', 'ধনাইদ ইউসুফ মার্কে আশুলিয়া ঢাকা।', NULL, NULL, 'ঢাকা সাব এরিয়া ( ১০০ টাকা)', '2024-09-05 02:28:00', '2024-09-05 02:28:00'),
(812, 812, 1007, 'Jahan', '01786435050', '', 'Bhoda', NULL, NULL, 'ঢাকার বাহিরে ডেলিভারি (অগ্রিম) ১৫০ টাকা', '2024-09-05 04:51:00', '2024-09-05 04:51:00'),
(813, 813, 1008, 'নাম মাহমুদা বেগম', '01897839119', '', 'চট্টগ্রাম পথেংগা মাইজ পাড়া কন্ট্রোল মোড় ভিতরে সাইরা সিদ্দিক স্কুলের ভিতরে হোসেন সদগরের বিল্ডিং', NULL, NULL, 'ঢাকার বাহিরে ডেলিভারি (অগ্রিম) ১৫০ টাকা', '2024-09-05 13:07:15', '2024-09-05 13:07:15'),
(814, 814, 1009, 'Ruhul amin', '01728879747', '', 'প্রেম তলি। গোডাগোয়ারী রাজশাহী', NULL, NULL, 'ঢাকার বাহিরে ডেলিভারি (অগ্রিম) ১৫০ টাকা', '2024-09-05 14:31:04', '2024-09-05 17:35:08'),
(815, 815, 1010, 'জি কবির', '01711362149', '', 'নরসিংদী সদর বাশাইল খন্দকারমাট', NULL, NULL, 'ঢাকার বাহিরে ডেলিভারি (অগ্রিম) ১৫০ টাকা', '2024-09-05 14:34:41', '2024-09-05 14:34:41'),
(816, 816, 1011, 'Abu Baker Siddique', '01914861865', '', 'Fire Sriti Studio,26, North Kafrul,Kochukhet Bazar,Dhaka 1206', NULL, NULL, 'ঢাকার ভিতরে ডেলিভারি ৭০ টাকা', '2024-09-05 14:45:30', '2024-09-05 19:21:32'),
(817, 817, 1012, 'Fatema', '01929993022', '', '9/7,', NULL, NULL, 'ঢাকার ভিতরে ডেলিভারি ৭০ টাকা', '2024-09-05 14:52:06', '2024-09-05 19:04:10'),
(818, 818, 1013, 'সবুজ বিশ্বাস', '01816747495', '', 'মাদ্রাসা রোড কলাপাড়া / জিলা পটুয়াখালী।', NULL, NULL, 'ঢাকার বাহিরে ডেলিভারি (অগ্রিম) ১৫০ টাকা', '2024-09-05 16:17:30', '2024-09-05 16:17:30'),
(819, 819, 1014, 'Nusrat jahan', '01799460124', '', 'Nakhal para kadiyani morsjid,Nabisco,Mohakhali,Dhaka', NULL, NULL, 'ঢাকার ভিতরে ডেলিভারি ৭০ টাকা', '2024-09-05 16:20:50', '2024-09-05 19:02:26'),
(820, 820, 1015, 'জিসান', '01820059671', '', '১ নং মসজিদ গলি,দামপাড়া, ওয়াসা, চট্টগ্রাম', NULL, NULL, 'ঢাকার বাহিরে ডেলিভারি (অগ্রিম) ১৫০ টাকা', '2024-09-05 16:37:57', '2024-09-05 16:37:57'),
(821, 821, 1016, 'Ahmed', '01319090482', '', '2 nog Uttor bag kalar bazar,Rajnogor,Moulvibazar', NULL, NULL, 'ঢাকার বাহিরে ডেলিভারি (অগ্রিম) ১৫০ টাকা', '2024-09-05 17:00:25', '2024-09-05 19:00:05'),
(822, 822, 1017, 'জাহাঙ্গীর আলম (উজ্জ্বল),', '01942495093', '', 'সিবিএমসিবি, চূরখাই বাজার, উইনারপাড়, ময়মনসিংহ-সদর,', NULL, NULL, 'ঢাকার বাহিরে ডেলিভারি (অগ্রিম) ১৫০ টাকা', '2024-09-05 17:11:17', '2024-09-05 17:11:17'),
(823, 823, 1018, 'Faruk Hossain', '01645946266', '', 'দেবিদ্বার উপজেলা অফিস কুমিল্লা।', NULL, NULL, 'ঢাকার বাহিরে ডেলিভারি (অগ্রিম) ১৫০ টাকা', '2024-09-05 17:23:56', '2024-09-05 17:23:56'),
(825, 825, 1020, 'Mokammel Hoque Chowdhury', '01830211845', '', 'Riverain Fish & Food Proce Ind. Ltd., Plot No 17A Block-A BSCIC INDUSTRIAL AREA, Sagorika Road,Pahartoli,Chittagong', NULL, NULL, 'ঢাকার বাহিরে ডেলিভারি (অগ্রিম) ১৫০ টাকা', '2024-09-05 17:42:51', '2024-09-05 18:58:58'),
(826, 826, 1021, 'সজীব মোল্লা', '01612174490', '', 'দোনারচর (উত্তর পাড়া) এলহাম হাসপাতাল রোড।ওয়ার্ড নং ০৬,দাউদকান্দি পৌরসভা, কুমিল্লা।', NULL, NULL, 'ঢাকার বাহিরে ডেলিভারি (অগ্রিম) ১৫০ টাকা', '2024-09-05 18:12:38', '2024-09-05 18:12:38'),
(827, 827, 1022, 'ড. শরদিন্দু ভট্টাচার্য', '01731412679', '', '০৯ হাওয়লদার পাড়া, সিলেট', NULL, NULL, 'ঢাকার বাহিরে ডেলিভারি (অগ্রিম) ১৫০ টাকা', '2024-09-05 18:28:42', '2024-09-05 18:28:42'),
(828, 828, 1023, 'Masud', '01631156000', '', 'BMF Garments, kaliyakoair, Gajipur.', NULL, NULL, 'ঢাকা সাব এরিয়া ( ১০০ টাকা)', '2024-09-05 19:09:30', '2024-09-05 19:35:06'),
(829, 829, 1024, 'Victor Mridha', '01817127131', '', 'সোনাকান্দা পানির টাংকি,বন্দর, নারায়ণগঞ্জ', NULL, NULL, 'ঢাকার বাহিরে ডেলিভারি (অগ্রিম) ১৫০ টাকা', '2024-09-05 21:12:53', '2024-09-05 21:12:53'),
(830, 830, 1025, 'Bristy', '01959709305', '', 'Banorgati sarowardi College road  Khulna', NULL, NULL, 'ঢাকার বাহিরে ডেলিভারি (অগ্রিম) ১৫০ টাকা', '2024-09-05 22:38:30', '2024-09-05 22:38:30'),
(831, 831, 1025, 'Bristy', '01959709305', '', 'banorgati sarowardi College road ,sonadanga, Khulna ,', NULL, NULL, 'ঢাকার বাহিরে ডেলিভারি (অগ্রিম) ১৫০ টাকা', '2024-09-05 22:48:21', '2024-09-06 21:34:27'),
(832, 832, 1027, 'মোঃ সুজন মিয়া', '01325899366', '', 'RS kunjo Ananta,House-20,Sec-13,Uttara,Dhaka', NULL, NULL, 'ঢাকার ভিতরে ডেলিভারি ৭০ টাকা', '2024-09-05 23:18:46', '2024-09-06 21:33:27'),
(833, 833, 1028, 'Hafsa', '01830962072', '', 'Bahddar hat', NULL, NULL, 'ঢাকার বাহিরে ডেলিভারি (অগ্রিম) ১৫০ টাকা', '2024-09-06 00:30:40', '2024-09-06 00:30:40'),
(834, 834, 1029, 'Maria mira', '01621659600', '', '৫৮/৩৪ বি ১ ২য় লেন,,, ফেনী টাওয়ার,,, মদিনাবাগ মুগদা ঢাকা-১২১৪', NULL, NULL, 'ঢাকার ভিতরে ডেলিভারি ৭০ টাকা', '2024-09-06 02:30:12', '2024-09-06 02:30:12'),
(835, 835, 1030, 'Meghla', '01402628167', '', 'Khalishpur power house gate khulna', NULL, NULL, 'ঢাকার বাহিরে ডেলিভারি (অগ্রিম) ১৫০ টাকা', '2024-09-06 04:01:46', '2024-09-06 04:01:46'),
(836, 836, 1031, 'Miss lipy akter', '01722669509', '', 'Thakurgaon sodor', NULL, NULL, 'ঢাকার বাহিরে ডেলিভারি (অগ্রিম) ১৫০ টাকা', '2024-09-06 04:19:11', '2024-09-06 04:19:11'),
(837, 837, 1032, 'Sohel', '01915726150', '', 'ঢাকা বিক্রমপুর, ছনবাড়ি রোড আলামিন বাজার', NULL, NULL, 'ঢাকার ভিতরে ডেলিভারি ৭০ টাকা', '2024-09-06 05:24:23', '2024-09-06 16:24:13'),
(838, 838, 1033, 'Anwar hossain', '01726966817', '', 'সুনামগঞ্জ  তাহেরপুর  চারাগাও', NULL, NULL, 'ঢাকার বাহিরে ডেলিভারি (অগ্রিম) ১৫০ টাকা', '2024-09-06 05:34:05', '2024-09-06 16:22:31'),
(839, 839, 1034, 'মোহাম্মদ', '01771616161', '', 'সাতকানিয়া পৌরসভা, chottogram, jame mosjid', NULL, NULL, 'ঢাকার বাহিরে ডেলিভারি (অগ্রিম) ১৫০ টাকা', '2024-09-06 05:55:22', '2024-09-06 16:20:45'),
(840, 840, 1035, 'সৈকত', '01677379292', '', 'ফ্ল্যাট ৪বি সিলভার স্প্রিং প্রজেক্ট ২৫ নং নেল, পূর্বাচল রোড, উত্তর বাড্ডা,Dhaka', NULL, NULL, 'ঢাকার ভিতরে ডেলিভারি ৭০ টাকা', '2024-09-06 08:14:59', '2024-09-06 21:31:04'),
(841, 841, 1036, 'MD ISTAHER HOSSAIN', '01971323325', '', '25/7/7-B Adarshapara East Madertek Sobujbag Dhaka', NULL, NULL, 'ঢাকার ভিতরে ডেলিভারি ৭০ টাকা', '2024-09-06 08:56:14', '2024-09-06 08:56:14'),
(842, 842, 1037, 'নাজমা আকতার', '01917299665', '', 'মাধুবপুর হবিগঞ্জ মনতলা পুরব মেরা শানি।', NULL, NULL, 'ঢাকার বাহিরে ডেলিভারি (অগ্রিম) ১৫০ টাকা', '2024-09-06 11:33:21', '2024-09-06 11:33:21'),
(843, 843, 1038, 'Ferdous Hasan Khan', '01713141141', '', 'House 182, Lane 2. DOHS Baridhara', NULL, NULL, 'ঢাকার ভিতরে ডেলিভারি ৭০ টাকা', '2024-09-06 13:41:13', '2024-09-06 13:41:13'),
(844, 844, 1039, 'Moshiur Rahman', '01764337625', '', 'Modho kunipara nurfarmaci tajgao dhaka.', NULL, NULL, 'ঢাকার ভিতরে ডেলিভারি ৭০ টাকা', '2024-09-06 14:30:04', '2024-09-06 14:30:04'),
(845, 845, 1040, 'শারমিন আক্তার শিলা', '01928791570', '', 'Hoq Shaheber goli,Narikeltola,, Potenga,Chittagong', NULL, NULL, 'ঢাকার বাহিরে ডেলিভারি (অগ্রিম) ১৫০ টাকা', '2024-09-06 15:17:02', '2024-09-06 21:30:01'),
(846, 846, 1041, 'Kolim Milon', '01721298039', '', 'মাতুর তল বাজার গোয়াইনঘাট সিলেট', NULL, NULL, 'ঢাকার বাহিরে ডেলিভারি (অগ্রিম) ১৫০ টাকা', '2024-09-06 15:36:31', '2024-09-06 15:36:31'),
(847, 847, 1042, 'মোহাম্মদ মাসুদুর', '01817594640', '', '৩২/১ শের শাহ সুরী রোড মোহাম্মদপুর ঢাকা ১২০৭', NULL, NULL, 'ঢাকার ভিতরে ডেলিভারি ৭০ টাকা', '2024-09-06 16:21:54', '2024-09-06 16:21:54'),
(848, 848, 1043, 'MOHAMMAD Ali', '01718895352', '', '51, miajibabohun Nayapaltan Dhaka 1000', NULL, NULL, 'ঢাকার ভিতরে ডেলিভারি ৭০ টাকা', '2024-09-06 16:42:45', '2024-09-06 16:42:45'),
(849, 849, 1044, 'Popy Akter', '01714237890', '', 'Comilla, Daudkandi, Gouripur bazar ar poschim pasha. bulirparer last mathay, bari (Ansor Ali Khondukar)', NULL, NULL, 'ঢাকার বাহিরে ডেলিভারি (অগ্রিম) ১৫০ টাকা', '2024-09-06 17:01:46', '2024-09-06 17:01:46'),
(850, 850, 1045, 'সবুজ', '01714999070', '', 'আফতাব F  bolock নগর ঢাকা', NULL, NULL, 'ঢাকার ভিতরে ডেলিভারি ৭০ টাকা', '2024-09-06 17:56:29', '2024-09-06 20:12:14'),
(851, 851, 1046, 'Asif Iqbal Chowdhury', '01711081163', '', '64-68 North Kamalapur, Eastern Kamalapur Complex, Flat-1403, Dhaka-1217', NULL, NULL, 'ঢাকার ভিতরে ডেলিভারি ৭০ টাকা', '2024-09-06 18:23:27', '2024-09-06 18:23:27'),
(852, 852, 1047, 'Md Sharif', '01648010655', '', 'House-37, Road number-90,Gulshan-2,Dhaka', NULL, NULL, 'ঢাকার ভিতরে ডেলিভারি ৭০ টাকা', '2024-09-06 18:42:56', '2024-09-06 21:27:59'),
(853, 853, 1048, 'sumona Afrin', '01312519335', '', 'Tanima tower 5th floor,central women\'s college road tikatuli Dhaka', NULL, NULL, 'ঢাকার ভিতরে ডেলিভারি ৭০ টাকা', '2024-09-06 18:51:08', '2024-09-06 18:51:08'),
(854, 854, 1049, 'নাজিব আবরার', '01763347049', '', 'তাজের মোড় নওগাঁ', NULL, NULL, 'ঢাকার বাহিরে ডেলিভারি (অগ্রিম) ১৫০ টাকা', '2024-09-06 19:27:39', '2024-09-06 19:27:39'),
(855, 855, 1050, 'Shishir', '01935011655', '', 'Pitalganj, rupgonj, Narayanganj', NULL, NULL, 'ঢাকার বাহিরে ডেলিভারি (অগ্রিম) ১৫০ টাকা', '2024-09-06 21:00:52', '2024-09-06 21:26:08'),
(856, 856, 1051, 'Himel Jahan', '01305632729', '', 'Dhaka Jurain railgate', NULL, NULL, 'ঢাকার ভিতরে ডেলিভারি ৭০ টাকা', '2024-09-07 04:36:38', '2024-09-07 04:36:38'),
(857, 857, 1052, 'Qazi Monjur Hossain', '01616075451', '', 'সহঃঅধ্যাপক,পরানপুর ফাজিল মাদরাসা,শাহরাস্তি,চাঁদপুর।', NULL, NULL, 'ঢাকার বাহিরে ডেলিভারি (অগ্রিম) ১৫০ টাকা', '2024-09-07 10:12:22', '2024-09-07 10:12:22'),
(858, 858, 1053, 'Shathibari', '01568928993', '', 'Shathibari Mithapukur Rangpur', NULL, NULL, 'ঢাকার ভিতরে ডেলিভারি ৭০ টাকা', '2024-09-07 10:38:17', '2024-09-07 10:38:17'),
(859, 859, 1054, 'Tuta', '01787747679', '', 'Bagerhat', NULL, NULL, 'ঢাকার ভিতরে ডেলিভারি ৭০ টাকা', '2024-09-07 10:50:26', '2024-09-07 10:50:26'),
(860, 860, 1055, 'iqbal hossain', '01716748204', '', 'achmita,kotyadi, kishoregonj', NULL, NULL, 'ঢাকার বাহিরে ডেলিভারি (অগ্রিম) ১৫০ টাকা', '2024-09-07 11:02:33', '2024-09-07 15:14:43'),
(861, 861, 1056, 'MASUM', '01861965219', '', 'উথুরা ভালুকা ময়মনসিংহ', NULL, NULL, 'ঢাকার বাহিরে ডেলিভারি (অগ্রিম) ১৫০ টাকা', '2024-09-07 12:33:45', '2024-09-07 12:33:45'),
(862, 862, 1057, 'হাসান মোল্লা বসু', '01786031055', '', 'গাজীপুর কাপাসিয়া ভাকোয়াদী', NULL, NULL, 'ঢাকার বাহিরে ডেলিভারি (অগ্রিম) ১৫০ টাকা', '2024-09-07 14:08:11', '2024-09-07 14:08:11'),
(863, 863, 1058, 'Md. Rakibul Islam', '01723233797', '', 'Bank Asia, Nazirpur Bazar, Gurudaspur, Natore', NULL, NULL, 'ঢাকার বাহিরে ডেলিভারি (অগ্রিম) ১৫০ টাকা', '2024-09-07 15:42:39', '2024-09-07 15:42:39'),
(864, 864, 1059, 'ফিরোজ', '01716960599', '', 'Masjid Quarter,Road-2,Chairman Bari,Banani,Dhaka', NULL, NULL, 'ঢাকার ভিতরে ডেলিভারি ৭০ টাকা', '2024-09-07 23:45:59', '2024-09-08 15:55:01'),
(865, 865, 1060, 'মোঃনাজমুল শেখ', '01911677394', '', 'পোলের বাজার নাজমুল টি,হাজি গ্রাম,সেনহাটি,দিঘলিয়া,খুলনা', NULL, NULL, 'ঢাকার বাহিরে ডেলিভারি (অগ্রিম) ১৫০ টাকা', '2024-09-08 05:14:37', '2024-09-08 15:33:08'),
(866, 866, 1061, 'সাকিব চৌধুরী', '01796188415', '', 'কদ্দুছের বাড়ি,বাহুবল হবিগঞ্জ,সিলেট', NULL, NULL, 'ঢাকার বাহিরে ডেলিভারি (অগ্রিম) ১৫০ টাকা', '2024-09-08 05:59:04', '2024-09-08 05:59:04'),
(867, 867, 1062, 'Hanif Miah', '01922228880', '', 'House-29,Mirpur-12,(Pallabi Thanar Samne),Dhaka', NULL, NULL, 'ঢাকার ভিতরে ডেলিভারি ৭০ টাকা', '2024-09-08 07:36:43', '2024-09-08 15:29:15'),
(868, 868, 1063, 'Tajkeya Sultana Mim', '01841905355', '', '423/5 malibagh matir mosjid Dhaka', NULL, NULL, 'ঢাকার ভিতরে ডেলিভারি ৭০ টাকা', '2024-09-08 08:02:16', '2024-09-08 08:02:16'),
(869, 869, 1064, 'MASUM', '01861965319', '', 'উথুরা ভালুকা ময়মনসিংহ', NULL, NULL, 'ঢাকার বাহিরে ডেলিভারি (অগ্রিম) ১৫০ টাকা', '2024-09-08 13:56:51', '2024-09-08 13:56:51'),
(870, 870, 1065, 'Russel', '01819929666', '', '81/82- F  R.K.. mission road. Dhaka-1203', NULL, NULL, 'ঢাকার ভিতরে ডেলিভারি ৭০ টাকা', '2024-09-08 14:52:51', '2024-09-08 14:52:51'),
(871, 871, 1066, 'Lubna mustary', '01322351145', '', 'Lubna mustary  2 no. Jadu nath basak lane,  rathkhola  ( besides of janata bank , Tipu Sultan rd branch) Tipu Sultan road,nawabpur,  Dhaka- 1100 Ph: 01322351145', NULL, NULL, 'ঢাকার ভিতরে ডেলিভারি ৭০ টাকা', '2024-09-08 16:29:09', '2024-09-08 16:29:09'),
(872, 872, 1067, 'নাজিব আবরার', '01763347049', '', 'তাজের মোড় নওগাঁ', NULL, NULL, 'ঢাকার বাহিরে ডেলিভারি (অগ্রিম) ১৫০ টাকা', '2024-09-08 16:30:13', '2024-09-08 16:30:13'),
(873, 873, 1068, 'Md:boni yamin', '01957475054', '', '২ নং ঢাকেশ্বরি বাস্ট্যান্ট নারায়ানগন্জ', NULL, NULL, 'ঢাকা সাব এরিয়া ( ১০০ টাকা)', '2024-09-08 16:51:30', '2024-09-08 16:51:30'),
(874, 874, 1069, 'রানা', '01740110471', '', 'কাচিনিয়া ,খানসামা ,দিনাজপুর', NULL, NULL, 'ঢাকার বাহিরে ডেলিভারি (অগ্রিম) ১৫০ টাকা', '2024-09-09 00:26:23', '2024-09-09 00:26:23'),
(875, 875, 1070, 'Md.bashir', '01553402989', '', 'Solt gula, Rail crosin,Bander,Chittagong', NULL, NULL, 'ঢাকার বাহিরে ডেলিভারি (অগ্রিম) ১৫০ টাকা', '2024-09-09 01:44:36', '2024-09-09 16:57:15'),
(876, 876, 1071, 'Md Sharif', '01648010655', '', 'চাঁদপুর ডিস্ট্রিক্ট থানা শাহরাস্তি এলাকার শাহরাস্তি মধ্য রেল স্টেশন বাজার', NULL, NULL, 'ঢাকার বাহিরে ডেলিভারি (অগ্রিম) ১৫০ টাকা', '2024-09-09 02:14:21', '2024-09-09 16:54:33'),
(877, 877, 1072, 'Hasanuzzaman', '01977720077', '', 'Road 16, House 19, Sector 03, Flat B1, Uttara, Dhaka 1230, Bangladesh', NULL, NULL, 'ঢাকার ভিতরে ডেলিভারি ৭০ টাকা', '2024-09-09 04:46:33', '2024-09-09 04:46:33'),
(878, 878, 1073, 'ঔশী তাবাসসুম', '01834564721', '', 'চৌরাস্তা, ভবানীপুর,Hotapara,Joydebpur,Gazipur', NULL, NULL, 'ঢাকার ভিতরে ডেলিভারি ৭০ টাকা', '2024-09-09 06:14:31', '2024-09-09 16:50:02'),
(879, 879, 1074, 'Md. Wahed Reza', '01715166401', '', '3rd floor Ka 34/2, south badda,', NULL, NULL, 'ঢাকার ভিতরে ডেলিভারি ৭০ টাকা', '2024-09-09 13:44:50', '2024-09-09 13:44:50'),
(880, 880, 1075, 'Masud', '01713030695', '', '38 lake circus. Kalabagan. Dhaka.', NULL, NULL, 'ঢাকার ভিতরে ডেলিভারি ৭০ টাকা', '2024-09-09 15:46:35', '2024-09-09 15:46:35'),
(881, 881, 1076, 'Kakon', '01890306132', '', '260 elephant road', NULL, NULL, 'ঢাকার ভিতরে ডেলিভারি ৭০ টাকা', '2024-09-09 17:48:41', '2024-09-09 17:48:41'),
(882, 882, 1077, 'তরিকুল ইসলাম', '01618935763', '', 'Road number.116.Hous.no 7. Gulshan.SATV.Hed office', NULL, NULL, 'ঢাকার ভিতরে ডেলিভারি ৭০ টাকা', '2024-09-09 18:57:22', '2024-09-09 18:57:22'),
(883, 883, 1078, 'khorshed', '01810662359', '', 'হাটহাজারী বাস স্টেশন', NULL, NULL, 'ঢাকার বাহিরে ডেলিভারি (অগ্রিম) ১৫০ টাকা', '2024-09-09 20:07:40', '2024-09-09 20:07:40'),
(884, 884, 1079, 'Md. Ashik Abbas', '01817604343', '', '2nd floor, 305 elephant road, dhaka-1205', NULL, NULL, 'ঢাকার ভিতরে ডেলিভারি ৭০ টাকা', '2024-09-09 21:57:28', '2024-09-09 21:57:28'),
(885, 885, 1080, 'Hafsa', '01576606127', '', 'Bahddar hat', NULL, NULL, 'ঢাকার বাহিরে ডেলিভারি (অগ্রিম) ১৫০ টাকা', '2024-09-10 00:25:47', '2024-09-10 00:25:47'),
(886, 886, 1081, 'Masud Rana', '01763941284', '', 'Tongi basic', NULL, NULL, 'ঢাকার ভিতরে ডেলিভারি ৭০ টাকা', '2024-09-10 01:17:09', '2024-09-10 01:17:09'),
(887, 887, 1082, 'Selim', '01744781832', '', 'Moulvibazar kamalganj', NULL, NULL, 'ঢাকার বাহিরে ডেলিভারি (অগ্রিম) ১৫০ টাকা', '2024-09-10 04:10:41', '2024-09-10 04:10:41'),
(888, 888, 1083, 'ERFAN AHMED', '01711549962', '', '97,NAZIRA BAZAR LANE,DHAKA', NULL, NULL, 'ঢাকার ভিতরে ডেলিভারি ৭০ টাকা', '2024-09-10 05:49:27', '2024-09-10 05:49:27'),
(889, 889, 1084, 'সৈয়দ আজহারুল হক(ব্রিঃজেঃ-অব)', '01711568646', '', 'বাড়ী নং # ৭ , সৈয়দ মহল্লা, নতুন বাজার সড়ক, মাগুরা সদর। পোঃ কোঃ ৭৬০০', NULL, NULL, 'ঢাকার বাহিরে ডেলিভারি (অগ্রিম) ১৫০ টাকা', '2024-09-10 06:25:10', '2024-09-10 06:25:10'),
(890, 890, 1085, 'Aryanullah jony', '01950884262', '', '205 Purbo rayer bazar chata mosjid goli', NULL, NULL, 'ঢাকার ভিতরে ডেলিভারি ৭০ টাকা', '2024-09-10 08:04:20', '2024-09-10 08:04:20'),
(891, 891, 1086, 'Fokrul Qureshi', '01715719319', '', 'Jalalabad Amberkhana Sylhet', NULL, NULL, 'ঢাকার বাহিরে ডেলিভারি (অগ্রিম) ১৫০ টাকা', '2024-09-10 15:58:30', '2024-09-10 15:58:30'),
(895, 895, 1090, 'Md salahuddin', '01624936908', '', 'Choto kumira shitakundo ctg', NULL, NULL, 'ঢাকার বাহিরে ডেলিভারি (অগ্রিম) ১৫০ টাকা', '2024-09-11 04:43:10', '2024-09-11 04:43:10'),
(896, 896, 1091, 'ইসরাত জাহান', '01304369598', '', 'রোড নাম্বার -৩ বাসা নাম্বার ৭২ থানা শাহ পরান গ্রাম শিবগঞ্জ জেলা সিলেট', NULL, NULL, 'ঢাকার বাহিরে ডেলিভারি (অগ্রিম) ১৫০ টাকা', '2024-09-11 08:06:33', '2024-09-11 08:06:33'),
(897, 897, 1092, 'Nurunnabi Raj', '01712995652', '', 'ঢাকা', NULL, NULL, 'ঢাকার ভিতরে ডেলিভারি ৭০ টাকা', '2024-09-11 08:13:54', '2024-09-11 08:13:54'),
(898, 898, 1093, 'জাহাঙ্গীর আলম', '01912487329', '', 'নিয়ামতপুর বাজার, করিমগঞ্জ, কিশোরগন্জ।', NULL, NULL, 'ঢাকা সাব এরিয়া ( ১০০ টাকা)', '2024-09-11 09:29:47', '2024-09-11 09:29:47'),
(899, 899, 1094, 'সেলিম', '01746934580', '', 'নওদাপাড়া রাজশাহী', NULL, NULL, 'ঢাকার বাহিরে ডেলিভারি (অগ্রিম) ১৫০ টাকা', '2024-09-11 10:50:20', '2024-09-11 10:50:20'),
(912, 912, 1095, 'Siam', '01571767287', 'siam@gmail.com', 'Dhaka, Bangladesh', NULL, NULL, 'ঢাকার ভিতরে ডেলিভারি ৭০ টাকা', '2024-10-02 05:38:19', '2024-10-02 05:38:19'),
(914, 914, 1095, 'Admin', '01571767287', 'admin@gmail.com', 'Dhaka, Bangladesh', NULL, NULL, 'ঢাকার বাহিরে ডেলিভারি (অগ্রিম) ১৫০ টাকা', '2024-10-02 07:04:37', '2024-10-02 07:04:37'),
(915, 915, 44, 'Dev Test', '01862131292', 'quicktechitltd@gmail.com', 'Shah Ali Plaza (Level 9), Lift-8, Plot 913, Mirpur-10, Dhaka 1216, Bangladesh.', NULL, NULL, 'ঢাকার ভিতরে ডেলিভারি ৭০ টাকা', '2024-10-14 04:16:35', '2024-10-14 04:16:35'),
(916, 916, 1095, 'Siam', '01571767287', 'siam@gmail.com', 'Dhaka, Bangladesh', NULL, NULL, 'ঢাকার বাহিরে ডেলিভারি (অগ্রিম) ১৫০ টাকা', '2024-10-14 05:25:00', '2024-10-14 05:25:00'),
(917, 917, 44, 'Dev Test', '01862131292', 'quicktechitltd@gmail.com', 'Shah Ali Plaza (Level 9), Lift-8, Plot 913, Mirpur-10, Dhaka 1216, Bangladesh.', NULL, NULL, 'ঢাকার ভিতরে ডেলিভারি ৭০ টাকা', '2024-10-14 07:48:23', '2024-10-14 07:48:23'),
(918, 918, 44, 'Dev Test', '01862131292', 'quicktechitltd@gmail.com', 'Shah Ali Plaza (Level 9), Lift-8, Plot 913, Mirpur-10, Dhaka 1216, Bangladesh.', NULL, NULL, 'ঢাকার ভিতরে ডেলিভারি ৭০ টাকা', '2024-10-14 07:49:40', '2024-10-14 07:49:40'),
(944, 944, 1099, 'Q IT', '01862131292', 'quicktechitltd@gmail.com', 'Shah Ali Plaza (Level 9), Lift-8, Plot 913, Mirpur-10, Dhaka 1216, Bangladesh.', NULL, NULL, 'ঢাকার ভিতরে ডেলিভারি ৬০ টাকা', '2024-11-28 08:06:26', '2024-11-28 08:06:26'),
(945, 945, 1104, 'Nur Mohammad Robin', '01846399090', 'robinaahsan121580@gmail.com', 'Mirpur 1', NULL, NULL, 'ঢাকার বাহিরে ডেলিভারি ১২০ টাকা', '2024-11-28 11:40:27', '2024-11-28 11:40:27'),
(946, 946, 1099, 'Hello Shishir', '01862131292', 'quicktechitltd@gmail.com', 'Shah Ali Plaza (Level 9), Lift-8, Plot 913, Mirpur-10, Dhaka 1216, Bangladesh.', NULL, NULL, 'ঢাকার ভিতরে ডেলিভারি ৬০ টাকা', '2024-11-30 09:38:54', '2024-11-30 09:38:54'),
(947, 947, 1099, 'Test Attribute', '01862131292', 'kartikbanikshishir@gmail.com', 'Shah Ali Plaza (Level 9), Lift-8, Plot 913, Mirpur-10, Dhaka 1216, Bangladesh.', NULL, NULL, 'ঢাকার ভিতরে ডেলিভারি ৬০ টাকা', '2024-11-30 09:47:58', '2024-11-30 09:47:58'),
(948, 948, 1099, 'Dev Test', '01862131292', 'quicktechitltd@gmail.com', 'Shah Ali Plaza (Level 9), Lift-8, Plot 913, Mirpur-10, Dhaka 1216, Bangladesh.', NULL, NULL, 'ঢাকার ভিতরে ডেলিভারি ৬০ টাকা', '2024-11-30 10:06:51', '2024-11-30 10:06:51'),
(949, 949, 1095, 'Siam', '01571767287', 'siam@gmail.com', 'Dhaka, Bangladesh', NULL, NULL, 'ঢাকার ভিতরে ডেলিভারি ৬০ টাকা', '2024-11-30 10:33:07', '2024-11-30 10:33:07'),
(950, 950, 1095, 'Siam', '01571767287', 'siam@gmail.com', 'Dhaka, Bangladesh', NULL, NULL, 'ঢাকার ভিতরে ডেলিভারি ৬০ টাকা', '2024-11-30 10:35:21', '2024-11-30 10:35:21'),
(951, 951, 1099, 'Dev Test', '01862131292', 'quicktechitltd@gmail.com', 'Shah Ali Plaza (Level 9), Lift-8, Plot 913, Mirpur-10, Dhaka 1216, Bangladesh.', NULL, NULL, 'ঢাকার ভিতরে ডেলিভারি ৬০ টাকা', '2024-11-30 10:39:58', '2024-11-30 10:39:58'),
(952, 952, 1095, 'Siam', '01571767287', 'siam@gmail.com', 'Dhaka, Bangladesh', NULL, NULL, 'ঢাকার ভিতরে ডেলিভারি ৬০ টাকা', '2024-11-30 11:17:13', '2024-11-30 11:17:13'),
(953, 953, 1095, 'Siam', '01571767287', 'siam@gmail.com', 'Dhaka, Bangladesh', NULL, NULL, 'ঢাকার বাহিরে ডেলিভারি ১২০ টাকা', '2024-11-30 11:19:35', '2024-11-30 11:19:35'),
(954, 954, 1099, 'Dev Test', '01862131292', 'quicktechitltd@gmail.com', 'Shah Ali Plaza (Level 9), Lift-8, Plot 913, Mirpur-10, Dhaka 1216, Bangladesh.', NULL, NULL, 'ঢাকার ভিতরে ডেলিভারি ৬০ টাকা', '2024-12-31 04:25:14', '2024-12-31 04:25:14'),
(955, 955, 1101, 'siam', '01609228430', 'admin@gmail.com', 'Mirpur', NULL, NULL, 'ঢাকার ভিতরে ডেলিভারি ৬০ টাকা', '2025-01-19 05:41:58', '2025-01-19 05:41:58'),
(956, 956, 1109, 'Md Akbar Hossain', '01776328578', 'akbarhossain5813@gmail.com', 'Post Office Road, Moddo Badda, Dhaka-1212', NULL, NULL, 'ঢাকার ভিতরে ডেলিভারি ৬০ টাকা', '2025-02-11 11:35:59', '2025-02-11 11:35:59'),
(957, 957, 1096, 'demo', '01720299987', 'demo@gmail.com', 'ha', NULL, NULL, 'ঢাকার ভিতরে ডেলিভারি ৬০ টাকা', '2025-02-12 17:23:52', '2025-02-12 17:23:52'),
(958, 958, 1096, 'andim', '01720299987', 'na@gmail.com', 'demo', NULL, NULL, 'ঢাকার ভিতরে ডেলিভারি ৬০ টাকা', '2025-02-12 17:34:01', '2025-02-12 17:34:01'),
(959, 959, 1096, 'dsemo', '0187298712', 's@gmail.com', 'dem', NULL, NULL, 'ঢাকার ভিতরে ডেলিভারি ৬০ টাকা', '2025-02-12 17:35:03', '2025-02-12 17:35:03'),
(960, 960, 1109, 'Md Akbar Hossain', '01776328578', 'akbarhossain5813@gmail.com', 'Post Office Road, Moddo Badda, Dhaka-1212', NULL, NULL, 'ঢাকার ভিতরে ডেলিভারি ৬০ টাকা', '2025-02-13 05:01:08', '2025-02-13 05:01:08'),
(961, 961, 1109, 'Md Akbar Hossain', '01776328578', 'akbarhossain5813@gmail.com', 'Post Office Road, Moddo Badda, Dhaka-1212', NULL, NULL, 'ঢাকার ভিতরে ডেলিভারি ৬০ টাকা', '2025-02-13 06:43:28', '2025-02-13 06:43:28'),
(962, 962, 1110, 'Ahmed Sanny Aaron', '01315595248', 'ahmedsannycse@gmail.com', 'Dhaka', NULL, NULL, 'ঢাকার ভিতরে ডেলিভারি ৬০ টাকা', '2025-02-21 03:41:45', '2025-02-21 03:41:45'),
(963, 963, 1110, 'Ahmed Sanny Aaron', '01315595248', 'ahmedsannycse@gmail.com', 'Dhaka', NULL, NULL, 'ঢাকার ভিতরে ডেলিভারি ৬০ টাকা', '2025-02-21 04:54:10', '2025-02-21 04:54:10'),
(964, 964, 1096, 'Demo', '01720299987', 'demo@gmail.com', 'Demo', NULL, NULL, 'ঢাকার ভিতরে ডেলিভারি ৬০ টাকা', '2025-02-22 12:38:09', '2025-02-22 12:38:09'),
(979, 979, 1110, 'Sanny', '01215595248', 'ahmedsannycse@gmail.com', 'Dhaka', NULL, NULL, 'ঢাকার ভিতরে ডেলিভারি ৬০ টাকা', '2025-02-24 09:33:59', '2025-02-24 09:33:59'),
(980, 980, 1112, 'sazid', '01922265742', 'mdsazidamin@gmail.com', 'joydebpur,gazipur', NULL, NULL, 'ঢাকার বাহিরে ডেলিভারি ১২০ টাকা', '2025-02-24 10:16:31', '2025-02-24 10:16:31'),
(981, 981, 1112, 'sazid', '01922265742', 'mmmm@gmail.com', 'joydebpur gazipur', NULL, NULL, 'ঢাকার বাহিরে ডেলিভারি ১২০ টাকা', '2025-02-24 10:18:28', '2025-02-24 10:18:28'),
(993, 994, 1114, 'Asad', '01771244236', 'test@gmail.com', 'Mirpur 10', 'Dhaka', 'Mirpur', 'ঢাকার ভিতরে ডেলিভারি ৬০ টাকা', '2025-02-24 16:20:53', '2025-02-24 16:20:53'),
(998, 999, 1116, 'ord', '01922265740', NULL, 'joydeb pur , gazipur,dhka', 'dhanmondi', 'dhaka', 'ঢাকার বাহিরে ডেলিভারি ১২০ টাকা', '2025-02-24 16:04:33', '2025-02-24 16:04:33'),
(999, 1000, 1116, 'sazid', '01922265742', NULL, 'kk', NULL, NULL, 'ঢাকার বাহিরে ডেলিভারি ১২০ টাকা', '2025-02-24 16:06:53', '2025-02-24 16:06:53'),
(1000, 1001, 1117, 'Ahmed sabby', '01015595248', 'ahmedsannycse@gmail.com', 'Dhaka,Bangladesh', 'Dhaka', 'Dhaka', 'ঢাকার ভিতরে ডেলিভারি ৬০ টাকা', '2025-02-25 03:08:33', '2025-02-25 03:08:33'),
(1001, 1002, 1118, 'shishir vau', '01415505248', 'shishirvau@gmail.com', 'Dhaka', 'Dhaka', 'Dhaka', 'ঢাকার ভিতরে ডেলিভারি ৬০ টাকা', '2025-02-25 03:11:09', '2025-02-25 03:11:09'),
(1002, 1003, 1119, 'Sanny', '09939333112', 'Sanny@gmail.com', 'Dhaka', NULL, NULL, 'ঢাকার ভিতরে ডেলিভারি ৬০ টাকা', '2025-02-25 03:14:12', '2025-02-25 03:14:12'),
(1003, 1004, 1116, 'sazid', '01922265742', NULL, 'joydebpur,gazipur', NULL, NULL, 'ঢাকার বাহিরে ডেলিভারি ১২০ টাকা', '2025-02-25 03:38:58', '2025-02-25 03:38:58'),
(1004, 1005, 1120, 'Sanny', '012345678912', 'ahmedsannycse@gmail.com', 'Dhaka', 'Dhaka', 'Dhaka', 'ঢাকার ভিতরে ডেলিভারি ৬০ টাকা', '2025-02-25 03:42:29', '2025-02-25 03:42:29'),
(1005, 1006, 1114, 'Asad', '01771244236', 'demo@gmail.com', 'Mirpur 10, Dhaka', 'Mirpur', 'Dhaka', 'ঢাকার ভিতরে ডেলিভারি ৬০ টাকা', '2025-02-25 03:48:39', '2025-02-25 03:48:39'),
(1006, 1007, 1099, 'Dev Test', '01862131292', 'sfvbszfd', 'Shah Ali Plaza (Level 9), Lift-8, Plot 913, Mirpur-10, Dhaka 1216, Bangladesh.', 'sdfvzs', 'sdfvsfdv', 'ঢাকার ভিতরে ডেলিভারি ৬০ টাকা', '2025-02-25 03:51:06', '2025-02-25 03:51:06'),
(1007, 1008, 1096, 'nasdim', '01720299987', 'demo@gmail.com', 'demo', 'jgk', 'dfg', 'ঢাকার ভিতরে ডেলিভারি ৬০ টাকা', '2025-02-25 03:52:13', '2025-02-25 03:52:13'),
(1008, 1009, 1121, 'Al', '01719544057', 'almosrof120@gmail.com', 'Mirpur -11', 'dsfvdf', 'efesf', 'ঢাকার ভিতরে ডেলিভারি ৬০ টাকা', '2025-02-25 03:54:40', '2025-02-25 03:54:40'),
(1009, 1010, 1122, 'Internet', '01609228431', 'almosrof120@gmail.com', 'Mirpur -11', 'dfvd', 'drgvd', 'ঢাকার ভিতরে ডেলিভারি ৬০ টাকা', '2025-02-25 03:55:34', '2025-02-25 03:55:34'),
(1010, 1011, 1120, 'poshak', '01888665521', NULL, 'Dhaka', NULL, NULL, 'ঢাকার ভিতরে ডেলিভারি ৬০ টাকা', '2025-02-25 04:12:31', '2025-02-25 04:12:31'),
(1011, 1012, 1120, 'poshak dhaka', '01131559524', NULL, 'Dhaka', 'faridpur', 'faridpur', 'ঢাকার ভিতরে ডেলিভারি ৬০ টাকা', '2025-02-25 04:15:56', '2025-02-25 04:15:56'),
(1012, 1013, 1120, 'poshak hh', '01131776543', 'ahmedsannycse@gmail.com', 'Dhaka', 'Dhaka', 'Dhaka', 'ঢাকার ভিতরে ডেলিভারি ৬০ টাকা', '2025-02-25 04:16:44', '2025-02-25 04:16:44'),
(1013, 1014, 1120, 'poshak product', '011315595248', NULL, 'Dhaka', 'Dhaka', 'Dhaka', 'ঢাকার ভিতরে ডেলিভারি ৬০ টাকা', '2025-02-25 04:30:59', '2025-02-25 04:30:59'),
(1014, 1015, 1120, 'Sanny', '01415595248', NULL, 'Dhaka', NULL, NULL, 'ঢাকার ভিতরে ডেলিভারি ৬০ টাকা', '2025-02-25 04:46:57', '2025-02-25 04:46:57'),
(1015, 1016, 1120, 'Sanny', '01122334455', NULL, 'Dhaka', NULL, NULL, 'ঢাকার ভিতরে ডেলিভারি ৬০ টাকা', '2025-02-25 04:47:30', '2025-02-25 04:47:30'),
(1016, 1017, 1120, 'sanny', '012345678912', NULL, 'Dhaka', NULL, NULL, 'ঢাকার ভিতরে ডেলিভারি ৬০ টাকা', '2025-02-25 04:48:43', '2025-02-25 04:48:43'),
(1017, 1018, 1120, 'poshak product', '01555544321', NULL, 'Dhaka', 'Dhaka', 'Dhaka', 'ঢাকার ভিতরে ডেলিভারি ৬০ টাকা', '2025-02-25 04:50:43', '2025-02-25 04:50:43'),
(1018, 1019, 1123, 'sanny', '01212121441', NULL, 'dhaka', NULL, NULL, 'ঢাকার ভিতরে ডেলিভারি ৬০ টাকা', '2025-02-25 04:53:19', '2025-02-25 04:53:19'),
(1019, 1020, 1123, 'sanny', '03434333221', NULL, 'dhakass', 'dhaka', 'dhakass', 'ঢাকার ভিতরে ডেলিভারি ৬০ টাকা', '2025-02-25 04:54:00', '2025-02-25 04:54:00'),
(1020, 1021, 1120, 'Sanny', '01415595248', NULL, 'Dhakab', 'Dhaka', 'Dhaka', 'ঢাকার ভিতরে ডেলিভারি ৬০ টাকা', '2025-02-25 04:56:05', '2025-02-25 04:56:05'),
(1021, 1022, 1123, 'sanny', '01889889331', NULL, 'dhaka', 'dhaka', 'dhaka', 'ঢাকার ভিতরে ডেলিভারি ৬০ টাকা', '2025-02-25 04:58:26', '2025-02-25 04:58:26'),
(1022, 1023, 1123, 'sanny', '01281812211', NULL, 'dhaka', 'dhaka', 'dhaka', 'ঢাকার ভিতরে ডেলিভারি ৬০ টাকা', '2025-02-25 05:01:20', '2025-02-25 05:01:20'),
(1023, 1024, 1123, 'sanny', '0121212121221', NULL, 'dhaka', 'dhaka', 'dhaka', 'ঢাকার ভিতরে ডেলিভারি ৬০ টাকা', '2025-02-25 05:19:26', '2025-02-25 05:19:26'),
(1024, 1025, 1123, 'dhaka', '01212122211', NULL, 'dhaka', 'dhaka', 'dhaka', 'ঢাকার ভিতরে ডেলিভারি ৬০ টাকা', '2025-02-25 05:22:49', '2025-02-25 05:22:49'),
(1025, 1027, 1123, 'assaa', '01212125542', NULL, 'Dhaka', 'Dhaka', 'Dhaka', 'ঢাকার ভিতরে ডেলিভারি ৬০ টাকা', '2025-02-25 05:33:39', '2025-02-25 05:33:39'),
(1026, 1028, 1123, 'sanny', '01212125542', NULL, 'Dhaka', 'Dhaka', 'Dhaka', 'ঢাকার ভিতরে ডেলিভারি ৬০ টাকা', '2025-02-25 05:40:23', '2025-02-25 05:40:23'),
(1027, 1029, 1120, 'asas', '01212123321', NULL, 'Dhaka', 'Dhaka', 'Dhaka', 'ঢাকার ভিতরে ডেলিভারি ৬০ টাকা', '2025-02-25 05:48:09', '2025-02-25 05:48:09'),
(1028, 1030, 1108, 'Asad', '01700000000', NULL, 'Mirpur 10, Dhaka', 'mirpur', 'dhaka', 'ঢাকার ভিতরে ডেলিভারি ৬০ টাকা', '2025-02-25 05:49:01', '2025-02-25 05:49:01'),
(1029, 1031, 1101, 'QuickTch IT Limited', '01609228430', NULL, 'Shah Ali Plaza', 'sss', 'sss', 'ঢাকার ভিতরে ডেলিভারি ৬০ টাকা', '2025-02-25 10:20:01', '2025-02-25 10:20:01');
INSERT INTO `shippings` (`id`, `order_id`, `customer_id`, `name`, `phone`, `email`, `address`, `thana`, `zilla`, `area`, `created_at`, `updated_at`) VALUES
(1030, 1032, 1101, 'QuickTch IT Limited', '01609228430', NULL, 'Mirpur', 'zzzz', 'zzzz', 'ঢাকার ভিতরে ডেলিভারি ৬০ টাকা', '2025-02-25 10:21:35', '2025-02-25 10:21:35'),
(1031, 1033, 1101, 'vfxd', '01609228430', NULL, 'dsvxv', 'dvgdf', 'vgfd', 'ঢাকার বাহিরে ডেলিভারি ১২০ টাকা', '2025-02-25 10:23:51', '2025-02-25 10:23:51'),
(1032, 1034, 1124, 'dc v', '01609223876', NULL, 'vdvxd', 'dgdf', 'cxfdvx', 'ঢাকার ভিতরে ডেলিভারি ৬০ টাকা', '2025-02-25 10:25:07', '2025-02-25 10:25:07'),
(1033, 1035, 1124, 'Poshak', '01609223876', NULL, 'Chittagong', 'fhbf', 'fdgbdcf', 'ঢাকার বাহিরে ডেলিভারি ১২০ টাকা', '2025-02-25 10:25:54', '2025-02-25 10:25:54'),
(1034, 1036, 1124, 'xcxz', '01609223876', NULL, 'vfd', 'fhf', 'fbgf', 'ঢাকার বাহিরে ডেলিভারি ১২০ টাকা', '2025-02-25 10:26:22', '2025-02-25 10:26:22'),
(1035, 1037, 1114, 'Asad', '01771244236', NULL, 'East Kazipara,Mirpur,Dhaka', 'Kafrul', 'Dhaka', 'ঢাকার ভিতরে ডেলিভারি ৬০ টাকা', '2025-02-25 11:23:46', '2025-02-25 11:23:46'),
(1036, 1038, 1114, 'Asad', '01771244236', NULL, 'East Kazipara, Mirpur, Dhaka', 'Kafrul', 'Dhaka', 'ঢাকার ভিতরে ডেলিভারি ৬০ টাকা', '2025-02-25 11:28:32', '2025-02-25 11:28:32'),
(1037, 1039, 1125, 'petbondi', '01315595241', NULL, 'dhaka', 'dhaka', 'dhaka', 'ঢাকার ভিতরে ডেলিভারি ৬০ টাকা', '2025-02-25 12:20:41', '2025-02-25 12:20:41'),
(1038, 1040, 1125, 'petbondss', '01315595241', NULL, 'Dhaka', 'Dhaka', 'Dhaka', 'ঢাকার ভিতরে ডেলিভারি ৬০ টাকা', '2025-02-25 12:22:33', '2025-02-25 12:22:33'),
(1039, 1041, 1110, 'petbondiasa', '01315595248', NULL, 'dhaka', 'dhaka', 'dhaka', 'ঢাকার ভিতরে ডেলিভারি ৬০ টাকা', '2025-02-25 12:25:35', '2025-02-25 12:25:35'),
(1040, 1042, 1110, 'petbondiasa', '01315595248', NULL, 'Dhaka', 'Dhaka', 'Dhaka', 'ঢাকার ভিতরে ডেলিভারি ৬০ টাকা', '2025-02-25 12:27:07', '2025-02-25 12:27:07'),
(1041, 1043, 1126, 'Md. Asadul Islam', '01757311229', NULL, 'Kazipara, Dhaka', 'Kafrul', 'Dhaka', 'ঢাকার ভিতরে ডেলিভারি ৬০ টাকা', '2025-02-25 12:27:54', '2025-02-25 12:27:54'),
(1042, 1044, 1110, 'dhakaa', '01315595248', NULL, 'dhakaa', 'dhakaa', 'dhakaa', 'ঢাকার ভিতরে ডেলিভারি ৬০ টাকা', '2025-02-25 12:36:07', '2025-02-25 12:36:07'),
(1043, 1045, 1125, 'petbondi', '01315595241', NULL, 'petbondi', 'petbondi', 'petbondi', 'ঢাকার ভিতরে ডেলিভারি ৬০ টাকা', '2025-02-25 12:40:04', '2025-02-25 12:40:04'),
(1044, 1046, 1105, 'Test', '01955249001', NULL, 'Test', 'Twst', 'Test', 'ঢাকার ভিতরে ডেলিভারি ৬০ টাকা', '2025-02-26 03:13:54', '2025-02-26 03:13:54'),
(1045, 1047, 1120, 'Cate', '01122334455', NULL, 'Dhaka', 'Dhaka', 'Dhaka', 'ঢাকার ভিতরে ডেলিভারি ৬০ টাকা', '2025-02-26 03:25:18', '2025-02-26 03:25:18'),
(1046, 1048, 1127, 'Sanny', '01234567891', NULL, 'Dhaka', NULL, NULL, 'ঢাকার ভিতরে ডেলিভারি ৬০ টাকা', '2025-02-26 04:01:11', '2025-02-26 04:01:11'),
(1047, 1050, 1127, 'Sanny', '01234567891', NULL, 'Dhaka', 'Dhaka', 'Dhaka', 'ঢাকার ভিতরে ডেলিভারি ৬০ টাকা', '2025-02-26 04:03:38', '2025-02-26 04:03:38'),
(1048, 1051, 1127, 'Sanny', '01234567891', NULL, 'Dhaka', 'Dhaka', 'Dhaka', 'ঢাকার ভিতরে ডেলিভারি ৬০ টাকা', '2025-02-26 04:11:17', '2025-02-26 04:11:17'),
(1049, 1052, 1127, 'Sanny', '01234567891', NULL, 'Dhaka', 'Dhaka', 'Dhaka', 'ঢাকার ভিতরে ডেলিভারি ৬০ টাকা', '2025-02-26 04:11:47', '2025-02-26 04:11:47'),
(1050, 1053, 1127, 'Sanny', '01234567891', NULL, 'Dhaka', 'dhakaaa', 'dhakaaa', 'ঢাকার ভিতরে ডেলিভারি ৬০ টাকা', '2025-02-26 04:13:04', '2025-02-26 04:13:04'),
(1051, 1054, 1127, 'Sanny', '01415595248', NULL, 'Dhaka', 'Dhaka', 'Dhaka', 'ঢাকার ভিতরে ডেলিভারি ৬০ টাকা', '2025-02-26 04:13:49', '2025-02-26 04:13:49'),
(1052, 1055, 1127, 'Sanny', '01234567891', NULL, 'Dhaka', 'Dhaka', 'Dhaka', 'ঢাকার ভিতরে ডেলিভারি ৬০ টাকা', '2025-02-26 04:17:42', '2025-02-26 04:17:42'),
(1053, 1056, 1101, 'QuickTch IT Limited', '01609228430', NULL, 'Shah Ali Plaza', 'Dhaka', 'Dhaka', 'ঢাকার বাহিরে ডেলিভারি ১২০ টাকা', '2025-02-26 04:20:06', '2025-02-26 04:20:06'),
(1054, 1057, 1128, 'Sanny', '01222934455', NULL, 'Dhaka', 'Dhaka', 'Dhaka', 'ঢাকার ভিতরে ডেলিভারি ৬০ টাকা', '2025-02-26 04:20:49', '2025-02-26 04:20:49'),
(1055, 1058, 1101, 'demo', '01609228430', NULL, 'Mukto Bangla Shopping Complex, 2 tola, Shop no #124-126, Mirpur - 1, Dhaka', 'd', 'd', 'ঢাকার ভিতরে ডেলিভারি ৬০ টাকা', '2025-02-26 04:20:51', '2025-02-26 04:20:51'),
(1056, 1059, 1101, 'Cutie', '01609228430', NULL, 'Chittagong', 'sd', 'ds', 'ঢাকার ভিতরে ডেলিভারি ৬০ টাকা', '2025-02-26 04:21:50', '2025-02-26 04:21:50'),
(1057, 1060, 1127, 'Sanny', '01234567891', NULL, 'Dhaka', 'Dhaka', 'Dhaka', 'ঢাকার ভিতরে ডেলিভারি ৬০ টাকা', '2025-02-26 05:04:03', '2025-02-26 05:04:03'),
(1058, 1061, 1127, 'sannnj', '01234567891', NULL, 'Dhaka', 'Dhaka', 'Dhaka', 'ঢাকার ভিতরে ডেলিভারি ৬০ টাকা', '2025-02-26 06:39:59', '2025-02-26 06:39:59'),
(1059, 1062, 1127, 'Sanny', '01234567891', NULL, 'Dhaka', 'Dhaka', 'Dhaka', 'ঢাকার ভিতরে ডেলিভারি ৬০ টাকা', '2025-02-26 06:45:42', '2025-02-26 06:45:42'),
(1060, 1063, 1127, 'sanny', '01212123321', NULL, 'Dhaka', 'Dhaka', 'Dhaka', 'ঢাকার ভিতরে ডেলিভারি ৬০ টাকা', '2025-02-26 06:47:58', '2025-02-26 06:47:58'),
(1061, 1064, 1127, 'Sanny', '01234567891', NULL, 'Dhaka', 'Dhaka', 'Dhaka', 'ঢাকার ভিতরে ডেলিভারি ৬০ টাকা', '2025-02-26 07:12:16', '2025-02-26 07:12:16'),
(1062, 1065, 1127, 'Sanny', '01234567891', NULL, 'Dhaka', 'Dhaka', 'Dhaka', 'ঢাকার ভিতরে ডেলিভারি ৬০ টাকা', '2025-02-26 07:15:11', '2025-02-26 07:15:11'),
(1063, 1066, 1127, 'Sanny', '01234567891', NULL, 'Dhaka', 'Dhaka', 'Dhaka', 'ঢাকার ভিতরে ডেলিভারি ৬০ টাকা', '2025-02-26 07:17:11', '2025-02-26 07:17:11'),
(1064, 1067, 1129, 'Asadul', '01700123456', NULL, 'Dhaka,Mirpur', 'Mirpur', 'Dhaka', 'ঢাকার ভিতরে ডেলিভারি ৬০ টাকা', '2025-02-26 07:17:33', '2025-02-26 07:17:33'),
(1065, 1068, 1127, 'testss', '01234567891', NULL, 'Dhaka', 'Dhaka', 'Dhaka', 'ঢাকার ভিতরে ডেলিভারি ৬০ টাকা', '2025-02-26 07:18:01', '2025-02-26 07:18:01'),
(1066, 1069, 1127, 'testss', '01234567891', NULL, 'Dhaka', 'Dhaka', 'Dhaka', 'ঢাকার ভিতরে ডেলিভারি ৬০ টাকা', '2025-02-26 07:18:26', '2025-02-26 07:18:26'),
(1067, 1070, 1127, 'posssd', '01234567891', NULL, 'Dhaka', 'Dhaka', 'Dhaka', 'ঢাকার ভিতরে ডেলিভারি ৬০ টাকা', '2025-02-26 07:19:58', '2025-02-26 07:19:58'),
(1068, 1071, 1127, 'posssd', '01234567891', NULL, 'Dhaka', 'Dhaka', 'Dhaka', 'ঢাকার ভিতরে ডেলিভারি ৬০ টাকা', '2025-02-26 07:20:20', '2025-02-26 07:20:20'),
(1070, 1073, 1127, 'bliing', '01234567891', NULL, 'Dhaka', 'Dhaka', 'Dhaka', 'ঢাকার ভিতরে ডেলিভারি ৬০ টাকা', '2025-02-26 07:24:51', '2025-02-26 07:24:51'),
(1089, 1092, 1115, '55', '01922265742', NULL, 'kk', 'll', 'kk', 'ঢাকার বাহিরে ডেলিভারি ১২০ টাকা', '2025-02-27 10:29:19', '2025-02-27 10:29:19'),
(1090, 1093, 1114, 'Sazid', '01771244236', NULL, 'Joydebpur, Gazipur', 'Joydebpur', 'Gazipur', 'ঢাকার ভিতরে ডেলিভারি ৬০ টাকা', '2025-02-27 10:30:03', '2025-02-27 10:30:03'),
(1105, 1108, 1101, 'QuickTch IT Limited', '01609228430', 'admin@gmail.com', 'Mirpur', 'Mirpur', 'Dhaka', 'ঢাকার ভিতরে ডেলিভারি ৭০ টাকা', '2025-03-10 04:18:01', '2025-03-10 04:18:01'),
(1106, 1109, 1101, 'Al Mosrof Mia', '01609228430', 'demo@gmail.com', 'demo address', 'demo thana', 'demo zila', 'ঢাকার ভিতরে ডেলিভারি ৭০ টাকা', '2025-03-10 07:42:21', '2025-03-10 07:42:21'),
(1108, 1111, 1110, 'test', '01315595248', 'test@gmail.com', 'Dhaka', 'Dhaka', 'Dhaka', 'ঢাকার ভিতরে ডেলিভারি ৭০ টাকা', '2025-03-10 09:50:30', '2025-03-10 09:50:30'),
(1109, 1112, 1127, 'TTEST', '01315595248', 'test@gmail.com', 'Dhaka', 'Dhaka', 'Dhaka', 'ঢাকার ভিতরে ডেলিভারি ৭০ টাকা', '2025-03-10 09:53:25', '2025-03-10 09:53:25'),
(1112, 1115, 1132, 'Md Alim Khan', '01870048832', 'developeralimcu@gmail.com', 'Dhaka,Bangladesh', 'asdf', 'asdf', 'ঢাকার ভিতরে ডেলিভারি ৭০ টাকা', '2025-03-11 08:02:39', '2025-03-11 08:02:39'),
(1114, 1117, 1127, 'sanmnyu', '01234567891', 'ahmedsannycse@gmail.com', 'Dhaka', 'Dhaka', 'Dhaka', 'ঢাকার ভিতরে ডেলিভারি ৭০ টাকা', '2025-03-13 09:42:36', '2025-03-13 09:42:36'),
(1116, 1119, 1099, 'Kartik Banik Shishir (Test)', '01862131292', 'arv@gmail.com', 'Mirpur 10, Shah Ali Plaza', 'sfadvs', 'sdv', 'ঢাকার ভিতরে ডেলিভারি ৭০ টাকা', '2025-06-22 06:53:37', '2025-06-22 06:53:37'),
(1117, 1120, 1099, 'svszdfv', '01862131292', NULL, 'Mirpur 10, Shah Ali Plaza', 'sgb', 'aegbv', 'ঢাকার ভিতরে ডেলিভারি ৭০ টাকা', '2025-06-22 06:54:04', '2025-06-22 06:54:04'),
(1118, 1121, 1134, 'Check', '01789620899', NULL, 'Joydebpur', 'Joydebpur', 'Gazipur', 'ঢাকার ভিতরে ডেলিভারি ৭০ টাকা', '2025-07-22 14:13:21', '2025-07-22 14:13:21'),
(1119, 1122, 1135, 'test', '01555555555', 'febumoxes@mailinator.com', 'Illum commodo molli', 'Dhakaa', 'Dhakaa', 'ঢাকার ভিতরে ডেলিভারি ৭০ টাকা', '2025-10-13 09:08:53', '2025-10-13 09:08:53'),
(1120, 1123, 1136, 'masud', '01712370255', NULL, 'kolabagan, Joydebpur, Gazipur', 'Joydeppur', 'Gazipur', 'ঢাকার ভিতরে ডেলিভারি ৭০ টাকা', '2025-11-14 09:37:07', '2025-11-14 09:37:07'),
(1123, 1126, 1136, 'Lutfor Rahman', '01712370255', 'majharulbd13@gmail.com', '55/5North Basaboo', 'dhaka', 'dhaka', 'ঢাকার ভিতরে ডেলিভারি ৭০ টাকা', '2025-11-30 08:57:06', '2025-11-30 08:57:06'),
(1124, 1127, 1136, 'Lutfor Rahman', '01712370255', 'majharulbd13@gmail.com', '55/5North Basaboo', 'hj', 'hhhh', 'ঢাকার ভিতরে ডেলিভারি ৭০ টাকা', '2025-12-01 08:11:22', '2025-12-01 08:11:22'),
(1125, 1128, 1138, 'Lutfor Rahman', '01712694132', 'lutfordekko@gmail.com', 'House 05, Road 14, Sector 1,Uttay', 'Uttara', 'Dhaka', 'ঢাকার ভিতরে ডেলিভারি ৭০ টাকা', '2025-12-03 01:24:13', '2025-12-03 01:24:13'),
(1126, 1129, 1139, 'Amit karmakar', '01682291149', 'karmakaramit.karmakar@gmail.com', 'Dhanmondi Sankar jafrabad 63 Durga mondir goli', 'Mohammedpur', 'Mohammedpur', 'ঢাকার ভিতরে ডেলিভারি ৭০ টাকা', '2025-12-07 18:55:49', '2025-12-07 18:55:49'),
(1127, 1130, 1127, 'testorder', '01215595248', 'testorder@gmail.com', 'Dhaka,Bangladesh Dhaka,Bangladesh', 'Dhaka,Bangladesh', 'Dhaka,Bangladesh', 'ঢাকার ভিতরে ডেলিভারি ৭০ টাকা', '2025-12-10 08:24:57', '2025-12-10 08:24:57'),
(1128, 1131, 1127, 'testneworder', '01215595248', 'testneworder@gmail.com', 'Dhaka,Bangladesh Dhaka,Bangladesh', 'Dhaka,Bangladesh', 'Dhaka,Bangladesh', 'ঢাকার ভিতরে ডেলিভারি ৭০ টাকা', '2025-12-10 08:29:01', '2025-12-10 08:29:01'),
(1129, 1132, 1136, 'masud', '01712370255', 'majharulbd13@gmail.com', 'Kolabagan, Hazi Bari Mosjit', 'joy', 'gazipur', 'ঢাকার ভিতরে ডেলিভারি ৭০ টাকা', '2025-12-17 06:26:46', '2025-12-17 06:26:46'),
(1130, 1133, 1138, 'Lutfor Rahman', '01712694132', 'lutfordekko@gmail.com', 'House 5, Road 14, Sector 14,Uttars', 'Uttara', 'Dhska', 'ঢাকার ভিতরে ডেলিভারি ৭০ টাকা', '2025-12-26 13:19:40', '2025-12-26 13:19:40'),
(1131, 1134, 1138, 'Md Lutfor Rahman', '01712694132', NULL, 'Dhaka', 'uttara', 'dhaka', 'ঢাকার ভিতরে ডেলিভারি ৭০ টাকা', '2026-01-01 09:05:01', '2026-01-01 09:05:01'),
(1132, 1135, 1136, 'Ps global', '01712370255', 'majharulbd13@gmail.com', 'Kolabagan, Hazi Bari Mosjit, Joydebpur, Gazipur', 'Joydebpur', 'Gazipur', 'ঢাকার ভিতরে ডেলিভারি ৭০ টাকা', '2026-01-01 11:04:15', '2026-01-01 11:04:15'),
(1133, 1136, 1141, 'Tahmid', '01777849201', NULL, 'Abrar mosjid, Terokhadia', 'Rajpara', 'Rajshahi', 'ঢাকার বাইরে ডেলিভারি চার্জ অগ্রিম করলে ১০০ টাকা ছাড়(01861854330) বিকাশ নগদ পার্সোনাল', '2026-01-06 05:58:07', '2026-01-06 05:58:07'),
(1134, 1137, 1138, 'Masud', '01712694132', 'majharulbd13@gmail.com', 'Kolabagan, Hazi Bari Mosjit, Joydebpur, Gazipur', 'Gazipur', 'Gazipur', 'ঢাকার ভিতরে ডেলিভারি ৭০ টাকা', '2026-03-03 13:05:09', '2026-03-03 13:05:09'),
(1135, 1138, 1146, 'rtetet', '01711368777', 'fdhfghfg@gnail.com', 'Shaheed Abdul Jabbar Road, Jaleswaritala Bogura', 'bogura', 'bogura', 'ঢাকার বাহিরে ডেলিভারি ১৩০ টাকা', '2026-04-28 05:48:20', '2026-04-28 05:48:20');

-- --------------------------------------------------------

--
-- Table structure for table `shipping_charges`
--

CREATE TABLE `shipping_charges` (
  `id` int(10) UNSIGNED NOT NULL,
  `name` varchar(255) NOT NULL,
  `amount` int(11) NOT NULL,
  `status` varchar(255) NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `shipping_charges`
--

INSERT INTO `shipping_charges` (`id`, `name`, `amount`, `status`, `created_at`, `updated_at`) VALUES
(5, 'ঢাকার ভিতরে ডেলিভারি ৭০ টাকা', 70, '1', '2024-02-29 15:15:25', '2025-03-02 05:56:10'),
(7, 'ঢাকার বাহিরে ডেলিভারি ১৩০ টাকা', 130, '1', '2024-02-29 15:16:09', '2025-03-02 06:01:13'),
(8, 'ঢাকার বাইরে ডেলিভারি চার্জ অগ্রিম করলে ১০০ টাকা ছাড়(01861854330) বিকাশ নগদ পার্সোনাল', 30, '1', '2025-03-02 06:00:28', '2025-03-02 06:04:08');

-- --------------------------------------------------------

--
-- Table structure for table `sizes`
--

CREATE TABLE `sizes` (
  `id` int(10) UNSIGNED NOT NULL,
  `sizeName` varchar(255) DEFAULT NULL,
  `status` varchar(255) DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `sizes`
--

INSERT INTO `sizes` (`id`, `sizeName`, `status`, `created_at`, `updated_at`) VALUES
(1, 'XL', '1', '2023-08-15 07:56:14', '2025-02-05 03:21:33'),
(2, 'XXL', '1', '2023-08-15 07:56:22', '2025-02-05 03:21:30'),
(3, 'L', '1', '2023-08-15 07:56:31', '2025-02-05 03:21:27'),
(4, 'M', '1', '2023-08-15 07:57:26', '2025-02-05 03:21:24'),
(6, 'S', '1', '2023-09-27 17:01:41', '2025-02-05 03:21:21'),
(8, '30', '1', '2025-02-27 14:31:34', '2025-02-27 14:31:34'),
(9, '32', '1', '2025-02-27 14:31:40', '2025-02-27 14:31:40'),
(10, '34', '1', '2025-02-27 14:31:47', '2025-02-27 14:31:47'),
(11, '36', '1', '2025-02-27 14:31:52', '2025-02-27 14:31:52'),
(12, '38', '1', '2025-02-27 14:31:57', '2025-02-27 14:31:57'),
(13, '40', '1', '2025-02-27 14:32:03', '2025-02-27 14:32:03');

-- --------------------------------------------------------

--
-- Table structure for table `social_media`
--

CREATE TABLE `social_media` (
  `id` int(10) UNSIGNED NOT NULL,
  `title` varchar(255) NOT NULL,
  `icon` varchar(255) NOT NULL,
  `link` varchar(155) NOT NULL,
  `color` varchar(20) DEFAULT NULL,
  `status` tinyint(4) NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `social_media`
--

INSERT INTO `social_media` (`id`, `title`, `icon`, `link`, `color`, `status`, `created_at`, `updated_at`) VALUES
(2, 'Facebook', 'fa-brands fa-facebook-f', 'https://www.poshaklive.com/', '#4551f7', 1, '2023-02-12 11:32:20', '2025-02-27 11:32:01'),
(3, 'mail', 'fa-solid fa-envelope', '#', '#c53302', 1, '2023-02-14 03:29:41', '2024-01-09 11:07:34'),
(4, 'Whatsapp', 'fa-brands fa-whatsapp', 'https://wa.me/message/', '#31dd45', 1, '2023-02-14 03:47:59', '2024-02-18 05:24:01'),
(5, 'Instagram', 'fa-brands fa-instagram', '#', '#000000', 1, '2023-09-27 21:09:13', '2023-11-23 23:51:51'),
(6, 'YouTube', 'fa-brands fa-youtube', '#', '#d912be', 1, '2023-09-27 21:10:10', '2023-11-23 23:51:45'),
(7, 'Messenger', 'fa-brands fa-facebook-messenger', '#', '#5bcd6e', 1, '2023-10-01 20:45:20', '2024-01-09 11:07:15');

-- --------------------------------------------------------

--
-- Table structure for table `stock`
--

CREATE TABLE `stock` (
  `id` int(11) NOT NULL,
  `product_id` int(255) NOT NULL,
  `color_id` int(255) NOT NULL,
  `varient_name` varchar(255) DEFAULT NULL,
  `quantity` varchar(255) NOT NULL,
  `created_at` timestamp NOT NULL DEFAULT current_timestamp(),
  `updated_at` timestamp NOT NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=latin1 COLLATE=latin1_swedish_ci;

-- --------------------------------------------------------

--
-- Table structure for table `subcategories`
--

CREATE TABLE `subcategories` (
  `id` int(10) UNSIGNED NOT NULL,
  `category_id` bigint(20) UNSIGNED NOT NULL,
  `name` varchar(255) NOT NULL,
  `slug` varchar(255) NOT NULL,
  `status` tinyint(1) NOT NULL DEFAULT 0,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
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
  `image` varchar(255) NOT NULL,
  `status` tinyint(4) DEFAULT 0,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `users`
--

INSERT INTO `users` (`id`, `name`, `email`, `email_verified_at`, `password`, `remember_token`, `image`, `status`, `created_at`, `updated_at`) VALUES
(12, 'Superadmin', 'superadmin@gmail.com', NULL, '$2y$10$xpXtSfRV64004torptC7Wu/cNCzp5B8WvKgNCr2jec.RFnGu7yb6S', 'v59lajcZaqLmaSii3N0SC5ut5IxHA3QHTSMCM3nqCU2zSeE4kDo3DlajylpC', 'public/uploads/users/1693649016-avatar.webp', 1, '2023-09-02 10:03:38', '2023-10-18 05:51:17'),
(19, 'Quick Tech IT', 'quicktechit@gmail.com', NULL, '$2y$10$n/9l6bJ.fD6wHDtpKmoeXugrDBuoacHUR2FHOjf4B4VEAZkhB6Y3G', 'o5r2wZEaF3p9n5vWyqcsPVidmx5sy6lmX63cZeO1eaMI3Wf0ppE1m8OVZykt', 'uploads/users/1739438444-screenshot-(245).webp', 1, '2025-02-13 09:20:44', '2025-02-13 09:20:44');

-- --------------------------------------------------------

--
-- Table structure for table `variants`
--

CREATE TABLE `variants` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `product_id` bigint(20) UNSIGNED NOT NULL,
  `variant_name` varchar(255) DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `variants`
--

INSERT INTO `variants` (`id`, `product_id`, `variant_name`, `created_at`, `updated_at`) VALUES
(7, 68, 'Size', '2024-09-18 04:35:50', '2024-09-18 04:35:50'),
(8, 68, 'Color', '2024-09-18 04:35:51', '2024-09-18 04:35:51'),
(9, 70, 'color', '2024-10-10 09:39:27', '2024-10-10 09:39:27'),
(10, 74, 'Color', '2024-11-20 07:22:16', '2024-11-20 07:22:16'),
(14, 77, 'Size', '2024-11-30 09:44:34', '2024-11-30 09:44:34'),
(15, 78, 'Size', '2025-01-22 08:48:12', '2025-01-22 08:48:12'),
(16, 76, 'ad', '2025-01-22 09:16:11', '2025-01-22 09:16:11'),
(17, 79, 'dcsd', '2025-01-22 09:34:03', '2025-01-22 09:34:03'),
(18, 78, 'Color', '2025-02-04 10:33:39', '2025-02-04 10:33:39'),
(19, 80, 'Color', '2025-02-05 04:37:18', '2025-02-05 04:37:18'),
(20, 81, 'Color', '2025-02-05 04:38:56', '2025-02-05 04:38:56'),
(21, 82, 'Color', '2025-02-05 04:39:41', '2025-02-05 04:39:41'),
(22, 83, 'Color', '2025-02-05 04:40:24', '2025-02-05 04:40:24'),
(23, 84, 'Color', '2025-02-05 04:41:05', '2025-02-05 04:41:05'),
(24, 85, 'Color', '2025-02-05 04:41:12', '2025-02-05 04:41:12'),
(25, 86, 'Color', '2025-02-05 04:42:17', '2025-02-05 04:42:17'),
(26, 87, 'Color', '2025-02-05 04:42:58', '2025-02-05 04:42:58'),
(27, 88, 'Color', '2025-02-05 04:43:53', '2025-02-05 04:43:53'),
(28, 89, 'Color', '2025-02-05 04:44:35', '2025-02-05 04:44:35'),
(29, 90, 'Color', '2025-02-05 04:44:55', '2025-02-05 04:44:55'),
(30, 91, 'Color', '2025-02-05 04:45:22', '2025-02-05 04:45:22'),
(31, 92, 'Color', '2025-02-05 04:49:00', '2025-02-05 04:49:00'),
(32, 92, 'Size', '2025-02-05 04:49:00', '2025-02-05 04:49:00'),
(33, 94, 'Color', '2025-02-06 08:54:08', '2025-02-06 08:54:08'),
(34, 95, 'Color', '2025-02-06 08:56:00', '2025-02-06 08:56:00'),
(35, 95, 'Size', '2025-02-06 08:56:00', '2025-02-06 08:56:00'),
(36, 96, 'Color', '2025-02-06 09:28:29', '2025-02-06 09:28:29'),
(37, 96, 'Size', '2025-02-06 09:28:29', '2025-02-06 09:28:29'),
(38, 97, 'Color', '2025-02-11 06:08:15', '2025-02-11 06:08:15'),
(39, 97, 'Size', '2025-02-11 06:08:15', '2025-02-11 06:08:15'),
(40, 98, 'Color', '2025-02-11 09:18:50', '2025-02-11 09:18:50'),
(41, 99, 'Color', '2025-02-16 03:23:57', '2025-02-16 03:23:57'),
(42, 100, 'Color', '2025-02-16 03:29:53', '2025-02-16 03:29:53'),
(43, 101, 'Color', '2025-02-16 03:56:51', '2025-02-16 03:56:51'),
(44, 102, 'Color', '2025-02-16 03:57:21', '2025-02-16 03:57:21'),
(45, 103, 'Color', '2025-02-16 04:03:40', '2025-02-16 04:03:40'),
(46, 104, 'Color', '2025-02-16 04:09:55', '2025-02-16 04:09:55'),
(47, 105, 'Color', '2025-02-16 04:15:53', '2025-02-16 04:15:53'),
(48, 106, 'Color', '2025-02-16 04:17:09', '2025-02-16 04:17:09'),
(49, 107, 'Color', '2025-02-16 04:27:19', '2025-02-16 04:27:19'),
(50, 108, 'Color', '2025-02-16 04:28:56', '2025-02-16 04:28:56'),
(51, 109, 'Color', '2025-02-16 04:35:50', '2025-02-16 04:35:50'),
(52, 110, 'Color', '2025-02-16 04:37:09', '2025-02-16 04:37:09'),
(53, 111, 'Color', '2025-02-16 04:38:10', '2025-02-16 04:38:10'),
(54, 112, 'Color', '2025-02-16 04:39:54', '2025-02-16 04:39:54'),
(55, 113, 'Color', '2025-02-16 04:40:35', '2025-02-16 04:40:35'),
(56, 114, 'Color', '2025-02-16 04:40:49', '2025-02-16 04:40:49'),
(57, 117, 'Color', '2025-02-16 04:44:49', '2025-02-16 04:44:49'),
(59, 119, 'Color', '2025-02-16 08:39:15', '2025-02-16 08:39:15'),
(64, 124, 'Rookies Jeans co. - 1112', '2025-02-17 12:02:29', '2025-02-17 12:02:29'),
(65, 125, 'Color', '2025-02-17 12:06:15', '2025-02-17 12:06:15'),
(66, 126, 'Rookies Jeans co. - 1111', '2025-02-18 03:28:10', '2025-02-18 03:28:10'),
(67, 132, 'Rookies Jeans co. - 1112', '2025-02-18 05:53:02', '2025-02-18 05:53:02'),
(68, 133, 'Rookies Jeans co. - 1112', '2025-02-18 05:57:49', '2025-02-18 05:57:49'),
(69, 134, 'Rookies Jeans co. - 1112', '2025-02-18 06:02:44', '2025-02-18 06:02:44'),
(70, 135, 'Rookies Jeans co. - 1112', '2025-02-18 06:05:25', '2025-02-18 06:05:25'),
(71, 136, 'Rookies Jeans co. - 1112', '2025-02-18 06:07:47', '2025-02-18 06:07:47'),
(72, 137, 'Rookies Jeans co. - 1112', '2025-02-18 06:09:35', '2025-02-18 06:09:35'),
(73, 138, 'Rookies Jeans co. - 1112', '2025-02-18 06:12:31', '2025-02-18 06:12:31'),
(74, 139, 'Rookies Jeans co. - 1112', '2025-02-18 06:17:21', '2025-02-18 06:17:21'),
(75, 140, 'Color', '2025-02-18 06:19:30', '2025-02-18 06:19:30'),
(76, 141, 'Color', '2025-02-18 06:24:42', '2025-02-18 06:24:42'),
(77, 142, 'Color', '2025-02-18 06:26:54', '2025-02-18 06:26:54'),
(78, 143, 'Color', '2025-02-18 06:32:11', '2025-02-18 06:32:11'),
(79, 144, 'Rookies Jeans co. - 1112', '2025-02-18 06:38:15', '2025-02-18 06:38:15'),
(80, 145, 'Color', '2025-02-18 06:53:18', '2025-02-18 06:53:18'),
(81, 147, 'Rookies Jeans co. - 1112', '2025-02-18 07:14:02', '2025-02-18 07:14:02'),
(82, 148, 'Rookies Jeans co. - 1112', '2025-02-18 07:14:19', '2025-02-18 07:14:19'),
(83, 149, 'Rookies Jeans co. - 1112', '2025-02-18 07:14:31', '2025-02-18 07:14:31'),
(84, 150, 'Color', '2025-02-18 07:24:38', '2025-02-18 07:24:38'),
(85, 151, 'Color', '2025-02-18 07:26:30', '2025-02-18 07:26:30'),
(86, 152, 'Color', '2025-02-18 07:27:41', '2025-02-18 07:27:41'),
(87, 153, 'Rookies Jeans co. - 1112', '2025-02-18 07:31:09', '2025-02-18 07:31:09'),
(88, 154, 'Rookies Jeans co. - 1112', '2025-02-18 07:35:20', '2025-02-18 07:35:20'),
(89, 155, 'Color', '2025-02-18 07:39:48', '2025-02-18 07:39:48'),
(90, 156, 'Color', '2025-02-18 07:40:16', '2025-02-18 07:40:16'),
(91, 157, 'Rookies Jeans co. - 1112', '2025-02-18 07:56:18', '2025-02-18 07:56:18'),
(92, 158, 'Rookies Jeans co. - 1112', '2025-02-18 08:00:11', '2025-02-18 08:00:11'),
(93, 159, 'Rookies Jeans co. - 1112', '2025-02-18 08:07:23', '2025-02-18 08:07:23'),
(94, 160, 'Rookies Jeans co. - 1112', '2025-02-18 08:11:25', '2025-02-18 08:11:25'),
(95, 161, 'Rookies Jeans co. - 1112', '2025-02-18 08:15:32', '2025-02-18 08:15:32'),
(96, 162, 'Rookies Jeans co. - 1112', '2025-02-18 08:20:45', '2025-02-18 08:20:45'),
(97, 163, 'Rookies Jeans co. - 1112', '2025-02-18 08:23:14', '2025-02-18 08:23:14'),
(98, 164, 'Rookies Jeans co. - 1112', '2025-02-18 08:23:38', '2025-02-18 08:23:38'),
(99, 165, 'Rookies Jeans co. - 1112', '2025-02-18 08:24:58', '2025-02-18 08:24:58'),
(100, 166, 'Rookies Jeans co. - 1111', '2025-02-18 08:30:32', '2025-02-18 08:30:32'),
(101, 167, 'Rookies Jeans co. - 1111', '2025-02-18 08:30:59', '2025-02-18 08:30:59'),
(102, 168, 'Rookies Jeans co. - 1112', '2025-02-18 08:35:02', '2025-02-18 08:35:02'),
(103, 169, 'Rookies Jeans co. - 1112', '2025-02-18 08:36:59', '2025-02-18 08:36:59'),
(104, 170, 'Rookies Jeans co. - 1112', '2025-02-18 08:46:39', '2025-02-18 08:46:39'),
(105, 171, 'Rookies Jeans co. - 1112', '2025-02-18 09:09:11', '2025-02-18 09:09:11'),
(106, 172, 'Rookies Jeans co. - 1111', '2025-02-18 09:19:30', '2025-02-18 09:19:30'),
(107, 172, 'Rookies Jeans co. - 1112', '2025-02-18 09:19:35', '2025-02-18 09:19:35'),
(108, 173, 'Rookies Jeans co. - 1112', '2025-02-18 09:23:08', '2025-02-18 09:23:08'),
(109, 173, 'Rookies Jeans co. - 1111', '2025-02-18 09:51:43', '2025-02-18 09:51:43'),
(110, 173, 'Rookies Jeans co. - 1111', '2025-02-18 09:52:08', '2025-02-18 09:52:08'),
(111, 173, 'Rookies Jeans co. - 1110', '2025-02-18 10:10:55', '2025-02-18 10:10:55'),
(112, 173, 'Rookies Jeans co. - 1109', '2025-02-18 10:15:42', '2025-02-18 10:15:42'),
(113, 174, 'Tom Tailor Cargo Denim Pant - 1017', '2025-02-18 10:28:30', '2025-02-18 10:28:30'),
(114, 175, 'Tom Tailor Cargo Denim Pant - 1016', '2025-02-18 10:33:33', '2025-02-18 10:33:33'),
(115, 175, 'Tom Tailor Cargo Denim Pant - 1018', '2025-02-18 10:34:39', '2025-02-18 10:34:39'),
(116, 176, 'Tom Tailor Cargo Denim Pant - 1018', '2025-02-18 11:28:07', '2025-02-18 11:28:07'),
(117, 177, 'Calvin Klein Jeans - 1102', '2025-02-19 03:40:59', '2025-02-19 03:40:59'),
(118, 177, 'Calvin Klein Jeans - 1083', '2025-02-19 03:42:00', '2025-02-19 03:42:00'),
(119, 177, 'Calvin Klein Jeans - 1070', '2025-02-19 03:45:57', '2025-02-19 03:45:57'),
(121, 178, 'd', '2025-02-20 04:37:06', '2025-02-20 04:37:06'),
(122, 178, 'd', '2025-02-20 04:37:20', '2025-02-20 04:37:20'),
(123, 178, 's', '2025-02-20 04:38:14', '2025-02-20 04:38:14'),
(124, 180, 'w', '2025-02-20 18:12:16', '2025-02-20 18:12:16'),
(125, 180, 'ewd', '2025-02-20 18:12:16', '2025-02-20 18:12:16'),
(126, 180, 'dsxcsd', '2025-02-20 18:12:16', '2025-02-20 18:12:16'),
(127, 181, 'ed', '2025-02-20 18:15:41', '2025-02-20 18:15:41'),
(128, 181, 'wewe', '2025-02-20 18:15:41', '2025-02-20 18:15:41'),
(129, 181, '23', '2025-02-20 18:15:41', '2025-02-20 18:15:41'),
(134, 183, 'sad', '2025-02-20 18:23:00', '2025-02-20 18:23:00'),
(135, 183, '213', '2025-02-20 18:23:00', '2025-02-20 18:23:00'),
(136, 183, '3qe', '2025-02-20 18:23:00', '2025-02-20 18:23:00'),
(137, 184, 'ds', '2025-02-20 18:32:20', '2025-02-20 18:32:20'),
(138, 184, 'edwd', '2025-02-20 18:32:20', '2025-02-20 18:32:20'),
(139, 185, 'asd', '2025-02-20 18:34:28', '2025-02-20 18:34:28'),
(140, 186, 'asd', '2025-02-20 18:34:38', '2025-02-20 18:34:38'),
(141, 187, '21', '2025-02-20 18:49:45', '2025-02-20 18:49:45'),
(142, 187, 'dsa', '2025-02-20 18:49:45', '2025-02-20 18:49:45'),
(143, 188, 'qew', '2025-02-20 18:51:28', '2025-02-20 18:51:28'),
(145, 188, 'asd', '2025-02-20 18:52:01', '2025-02-20 18:52:01'),
(146, 188, 'asd', '2025-02-20 18:52:45', '2025-02-20 18:52:45'),
(147, 188, 'qew', '2025-02-20 18:53:56', '2025-02-20 18:53:56'),
(148, 189, 'asd', '2025-02-20 18:55:26', '2025-02-20 18:55:26'),
(149, 189, '21', '2025-02-20 18:55:26', '2025-02-20 18:55:26'),
(150, 177, 'RFE', '2025-02-20 18:59:08', '2025-02-20 18:59:08'),
(151, 177, '43R', '2025-02-20 19:00:08', '2025-02-20 19:00:08'),
(152, 177, '12', '2025-02-20 19:01:46', '2025-02-20 19:01:46'),
(153, 190, 'DAS', '2025-02-20 19:03:28', '2025-02-20 19:03:28'),
(154, 190, 'SADA', '2025-02-20 19:03:28', '2025-02-20 19:03:28'),
(156, 190, 'SDA', '2025-02-20 19:04:17', '2025-02-20 19:04:17'),
(157, 190, 'SDAW', '2025-02-20 19:05:23', '2025-02-20 19:05:23'),
(158, 191, 'Color', '2025-02-22 23:22:16', '2025-02-22 23:22:16'),
(161, 192, 'Rookies Jeans (knit denim) - 1107', '2025-02-23 09:48:13', '2025-02-23 09:48:13'),
(162, 192, 'Rookies Jeans (knit denim) - 1106', '2025-02-23 09:49:09', '2025-02-23 09:49:09'),
(163, 195, 'Denim Jacket - 1024', '2025-02-24 14:10:50', '2025-02-24 14:10:50'),
(164, 195, 'Denim Jacket - 1026', '2025-02-24 14:11:49', '2025-02-24 14:11:49'),
(165, 195, 'Denim Jacket - 1024', '2025-02-24 14:12:38', '2025-02-24 14:12:38'),
(166, 196, 'sdf', '2025-02-24 14:18:53', '2025-02-24 14:18:53'),
(167, 197, 'sdf', '2025-02-24 14:19:12', '2025-02-24 14:19:12'),
(168, 198, 'sdf', '2025-02-24 14:19:28', '2025-02-24 14:19:28'),
(169, 199, 'dsad', '2025-02-24 14:19:55', '2025-02-24 14:19:55'),
(170, 200, 'asd', '2025-02-24 14:21:44', '2025-02-24 14:21:44'),
(171, 201, 'asd', '2025-02-24 14:21:59', '2025-02-24 14:21:59'),
(172, 202, 'da', '2025-02-24 14:22:43', '2025-02-24 14:22:43'),
(173, 203, 'Tom Tailor Denim Joggers - 1014', '2025-02-24 14:32:43', '2025-02-24 14:32:43'),
(174, 203, 'Tom Tailor Denim Joggers - 1013', '2025-02-24 14:34:40', '2025-02-24 14:34:40'),
(175, 203, 'Tom Tailor Denim Joggers - 1015', '2025-02-24 14:36:02', '2025-02-24 14:36:02'),
(176, 204, 'American Eagle With Laser Wash - 1031', '2025-02-24 14:40:10', '2025-02-24 14:40:10'),
(177, 204, 'American Eagle With Laser Wash - 1032', '2025-02-24 14:42:02', '2025-02-24 14:42:02'),
(180, 206, 'Hugo Boss - 1098', '2025-02-24 15:06:49', '2025-02-24 15:06:49'),
(182, 206, 'Hugo Boss - 1100', '2025-02-24 15:10:26', '2025-02-24 15:10:26'),
(183, 206, 'Hugo Boss - 1109', '2025-02-24 15:19:49', '2025-02-24 15:19:49'),
(184, 206, 'Hugo Boss - 1107', '2025-02-24 15:21:50', '2025-02-24 15:21:50'),
(185, 207, 'Rookies Jeans (knit denim) - 1105', '2025-02-24 11:40:57', '2025-02-24 11:40:57'),
(186, 208, 'Rookies Jeans (knit denim) - 1105', '2025-02-24 11:47:47', '2025-02-24 11:47:47'),
(187, 209, 'Rookies Jeans (knit denim) - 1105', '2025-02-24 11:52:30', '2025-02-24 11:52:30'),
(188, 209, 'Rookies Jeans (knit denim) - 1107', '2025-02-24 11:57:37', '2025-02-24 11:57:37'),
(189, 206, 'Hugo Boss - 1108', '2025-02-24 12:08:15', '2025-02-24 12:08:15'),
(190, 210, 'Tom Tailor Twill Pant - 1046', '2025-02-26 05:29:51', '2025-02-26 05:29:51'),
(191, 210, 'Tom Tailor Twill Pant - 1045', '2025-02-26 05:30:57', '2025-02-26 05:30:57'),
(192, 209, 'Rookies Jeans (knit denim) - 1106', '2025-02-27 09:53:43', '2025-02-27 09:53:43'),
(193, 211, 'abc', '2025-02-27 09:56:32', '2025-02-27 09:56:32'),
(194, 210, 'Tom Tailor Twill Pant - 1047', '2025-02-27 09:57:06', '2025-02-27 09:57:06'),
(197, 212, 'shirt', '2025-02-27 10:40:19', '2025-02-27 10:40:19'),
(198, 213, 'Double button bespoke shirt - 1118', '2025-02-27 11:30:34', '2025-02-27 11:30:34'),
(199, 213, 'Double button bespoke shirt - 1117', '2025-02-27 11:30:34', '2025-02-27 11:30:34'),
(200, 214, 'Double button bespoke shirt - 1118', '2025-02-27 11:51:47', '2025-02-27 11:51:47'),
(201, 214, 'Double button bespoke shirt - 1119', '2025-02-27 11:51:47', '2025-02-27 11:51:47'),
(202, 214, 'Double button bespoke shirt - 1120', '2025-02-27 12:03:19', '2025-02-27 12:03:19'),
(203, 214, 'Double button bespoke shirt - 1121', '2025-02-27 12:03:19', '2025-02-27 12:03:19'),
(204, 214, 'Double button bespoke shirt - 1122', '2025-02-27 12:08:14', '2025-02-27 12:08:14'),
(205, 214, 'Double button bespoke shirt - 1123', '2025-02-27 12:08:14', '2025-02-27 12:08:14'),
(206, 214, 'Double button bespoke shirt - 1124', '2025-02-27 12:08:14', '2025-02-27 12:08:14'),
(207, 215, 'Tom Tailor Cargo Denim Pant - 1017', '2025-02-27 12:23:29', '2025-02-27 12:23:29'),
(208, 215, 'Tom Tailor Cargo Denim Pant - 1018', '2025-02-27 12:23:29', '2025-02-27 12:23:29'),
(209, 215, 'Tom Tailor Cargo Denim Pant - 1019', '2025-02-27 12:23:29', '2025-02-27 12:23:29'),
(218, 216, 'American Eagle', '2025-03-02 05:39:20', '2025-03-02 05:39:20'),
(219, 216, 'a', '2025-03-02 05:39:20', '2025-03-02 05:39:20'),
(220, 216, 'B', '2025-03-02 05:39:20', '2025-03-02 05:39:20'),
(221, 216, 'C', '2025-03-02 05:39:20', '2025-03-02 05:39:20'),
(222, 216, 'D', '2025-03-02 05:41:34', '2025-03-02 05:41:34'),
(223, 216, 'E', '2025-03-02 05:41:34', '2025-03-02 05:41:34'),
(224, 217, 'A', '2025-03-02 05:49:34', '2025-03-02 05:49:34'),
(225, 217, 'B', '2025-03-02 05:49:34', '2025-03-02 05:49:34'),
(226, 217, 'C', '2025-03-02 05:50:59', '2025-03-02 05:50:59'),
(240, 205, 'Calvin Klein Jeans - 1106', '2025-03-06 06:30:38', '2025-03-06 06:30:38'),
(241, 205, 'Calvin Klein Jeans - 1106', '2025-03-06 06:31:28', '2025-03-06 06:31:28'),
(243, 205, 'Calvin Klein Jeans - 1107', '2025-03-06 06:34:46', '2025-03-06 06:34:46'),
(250, 218, 'Levi\'s', '2025-03-06 08:50:34', '2025-03-06 08:50:34'),
(251, 218, 'Levi\'s', '2025-03-06 08:50:34', '2025-03-06 08:50:34'),
(252, 219, 'Tom Tailor Denim Joggers - 1014', '2025-03-06 08:55:59', '2025-03-06 08:55:59'),
(253, 219, 'Tom Tailor Denim Joggers - 1015', '2025-03-06 08:57:22', '2025-03-06 08:57:22'),
(254, 218, 'levi\'s', '2025-03-06 09:07:29', '2025-03-06 09:07:29'),
(257, 205, 'Calvin Klein Jeans - 1112', '2025-03-06 09:21:54', '2025-03-06 09:21:54'),
(264, 205, 'Calvin Klein Jeans - 1112', '2025-03-09 04:14:52', '2025-03-09 04:14:52'),
(265, 205, 'Calvin Klein Jeans - 1113', '2025-03-09 04:26:25', '2025-03-09 04:26:25'),
(266, 205, 'Calvin Klein Jeans - 1114', '2025-03-09 05:46:35', '2025-03-09 05:46:35'),
(267, 220, 'Double button bespoke shirt Set  - 1119', '2025-03-09 05:48:56', '2025-03-09 05:48:56'),
(268, 221, 'Double button bespoke shirt Set - 1119', '2025-03-09 05:52:10', '2025-03-09 05:52:10'),
(269, 205, 'Calvin Klein Jeans - 1115', '2025-03-09 05:56:57', '2025-03-09 05:56:57'),
(270, 222, 'Tommy Hilfiger - 1101', '2025-03-09 06:42:30', '2025-03-09 06:42:30'),
(271, 222, 'Tommy Hilfiger - 1102', '2025-03-09 06:45:18', '2025-03-09 06:45:18'),
(272, 222, 'Tommy Hilfiger - 1101', '2025-03-09 06:49:41', '2025-03-09 06:49:41'),
(273, 222, 'Tommy Hilfiger - 1101', '2025-03-09 06:51:31', '2025-03-09 06:51:31'),
(274, 222, 'Tommy Hilfiger - 1102', '2025-03-09 06:53:40', '2025-03-09 06:53:40'),
(275, 223, 'Tom Tailor Cargo Denim Pant - 1018', '2025-03-09 07:29:39', '2025-03-09 07:29:39'),
(276, 223, 'Tom Tailor Cargo Denim Pant - 1018', '2025-03-09 07:31:31', '2025-03-09 07:31:31'),
(277, 223, 'Tom Tailor Cargo Denim Pant - 1019', '2025-03-09 07:32:14', '2025-03-09 07:32:14'),
(278, 224, 'Tom Tailor Cargo Denim Pant - 1016', '2025-03-09 09:06:41', '2025-03-09 09:06:41'),
(279, 224, 'Tom Tailor Cargo Denim Pant - 1017', '2025-03-09 09:07:55', '2025-03-09 09:07:55'),
(280, 225, 'tom tom 101', '2025-03-09 09:21:12', '2025-03-09 09:21:12'),
(281, 225, 'tom tom 102', '2025-03-09 09:21:12', '2025-03-09 09:21:12'),
(282, 226, 'Premium Kashmiri Panjabi - 1121', '2025-03-09 14:12:05', '2025-03-09 14:12:05'),
(283, 228, 'Premium Kashmiri Panjabi - 1121', '2025-03-09 15:19:07', '2025-03-09 15:19:07'),
(284, 228, 'Premium Kashmiri Panjabi - 1122', '2025-03-09 15:19:07', '2025-03-09 15:19:07'),
(285, 230, 'Premium Kashmiri Panjabi - 1121', '2025-03-09 15:24:57', '2025-03-09 15:24:57'),
(286, 230, 'Premium Kashmiri Panjabi - 1122', '2025-03-09 15:24:57', '2025-03-09 15:24:57'),
(287, 231, 'Premium Kashmiri Panjabi - 1121', '2025-03-09 15:32:25', '2025-03-09 15:32:25'),
(288, 231, 'Premium Kashmiri Panjabi - 1122', '2025-03-09 15:32:25', '2025-03-09 15:32:25'),
(289, 233, 'Premium Kashmiri Panjabi - 1121', '2025-03-09 15:54:19', '2025-03-09 15:54:19'),
(290, 233, 'Premium Kashmiri Panjabi - 1121', '2025-03-09 15:54:19', '2025-03-09 15:54:19'),
(291, 234, 'Premium Kashmiri Panjabi - 1121', '2025-03-09 15:56:31', '2025-03-09 15:56:31'),
(292, 234, 'Premium Kashmiri Panjabi - 1122', '2025-03-09 15:56:31', '2025-03-09 15:56:31'),
(293, 235, 'Tommy Hilfiger Polo Shirt - 1092', '2025-03-10 03:39:08', '2025-03-10 03:39:08'),
(294, 235, 'Tommy Hilfiger Polo Shirt - 1093', '2025-03-10 03:50:07', '2025-03-10 03:50:07'),
(295, 235, 'Tommy Hilfiger Polo Shirt - 1094', '2025-03-10 03:51:21', '2025-03-10 03:51:21'),
(296, 235, 'Tommy Hilfiger Polo Shirt - 1095', '2025-03-10 03:51:21', '2025-03-10 03:51:21'),
(297, 236, '1001', '2025-03-10 04:12:23', '2025-03-10 04:12:23'),
(298, 236, '1002', '2025-03-10 04:12:23', '2025-03-10 04:12:23'),
(299, 237, 'Tommy', '2025-03-10 05:12:48', '2025-03-10 05:12:48'),
(300, 216, 'American Eagle Black', '2025-03-10 08:59:47', '2025-03-10 08:59:47'),
(301, 216, 'American Eagle Black 007', '2025-03-10 09:52:27', '2025-03-10 09:52:27'),
(302, 238, 'Levi\'s Grey', '2025-03-11 06:18:34', '2025-03-11 06:18:34'),
(303, 238, 'Levi\'s Grey', '2025-03-11 06:59:28', '2025-03-11 06:59:28'),
(304, 238, 'Levi grey 1', '2025-03-11 07:04:05', '2025-03-11 07:04:05'),
(305, 238, 'Levi grey 2', '2025-03-11 07:04:05', '2025-03-11 07:04:05'),
(306, 239, 'American Eagle 2', '2025-03-11 07:07:18', '2025-03-11 07:07:18'),
(307, 240, 'Levi\'s Indigo Blue', '2025-03-11 07:09:39', '2025-03-11 07:09:39'),
(308, 238, 'Levi\'s Grey', '2025-03-11 07:11:56', '2025-03-11 07:11:56'),
(309, 241, 'poshak product 1', '2025-03-11 07:25:24', '2025-03-11 07:25:24'),
(310, 240, 'Levi\'s Indigo Blue 1', '2025-03-11 07:36:00', '2025-03-11 07:36:00'),
(311, 240, 'Levi\'s Indigo Blue 1', '2025-03-11 07:37:59', '2025-03-11 07:37:59'),
(312, 241, 'poshak product', '2025-03-11 07:42:14', '2025-03-11 07:42:14'),
(313, 242, 'Levi\'s Solid Blue', '2025-03-11 07:55:52', '2025-03-11 07:55:52'),
(314, 243, 'poshaa 23', '2025-03-11 09:27:04', '2025-03-11 09:27:04'),
(315, 244, 'sd', '2025-03-11 09:52:57', '2025-03-11 09:52:57'),
(316, 245, 'Levi\'s Navy Blue', '2025-03-11 10:02:00', '2025-03-11 10:02:00'),
(317, 246, 'Navy blue', '2025-03-11 10:08:30', '2025-03-11 10:08:30'),
(318, 247, 'Solid blue', '2025-03-11 10:20:05', '2025-03-11 10:20:05'),
(319, 248, 'Indigo Blue', '2025-03-11 10:24:38', '2025-03-11 10:24:38'),
(320, 248, 'Solid Blue T', '2025-03-11 10:27:50', '2025-03-11 10:27:50'),
(321, 248, 'Levi\'s Black', '2025-03-11 10:36:46', '2025-03-11 10:36:46'),
(322, 249, 'Premium Double Pocket Shirt & Pant Set - 1135', '2025-03-12 09:16:22', '2025-03-12 09:16:22'),
(323, 249, 'Premium Double Pocket Shirt & Pant Set - 1136', '2025-03-12 09:16:23', '2025-03-12 09:16:23'),
(324, 250, 'Indigo Blue pant 101', '2025-03-13 09:40:08', '2025-03-13 09:40:08'),
(325, 250, 'Indigo Red pant 102', '2025-03-13 09:40:08', '2025-03-13 09:40:08'),
(326, 250, 'Indigo White pant 103', '2025-03-13 09:40:08', '2025-03-13 09:40:08'),
(327, 251, 'blue', '2025-07-17 09:07:00', '2025-07-17 09:07:00'),
(328, 252, 'smart watch', '2025-07-18 05:13:58', '2025-07-18 05:13:58'),
(329, 253, 'Levi\'s Acid', '2025-07-27 13:53:54', '2025-07-27 13:53:54'),
(330, 254, 'Levi\'s Mid Blue', '2025-07-27 13:58:04', '2025-07-27 13:58:04'),
(331, 255, 'Levi\'s Dark Ash', '2025-07-27 14:01:07', '2025-07-27 14:01:07'),
(332, 256, 'Jeans Pant', '2025-11-16 07:57:36', '2025-11-16 07:57:36'),
(333, 256, 'Le*vis Blue', '2025-11-16 08:09:21', '2025-11-16 08:09:21'),
(334, 257, 'Levi\'s Dusty Blue', '2025-11-16 16:11:37', '2025-11-16 16:11:37'),
(335, 258, 'Levi\'s Dark Ash', '2025-11-16 16:21:56', '2025-11-16 16:21:56'),
(336, 259, 'Levi\'s Black', '2025-11-16 16:38:31', '2025-11-16 16:38:31'),
(337, 260, 'Tommy Hilfiger', '2025-11-16 17:20:54', '2025-11-16 17:20:54'),
(338, 261, 'Tommy Hilfiger Light Ash', '2025-11-16 17:28:41', '2025-11-16 17:28:41'),
(339, 262, 'American Eagle Blue', '2025-11-16 17:33:11', '2025-11-16 17:33:11'),
(340, 263, 'American Eagle Black', '2025-11-16 17:39:12', '2025-11-16 17:39:12'),
(341, 264, 'Levi\'s Z Black', '2025-11-24 17:38:48', '2025-11-24 17:38:48'),
(342, 265, 'Levi\'s Navy Blue', '2025-11-24 18:03:38', '2025-11-24 18:03:38'),
(343, 264, 'Levi\'s Z Black', '2025-11-24 18:07:44', '2025-11-24 18:07:44'),
(344, 266, 'Levi\'s Indigo Blue', '2025-11-24 18:47:58', '2025-11-24 18:47:58'),
(345, 266, 'Levi\'s Indigo Blue', '2025-11-25 10:24:44', '2025-11-25 10:24:44'),
(346, 264, 'Levi\'s Z Black', '2025-11-25 10:30:57', '2025-11-25 10:30:57'),
(347, 267, 'American Eagle Blue', '2025-11-25 10:44:51', '2025-11-25 10:44:51'),
(348, 267, 'American Eagle Blue 1', '2025-11-25 10:46:27', '2025-11-25 10:46:27'),
(349, 264, 'Levi\'s Z Black', '2025-11-25 10:49:36', '2025-11-25 10:49:36'),
(350, 264, 'American Eagle Blue', '2025-11-25 10:54:08', '2025-11-25 10:54:08'),
(351, 264, 'Levi\'s z Black', '2025-11-25 10:55:26', '2025-11-25 10:55:26'),
(352, 264, 'LevisZ Black', '2025-11-25 10:56:38', '2025-11-25 10:56:38'),
(353, 264, 'Levis Z Black', '2025-11-25 10:58:30', '2025-11-25 10:58:30'),
(354, 264, 'Levi\'s Z White', '2025-11-25 10:59:27', '2025-11-25 10:59:27'),
(355, 266, 'Levi\'s Indigo Blue', '2025-11-25 11:02:33', '2025-11-25 11:02:33'),
(356, 266, 'Levi Indigo Blue', '2025-11-25 11:03:45', '2025-11-25 11:03:45'),
(357, 265, 'Levis Navy Blue', '2025-11-25 11:05:02', '2025-11-25 11:05:02'),
(358, 268, 'Levi\'s Dusty Blue', '2025-11-26 08:17:04', '2025-11-26 08:17:04'),
(359, 268, 'Levis Dusty Blue', '2025-11-26 08:52:15', '2025-11-26 08:52:15'),
(360, 269, 'Levis Dusty Blue', '2025-11-26 09:00:10', '2025-11-26 09:00:10'),
(361, 270, 'Levis Deep Blue', '2025-11-27 07:03:39', '2025-11-27 07:03:39'),
(362, 271, 'Levis Dark Ash', '2025-11-27 09:39:19', '2025-11-27 09:39:19'),
(363, 272, 'Levis Navy Blue', '2025-11-27 09:45:05', '2025-11-27 09:45:05'),
(364, 273, 'Levis Indigo Blue', '2025-11-27 09:52:05', '2025-11-27 09:52:05'),
(365, 274, 'Levis Black Wash', '2025-11-27 09:59:00', '2025-11-27 09:59:00'),
(366, 275, 'Levis Z Black', '2025-11-27 10:06:21', '2025-11-27 10:06:21'),
(367, 276, 'Tommy Hilfiger Dark Ash', '2025-11-27 10:18:44', '2025-11-27 10:18:44'),
(368, 277, 'Tommy Hilfiger Light Ash', '2025-11-27 10:26:07', '2025-11-27 10:26:07'),
(369, 278, 'Levis Acid Wash Blue', '2025-11-27 13:03:31', '2025-11-27 13:03:31'),
(370, 279, 'Levis Grey', '2025-11-27 14:04:16', '2025-11-27 14:04:16'),
(371, 280, 'Levis Grey Wash', '2025-11-27 14:17:52', '2025-11-27 14:17:52'),
(372, 281, 'Levis Ash', '2025-11-27 14:22:37', '2025-11-27 14:22:37'),
(373, 282, 'American Eagle Z Black', '2025-11-27 14:29:11', '2025-11-27 14:29:11'),
(374, 283, 'American Eagle Light Blue', '2025-11-27 14:35:16', '2025-11-27 14:35:16'),
(375, 284, 'American Eagle Blue', '2025-11-28 03:44:16', '2025-11-28 03:44:16'),
(376, 285, 'American Eagle Navy Blue', '2025-11-28 03:48:55', '2025-11-28 03:48:55'),
(377, 286, 'Levis Blue', '2026-03-03 14:04:07', '2026-03-03 14:04:07'),
(378, 287, 'Levis Mid Blue', '2026-03-03 14:09:29', '2026-03-03 14:09:29'),
(379, 288, 'Levis Light Blue', '2026-03-03 14:12:28', '2026-03-03 14:12:28');

-- --------------------------------------------------------

--
-- Table structure for table `wishlists`
--

CREATE TABLE `wishlists` (
  `id` int(10) UNSIGNED NOT NULL,
  `customer_id` bigint(20) UNSIGNED DEFAULT NULL,
  `product_id` bigint(20) UNSIGNED DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `wishlists`
--

INSERT INTO `wishlists` (`id`, `customer_id`, `product_id`, `created_at`, `updated_at`) VALUES
(40, 1095, 37, '2024-10-08 12:15:27', '2024-10-08 12:15:27'),
(48, 1095, 35, '2024-10-09 07:21:56', '2024-10-09 07:21:56'),
(60, 1095, 68, '2024-10-14 10:02:48', '2024-10-14 10:02:48'),
(62, 1095, 69, '2024-10-14 10:03:46', '2024-10-14 10:03:46'),
(80, 1128, 203, '2025-02-26 04:51:49', '2025-02-26 04:51:49'),
(81, 1128, 192, '2025-02-26 04:51:51', '2025-02-26 04:51:51'),
(82, 1128, 209, '2025-02-26 04:52:18', '2025-02-26 04:52:18'),
(83, 1101, 203, '2025-02-26 05:32:43', '2025-02-26 05:32:43');

--
-- Indexes for dumped tables
--

--
-- Indexes for table `aboutimages`
--
ALTER TABLE `aboutimages`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `abouts`
--
ALTER TABLE `abouts`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `attributes`
--
ALTER TABLE `attributes`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `attribute_image`
--
ALTER TABLE `attribute_image`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `banners`
--
ALTER TABLE `banners`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `banner_categories`
--
ALTER TABLE `banner_categories`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `billing_addresses`
--
ALTER TABLE `billing_addresses`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `brands`
--
ALTER TABLE `brands`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `campaigns`
--
ALTER TABLE `campaigns`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `campaign_reviews`
--
ALTER TABLE `campaign_reviews`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `categories`
--
ALTER TABLE `categories`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `childcategories`
--
ALTER TABLE `childcategories`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `colors`
--
ALTER TABLE `colors`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `concerns`
--
ALTER TABLE `concerns`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `contacts`
--
ALTER TABLE `contacts`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `couponcodes`
--
ALTER TABLE `couponcodes`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `coupon_useds`
--
ALTER TABLE `coupon_useds`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `create_pages`
--
ALTER TABLE `create_pages`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `customers`
--
ALTER TABLE `customers`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `districts`
--
ALTER TABLE `districts`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `ecom_pixels`
--
ALTER TABLE `ecom_pixels`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `general_settings`
--
ALTER TABLE `general_settings`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `ip_blocks`
--
ALTER TABLE `ip_blocks`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `magazines`
--
ALTER TABLE `magazines`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `offercategories`
--
ALTER TABLE `offercategories`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `orders`
--
ALTER TABLE `orders`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `order_details`
--
ALTER TABLE `order_details`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `order_statuses`
--
ALTER TABLE `order_statuses`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `order_variants`
--
ALTER TABLE `order_variants`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `outletimages`
--
ALTER TABLE `outletimages`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `outlets`
--
ALTER TABLE `outlets`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `payments`
--
ALTER TABLE `payments`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `permissions`
--
ALTER TABLE `permissions`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `productcolors`
--
ALTER TABLE `productcolors`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `productimages`
--
ALTER TABLE `productimages`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `products`
--
ALTER TABLE `products`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `productsizes`
--
ALTER TABLE `productsizes`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `product_offercategories`
--
ALTER TABLE `product_offercategories`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `questions`
--
ALTER TABLE `questions`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `reviews`
--
ALTER TABLE `reviews`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `roles`
--
ALTER TABLE `roles`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `roles_name_guard_name_unique` (`name`,`guard_name`);

--
-- Indexes for table `role_has_permissions`
--
ALTER TABLE `role_has_permissions`
  ADD PRIMARY KEY (`permission_id`,`role_id`),
  ADD KEY `role_has_permissions_role_id_foreign` (`role_id`);

--
-- Indexes for table `sections`
--
ALTER TABLE `sections`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `shippings`
--
ALTER TABLE `shippings`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `shipping_charges`
--
ALTER TABLE `shipping_charges`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `sizes`
--
ALTER TABLE `sizes`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `social_media`
--
ALTER TABLE `social_media`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `subcategories`
--
ALTER TABLE `subcategories`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `users`
--
ALTER TABLE `users`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `users_email_unique` (`email`);

--
-- Indexes for table `variants`
--
ALTER TABLE `variants`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `wishlists`
--
ALTER TABLE `wishlists`
  ADD PRIMARY KEY (`id`);

--
-- AUTO_INCREMENT for dumped tables
--

--
-- AUTO_INCREMENT for table `aboutimages`
--
ALTER TABLE `aboutimages`
  MODIFY `id` int(10) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=36;

--
-- AUTO_INCREMENT for table `abouts`
--
ALTER TABLE `abouts`
  MODIFY `id` int(10) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=7;

--
-- AUTO_INCREMENT for table `attributes`
--
ALTER TABLE `attributes`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=700;

--
-- AUTO_INCREMENT for table `attribute_image`
--
ALTER TABLE `attribute_image`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=7;

--
-- AUTO_INCREMENT for table `banners`
--
ALTER TABLE `banners`
  MODIFY `id` int(10) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=38;

--
-- AUTO_INCREMENT for table `banner_categories`
--
ALTER TABLE `banner_categories`
  MODIFY `id` int(10) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=6;

--
-- AUTO_INCREMENT for table `billing_addresses`
--
ALTER TABLE `billing_addresses`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=4;

--
-- AUTO_INCREMENT for table `brands`
--
ALTER TABLE `brands`
  MODIFY `id` int(10) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=49;

--
-- AUTO_INCREMENT for table `campaigns`
--
ALTER TABLE `campaigns`
  MODIFY `id` int(10) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=8;

--
-- AUTO_INCREMENT for table `campaign_reviews`
--
ALTER TABLE `campaign_reviews`
  MODIFY `id` int(10) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=26;

--
-- AUTO_INCREMENT for table `categories`
--
ALTER TABLE `categories`
  MODIFY `id` int(10) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=211;

--
-- AUTO_INCREMENT for table `childcategories`
--
ALTER TABLE `childcategories`
  MODIFY `id` int(10) UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `colors`
--
ALTER TABLE `colors`
  MODIFY `id` int(10) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=23;

--
-- AUTO_INCREMENT for table `concerns`
--
ALTER TABLE `concerns`
  MODIFY `id` int(10) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=9;

--
-- AUTO_INCREMENT for table `contacts`
--
ALTER TABLE `contacts`
  MODIFY `id` int(10) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=2;

--
-- AUTO_INCREMENT for table `couponcodes`
--
ALTER TABLE `couponcodes`
  MODIFY `id` int(10) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=6;

--
-- AUTO_INCREMENT for table `coupon_useds`
--
ALTER TABLE `coupon_useds`
  MODIFY `id` int(10) UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `create_pages`
--
ALTER TABLE `create_pages`
  MODIFY `id` int(10) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=8;

--
-- AUTO_INCREMENT for table `customers`
--
ALTER TABLE `customers`
  MODIFY `id` int(10) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=1147;

--
-- AUTO_INCREMENT for table `districts`
--
ALTER TABLE `districts`
  MODIFY `id` int(10) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=1344;

--
-- AUTO_INCREMENT for table `ecom_pixels`
--
ALTER TABLE `ecom_pixels`
  MODIFY `id` int(10) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=23;

--
-- AUTO_INCREMENT for table `general_settings`
--
ALTER TABLE `general_settings`
  MODIFY `id` int(10) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=3;

--
-- AUTO_INCREMENT for table `ip_blocks`
--
ALTER TABLE `ip_blocks`
  MODIFY `id` int(10) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=5;

--
-- AUTO_INCREMENT for table `magazines`
--
ALTER TABLE `magazines`
  MODIFY `id` int(10) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=10;

--
-- AUTO_INCREMENT for table `offercategories`
--
ALTER TABLE `offercategories`
  MODIFY `id` int(10) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=7;

--
-- AUTO_INCREMENT for table `orders`
--
ALTER TABLE `orders`
  MODIFY `id` int(10) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=1139;

--
-- AUTO_INCREMENT for table `order_details`
--
ALTER TABLE `order_details`
  MODIFY `id` int(10) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=1273;

--
-- AUTO_INCREMENT for table `order_statuses`
--
ALTER TABLE `order_statuses`
  MODIFY `id` int(10) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=12;

--
-- AUTO_INCREMENT for table `order_variants`
--
ALTER TABLE `order_variants`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=60;

--
-- AUTO_INCREMENT for table `outletimages`
--
ALTER TABLE `outletimages`
  MODIFY `id` int(10) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=43;

--
-- AUTO_INCREMENT for table `outlets`
--
ALTER TABLE `outlets`
  MODIFY `id` int(10) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=8;

--
-- AUTO_INCREMENT for table `payments`
--
ALTER TABLE `payments`
  MODIFY `id` int(10) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=1336;

--
-- AUTO_INCREMENT for table `permissions`
--
ALTER TABLE `permissions`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=94;

--
-- AUTO_INCREMENT for table `productcolors`
--
ALTER TABLE `productcolors`
  MODIFY `id` int(10) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=192;

--
-- AUTO_INCREMENT for table `productimages`
--
ALTER TABLE `productimages`
  MODIFY `id` int(10) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=489;

--
-- AUTO_INCREMENT for table `products`
--
ALTER TABLE `products`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=289;

--
-- AUTO_INCREMENT for table `productsizes`
--
ALTER TABLE `productsizes`
  MODIFY `id` int(10) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=89;

--
-- AUTO_INCREMENT for table `product_offercategories`
--
ALTER TABLE `product_offercategories`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=471;

--
-- AUTO_INCREMENT for table `questions`
--
ALTER TABLE `questions`
  MODIFY `id` int(10) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=14;

--
-- AUTO_INCREMENT for table `reviews`
--
ALTER TABLE `reviews`
  MODIFY `id` int(10) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=17;

--
-- AUTO_INCREMENT for table `roles`
--
ALTER TABLE `roles`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=5;

--
-- AUTO_INCREMENT for table `sections`
--
ALTER TABLE `sections`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=7;

--
-- AUTO_INCREMENT for table `shippings`
--
ALTER TABLE `shippings`
  MODIFY `id` int(10) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=1136;

--
-- AUTO_INCREMENT for table `shipping_charges`
--
ALTER TABLE `shipping_charges`
  MODIFY `id` int(10) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=9;

--
-- AUTO_INCREMENT for table `sizes`
--
ALTER TABLE `sizes`
  MODIFY `id` int(10) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=14;

--
-- AUTO_INCREMENT for table `social_media`
--
ALTER TABLE `social_media`
  MODIFY `id` int(10) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=8;

--
-- AUTO_INCREMENT for table `subcategories`
--
ALTER TABLE `subcategories`
  MODIFY `id` int(10) UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `users`
--
ALTER TABLE `users`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=20;

--
-- AUTO_INCREMENT for table `variants`
--
ALTER TABLE `variants`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=380;

--
-- AUTO_INCREMENT for table `wishlists`
--
ALTER TABLE `wishlists`
  MODIFY `id` int(10) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=84;
COMMIT;

/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
