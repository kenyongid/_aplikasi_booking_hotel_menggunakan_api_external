-- phpMyAdmin SQL Dump
-- version 5.2.0
-- https://www.phpmyadmin.net/
--
-- Host: localhost:3306
-- Generation Time: Aug 11, 2026 at 07:22 PM
-- Server version: 8.0.30
-- PHP Version: 8.1.10

SET SQL_MODE = "NO_AUTO_VALUE_ON_ZERO";
START TRANSACTION;
SET time_zone = "+00:00";


/*!40101 SET @OLD_CHARACTER_SET_CLIENT=@@CHARACTER_SET_CLIENT */;
/*!40101 SET @OLD_CHARACTER_SET_RESULTS=@@CHARACTER_SET_RESULTS */;
/*!40101 SET @OLD_COLLATION_CONNECTION=@@COLLATION_CONNECTION */;
/*!40101 SET NAMES utf8mb4 */;

--
-- Database: `db_bookings`
--

-- --------------------------------------------------------

--
-- Table structure for table `api_logs`
--

CREATE TABLE `api_logs` (
  `id` int NOT NULL,
  `token_id` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `endpoint` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `method` varchar(10) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `ip_address` varchar(50) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `user_agent` text CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci,
  `request_body` text CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci,
  `created_at` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `api_logs`
--

INSERT INTO `api_logs` (`id`, `token_id`, `endpoint`, `method`, `ip_address`, `user_agent`, `request_body`, `created_at`) VALUES
(12, 'UNKNOWN', 'login', 'POST', '::1', 'Agent: Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/142.0.0.0 Safari/537.36, Type: Desktop, OS: Windows, Browser: Chrome, Model: Unknown', '\"{\\\"username\\\":\\\"admin\\\",\\\"password\\\":\\\"admin123\\\"}\"', '2025-11-27 09:57:08'),
(13, '98adc1d91b20d015b2c7b17211581f90a78cd87452792165490f735c86210bce', 'bookings', 'GET', '::1', 'Agent: Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/142.0.0.0 Safari/537.36, Type: Desktop, OS: Windows, Browser: Chrome, Model: Unknown', NULL, '2025-11-27 09:57:09'),
(14, '98adc1d91b20d015b2c7b17211581f90a78cd87452792165490f735c86210bce', 'logout', 'GET', '::1', 'Agent: Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/142.0.0.0 Safari/537.36, Type: Desktop, OS: Windows, Browser: Chrome, Model: Unknown', NULL, '2025-11-27 09:57:13'),
(15, 'UNKNOWN', 'register', 'POST', '::1', 'Agent: Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/142.0.0.0 Safari/537.36, Type: Desktop, OS: Windows, Browser: Chrome, Model: Unknown', '\"{\\\"username\\\":\\\"anas kawai\\\",\\\"email\\\":\\\"anas@example.com\\\",\\\"password\\\":\\\"123\\\"}\"', '2025-11-27 10:07:38'),
(16, 'UNKNOWN', 'login', 'POST', '::1', 'Agent: Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/142.0.0.0 Safari/537.36, Type: Desktop, OS: Windows, Browser: Chrome, Model: Unknown', '\"{\\\"username\\\":\\\"anas kawai\\\",\\\"password\\\":\\\"123\\\"}\"', '2025-11-27 10:07:46'),
(17, 'cac6054ad6aaec19301fecd37e90a88d2d61f776c169f8d25ddcb39f327a0cee', 'bookings', 'GET', '::1', 'Agent: Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/142.0.0.0 Safari/537.36, Type: Desktop, OS: Windows, Browser: Chrome, Model: Unknown', NULL, '2025-11-27 10:07:47'),
(18, 'cac6054ad6aaec19301fecd37e90a88d2d61f776c169f8d25ddcb39f327a0cee', 'logout', 'GET', '::1', 'Agent: Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/142.0.0.0 Safari/537.36, Type: Desktop, OS: Windows, Browser: Chrome, Model: Unknown', NULL, '2025-11-27 10:07:51'),
(19, 'UNKNOWN', 'register', 'POST', '::1', 'Agent: Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/142.0.0.0 Safari/537.36, Type: Desktop, OS: Windows, Browser: Chrome, Model: Unknown', '\"{\\\"username\\\":\\\"admin2\\\",\\\"email\\\":\\\"admin2@example.com\\\",\\\"password\\\":\\\"admin123\\\"}\"', '2025-12-04 13:47:20'),
(20, 'UNKNOWN', 'login', 'POST', '::1', 'Agent: Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/142.0.0.0 Safari/537.36, Type: Desktop, OS: Windows, Browser: Chrome, Model: Unknown', '\"{\\\"username\\\":\\\"admin2\\\",\\\"password\\\":\\\"admin123\\\"}\"', '2025-12-04 13:47:35'),
(21, 'e8d1149c46d1621adab673b2db69d35dcdf5f8033f0b7510e211d3630d5550df', 'bookings', 'GET', '::1', 'Agent: Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/142.0.0.0 Safari/537.36, Type: Desktop, OS: Windows, Browser: Chrome, Model: Unknown', NULL, '2025-12-04 13:47:36'),
(22, 'e8d1149c46d1621adab673b2db69d35dcdf5f8033f0b7510e211d3630d5550df', 'logout', 'GET', '::1', 'Agent: Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/142.0.0.0 Safari/537.36, Type: Desktop, OS: Windows, Browser: Chrome, Model: Unknown', NULL, '2025-12-04 13:48:39'),
(23, 'UNKNOWN', 'login', 'POST', '::1', 'Agent: Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/142.0.0.0 Safari/537.36, Type: Desktop, OS: Windows, Browser: Chrome, Model: Unknown', '\"{\\\"username\\\":\\\"admin2\\\",\\\"password\\\":\\\"admin123\\\"}\"', '2025-12-04 13:48:59'),
(24, '2d4e341da7a08eeece9f23457669ad0703df867ba5feb03540b1e8d85850e1e4', 'bookings', 'GET', '::1', 'Agent: Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/142.0.0.0 Safari/537.36, Type: Desktop, OS: Windows, Browser: Chrome, Model: Unknown', NULL, '2025-12-04 13:49:01'),
(25, '2d4e341da7a08eeece9f23457669ad0703df867ba5feb03540b1e8d85850e1e4', 'bookings', 'GET', '::1', 'Agent: Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/142.0.0.0 Safari/537.36, Type: Desktop, OS: Windows, Browser: Chrome, Model: Unknown', NULL, '2025-12-04 13:49:12'),
(26, '2d4e341da7a08eeece9f23457669ad0703df867ba5feb03540b1e8d85850e1e4', 'bookings', 'POST', '::1', 'Agent: Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/142.0.0.0 Safari/537.36, Type: Desktop, OS: Windows, Browser: Chrome, Model: Unknown', '\"{\\\"customer\\\":\\\"Carl Jhonson\\\",\\\"hotel\\\":\\\"Los Santos\\\",\\\"date\\\":\\\"2025-12-18\\\",\\\"nights\\\":\\\"7\\\"}\"', '2025-12-04 13:49:46'),
(27, '2d4e341da7a08eeece9f23457669ad0703df867ba5feb03540b1e8d85850e1e4', 'bookings', 'GET', '::1', 'Agent: Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/142.0.0.0 Safari/537.36, Type: Desktop, OS: Windows, Browser: Chrome, Model: Unknown', NULL, '2025-12-04 13:49:46'),
(28, '2d4e341da7a08eeece9f23457669ad0703df867ba5feb03540b1e8d85850e1e4', 'bookings/10', 'DELETE', '::1', 'Agent: Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/142.0.0.0 Safari/537.36, Type: Desktop, OS: Windows, Browser: Chrome, Model: Unknown', NULL, '2025-12-04 13:49:53'),
(29, '2d4e341da7a08eeece9f23457669ad0703df867ba5feb03540b1e8d85850e1e4', 'bookings', 'GET', '::1', 'Agent: Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/142.0.0.0 Safari/537.36, Type: Desktop, OS: Windows, Browser: Chrome, Model: Unknown', NULL, '2025-12-04 13:49:53'),
(30, '2d4e341da7a08eeece9f23457669ad0703df867ba5feb03540b1e8d85850e1e4', 'bookings', 'POST', '::1', 'Agent: Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/142.0.0.0 Safari/537.36, Type: Desktop, OS: Windows, Browser: Chrome, Model: Unknown', '\"{\\\"customer\\\":\\\"Carl Jhonson\\\",\\\"hotel\\\":\\\"Los Santos\\\",\\\"date\\\":\\\"2025-12-18\\\",\\\"nights\\\":\\\"7\\\"}\"', '2025-12-04 13:50:04'),
(31, '2d4e341da7a08eeece9f23457669ad0703df867ba5feb03540b1e8d85850e1e4', 'bookings', 'GET', '::1', 'Agent: Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/142.0.0.0 Safari/537.36, Type: Desktop, OS: Windows, Browser: Chrome, Model: Unknown', NULL, '2025-12-04 13:50:04'),
(32, '2d4e341da7a08eeece9f23457669ad0703df867ba5feb03540b1e8d85850e1e4', 'bookings/11', 'PUT', '::1', 'Agent: Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/142.0.0.0 Safari/537.36, Type: Desktop, OS: Windows, Browser: Chrome, Model: Unknown', '\"{\\\"customer\\\":\\\"Carl Jhonson\\\",\\\"hotel\\\":\\\"Los Santos\\\",\\\"date\\\":\\\"2025-12-18\\\",\\\"nights\\\":\\\"10\\\"}\"', '2025-12-04 13:50:17'),
(33, '2d4e341da7a08eeece9f23457669ad0703df867ba5feb03540b1e8d85850e1e4', 'bookings', 'GET', '::1', 'Agent: Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/142.0.0.0 Safari/537.36, Type: Desktop, OS: Windows, Browser: Chrome, Model: Unknown', NULL, '2025-12-04 13:50:17'),
(34, '2d4e341da7a08eeece9f23457669ad0703df867ba5feb03540b1e8d85850e1e4', 'bookings/9', 'DELETE', '::1', 'Agent: Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/142.0.0.0 Safari/537.36, Type: Desktop, OS: Windows, Browser: Chrome, Model: Unknown', NULL, '2025-12-04 13:50:29'),
(35, '2d4e341da7a08eeece9f23457669ad0703df867ba5feb03540b1e8d85850e1e4', 'bookings', 'GET', '::1', 'Agent: Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/142.0.0.0 Safari/537.36, Type: Desktop, OS: Windows, Browser: Chrome, Model: Unknown', NULL, '2025-12-04 13:50:29'),
(36, '2d4e341da7a08eeece9f23457669ad0703df867ba5feb03540b1e8d85850e1e4', 'logout', 'GET', '::1', 'Agent: Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/142.0.0.0 Safari/537.36, Type: Desktop, OS: Windows, Browser: Chrome, Model: Unknown', NULL, '2025-12-04 13:50:37'),
(37, 'UNKNOWN', 'login', 'POST', '::1', 'Agent: Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/142.0.0.0 Safari/537.36, Type: Desktop, OS: Windows, Browser: Chrome, Model: Unknown', '\"{\\\"username\\\":\\\"anas kawai\\\",\\\"password\\\":\\\"123\\\"}\"', '2025-12-04 13:56:05'),
(38, '76d901e0306bf311c884d5781d0c59bec4d7bca32e0b7b7b85a6c96bda1067e5', 'bookings', 'GET', '::1', 'Agent: Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/142.0.0.0 Safari/537.36, Type: Desktop, OS: Windows, Browser: Chrome, Model: Unknown', NULL, '2025-12-04 13:56:06'),
(39, '76d901e0306bf311c884d5781d0c59bec4d7bca32e0b7b7b85a6c96bda1067e5', 'bookings', 'GET', '::1', 'Agent: Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/142.0.0.0 Safari/537.36, Type: Desktop, OS: Windows, Browser: Chrome, Model: Unknown', NULL, '2025-12-04 13:56:09'),
(40, '76d901e0306bf311c884d5781d0c59bec4d7bca32e0b7b7b85a6c96bda1067e5', 'bookings', 'POST', '::1', 'Agent: Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/142.0.0.0 Safari/537.36, Type: Desktop, OS: Windows, Browser: Chrome, Model: Unknown', '\"{\\\"customer\\\":\\\"anas\\\",\\\"hotel\\\":\\\"Pintu Biru\\\",\\\"date\\\":\\\"2025-12-01\\\",\\\"nights\\\":\\\"1\\\"}\"', '2025-12-04 13:56:34'),
(41, '76d901e0306bf311c884d5781d0c59bec4d7bca32e0b7b7b85a6c96bda1067e5', 'bookings', 'GET', '::1', 'Agent: Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/142.0.0.0 Safari/537.36, Type: Desktop, OS: Windows, Browser: Chrome, Model: Unknown', NULL, '2025-12-04 13:56:34'),
(42, '76d901e0306bf311c884d5781d0c59bec4d7bca32e0b7b7b85a6c96bda1067e5', 'logout', 'GET', '::1', 'Agent: Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/142.0.0.0 Safari/537.36, Type: Desktop, OS: Windows, Browser: Chrome, Model: Unknown', NULL, '2025-12-04 13:56:41'),
(43, '14', 'news', 'GET', '::1', 'Agent: Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/143.0.0.0 Safari/537.36, Type: Desktop, OS: Windows, Browser: Chrome, Model: Unknown', NULL, '2026-01-05 03:22:38'),
(44, '14', 'bookings', 'GET', '::1', 'Agent: Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/143.0.0.0 Safari/537.36, Type: Desktop, OS: Windows, Browser: Chrome, Model: Unknown', NULL, '2026-01-05 03:22:38'),
(45, '14', 'logout', 'GET', '::1', 'Agent: Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/143.0.0.0 Safari/537.36, Type: Desktop, OS: Windows, Browser: Chrome, Model: Unknown', NULL, '2026-01-05 03:22:41'),
(46, NULL, 'login', 'POST', '::1', 'Agent: Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/143.0.0.0 Safari/537.36, Type: Desktop, OS: Windows, Browser: Chrome, Model: Unknown', '{\"username\":\"admin\",\"password\":\"***HIDDEN***\"}', '2026-01-05 03:24:49'),
(47, '14', 'bookings', 'GET', '::1', 'Agent: Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/143.0.0.0 Safari/537.36, Type: Desktop, OS: Windows, Browser: Chrome, Model: Unknown', NULL, '2026-01-05 03:24:50'),
(48, '14', 'news', 'GET', '::1', 'Agent: Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/143.0.0.0 Safari/537.36, Type: Desktop, OS: Windows, Browser: Chrome, Model: Unknown', NULL, '2026-01-05 03:24:50'),
(49, '14', 'bookings', 'GET', '::1', 'Agent: Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/143.0.0.0 Safari/537.36, Type: Desktop, OS: Windows, Browser: Chrome, Model: Unknown', NULL, '2026-01-05 03:25:40'),
(50, '14', 'news', 'GET', '::1', 'Agent: Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/143.0.0.0 Safari/537.36, Type: Desktop, OS: Windows, Browser: Chrome, Model: Unknown', NULL, '2026-01-05 03:25:40'),
(51, '14', 'logout', 'GET', '::1', 'Agent: Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/143.0.0.0 Safari/537.36, Type: Desktop, OS: Windows, Browser: Chrome, Model: Unknown', NULL, '2026-01-05 03:25:59'),
(52, NULL, 'login', 'POST', '::1', 'Agent: Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/143.0.0.0 Safari/537.36, Type: Desktop, OS: Windows, Browser: Chrome, Model: Unknown', '{\"username\":\"admin\",\"password\":\"***HIDDEN***\"}', '2026-01-05 03:29:04'),
(53, '14', 'bookings', 'GET', '::1', 'Agent: Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/143.0.0.0 Safari/537.36, Type: Desktop, OS: Windows, Browser: Chrome, Model: Unknown', NULL, '2026-01-05 03:29:06'),
(54, '14', 'news', 'GET', '::1', 'Agent: Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/143.0.0.0 Safari/537.36, Type: Desktop, OS: Windows, Browser: Chrome, Model: Unknown', NULL, '2026-01-05 03:29:06'),
(55, '14', 'bookings', 'GET', '::1', 'Agent: Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/143.0.0.0 Safari/537.36, Type: Desktop, OS: Windows, Browser: Chrome, Model: Unknown', NULL, '2026-01-05 03:29:38'),
(56, '14', 'bookings', 'GET', '::1', 'Agent: Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/143.0.0.0 Safari/537.36, Type: Desktop, OS: Windows, Browser: Chrome, Model: Unknown', NULL, '2026-01-05 03:32:17'),
(57, '14', 'news', 'GET', '::1', 'Agent: Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/143.0.0.0 Safari/537.36, Type: Desktop, OS: Windows, Browser: Chrome, Model: Unknown', NULL, '2026-01-05 03:32:17'),
(58, '14', 'news', 'GET', '::1', 'Agent: Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/143.0.0.0 Safari/537.36, Type: Desktop, OS: Windows, Browser: Chrome, Model: Unknown', NULL, '2026-01-05 03:32:26'),
(59, '14', 'bookings', 'GET', '::1', 'Agent: Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/143.0.0.0 Safari/537.36, Type: Desktop, OS: Windows, Browser: Chrome, Model: Unknown', NULL, '2026-01-05 03:32:26'),
(60, '14', 'news', 'GET', '::1', 'Agent: Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/143.0.0.0 Safari/537.36, Type: Desktop, OS: Windows, Browser: Chrome, Model: Unknown', NULL, '2026-01-05 03:32:49'),
(61, '14', 'bookings', 'GET', '::1', 'Agent: Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/143.0.0.0 Safari/537.36, Type: Desktop, OS: Windows, Browser: Chrome, Model: Unknown', NULL, '2026-01-05 03:32:49'),
(62, '14', 'bookings', 'GET', '::1', 'Agent: Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/143.0.0.0 Safari/537.36, Type: Desktop, OS: Windows, Browser: Chrome, Model: Unknown', NULL, '2026-01-05 03:34:56'),
(63, '14', 'news', 'GET', '::1', 'Agent: Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/143.0.0.0 Safari/537.36, Type: Desktop, OS: Windows, Browser: Chrome, Model: Unknown', NULL, '2026-01-05 03:34:56'),
(64, '14', 'bookings', 'GET', '::1', 'Agent: Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/143.0.0.0 Safari/537.36, Type: Desktop, OS: Windows, Browser: Chrome, Model: Unknown', NULL, '2026-01-05 03:35:22'),
(65, '14', 'news', 'GET', '::1', 'Agent: Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/143.0.0.0 Safari/537.36, Type: Desktop, OS: Windows, Browser: Chrome, Model: Unknown', NULL, '2026-01-05 03:35:22'),
(66, '14', 'bookings', 'GET', '::1', 'Agent: Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/143.0.0.0 Safari/537.36, Type: Desktop, OS: Windows, Browser: Chrome, Model: Unknown', NULL, '2026-01-05 03:37:06'),
(67, '14', 'news', 'GET', '::1', 'Agent: Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/143.0.0.0 Safari/537.36, Type: Desktop, OS: Windows, Browser: Chrome, Model: Unknown', NULL, '2026-01-05 03:37:06'),
(68, '14', 'news', 'GET', '::1', 'Agent: Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/143.0.0.0 Safari/537.36, Type: Desktop, OS: Windows, Browser: Chrome, Model: Unknown', NULL, '2026-01-05 03:37:32'),
(69, '14', 'bookings', 'GET', '::1', 'Agent: Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/143.0.0.0 Safari/537.36, Type: Desktop, OS: Windows, Browser: Chrome, Model: Unknown', NULL, '2026-01-05 03:37:32'),
(70, '14', 'news', 'GET', '::1', 'Agent: Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/143.0.0.0 Safari/537.36, Type: Desktop, OS: Windows, Browser: Chrome, Model: Unknown', NULL, '2026-01-05 03:37:38'),
(71, '14', 'bookings', 'GET', '::1', 'Agent: Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/143.0.0.0 Safari/537.36, Type: Desktop, OS: Windows, Browser: Chrome, Model: Unknown', NULL, '2026-01-05 03:37:38'),
(72, '14', 'bookings', 'GET', '::1', 'Agent: Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/143.0.0.0 Safari/537.36, Type: Desktop, OS: Windows, Browser: Chrome, Model: Unknown', NULL, '2026-01-05 03:37:43'),
(73, '14', 'news', 'GET', '::1', 'Agent: Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/143.0.0.0 Safari/537.36, Type: Desktop, OS: Windows, Browser: Chrome, Model: Unknown', NULL, '2026-01-05 03:37:43'),
(74, '14', 'bookings', 'GET', '::1', 'Agent: Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/143.0.0.0 Safari/537.36, Type: Desktop, OS: Windows, Browser: Chrome, Model: Unknown', NULL, '2026-01-05 03:37:50'),
(75, '14', 'news', 'GET', '::1', 'Agent: Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/143.0.0.0 Safari/537.36, Type: Desktop, OS: Windows, Browser: Chrome, Model: Unknown', NULL, '2026-01-05 03:37:50'),
(76, '14', 'news', 'GET', '::1', 'Agent: Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/143.0.0.0 Safari/537.36, Type: Desktop, OS: Windows, Browser: Chrome, Model: Unknown', NULL, '2026-01-05 03:39:30'),
(77, '14', 'bookings', 'GET', '::1', 'Agent: Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/143.0.0.0 Safari/537.36, Type: Desktop, OS: Windows, Browser: Chrome, Model: Unknown', NULL, '2026-01-05 03:39:30'),
(78, '14', 'bookings', 'GET', '::1', 'Agent: Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/143.0.0.0 Safari/537.36, Type: Desktop, OS: Windows, Browser: Chrome, Model: Unknown', NULL, '2026-01-05 03:39:34'),
(79, '14', 'news', 'GET', '::1', 'Agent: Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/143.0.0.0 Safari/537.36, Type: Desktop, OS: Windows, Browser: Chrome, Model: Unknown', NULL, '2026-01-05 03:39:34'),
(80, '14', 'bookings', 'GET', '::1', 'Agent: Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/143.0.0.0 Safari/537.36, Type: Desktop, OS: Windows, Browser: Chrome, Model: Unknown', NULL, '2026-01-05 03:39:40'),
(81, '14', 'news', 'GET', '::1', 'Agent: Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/143.0.0.0 Safari/537.36, Type: Desktop, OS: Windows, Browser: Chrome, Model: Unknown', NULL, '2026-01-05 03:39:40'),
(82, '14', 'bookings', 'GET', '::1', 'Agent: Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/143.0.0.0 Safari/537.36, Type: Desktop, OS: Windows, Browser: Chrome, Model: Unknown', NULL, '2026-01-05 03:43:17'),
(83, '14', 'news', 'GET', '::1', 'Agent: Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/143.0.0.0 Safari/537.36, Type: Desktop, OS: Windows, Browser: Chrome, Model: Unknown', NULL, '2026-01-05 03:43:17'),
(84, '14', 'bookings', 'GET', '::1', 'Agent: Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/143.0.0.0 Safari/537.36, Type: Desktop, OS: Windows, Browser: Chrome, Model: Unknown', NULL, '2026-01-05 03:45:46'),
(85, '14', 'news', 'GET', '::1', 'Agent: Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/143.0.0.0 Safari/537.36, Type: Desktop, OS: Windows, Browser: Chrome, Model: Unknown', NULL, '2026-01-05 03:45:46'),
(86, '14', 'news', 'GET', '::1', 'Agent: Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/143.0.0.0 Safari/537.36, Type: Desktop, OS: Windows, Browser: Chrome, Model: Unknown', NULL, '2026-01-05 03:45:55'),
(87, '14', 'bookings', 'GET', '::1', 'Agent: Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/143.0.0.0 Safari/537.36, Type: Desktop, OS: Windows, Browser: Chrome, Model: Unknown', NULL, '2026-01-05 03:45:55'),
(88, '14', 'news', 'GET', '::1', 'Agent: Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/143.0.0.0 Safari/537.36, Type: Desktop, OS: Windows, Browser: Chrome, Model: Unknown', NULL, '2026-01-05 03:46:10'),
(89, '14', 'bookings', 'GET', '::1', 'Agent: Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/143.0.0.0 Safari/537.36, Type: Desktop, OS: Windows, Browser: Chrome, Model: Unknown', NULL, '2026-01-05 03:46:10'),
(90, '14', 'bookings', 'GET', '::1', 'Agent: Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/143.0.0.0 Safari/537.36, Type: Desktop, OS: Windows, Browser: Chrome, Model: Unknown', NULL, '2026-01-05 03:46:59'),
(91, '14', 'news', 'GET', '::1', 'Agent: Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/143.0.0.0 Safari/537.36, Type: Desktop, OS: Windows, Browser: Chrome, Model: Unknown', NULL, '2026-01-05 03:46:59'),
(92, '14', 'news', 'GET', '::1', 'Agent: Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/143.0.0.0 Safari/537.36, Type: Desktop, OS: Windows, Browser: Chrome, Model: Unknown', NULL, '2026-01-05 03:47:30'),
(93, '14', 'bookings', 'GET', '::1', 'Agent: Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/143.0.0.0 Safari/537.36, Type: Desktop, OS: Windows, Browser: Chrome, Model: Unknown', NULL, '2026-01-05 03:47:30'),
(94, '14', 'bookings', 'GET', '::1', 'Agent: Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/143.0.0.0 Safari/537.36, Type: Desktop, OS: Windows, Browser: Chrome, Model: Unknown', NULL, '2026-01-05 03:48:01'),
(95, '14', 'news', 'GET', '::1', 'Agent: Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/143.0.0.0 Safari/537.36, Type: Desktop, OS: Windows, Browser: Chrome, Model: Unknown', NULL, '2026-01-05 03:48:01'),
(96, '14', 'bookings', 'GET', '::1', 'Agent: Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/143.0.0.0 Safari/537.36, Type: Desktop, OS: Windows, Browser: Chrome, Model: Unknown', NULL, '2026-01-05 05:33:21'),
(97, '14', 'logout', 'GET', '::1', 'Agent: Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/143.0.0.0 Safari/537.36, Type: Desktop, OS: Windows, Browser: Chrome, Model: Unknown', NULL, '2026-01-05 05:33:33'),
(98, NULL, 'login', 'POST', '::1', 'Agent: Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/143.0.0.0 Safari/537.36, Type: Desktop, OS: Windows, Browser: Chrome, Model: Unknown', '{\"username\":\"admin\",\"password\":\"***HIDDEN***\"}', '2026-01-05 05:34:37'),
(99, '14', 'news', 'GET', '::1', 'Agent: Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/143.0.0.0 Safari/537.36, Type: Desktop, OS: Windows, Browser: Chrome, Model: Unknown', NULL, '2026-01-05 05:34:39'),
(100, '14', 'bookings', 'GET', '::1', 'Agent: Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/143.0.0.0 Safari/537.36, Type: Desktop, OS: Windows, Browser: Chrome, Model: Unknown', NULL, '2026-01-05 05:34:39'),
(101, '14', 'news', 'GET', '::1', 'Agent: Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/143.0.0.0 Safari/537.36, Type: Desktop, OS: Windows, Browser: Chrome, Model: Unknown', NULL, '2026-01-05 05:36:22'),
(102, '14', 'bookings', 'GET', '::1', 'Agent: Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/143.0.0.0 Safari/537.36, Type: Desktop, OS: Windows, Browser: Chrome, Model: Unknown', NULL, '2026-01-05 05:36:22'),
(103, '14', 'bookings', 'GET', '::1', 'Agent: Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/143.0.0.0 Safari/537.36, Type: Desktop, OS: Windows, Browser: Chrome, Model: Unknown', NULL, '2026-01-05 05:36:40'),
(104, '14', 'news', 'GET', '::1', 'Agent: Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/143.0.0.0 Safari/537.36, Type: Desktop, OS: Windows, Browser: Chrome, Model: Unknown', NULL, '2026-01-05 05:36:40'),
(105, '14', 'news', 'GET', '::1', 'Agent: Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/143.0.0.0 Safari/537.36, Type: Desktop, OS: Windows, Browser: Chrome, Model: Unknown', NULL, '2026-01-05 05:36:51'),
(106, '14', 'bookings', 'GET', '::1', 'Agent: Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/143.0.0.0 Safari/537.36, Type: Desktop, OS: Windows, Browser: Chrome, Model: Unknown', NULL, '2026-01-05 05:36:51'),
(107, '14', 'bookings', 'GET', '::1', 'Agent: Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/143.0.0.0 Safari/537.36, Type: Desktop, OS: Windows, Browser: Chrome, Model: Unknown', NULL, '2026-01-05 05:38:05'),
(108, '14', 'news', 'GET', '::1', 'Agent: Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/143.0.0.0 Safari/537.36, Type: Desktop, OS: Windows, Browser: Chrome, Model: Unknown', NULL, '2026-01-05 05:38:05'),
(109, '14', 'news', 'GET', '::1', 'Agent: Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/143.0.0.0 Safari/537.36, Type: Desktop, OS: Windows, Browser: Chrome, Model: Unknown', NULL, '2026-01-05 05:38:23'),
(110, '14', 'bookings', 'GET', '::1', 'Agent: Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/143.0.0.0 Safari/537.36, Type: Desktop, OS: Windows, Browser: Chrome, Model: Unknown', NULL, '2026-01-05 05:38:23'),
(111, '14', 'bookings', 'GET', '::1', 'Agent: Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/143.0.0.0 Safari/537.36, Type: Desktop, OS: Windows, Browser: Chrome, Model: Unknown', NULL, '2026-01-05 05:38:37'),
(112, '14', 'news', 'GET', '::1', 'Agent: Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/143.0.0.0 Safari/537.36, Type: Desktop, OS: Windows, Browser: Chrome, Model: Unknown', NULL, '2026-01-05 05:38:37'),
(113, '14', 'bookings', 'GET', '::1', 'Agent: Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/143.0.0.0 Safari/537.36, Type: Desktop, OS: Windows, Browser: Chrome, Model: Unknown', NULL, '2026-01-05 05:39:51'),
(114, '14', 'news', 'GET', '::1', 'Agent: Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/143.0.0.0 Safari/537.36, Type: Desktop, OS: Windows, Browser: Chrome, Model: Unknown', NULL, '2026-01-05 05:39:52'),
(115, '14', 'news', 'GET', '::1', 'Agent: Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/143.0.0.0 Safari/537.36, Type: Desktop, OS: Windows, Browser: Chrome, Model: Unknown', NULL, '2026-01-05 05:40:22'),
(116, '14', 'bookings', 'GET', '::1', 'Agent: Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/143.0.0.0 Safari/537.36, Type: Desktop, OS: Windows, Browser: Chrome, Model: Unknown', NULL, '2026-01-05 05:40:22'),
(117, '14', 'bookings', 'GET', '::1', 'Agent: Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/143.0.0.0 Safari/537.36, Type: Desktop, OS: Windows, Browser: Chrome, Model: Unknown', NULL, '2026-01-05 05:40:41'),
(118, '14', 'news', 'GET', '::1', 'Agent: Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/143.0.0.0 Safari/537.36, Type: Desktop, OS: Windows, Browser: Chrome, Model: Unknown', NULL, '2026-01-05 05:40:41'),
(119, '14', 'news', 'GET', '::1', 'Agent: Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/143.0.0.0 Safari/537.36, Type: Desktop, OS: Windows, Browser: Chrome, Model: Unknown', NULL, '2026-01-05 05:40:48'),
(120, '14', 'bookings', 'GET', '::1', 'Agent: Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/143.0.0.0 Safari/537.36, Type: Desktop, OS: Windows, Browser: Chrome, Model: Unknown', NULL, '2026-01-05 05:40:48'),
(121, '14', 'bookings', 'GET', '::1', 'Agent: Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/143.0.0.0 Safari/537.36, Type: Desktop, OS: Windows, Browser: Chrome, Model: Unknown', NULL, '2026-01-05 05:40:52'),
(122, '14', 'news', 'GET', '::1', 'Agent: Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/143.0.0.0 Safari/537.36, Type: Desktop, OS: Windows, Browser: Chrome, Model: Unknown', NULL, '2026-01-05 05:40:52'),
(123, '14', 'bookings', 'GET', '::1', 'Agent: Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/143.0.0.0 Safari/537.36, Type: Desktop, OS: Windows, Browser: Chrome, Model: Unknown', NULL, '2026-01-05 05:41:06'),
(124, '14', 'news', 'GET', '::1', 'Agent: Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/143.0.0.0 Safari/537.36, Type: Desktop, OS: Windows, Browser: Chrome, Model: Unknown', NULL, '2026-01-05 05:41:06'),
(125, '14', 'bookings', 'GET', '::1', 'Agent: Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/143.0.0.0 Safari/537.36, Type: Desktop, OS: Windows, Browser: Chrome, Model: Unknown', NULL, '2026-01-05 05:41:15'),
(126, '14', 'news', 'GET', '::1', 'Agent: Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/143.0.0.0 Safari/537.36, Type: Desktop, OS: Windows, Browser: Chrome, Model: Unknown', NULL, '2026-01-05 05:41:15'),
(127, '14', 'bookings', 'GET', '::1', 'Agent: Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/143.0.0.0 Safari/537.36, Type: Desktop, OS: Windows, Browser: Chrome, Model: Unknown', NULL, '2026-01-05 05:41:30'),
(128, '14', 'news', 'GET', '::1', 'Agent: Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/143.0.0.0 Safari/537.36, Type: Desktop, OS: Windows, Browser: Chrome, Model: Unknown', NULL, '2026-01-05 05:41:30'),
(129, '14', 'news', 'GET', '::1', 'Agent: Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/143.0.0.0 Safari/537.36, Type: Desktop, OS: Windows, Browser: Chrome, Model: Unknown', NULL, '2026-01-05 05:41:50'),
(130, '14', 'bookings', 'GET', '::1', 'Agent: Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/143.0.0.0 Safari/537.36, Type: Desktop, OS: Windows, Browser: Chrome, Model: Unknown', NULL, '2026-01-05 05:41:50'),
(131, '14', 'logout', 'GET', '::1', 'Agent: Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/143.0.0.0 Safari/537.36, Type: Desktop, OS: Windows, Browser: Chrome, Model: Unknown', NULL, '2026-01-05 05:52:31'),
(132, NULL, 'register', 'POST', '::1', 'Agent: Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/143.0.0.0 Safari/537.36, Type: Desktop, OS: Windows, Browser: Chrome, Model: Unknown', '{\"username\":\"kulo\",\"email\":\"kulo@example.com\",\"password\":\"***HIDDEN***\"}', '2026-01-05 05:57:25'),
(133, NULL, 'login', 'POST', '::1', 'Agent: Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/143.0.0.0 Safari/537.36, Type: Desktop, OS: Windows, Browser: Chrome, Model: Unknown', '{\"username\":\"kulo\",\"password\":\"***HIDDEN***\"}', '2026-01-05 05:57:48'),
(134, '15', 'bookings', 'GET', '::1', 'Agent: Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/143.0.0.0 Safari/537.36, Type: Desktop, OS: Windows, Browser: Chrome, Model: Unknown', NULL, '2026-01-05 05:57:49'),
(135, '15', 'news', 'GET', '::1', 'Agent: Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/143.0.0.0 Safari/537.36, Type: Desktop, OS: Windows, Browser: Chrome, Model: Unknown', NULL, '2026-01-05 05:57:49'),
(136, '15', 'bookings', 'GET', '::1', 'Agent: Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/143.0.0.0 Safari/537.36, Type: Desktop, OS: Windows, Browser: Chrome, Model: Unknown', NULL, '2026-01-05 05:58:12'),
(137, '15', 'bookings', 'POST', '::1', 'Agent: Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/143.0.0.0 Safari/537.36, Type: Desktop, OS: Windows, Browser: Chrome, Model: Unknown', '{\"customer\":\"kulo\",\"hotel\":\"reddoors\",\"date\":\"2026-01-09\",\"nights\":\"7\"}', '2026-01-05 05:58:36'),
(138, '15', 'bookings', 'GET', '::1', 'Agent: Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/143.0.0.0 Safari/537.36, Type: Desktop, OS: Windows, Browser: Chrome, Model: Unknown', NULL, '2026-01-05 05:58:36'),
(139, '15', 'bookings', 'GET', '::1', 'Agent: Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/143.0.0.0 Safari/537.36, Type: Desktop, OS: Windows, Browser: Chrome, Model: Unknown', NULL, '2026-01-05 05:58:43'),
(140, '15', 'bookings', 'GET', '::1', 'Agent: Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/143.0.0.0 Safari/537.36, Type: Desktop, OS: Windows, Browser: Chrome, Model: Unknown', NULL, '2026-01-05 05:58:47'),
(141, '15', 'bookings', 'GET', '::1', 'Agent: Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/143.0.0.0 Safari/537.36, Type: Desktop, OS: Windows, Browser: Chrome, Model: Unknown', NULL, '2026-01-05 05:58:48'),
(142, '15', 'bookings', 'GET', '::1', 'Agent: Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/143.0.0.0 Safari/537.36, Type: Desktop, OS: Windows, Browser: Chrome, Model: Unknown', NULL, '2026-01-05 05:59:46'),
(143, '15', 'news', 'GET', '::1', 'Agent: Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/143.0.0.0 Safari/537.36, Type: Desktop, OS: Windows, Browser: Chrome, Model: Unknown', NULL, '2026-01-05 06:00:34'),
(144, '15', 'bookings', 'GET', '::1', 'Agent: Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/143.0.0.0 Safari/537.36, Type: Desktop, OS: Windows, Browser: Chrome, Model: Unknown', NULL, '2026-01-05 06:00:34'),
(145, '15', 'bookings', 'GET', '::1', 'Agent: Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/143.0.0.0 Safari/537.36, Type: Desktop, OS: Windows, Browser: Chrome, Model: Unknown', NULL, '2026-01-05 06:00:38'),
(146, '15', 'news', 'GET', '::1', 'Agent: Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/143.0.0.0 Safari/537.36, Type: Desktop, OS: Windows, Browser: Chrome, Model: Unknown', NULL, '2026-01-05 06:01:22'),
(147, '15', 'bookings', 'GET', '::1', 'Agent: Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/143.0.0.0 Safari/537.36, Type: Desktop, OS: Windows, Browser: Chrome, Model: Unknown', NULL, '2026-01-05 06:01:22'),
(148, '15', 'bookings', 'GET', '::1', 'Agent: Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/143.0.0.0 Safari/537.36, Type: Desktop, OS: Windows, Browser: Chrome, Model: Unknown', NULL, '2026-01-05 06:01:24'),
(149, '15', 'bookings', 'GET', '::1', 'Agent: Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/143.0.0.0 Safari/537.36, Type: Desktop, OS: Windows, Browser: Chrome, Model: Unknown', NULL, '2026-01-05 06:01:54'),
(150, '15', 'news', 'GET', '::1', 'Agent: Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/143.0.0.0 Safari/537.36, Type: Desktop, OS: Windows, Browser: Chrome, Model: Unknown', NULL, '2026-01-05 06:01:54'),
(151, '15', 'logout', 'GET', '::1', 'Agent: Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/143.0.0.0 Safari/537.36, Type: Desktop, OS: Windows, Browser: Chrome, Model: Unknown', NULL, '2026-01-05 06:02:00'),
(152, NULL, 'login', 'POST', '::1', 'Agent: Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/143.0.0.0 Safari/537.36, Type: Desktop, OS: Windows, Browser: Chrome, Model: Unknown', '{\"username\":\"kulo\",\"password\":\"***HIDDEN***\"}', '2026-01-05 06:02:12'),
(153, '15', 'bookings', 'GET', '::1', 'Agent: Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/143.0.0.0 Safari/537.36, Type: Desktop, OS: Windows, Browser: Chrome, Model: Unknown', NULL, '2026-01-05 06:02:13'),
(154, '15', 'news', 'GET', '::1', 'Agent: Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/143.0.0.0 Safari/537.36, Type: Desktop, OS: Windows, Browser: Chrome, Model: Unknown', NULL, '2026-01-05 06:02:13'),
(155, '15', 'bookings', 'GET', '::1', 'Agent: Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/143.0.0.0 Safari/537.36, Type: Desktop, OS: Windows, Browser: Chrome, Model: Unknown', NULL, '2026-01-05 06:02:24'),
(156, '15', 'news', 'GET', '::1', 'Agent: Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/143.0.0.0 Safari/537.36, Type: Desktop, OS: Windows, Browser: Chrome, Model: Unknown', NULL, '2026-01-05 06:02:24'),
(157, '15', 'bookings', 'GET', '::1', 'Agent: Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/143.0.0.0 Safari/537.36, Type: Desktop, OS: Windows, Browser: Chrome, Model: Unknown', NULL, '2026-01-05 06:02:31'),
(158, '15', 'news', 'GET', '::1', 'Agent: Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/143.0.0.0 Safari/537.36, Type: Desktop, OS: Windows, Browser: Chrome, Model: Unknown', NULL, '2026-01-05 06:02:31'),
(159, '15', 'bookings', 'GET', '::1', 'Agent: Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/143.0.0.0 Safari/537.36, Type: Desktop, OS: Windows, Browser: Chrome, Model: Unknown', NULL, '2026-01-05 06:02:38'),
(160, '15', 'news', 'GET', '::1', 'Agent: Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/143.0.0.0 Safari/537.36, Type: Desktop, OS: Windows, Browser: Chrome, Model: Unknown', NULL, '2026-01-05 06:02:38'),
(161, '15', 'bookings', 'GET', '::1', 'Agent: Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/143.0.0.0 Safari/537.36, Type: Desktop, OS: Windows, Browser: Chrome, Model: Unknown', NULL, '2026-01-05 06:02:46'),
(162, '15', 'news', 'GET', '::1', 'Agent: Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/143.0.0.0 Safari/537.36, Type: Desktop, OS: Windows, Browser: Chrome, Model: Unknown', NULL, '2026-01-05 06:02:46'),
(163, '15', 'bookings', 'GET', '::1', 'Agent: Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/143.0.0.0 Safari/537.36, Type: Desktop, OS: Windows, Browser: Chrome, Model: Unknown', NULL, '2026-01-05 06:02:52'),
(164, '15', 'news', 'GET', '::1', 'Agent: Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/143.0.0.0 Safari/537.36, Type: Desktop, OS: Windows, Browser: Chrome, Model: Unknown', NULL, '2026-01-05 06:02:52'),
(165, '15', 'bookings', 'GET', '::1', 'Agent: Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/143.0.0.0 Safari/537.36, Type: Desktop, OS: Windows, Browser: Chrome, Model: Unknown', NULL, '2026-01-05 06:02:58'),
(166, '15', 'news', 'GET', '::1', 'Agent: Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/143.0.0.0 Safari/537.36, Type: Desktop, OS: Windows, Browser: Chrome, Model: Unknown', NULL, '2026-01-05 06:02:58'),
(167, '15', 'bookings', 'GET', '::1', 'Agent: Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/143.0.0.0 Safari/537.36, Type: Desktop, OS: Windows, Browser: Chrome, Model: Unknown', NULL, '2026-01-05 06:20:40'),
(168, '15', 'bookings', 'POST', '::1', 'Agent: Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/143.0.0.0 Safari/537.36, Type: Desktop, OS: Windows, Browser: Chrome, Model: Unknown', '{\"customer\":\"kulo\",\"hotel\":\"Oyo\",\"date\":\"2026-01-01\",\"nights\":\"7\"}', '2026-01-05 06:21:11'),
(169, '15', 'bookings', 'GET', '::1', 'Agent: Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/143.0.0.0 Safari/537.36, Type: Desktop, OS: Windows, Browser: Chrome, Model: Unknown', NULL, '2026-01-05 06:21:11'),
(170, '15', 'logout', 'GET', '::1', 'Agent: Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/143.0.0.0 Safari/537.36, Type: Desktop, OS: Windows, Browser: Chrome, Model: Unknown', NULL, '2026-01-05 06:21:29'),
(171, NULL, 'login', 'POST', '::1', 'Agent: Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/143.0.0.0 Safari/537.36, Type: Desktop, OS: Windows, Browser: Chrome, Model: Unknown', '{\"username\":\"admin\",\"password\":\"***HIDDEN***\"}', '2026-01-05 06:21:41'),
(172, '14', 'bookings', 'GET', '::1', 'Agent: Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/143.0.0.0 Safari/537.36, Type: Desktop, OS: Windows, Browser: Chrome, Model: Unknown', NULL, '2026-01-05 06:21:42'),
(173, '14', 'news', 'GET', '::1', 'Agent: Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/143.0.0.0 Safari/537.36, Type: Desktop, OS: Windows, Browser: Chrome, Model: Unknown', NULL, '2026-01-05 06:21:42'),
(174, '14', 'bookings', 'GET', '::1', 'Agent: Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/143.0.0.0 Safari/537.36, Type: Desktop, OS: Windows, Browser: Chrome, Model: Unknown', NULL, '2026-01-05 06:21:45'),
(175, '14', 'bookings', 'GET', '::1', 'Agent: Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/143.0.0.0 Safari/537.36, Type: Desktop, OS: Windows, Browser: Chrome, Model: Unknown', NULL, '2026-01-05 06:21:51'),
(176, '14', 'bookings/14', 'PUT', '::1', 'Agent: Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/143.0.0.0 Safari/537.36, Type: Desktop, OS: Windows, Browser: Chrome, Model: Unknown', '{\"customer\":\"kulo\",\"hotel\":\"Oyo\",\"date\":\"2026-01-01\",\"nights\":\"23\"}', '2026-01-05 06:21:57'),
(177, '14', 'bookings', 'GET', '::1', 'Agent: Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/143.0.0.0 Safari/537.36, Type: Desktop, OS: Windows, Browser: Chrome, Model: Unknown', NULL, '2026-01-05 06:21:57'),
(178, '14', 'bookings', 'GET', '::1', 'Agent: Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/143.0.0.0 Safari/537.36, Type: Desktop, OS: Windows, Browser: Chrome, Model: Unknown', NULL, '2026-01-05 06:23:18'),
(179, '14', 'bookings', 'POST', '::1', 'Agent: Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/143.0.0.0 Safari/537.36, Type: Desktop, OS: Windows, Browser: Chrome, Model: Unknown', '{\"customer\":\"Kenyong\",\"hotel\":\"Oyo\",\"date\":\"2026-01-03\",\"nights\":\"2\"}', '2026-01-05 06:23:48'),
(180, '14', 'bookings', 'GET', '::1', 'Agent: Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/143.0.0.0 Safari/537.36, Type: Desktop, OS: Windows, Browser: Chrome, Model: Unknown', NULL, '2026-01-05 06:23:48'),
(181, '14', 'bookings', 'POST', '::1', 'Agent: Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/143.0.0.0 Safari/537.36, Type: Desktop, OS: Windows, Browser: Chrome, Model: Unknown', '{\"customer\":\"dhil\",\"hotel\":\"reddoors\",\"date\":\"2026-01-03\",\"nights\":\"4\"}', '2026-01-05 06:23:59'),
(182, '14', 'bookings', 'GET', '::1', 'Agent: Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/143.0.0.0 Safari/537.36, Type: Desktop, OS: Windows, Browser: Chrome, Model: Unknown', NULL, '2026-01-05 06:23:59'),
(183, '14', 'bookings', 'POST', '::1', 'Agent: Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/143.0.0.0 Safari/537.36, Type: Desktop, OS: Windows, Browser: Chrome, Model: Unknown', '{\"customer\":\"Zaki\",\"hotel\":\"reddoors\",\"date\":\"2026-01-09\",\"nights\":\"33\"}', '2026-01-05 06:24:09'),
(184, '14', 'bookings', 'GET', '::1', 'Agent: Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/143.0.0.0 Safari/537.36, Type: Desktop, OS: Windows, Browser: Chrome, Model: Unknown', NULL, '2026-01-05 06:24:09');

-- --------------------------------------------------------

--
-- Table structure for table `bookings`
--

CREATE TABLE `bookings` (
  `id` int NOT NULL,
  `customer` varchar(255) NOT NULL,
  `hotel` varchar(255) NOT NULL,
  `date` date NOT NULL,
  `nights` int NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

--
-- Dumping data for table `bookings`
--

INSERT INTO `bookings` (`id`, `customer`, `hotel`, `date`, `nights`) VALUES
(4, 'kenyong', 'Hotel Aston', '2025-10-20', 9),
(6, 'Jumaidi', 'Hotel Aston', '2025-10-20', 9),
(8, 'Zaki', 'Oyo', '2025-11-07', 5),
(11, 'Carl Jhonson', 'Los Santos', '2025-12-18', 10),
(12, 'anas', 'Pintu Biru', '2025-12-01', 1),
(13, 'kulo', 'reddoors', '2026-01-09', 7),
(14, 'kulo', 'Oyo', '2026-01-01', 23),
(15, 'Kenyong', 'Oyo', '2026-01-03', 2),
(16, 'dhil', 'reddoors', '2026-01-03', 4),
(17, 'Zaki', 'reddoors', '2026-01-09', 33);

-- --------------------------------------------------------

--
-- Table structure for table `cache`
--

CREATE TABLE `cache` (
  `key` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `value` mediumtext COLLATE utf8mb4_unicode_ci NOT NULL,
  `expiration` int NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `cache_locks`
--

CREATE TABLE `cache_locks` (
  `key` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `owner` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `expiration` int NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `failed_jobs`
--

CREATE TABLE `failed_jobs` (
  `id` bigint UNSIGNED NOT NULL,
  `uuid` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `connection` text COLLATE utf8mb4_unicode_ci NOT NULL,
  `queue` text COLLATE utf8mb4_unicode_ci NOT NULL,
  `payload` longtext COLLATE utf8mb4_unicode_ci NOT NULL,
  `exception` longtext COLLATE utf8mb4_unicode_ci NOT NULL,
  `failed_at` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `jobs`
--

CREATE TABLE `jobs` (
  `id` bigint UNSIGNED NOT NULL,
  `queue` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `payload` longtext COLLATE utf8mb4_unicode_ci NOT NULL,
  `attempts` tinyint UNSIGNED NOT NULL,
  `reserved_at` int UNSIGNED DEFAULT NULL,
  `available_at` int UNSIGNED NOT NULL,
  `created_at` int UNSIGNED NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `job_batches`
--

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
  `finished_at` int DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `migrations`
--

CREATE TABLE `migrations` (
  `id` int UNSIGNED NOT NULL,
  `migration` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `batch` int NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `migrations`
--

INSERT INTO `migrations` (`id`, `migration`, `batch`) VALUES
(1, '0001_01_01_000001_create_cache_table', 1),
(2, '0001_01_01_000002_create_jobs_table', 1),
(3, '2026_01_04_122550_create_personal_access_tokens_table', 1),
(4, '2026_01_04_134222_create_sessions_table', 2);

-- --------------------------------------------------------

--
-- Table structure for table `personal_access_tokens`
--

CREATE TABLE `personal_access_tokens` (
  `id` bigint UNSIGNED NOT NULL,
  `tokenable_type` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `tokenable_id` bigint UNSIGNED NOT NULL,
  `name` text COLLATE utf8mb4_unicode_ci NOT NULL,
  `token` varchar(64) COLLATE utf8mb4_unicode_ci NOT NULL,
  `abilities` text COLLATE utf8mb4_unicode_ci,
  `last_used_at` timestamp NULL DEFAULT NULL,
  `expires_at` timestamp NULL DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `sessions`
--

CREATE TABLE `sessions` (
  `id` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `user_id` bigint UNSIGNED DEFAULT NULL,
  `ip_address` varchar(45) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `user_agent` text COLLATE utf8mb4_unicode_ci,
  `payload` longtext COLLATE utf8mb4_unicode_ci NOT NULL,
  `last_activity` int NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `sessions`
--

INSERT INTO `sessions` (`id`, `user_id`, `ip_address`, `user_agent`, `payload`, `last_activity`) VALUES
('qyOiJiZiKl8DK7dJ2AkdaAG8qbsVpBypzxNI3quG', NULL, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/151.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiNFloekxRZzNtbVdxQjJGNTVLN3J4TWVlTURCeEQ3MlpKcjhkcFB3RiI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6MjE6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMCI7czo1OiJyb3V0ZSI7Tjt9czo2OiJfZmxhc2giO2E6Mjp7czozOiJvbGQiO2E6MDp7fXM6MzoibmV3IjthOjA6e319fQ==', 1786476120);

-- --------------------------------------------------------

--
-- Table structure for table `users`
--

CREATE TABLE `users` (
  `id` int NOT NULL,
  `username` varchar(100) NOT NULL,
  `email` varchar(255) NOT NULL,
  `password` varchar(255) NOT NULL,
  `role` varchar(50) NOT NULL DEFAULT 'client',
  `api_token` varchar(255) DEFAULT NULL,
  `token_expires_at` datetime DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

--
-- Dumping data for table `users`
--

INSERT INTO `users` (`id`, `username`, `email`, `password`, `role`, `api_token`, `token_expires_at`) VALUES
(5, 'bangkev', 'bangkev21@example.com', '$2y$10$c3r2nabFXAS5BDD9TLlmyub35V.LTfUc69uHsS6q1dg8ylE4u3Pye', 'client', NULL, NULL),
(7, 'kenyong', 'kenyong@example.com', '$2y$10$JwDjj/ZtccRVIR1qeHPKYeZRRSAdDCM0kff.cRkyvEpbbtXF.pqF6', 'client', NULL, NULL),
(8, 'eve', 'eve@example.com', '$2y$10$X5Oqio6kUKYRjCvDZMQzKux3amjG5VF995oOyRy.yaQX4pTOig6UK', 'client', NULL, NULL),
(9, 'coba1', 'coba1@example.com', '$2y$10$PZSlhRGAnq2ngRu5dkdEAOtDjH7gRFL2TNvgdgXVlIBQ5uH5kKOh.', 'client', NULL, NULL),
(10, 'coba2', 'coba2@example.com', '$2y$10$xM71xDnB46ZedSgoxXac/OPef0K1EmeCkejt8.Aemc4DOXl1KCL7W', 'client', NULL, NULL),
(11, 'bedul', 'bedulid@example.com', '$2y$10$2kx3QSKznaC6E8Z0dlvxMu7U3mvcftmNoFNJ0VylgjX6wilkU6cvq', 'client', 'aec2b1c601f84cb32ede3b4429ab1b3880419b311f8897617cb18875e68a897d', '2025-12-04 09:35:43'),
(12, 'anas kawai', 'anas@example.com', '$2y$10$UIDrQX2QO6ahAjTZ.VjKK.UUInLcYZdqzXvPL/3/2S9tHo5IUUUmG', 'client', NULL, '2025-12-11 13:56:05'),
(13, 'admin2', 'admin2@example.com', '$2y$10$5ui39T5lwMXcyPNCetZKzOrg6IfvAoanPzq4f1XZOSmmiRMecLrkG', 'admin', 'd66117182c2718e8f9d5b0b75205d71e38dbc20008f4bf44dfc74659402b42c5', '2026-01-12 03:04:40'),
(14, 'admin', 'admin@example.com', '$2y$10$fVpO.oYB.HST5rPHzaGbB.aVoUKLL/yh9i7WqbvhkDcSUgQEdnNF6', 'admin', 'eaae5c71295a0d0785d00fdc94b94fd5c3fced3d3dcabd209eebd23804cde469', '2026-01-12 06:21:41'),
(15, 'kulo', 'kulo@example.com', '$2y$10$dds0BpEXg1JnfHF/jAFrlukzGVDqGE/sEtL2U6O.0EJy.QT8.ko.O', 'client', NULL, '2026-01-12 06:02:12');

--
-- Indexes for dumped tables
--

--
-- Indexes for table `api_logs`
--
ALTER TABLE `api_logs`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `bookings`
--
ALTER TABLE `bookings`
  ADD PRIMARY KEY (`id`);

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
  ADD UNIQUE KEY `username` (`username`),
  ADD UNIQUE KEY `email` (`email`);

--
-- AUTO_INCREMENT for dumped tables
--

--
-- AUTO_INCREMENT for table `api_logs`
--
ALTER TABLE `api_logs`
  MODIFY `id` int NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=185;

--
-- AUTO_INCREMENT for table `bookings`
--
ALTER TABLE `bookings`
  MODIFY `id` int NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=18;

--
-- AUTO_INCREMENT for table `failed_jobs`
--
ALTER TABLE `failed_jobs`
  MODIFY `id` bigint UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `jobs`
--
ALTER TABLE `jobs`
  MODIFY `id` bigint UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `migrations`
--
ALTER TABLE `migrations`
  MODIFY `id` int UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=5;

--
-- AUTO_INCREMENT for table `personal_access_tokens`
--
ALTER TABLE `personal_access_tokens`
  MODIFY `id` bigint UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `users`
--
ALTER TABLE `users`
  MODIFY `id` int NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=16;
COMMIT;

/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
