-- phpMyAdmin SQL Dump
-- version 5.2.2
-- https://www.phpmyadmin.net/
--
-- Host: localhost:3306
-- Generation Time: Nov 21, 2025 at 09:45 AM
-- Server version: 8.0.43-cll-lve
-- PHP Version: 8.4.14

SET SQL_MODE = "NO_AUTO_VALUE_ON_ZERO";
START TRANSACTION;
SET time_zone = "+00:00";


/*!40101 SET @OLD_CHARACTER_SET_CLIENT=@@CHARACTER_SET_CLIENT */;
/*!40101 SET @OLD_CHARACTER_SET_RESULTS=@@CHARACTER_SET_RESULTS */;
/*!40101 SET @OLD_COLLATION_CONNECTION=@@COLLATION_CONNECTION */;
/*!40101 SET NAMES utf8mb4 */;

--
-- Database: `caxis_wedding`
--

-- --------------------------------------------------------

--
-- Table structure for table `admins`
--

CREATE TABLE `admins` (
  `admin_id` bigint UNSIGNED NOT NULL,
  `role_id` bigint UNSIGNED NOT NULL,
  `name` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `mobile` varchar(15) COLLATE utf8mb4_unicode_ci NOT NULL,
  `email` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `admins`
--

INSERT INTO `admins` (`admin_id`, `role_id`, `name`, `mobile`, `email`, `created_at`, `updated_at`) VALUES
(1, 1, 'Nilesh Trivedi', '9898073312', '9898073312@wedding.admin', '2025-11-20 06:03:30', '2025-11-20 06:03:30'),
(6, 1, 'newone', '1818181818', '1818181818@wedding.admin', '2025-11-21 08:59:42', '2025-11-21 08:59:42');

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
-- Table structure for table `dress_codes`
--

CREATE TABLE `dress_codes` (
  `dc_id` bigint UNSIGNED NOT NULL,
  `admin_id` bigint UNSIGNED DEFAULT NULL,
  `name` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `dress_codes`
--

INSERT INTO `dress_codes` (`dc_id`, `admin_id`, `name`, `created_at`, `updated_at`) VALUES
(1, 1, 'Mens - Traditional - Kurta - Yellow Or Green', '2025-11-20 06:20:54', '2025-11-20 06:20:54'),
(2, 1, 'Ladies - Traditional - Sari', '2025-11-20 06:21:14', '2025-11-20 06:21:14'),
(3, 2, 'white', '2025-11-20 07:15:13', '2025-11-20 07:15:13'),
(4, 6, 'xyz', '2025-11-21 09:00:54', '2025-11-21 09:00:54');

-- --------------------------------------------------------

--
-- Table structure for table `events`
--

CREATE TABLE `events` (
  `evt_id` bigint UNSIGNED NOT NULL,
  `dc_ids` longtext CHARACTER SET utf8mb4 COLLATE utf8mb4_bin,
  `admin_id` bigint UNSIGNED DEFAULT NULL,
  `dc_id` bigint UNSIGNED DEFAULT NULL,
  `event_name` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `evt_date` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `evt_time` datetime NOT NULL,
  `evt_place` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `groom_name` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `bride_name` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `photo` longtext CHARACTER SET utf8mb4 COLLATE utf8mb4_bin,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  `evt_description` text COLLATE utf8mb4_general_ci,
  `need_ids` longtext CHARACTER SET utf8mb4 COLLATE utf8mb4_bin,
  `person_count` int DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `events`
--

INSERT INTO `events` (`evt_id`, `dc_ids`, `admin_id`, `dc_id`, `event_name`, `evt_date`, `evt_time`, `evt_place`, `groom_name`, `bride_name`, `photo`, `created_at`, `updated_at`, `evt_description`, `need_ids`, `person_count`) VALUES
(1, '[1,2]', 1, NULL, 'Mehandi', '2025-12-02', '2025-12-02 14:30:00', 'Sankalp Grace 2', 'Shrey', 'Atharv & Jayen', '[]', '2025-11-20 06:23:09', '2025-11-21 07:36:57', 'Join us for a joyful celebration where the hands and feet are adorned with beautiful henna designs, symbolizing love and prosperity.', '[1,2,3]', NULL),
(2, '[3]', 2, NULL, 'ajd', '2025-11-26', '2025-11-26 14:46:00', 'dsd', 'ad', 'ds', '[]', '2025-11-20 07:16:20', '2025-11-20 07:16:20', 'fsfs', '[4]', NULL),
(3, '[10,11]', 2, NULL, 'Shrey', '2025-11-30', '2025-11-30 15:03:00', 'ahd', 'testing groom', 'testing bride', '[\"https:\\/\\/wedding.caxis.ca\\/public\\/new\\/event_photos\\/17636312282949.jpg\"]', '2025-11-20 09:33:48', '2025-11-20 09:35:39', 'xyz', '[20,21]', 10),
(4, '[3]', 2, NULL, 'event1', '2025-11-26', '2025-11-26 15:45:00', 'ahm', 'ab', 'ab', '[\"https:\\/\\/wedding.caxis.ca\\/public\\/new\\/event_photos\\/17636336985444.jpg\"]', '2025-11-20 10:14:59', '2025-11-20 10:14:59', 'fdffdf', '[4]', 2),
(5, '[3]', 2, NULL, 'haldi', '2025-11-25', '2025-11-25 18:42:00', 'RAJKOT', 'shrey', 'niti', '[]', '2025-11-20 11:12:43', '2025-11-20 11:12:43', 'eerer', '[4]', 2),
(6, '[4]', 6, NULL, 'xyz', '2025-11-26', '2025-11-26 14:31:00', 'ahd', 'xyz', 'xyz', '[\"https:\\/\\/wedding.caxis.ca\\/public\\/new\\/event_photos\\/17637157907642.jpg\"]', '2025-11-21 09:03:10', '2025-11-21 09:03:10', 'xyz', '[10]', 2);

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
-- Table structure for table `guests`
--

CREATE TABLE `guests` (
  `guest_id` bigint UNSIGNED NOT NULL,
  `role_id` bigint UNSIGNED NOT NULL,
  `admin_id` bigint UNSIGNED DEFAULT NULL,
  `name` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `mobile` varchar(30) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `email` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `guests`
--

INSERT INTO `guests` (`guest_id`, `role_id`, `admin_id`, `name`, `mobile`, `email`, `created_at`, `updated_at`) VALUES
(1, 2, 1, 'Jaydattbhai I Trivedi', '9898618378', NULL, '2025-11-21 07:07:48', '2025-11-21 07:07:48'),
(2, 2, 1, 'Kalpnaben K Trivedi', '8980061391', NULL, '2025-11-21 07:07:48', '2025-11-21 07:07:48'),
(3, 2, 1, 'Rameshchandra M Travadi', '9726550288', NULL, '2025-11-21 07:07:48', '2025-11-21 07:07:48'),
(4, 2, 1, 'Harishkumar M Tripathi', '9909432229', NULL, '2025-11-21 07:07:48', '2025-11-21 07:07:48'),
(5, 2, 1, 'Amrishkumar B Tripathi', '9925038010', NULL, '2025-11-21 07:07:48', '2025-11-21 07:07:48'),
(6, 2, 1, 'Kalaben T Shukla', '9925028388', NULL, '2025-11-21 07:07:48', '2025-11-21 07:07:48'),
(7, 2, 1, 'Nitaben M Tripathi', '7096612928', NULL, '2025-11-21 07:07:48', '2025-11-21 07:07:48'),
(8, 2, 1, 'Balmukund Tripathi', '6355655128', NULL, '2025-11-21 07:07:48', '2025-11-21 07:07:48'),
(9, 2, 1, 'Harishkumar M Tripathi', '8141078121', NULL, '2025-11-21 07:07:48', '2025-11-21 07:07:48'),
(10, 2, 1, 'Bakulkumar J Tripathi', '9428124540', NULL, '2025-11-21 07:07:48', '2025-11-21 07:07:48'),
(11, 2, 1, 'Savitaben V Trivedi', '6474506963', NULL, '2025-11-21 07:07:48', '2025-11-21 07:07:48'),
(12, 2, 1, 'Hasumatiben B Tripathi', '9408440980', NULL, '2025-11-21 07:07:48', '2025-11-21 07:07:48'),
(13, 2, 1, 'Gopalbhai C Trivedi', '9825006198', NULL, '2025-11-21 07:07:48', '2025-11-21 07:07:48'),
(14, 2, 1, 'Jitendrabhai P Tripathi', '9879026369', NULL, '2025-11-21 07:07:48', '2025-11-21 07:07:48'),
(15, 2, 1, 'Dilipbhai P Tripathi', '8980456910', NULL, '2025-11-21 07:07:48', '2025-11-21 07:07:48'),
(16, 2, 1, 'Vijaykumar R Tripathi', '9712999445', NULL, '2025-11-21 07:07:48', '2025-11-21 07:07:48'),
(17, 2, 1, 'Manishbhai M Joshi', '9712946768', NULL, '2025-11-21 07:07:48', '2025-11-21 07:07:48'),
(18, 2, 1, 'Rajbhai N Dave', '6354167616', NULL, '2025-11-21 07:07:48', '2025-11-21 07:07:48'),
(19, 2, 1, 'Ritaben R Upadhyay', '9724706758', NULL, '2025-11-21 07:07:48', '2025-11-21 07:07:48'),
(20, 2, 1, 'Rasilaben N Vyas', '9099807113', NULL, '2025-11-21 07:07:48', '2025-11-21 07:07:48'),
(21, 2, 1, 'Sudhaben Pandya', '8485990624', NULL, '2025-11-21 07:07:48', '2025-11-21 07:07:48'),
(22, 2, 1, 'Rameshbhai C Pandya', '7096185467', NULL, '2025-11-21 07:07:48', '2025-11-21 07:07:48'),
(23, 2, 1, 'Pravinkumar T Bhatt', '9409427766', NULL, '2025-11-21 07:07:48', '2025-11-21 07:07:48'),
(24, 2, 1, 'Dilipbhai P Tripathi', '7046088837', NULL, '2025-11-21 07:07:48', '2025-11-21 07:07:48'),
(25, 2, 1, 'Dipakkumar D Trivedi', '9712971533', NULL, '2025-11-21 07:07:48', '2025-11-21 07:07:48'),
(26, 2, 1, 'Urmilaben U Trivedi', '9725066592', NULL, '2025-11-21 07:07:48', '2025-11-21 07:07:48'),
(27, 2, 1, 'Satishkumar J Tripathi', '7600280080', NULL, '2025-11-21 07:07:48', '2025-11-21 07:07:48'),
(28, 2, 1, 'Geetaben D Dave', '9724708156', NULL, '2025-11-21 07:07:48', '2025-11-21 07:07:48'),
(29, 2, 1, 'Kokilaben R Pandya', '9408624295', NULL, '2025-11-21 07:07:48', '2025-11-21 07:07:48'),
(30, 2, 1, 'Mehulbhai N Raval', '9898016210', NULL, '2025-11-21 07:07:48', '2025-11-21 07:07:48'),
(31, 2, 1, 'Narendraprasad D Upadhyay', '9824006389', NULL, '2025-11-21 07:07:48', '2025-11-21 07:07:48'),
(32, 2, 1, 'Yogeshbhai S Tripathi', '9428731778', NULL, '2025-11-21 07:07:48', '2025-11-21 07:07:48'),
(33, 2, 1, 'Jyotsnaben R Patel', '9924657005', NULL, '2025-11-21 07:07:48', '2025-11-21 07:07:48'),
(34, 2, 1, 'Harshaben H Tripahi', '9106291272', NULL, '2025-11-21 07:07:48', '2025-11-21 07:07:48'),
(35, 2, 1, 'Sunilaben B Tripathi', '9924445871', NULL, '2025-11-21 07:07:48', '2025-11-21 07:07:48'),
(36, 2, 1, 'Pankajbhai Jagad', '9328249602', NULL, '2025-11-21 07:07:48', '2025-11-21 07:07:48'),
(37, 2, 1, 'Kavitaben Paregi', '9726629192', NULL, '2025-11-21 07:07:48', '2025-11-21 07:07:48'),
(38, 2, 1, 'Kaushikbhai Pandya', '9998996303', NULL, '2025-11-21 07:07:48', '2025-11-21 07:07:48'),
(39, 2, 1, 'Subodhkumar J Tripathi', '9825005183', NULL, '2025-11-21 07:07:48', '2025-11-21 07:07:48'),
(40, 2, 1, 'Mukeshkumar P Tripathi', '14168979716', NULL, '2025-11-21 07:07:48', '2025-11-21 07:07:48'),
(41, 2, 1, 'Chandrakantbhai R Tripathi', '9426577199', NULL, '2025-11-21 07:07:48', '2025-11-21 07:07:48'),
(42, 2, 1, 'Jaydevbhai R Tripathi', '9426056789', NULL, '2025-11-21 07:07:48', '2025-11-21 07:07:48'),
(43, 2, 1, 'Nahushbhai R Tripathi', '9825354157', NULL, '2025-11-21 07:07:48', '2025-11-21 07:07:48'),
(44, 2, 1, 'Girishbhai Trivedi', '9909174775', NULL, '2025-11-21 07:07:48', '2025-11-21 07:07:48'),
(45, 2, 1, 'Kanaiyalal K Tripathi', '9909661185', NULL, '2025-11-21 07:07:48', '2025-11-21 07:07:48'),
(46, 2, 1, 'Atulkumar J Trivedi', '9724651929', NULL, '2025-11-21 07:07:48', '2025-11-21 07:07:48'),
(47, 2, 1, 'Mukeshkumar J Trivedi', '9825689029', NULL, '2025-11-21 07:07:48', '2025-11-21 07:07:48'),
(48, 2, 1, 'Bindeshkumar N Tripathi', '9825577144', NULL, '2025-11-21 07:07:48', '2025-11-21 07:07:48'),
(49, 2, 1, 'Lalji Maharaj', '9825626418', NULL, '2025-11-21 07:07:48', '2025-11-21 07:07:48'),
(50, 2, 1, 'Gautambhai R Tripathi', '9825311755', NULL, '2025-11-21 07:07:48', '2025-11-21 07:07:48'),
(51, 2, 1, 'Girishkumar R Tripathi', '9375925237', NULL, '2025-11-21 07:07:48', '2025-11-21 07:07:48'),
(52, 2, 1, 'Rakeshbhai B Tripathi', '9978923366', NULL, '2025-11-21 07:07:48', '2025-11-21 07:07:48'),
(53, 2, 1, 'Harshadray K Tripathi', '9428422426', NULL, '2025-11-21 07:07:48', '2025-11-21 07:07:48'),
(54, 2, 1, 'Bakulray K Tripathi', '9638052008', NULL, '2025-11-21 07:07:48', '2025-11-21 07:07:48'),
(55, 2, 1, 'Anilray K Tripathi', '9409277196', NULL, '2025-11-21 07:07:48', '2025-11-21 07:07:48'),
(56, 2, 1, 'Pankajray K Tripathi', '9376849970', NULL, '2025-11-21 07:07:48', '2025-11-21 07:07:48'),
(57, 2, 1, 'Kamalray S Tripathi', '9016762369', NULL, '2025-11-21 07:07:48', '2025-11-21 07:07:48'),
(58, 2, 1, 'Savitaben K Shukla', '9998335147', NULL, '2025-11-21 07:07:48', '2025-11-21 07:07:48'),
(59, 2, 1, 'Bhaveshbhai V Shukla', '9879120374', NULL, '2025-11-21 07:07:48', '2025-11-21 07:07:48'),
(60, 2, 1, 'Ramilaben V Tripathi', '7041181110', NULL, '2025-11-21 07:07:48', '2025-11-21 07:07:48'),
(61, 2, 1, 'Jashwantlal R Tripathi', '9825490672', NULL, '2025-11-21 07:07:48', '2025-11-21 07:07:48'),
(62, 2, 1, 'Jitendraprasad A Jani', '8849213523', NULL, '2025-11-21 07:07:48', '2025-11-21 07:07:48'),
(63, 2, 1, 'Hashmukhkumar D Pandya', '9913582946', NULL, '2025-11-21 07:07:48', '2025-11-21 07:07:48'),
(64, 2, 1, 'Narendrabhai R Tripathi', '9998166666', NULL, '2025-11-21 07:07:48', '2025-11-21 07:07:48'),
(65, 2, 1, 'Kamleshbhai R Tripathi', '9824010099', NULL, '2025-11-21 07:07:48', '2025-11-21 07:07:48'),
(66, 2, 1, 'Geetaben G Rana', '9898980235', NULL, '2025-11-21 07:07:48', '2025-11-21 07:07:48'),
(67, 2, 1, 'Dharmeshbhai J Bhatt', '9725720024', NULL, '2025-11-21 07:07:48', '2025-11-21 07:07:48'),
(68, 2, 1, 'Amitbhai H Soni', '9825547518', NULL, '2025-11-21 07:07:48', '2025-11-21 07:07:48'),
(69, 2, 1, 'Sunilbhai (Lalanmama)', '9898225337', NULL, '2025-11-21 07:07:48', '2025-11-21 07:07:48'),
(70, 2, 1, 'Dipakbhai R Tripathi', '9825484016', NULL, '2025-11-21 07:07:48', '2025-11-21 07:07:48'),
(71, 2, 1, 'Rajubhai Shah', '9825527739', NULL, '2025-11-21 07:07:48', '2025-11-21 07:07:48'),
(72, 2, 1, 'Shreyas Gandhi', '8511158541', NULL, '2025-11-21 07:07:48', '2025-11-21 07:07:48'),
(73, 2, 1, 'Sudhir Naik', '9825721348', NULL, '2025-11-21 07:07:48', '2025-11-21 07:07:48'),
(74, 2, 1, 'Wilson J K', '9892971644', NULL, '2025-11-21 07:07:48', '2025-11-21 07:07:48'),
(75, 2, 1, 'Aditya Gadhvi / Parthbhai', '7984154747', NULL, '2025-11-21 07:07:48', '2025-11-21 07:07:48'),
(76, 2, 1, 'Muktakbhai Kapadia', '9974449436', NULL, '2025-11-21 07:07:48', '2025-11-21 07:07:48'),
(77, 2, 1, 'Rakesh Maradia', '9825600032', NULL, '2025-11-21 07:07:48', '2025-11-21 07:07:48'),
(78, 2, 1, 'Rameshbhai Modi', '9825485870', NULL, '2025-11-21 07:07:48', '2025-11-21 07:07:48'),
(79, 2, 1, 'Yogeshbhai Shah', '9920926466', NULL, '2025-11-21 07:07:48', '2025-11-21 07:07:48'),
(80, 2, 1, 'Jaydevbhai Kanchola / Raghuveerbhai Kanchola', '9825014818', NULL, '2025-11-21 07:07:48', '2025-11-21 07:07:48'),
(81, 2, 1, 'Sameer Chaudhary', '9377471779', NULL, '2025-11-21 07:07:48', '2025-11-21 07:07:48'),
(82, 2, 1, 'Rameshbhai A Desai', '9824002233', NULL, '2025-11-21 07:07:48', '2025-11-21 07:07:48'),
(83, 2, 1, 'Ashishkumar Sheth', '9825000745', NULL, '2025-11-21 07:07:48', '2025-11-21 07:07:48'),
(84, 2, 1, 'Yogeshkumar Bhatt', '9898776268', NULL, '2025-11-21 07:07:48', '2025-11-21 07:07:48'),
(85, 2, 1, 'Hiteshkumar Patel', '9824494222', NULL, '2025-11-21 07:07:48', '2025-11-21 07:07:48'),
(86, 2, 1, 'Dhruvi Pandya', '9588670062', NULL, '2025-11-21 07:07:48', '2025-11-21 07:07:48'),
(87, 2, 1, 'Nency Patel', '9313487467', NULL, '2025-11-21 07:07:48', '2025-11-21 07:07:48'),
(88, 2, 1, 'Riddhi Vyas', '8401184615', NULL, '2025-11-21 07:07:48', '2025-11-21 07:07:48'),
(89, 2, 1, 'Pragnaben H Trivedi', '9898073312', NULL, '2025-11-21 07:25:13', '2025-11-21 07:25:13'),
(90, 2, 1, 'Harsidaben M Tripathi', '9429354843', NULL, '2025-11-21 07:25:13', '2025-11-21 07:25:13'),
(91, 2, 1, 'Krishnakantbhai S Tripathi', '', NULL, '2025-11-21 07:25:13', '2025-11-21 07:25:13'),
(92, 2, 1, 'Alpeshbhai B Trivedi (Swadha)', '8320359488', NULL, '2025-11-21 07:25:13', '2025-11-21 07:25:13'),
(93, 2, 1, 'Kokilaben J Dave', '8466026260', NULL, '2025-11-21 07:25:13', '2025-11-21 07:25:13'),
(94, 2, 1, 'Ashishbhai J Pandya', '9824666013', NULL, '2025-11-21 07:25:13', '2025-11-21 07:25:13'),
(95, 2, 1, 'Jigneshbhai M Tripathi', '9724348374', NULL, '2025-11-21 07:25:13', '2025-11-21 07:25:13'),
(96, 2, 1, 'Mukeshkumar P Tripathi', '+14168979716', NULL, '2025-11-21 07:25:13', '2025-11-21 07:25:13'),
(97, 2, 6, 'Kalpen1', '+91 982  444  4444 51', NULL, '2025-11-21 09:01:34', '2025-11-21 09:01:34'),
(98, 2, 6, 'Durgesh1', '+1 4155552673', NULL, '2025-11-21 09:01:34', '2025-11-21 09:01:34'),
(99, 2, 6, 'Parth1', '+6 3055554423', NULL, '2025-11-21 09:01:34', '2025-11-21 09:01:34'),
(100, 2, 6, 'Vijay1', '+1 6465559936', NULL, '2025-11-21 09:01:34', '2025-11-21 09:01:34');

-- --------------------------------------------------------

--
-- Table structure for table `guest_counts`
--

CREATE TABLE `guest_counts` (
  `gc_id` bigint UNSIGNED NOT NULL,
  `admin_id` bigint UNSIGNED DEFAULT NULL,
  `count` int NOT NULL,
  `max_limit` int NOT NULL DEFAULT '1',
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `guest_counts`
--

INSERT INTO `guest_counts` (`gc_id`, `admin_id`, `count`, `max_limit`, `created_at`, `updated_at`) VALUES
(1, 1, 2, 3, '2025-11-20 08:35:40', '2025-11-20 08:35:40'),
(2, 1, 3, 5, '2025-11-20 08:46:01', '2025-11-20 08:46:01');

-- --------------------------------------------------------

--
-- Table structure for table `invites`
--

CREATE TABLE `invites` (
  `inv_id` bigint UNSIGNED NOT NULL,
  `admin_id` bigint UNSIGNED DEFAULT NULL,
  `guest_id` bigint UNSIGNED NOT NULL,
  `evt_id` bigint UNSIGNED NOT NULL,
  `need` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `status` tinyint NOT NULL DEFAULT '0' COMMENT '0 = pending, 1 = yes, 2 = no',
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `invites`
--

INSERT INTO `invites` (`inv_id`, `admin_id`, `guest_id`, `evt_id`, `need`, `status`, `created_at`, `updated_at`) VALUES
(1, 2, 2, 2, '[\"jain food\",\"Guests: 3 people\"]', 1, '2025-11-20 07:16:22', '2025-11-20 09:01:39'),
(2, 2, 1, 3, '[\"Special Request: xyz\",\"Guests: 5 people\"]', 1, '2025-11-20 09:33:50', '2025-11-20 10:02:04'),
(3, 2, 2, 3, '[]', 1, '2025-11-20 09:35:41', '2025-11-20 09:35:41'),
(4, 2, 1, 4, '[\"jain food\",\"Guests: 1 people\"]', 1, '2025-11-20 10:15:00', '2025-11-20 10:16:18'),
(5, 2, 1, 5, '[]', 0, '2025-11-20 11:12:45', '2025-11-20 11:13:03'),
(6, 1, 1, 1, '[]', 1, '2025-11-21 07:12:37', '2025-11-21 07:12:37'),
(7, 1, 6, 1, '[]', 1, '2025-11-21 07:12:37', '2025-11-21 07:12:37'),
(8, 1, 7, 1, '[]', 1, '2025-11-21 07:12:38', '2025-11-21 07:12:38'),
(9, 1, 10, 1, '[]', 1, '2025-11-21 07:12:39', '2025-11-21 07:12:39'),
(10, 1, 5, 1, '[]', 1, '2025-11-21 07:12:39', '2025-11-21 07:12:39'),
(11, 1, 3, 1, '[]', 1, '2025-11-21 07:12:40', '2025-11-21 07:12:40'),
(12, 1, 18, 1, '[]', 1, '2025-11-21 07:12:40', '2025-11-21 07:12:40'),
(13, 1, 4, 1, '[]', 1, '2025-11-21 07:12:40', '2025-11-21 07:12:40'),
(14, 1, 24, 1, '[]', 1, '2025-11-21 07:12:40', '2025-11-21 07:12:40'),
(15, 1, 11, 1, '[]', 1, '2025-11-21 07:12:41', '2025-11-21 07:12:41'),
(16, 1, 9, 1, '[]', 1, '2025-11-21 07:12:41', '2025-11-21 07:12:41'),
(17, 1, 17, 1, '[]', 1, '2025-11-21 07:12:42', '2025-11-21 07:12:42'),
(18, 1, 12, 1, '[]', 1, '2025-11-21 07:12:42', '2025-11-21 07:12:42'),
(19, 1, 8, 1, '[]', 1, '2025-11-21 07:12:43', '2025-11-21 07:12:43'),
(20, 1, 16, 1, '[]', 1, '2025-11-21 07:12:43', '2025-11-21 07:12:43'),
(21, 1, 90, 1, '[]', 1, '2025-11-21 07:26:45', '2025-11-21 07:26:45'),
(22, 1, 95, 1, '[]', 1, '2025-11-21 07:27:45', '2025-11-21 07:27:45'),
(23, 1, 94, 1, '[]', 1, '2025-11-21 07:31:01', '2025-11-21 07:31:01'),
(24, 1, 93, 1, '[]', 1, '2025-11-21 07:31:01', '2025-11-21 07:31:01'),
(25, 1, 92, 1, '[]', 1, '2025-11-21 07:31:01', '2025-11-21 07:31:01'),
(26, 6, 97, 6, '[]', 1, '2025-11-21 09:03:11', '2025-11-21 09:03:11');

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
(1, '0001_01_01_000000_create_users_table', 1),
(2, '0001_01_01_000001_create_cache_table', 1),
(3, '0001_01_01_000002_create_jobs_table', 1),
(4, '2025_11_10_091014_create_roles_table', 1),
(5, '2025_11_10_091850_create_personal_access_tokens_table', 2),
(6, '2025_11_10_092354_create_guests_table', 3),
(7, '2025_11_10_092443_create_guests_table', 4),
(8, '2025_11_10_102259_create_guests_table', 5),
(9, '2025_11_10_102712_create_guests_table', 6),
(10, '2025_11_10_104046_create_admins_table', 7),
(11, '2025_11_10_112836_create_events_table', 8),
(12, '2025_11_10_113930_create_invites_table', 9),
(13, '2025_11_11_091747_add_event_name_to_events_table', 10),
(14, '2025_11_11_123551_create_needs_table', 11),
(15, '2025_11_12_044427_create_statuses_table', 11),
(16, '2025_11_12_093130_create_guest_counts_table', 12),
(17, '2025_11_14_060231_add_fields_to_events_table', 13),
(18, '2025_11_15_072104_add_description_to_events_table', 14),
(19, '2025_11_15_072640_remove_evt_dresscode_from_events_table', 14),
(20, '2025_11_15_073801_create_dress_codes_table', 14),
(21, '2025_11_15_113739_add_dc_id_to_events_table', 15),
(22, '2025_11_17_121954_add_admin_id_to_guests_table', 16),
(23, '2025_11_17_123804_add_admin_id_to_events_table', 16),
(24, '2025_11_18_044148_add_admin_id_to_invites_table', 16),
(25, '2025_11_18_051935_add_admin_id_to_needs_table', 16),
(26, '2025_11_18_055319_add_admin_id_to_dress_codes_table', 16),
(27, '2025_11_18_060530_add_admin_id_to_guest_counts_table', 16),
(28, '2025_11_18_062457_add_admin_id_to_statuses_table', 16),
(29, '2025_11_19_075718_add_dc_ids_to_events_table', 17),
(30, '2025_11_19_092821_add_need_ids_to_events', 17),
(31, '2025_11_20_064943_modify_email_nullable_in_guests', 18),
(32, '2025_11_20_072547_add_max_limit_to_guest_counts', 18),
(33, '2025_11_20_090748_add_person_name_to_events_table', 19),
(34, '2025_11_20_091450_rename_person_name_to_person_count_in_events_table', 19);

-- --------------------------------------------------------

--
-- Table structure for table `needs`
--

CREATE TABLE `needs` (
  `need_id` bigint UNSIGNED NOT NULL,
  `admin_id` bigint UNSIGNED DEFAULT NULL,
  `need_name` longtext CHARACTER SET utf8mb4 COLLATE utf8mb4_bin NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `needs`
--

INSERT INTO `needs` (`need_id`, `admin_id`, `need_name`, `created_at`, `updated_at`) VALUES
(1, 1, '[\"Infant Care Room\"]', '2025-11-20 06:21:40', '2025-11-20 06:21:40'),
(2, 1, '[\"Food Dietary - Jain\"]', '2025-11-20 06:22:03', '2025-11-20 06:22:03'),
(3, 1, '[\"Food - Farali\"]', '2025-11-20 06:22:19', '2025-11-20 06:22:19'),
(4, 2, '[\"jain food\"]', '2025-11-20 07:15:35', '2025-11-20 07:15:35'),
(5, 1, '[\"Valet Service\"]', '2025-11-20 09:52:14', '2025-11-20 09:52:14'),
(6, 1, '[\"Large Vehicle Parking\"]', '2025-11-20 09:52:32', '2025-11-20 09:52:32'),
(7, 1, '[\"Route Guidance\"]', '2025-11-20 09:52:43', '2025-11-20 09:52:43'),
(8, 1, '[\"Pickup and Drop\"]', '2025-11-20 09:52:56', '2025-11-20 09:52:56'),
(9, 1, '[\"Hotel Stay\"]', '2025-11-20 09:53:07', '2025-11-20 09:53:07'),
(10, 6, '[\"xyz\"]', '2025-11-21 09:00:46', '2025-11-21 09:00:46');

-- --------------------------------------------------------

--
-- Table structure for table `password_reset_tokens`
--

CREATE TABLE `password_reset_tokens` (
  `email` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `token` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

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
-- Table structure for table `roles`
--

CREATE TABLE `roles` (
  `role_id` bigint UNSIGNED NOT NULL,
  `name` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `roles`
--

INSERT INTO `roles` (`role_id`, `name`, `created_at`, `updated_at`) VALUES
(1, 'Admin', '2025-11-10 03:41:38', '2025-11-10 03:41:38'),
(2, 'Guest', '2025-11-10 03:41:38', '2025-11-10 03:41:38');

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
('6iwpkyQSb5EZkwwzV8lpKqjBdSkwn22ZRsxhXNsS', NULL, '148.113.152.91', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64; rv:143.0) Gecko/20100101 Firefox/143.0', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiMjZFcmtaVDVob2szdFFlNUdZZ1lMYXBrUE9UakNGZUVlbnJETXpmcSI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6MzE6Imh0dHBzOi8vd2VkZGluZy5jYXhpcy5jYS9wdWJsaWMiO3M6NToicm91dGUiO047fXM6NjoiX2ZsYXNoIjthOjI6e3M6Mzoib2xkIjthOjA6e31zOjM6Im5ldyI7YTowOnt9fX0=', 1763630372),
('ugpw0EehDIUk3mP8WcrawGipenSeqiH4BVw1o0up', NULL, '31.6.10.126', 'Mozilla/5.0 (Linux; Android 10; K) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/142.0.0.0 Mobile Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiVXFRR1U4ZXR2YVI1MFdWVmtUY0xCbFZKODZwOXBUQ1pkWTFkMW1UVSI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6MzE6Imh0dHBzOi8vd2VkZGluZy5jYXhpcy5jYS9wdWJsaWMiO3M6NToicm91dGUiO047fXM6NjoiX2ZsYXNoIjthOjI6e3M6Mzoib2xkIjthOjA6e31zOjM6Im5ldyI7YTowOnt9fX0=', 1763630370),
('xYOmOG2pFQPLtuw6aG7ViYJDsgC9u76fEoFSYv9e', NULL, '206.174.162.8', 'Mozilla/5.0 (Macintosh; Intel Mac OS X 10_15_7) AppleWebKit/605.1.15 (KHTML, like Gecko) Version/18.4 Safari/605.1.15', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoibHd3V2dmWmJ1ZFhMMzFvVnd3ZEdPSzNNaXZMZ1hqUlNNNVhNTmltVCI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6MzE6Imh0dHBzOi8vd2VkZGluZy5jYXhpcy5jYS9wdWJsaWMiO3M6NToicm91dGUiO047fXM6NjoiX2ZsYXNoIjthOjI6e3M6Mzoib2xkIjthOjA6e31zOjM6Im5ldyI7YTowOnt9fX0=', 1763630371);

-- --------------------------------------------------------

--
-- Table structure for table `statuses`
--

CREATE TABLE `statuses` (
  `stus_id` bigint UNSIGNED NOT NULL,
  `admin_id` bigint UNSIGNED DEFAULT NULL,
  `status` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `users`
--

CREATE TABLE `users` (
  `id` bigint UNSIGNED NOT NULL,
  `name` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `email` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `email_verified_at` timestamp NULL DEFAULT NULL,
  `password` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `remember_token` varchar(100) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Indexes for dumped tables
--

--
-- Indexes for table `admins`
--
ALTER TABLE `admins`
  ADD PRIMARY KEY (`admin_id`),
  ADD UNIQUE KEY `admins_mobile_unique` (`mobile`),
  ADD UNIQUE KEY `admins_email_unique` (`email`),
  ADD KEY `admins_role_id_foreign` (`role_id`);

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
-- Indexes for table `dress_codes`
--
ALTER TABLE `dress_codes`
  ADD PRIMARY KEY (`dc_id`),
  ADD KEY `dress_codes_admin_id_foreign` (`admin_id`);

--
-- Indexes for table `events`
--
ALTER TABLE `events`
  ADD PRIMARY KEY (`evt_id`),
  ADD KEY `events_dc_id_foreign` (`dc_id`),
  ADD KEY `events_admin_id_foreign` (`admin_id`);

--
-- Indexes for table `failed_jobs`
--
ALTER TABLE `failed_jobs`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `failed_jobs_uuid_unique` (`uuid`);

--
-- Indexes for table `guests`
--
ALTER TABLE `guests`
  ADD PRIMARY KEY (`guest_id`),
  ADD UNIQUE KEY `guests_mobile_unique` (`mobile`),
  ADD UNIQUE KEY `guests_email_unique` (`email`),
  ADD KEY `guests_role_id_foreign` (`role_id`),
  ADD KEY `guests_admin_id_foreign` (`admin_id`);

--
-- Indexes for table `guest_counts`
--
ALTER TABLE `guest_counts`
  ADD PRIMARY KEY (`gc_id`),
  ADD KEY `guest_counts_admin_id_foreign` (`admin_id`);

--
-- Indexes for table `invites`
--
ALTER TABLE `invites`
  ADD PRIMARY KEY (`inv_id`),
  ADD KEY `invites_guest_id_foreign` (`guest_id`),
  ADD KEY `invites_evt_id_foreign` (`evt_id`),
  ADD KEY `invites_admin_id_foreign` (`admin_id`);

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
-- Indexes for table `needs`
--
ALTER TABLE `needs`
  ADD PRIMARY KEY (`need_id`),
  ADD KEY `needs_admin_id_foreign` (`admin_id`);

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
-- Indexes for table `roles`
--
ALTER TABLE `roles`
  ADD PRIMARY KEY (`role_id`),
  ADD UNIQUE KEY `roles_name_unique` (`name`);

--
-- Indexes for table `sessions`
--
ALTER TABLE `sessions`
  ADD PRIMARY KEY (`id`),
  ADD KEY `sessions_user_id_index` (`user_id`),
  ADD KEY `sessions_last_activity_index` (`last_activity`);

--
-- Indexes for table `statuses`
--
ALTER TABLE `statuses`
  ADD PRIMARY KEY (`stus_id`),
  ADD KEY `statuses_admin_id_foreign` (`admin_id`);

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
-- AUTO_INCREMENT for table `admins`
--
ALTER TABLE `admins`
  MODIFY `admin_id` bigint UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=7;

--
-- AUTO_INCREMENT for table `dress_codes`
--
ALTER TABLE `dress_codes`
  MODIFY `dc_id` bigint UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=5;

--
-- AUTO_INCREMENT for table `events`
--
ALTER TABLE `events`
  MODIFY `evt_id` bigint UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=7;

--
-- AUTO_INCREMENT for table `failed_jobs`
--
ALTER TABLE `failed_jobs`
  MODIFY `id` bigint UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `guests`
--
ALTER TABLE `guests`
  MODIFY `guest_id` bigint UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=101;

--
-- AUTO_INCREMENT for table `guest_counts`
--
ALTER TABLE `guest_counts`
  MODIFY `gc_id` bigint UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=3;

--
-- AUTO_INCREMENT for table `invites`
--
ALTER TABLE `invites`
  MODIFY `inv_id` bigint UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=27;

--
-- AUTO_INCREMENT for table `jobs`
--
ALTER TABLE `jobs`
  MODIFY `id` bigint UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `migrations`
--
ALTER TABLE `migrations`
  MODIFY `id` int UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=35;

--
-- AUTO_INCREMENT for table `needs`
--
ALTER TABLE `needs`
  MODIFY `need_id` bigint UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=11;

--
-- AUTO_INCREMENT for table `personal_access_tokens`
--
ALTER TABLE `personal_access_tokens`
  MODIFY `id` bigint UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `roles`
--
ALTER TABLE `roles`
  MODIFY `role_id` bigint UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=4;

--
-- AUTO_INCREMENT for table `statuses`
--
ALTER TABLE `statuses`
  MODIFY `stus_id` bigint UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `users`
--
ALTER TABLE `users`
  MODIFY `id` bigint UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- Constraints for dumped tables
--

--
-- Constraints for table `admins`
--
ALTER TABLE `admins`
  ADD CONSTRAINT `admins_role_id_foreign` FOREIGN KEY (`role_id`) REFERENCES `roles` (`role_id`) ON DELETE CASCADE;

--
-- Constraints for table `dress_codes`
--
ALTER TABLE `dress_codes`
  ADD CONSTRAINT `dress_codes_admin_id_foreign` FOREIGN KEY (`admin_id`) REFERENCES `admins` (`admin_id`) ON DELETE CASCADE;

--
-- Constraints for table `events`
--
ALTER TABLE `events`
  ADD CONSTRAINT `events_admin_id_foreign` FOREIGN KEY (`admin_id`) REFERENCES `admins` (`admin_id`) ON DELETE CASCADE,
  ADD CONSTRAINT `events_dc_id_foreign` FOREIGN KEY (`dc_id`) REFERENCES `dress_codes` (`dc_id`) ON DELETE CASCADE;

--
-- Constraints for table `guests`
--
ALTER TABLE `guests`
  ADD CONSTRAINT `guests_admin_id_foreign` FOREIGN KEY (`admin_id`) REFERENCES `admins` (`admin_id`) ON DELETE CASCADE,
  ADD CONSTRAINT `guests_role_id_foreign` FOREIGN KEY (`role_id`) REFERENCES `roles` (`role_id`) ON DELETE CASCADE;

--
-- Constraints for table `guest_counts`
--
ALTER TABLE `guest_counts`
  ADD CONSTRAINT `guest_counts_admin_id_foreign` FOREIGN KEY (`admin_id`) REFERENCES `admins` (`admin_id`) ON DELETE CASCADE;
COMMIT;

/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
