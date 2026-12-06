-- phpMyAdmin SQL Dump
-- version 5.2.1
-- https://www.phpmyadmin.net/
--
-- Host: 127.0.0.1
-- Generation Time: Dec 06, 2026 at 07:48 PM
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
-- Database: `arams_uthm`
--

-- --------------------------------------------------------

--
-- Table structure for table `tbl_admin`
--

CREATE TABLE `tbl_admin` (
  `admin_id` int(11) NOT NULL,
  `name` varchar(100) NOT NULL,
  `user_id` int(11) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci COMMENT='TNCPI administrator profiles';

--
-- Dumping data for table `tbl_admin`
--

INSERT INTO `tbl_admin` (`admin_id`, `name`, `user_id`) VALUES
(1, 'Admin System', 1),
(2, 'Dr. Iman Fahmi', 9);

-- --------------------------------------------------------

--
-- Table structure for table `tbl_audit_log`
--

CREATE TABLE `tbl_audit_log` (
  `log_id` int(11) NOT NULL,
  `user_id` int(11) NOT NULL,
  `action` varchar(100) NOT NULL COMMENT 'e.g. Approved Publication, Rejected Grant',
  `target_id` int(11) DEFAULT NULL COMMENT 'ID of the affected record',
  `target_type` varchar(50) DEFAULT NULL COMMENT 'e.g. Publication, Grant, HIndex',
  `details` text DEFAULT NULL,
  `logged_at` datetime NOT NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci COMMENT='Admin action audit trail';

--
-- Dumping data for table `tbl_audit_log`
--

INSERT INTO `tbl_audit_log` (`log_id`, `user_id`, `action`, `target_id`, `target_type`, `details`, `logged_at`) VALUES
(1, 1, 'Approved Publication', 10, 'Publication', 'Approved: An Improve Unsupervised Discretization — Rozlini Mohamed', '2026-04-20 03:03:29'),
(2, 1, 'Approved Grant', 1, 'Grant', 'Approved: Q930 — Enhancing Online Examinations Through AI', '2026-04-20 03:03:29'),
(3, 1, 'Approved Grant', 2, 'Grant', 'Approved: Q938 — Mobile Application for Malay Language Learning (PI)', '2026-04-20 03:03:29'),
(4, 1, 'Approved HIndex', 27, 'HIndex', 'Approved: H-Index 2025 for Rozlini Mohamed', '2026-04-20 03:03:29'),
(5, 1, 'Generated Report', NULL, 'Report', 'type=hindex year=2026 faculty=1 format=PDF', '2026-04-20 03:39:32'),
(6, 1, 'Approved Submission', 85, 'Research_Data', 'data_id=85 status=Approved', '2026-04-20 11:15:46'),
(7, 1, 'Generated Report', NULL, 'Report', 'type=comprehensive year=2026 faculty=all format=Excel', '2026-04-21 17:48:55'),
(8, 1, 'Generated Report', NULL, 'Report', 'type=comprehensive year=2026 faculty=1 format=Excel', '2026-04-21 18:03:23'),
(9, 1, 'Generated Report', NULL, 'Report', 'type=comprehensive year=2026 faculty=all format=PDF', '2026-04-21 18:03:27'),
(10, 1, 'Generated Report', NULL, 'Report', 'type=comprehensive year=2026 faculty=all format=Excel', '2026-04-21 18:06:58'),
(11, 1, 'Generated Report', NULL, 'Report', 'type=comprehensive year=2026 faculty=1 format=Excel', '2026-04-21 18:13:48'),
(12, 1, 'Generated Report', NULL, 'Report', 'type=comprehensive year=2026 faculty=all format=Excel', '2026-04-21 18:14:06'),
(13, 1, 'Generated Report', NULL, 'Report', 'type=publications year=2026 faculty=all format=Excel', '2026-04-21 18:14:15'),
(14, 1, 'Generated Report', NULL, 'Report', 'type=comprehensive year=2026 faculty=all format=PDF', '2026-04-21 18:14:24'),
(15, 1, 'Generated Report', NULL, 'Report', 'type=individual year=2026 faculty=1 format=PDF', '2026-04-21 18:15:04'),
(16, 1, 'Approved Submission', 87, 'Research_Data', 'data_id=87 status=Approved', '2026-04-22 14:06:22'),
(17, 1, 'Generated Report', NULL, 'Report', 'type=publications year=2026 faculty=all format=Excel', '2026-05-20 16:15:16'),
(18, 13, 'Approved Submission', 88, 'Research_Data', 'data_id=88 status=Approved', '2026-05-24 12:59:05'),
(19, 1, 'Edited Lecturer Profile', 2, 'Lecturer', 'admin_id=1; centre=Soft Computing and Data Mining Centre (SMC); group=; status=Active Researcher; managerial=0', '2026-05-26 19:30:19'),
(20, 1, 'Edited Publication Type', 18, 'Publication', 'admin_id=1; pub_type=Journal Article', '2026-05-26 19:30:53'),
(21, 1, 'Edited Grant Fields', 10, 'Grant', 'admin_id=1; funder=UTHM Internal (VoT); level=; category=UTHM Internal (VoT)', '2026-05-26 19:30:53'),
(22, 1, 'Edited IP Type', 1, 'IP', 'admin_id=1; ip_type=Patent', '2026-05-26 19:32:33'),
(23, 13, 'Approved Submission', 84, 'Research_Data', 'data_id=84 status=Approved', '2026-05-28 18:25:13'),
(24, 13, 'Approved Submission', 86, 'Research_Data', 'data_id=86 status=Approved', '2026-05-28 18:25:16'),
(25, 13, 'Approved Submission', 209, 'Research_Data', 'data_id=209 status=Approved', '2026-06-06 19:20:34'),
(26, 13, 'Rejectd Submission', 208, 'Research_Data', 'data_id=208 status=Rejected remarks=Need proof', '2026-06-06 19:20:53'),
(27, 1, 'Generated Report', NULL, 'Report', 'type=publications year=2026 faculty=all format=PDF', '2026-06-06 19:23:57'),
(28, 1, 'Generated Report', NULL, 'Report', 'type=individual year=2026 faculty=all format=PDF', '2026-06-13 16:50:41'),
(29, 1, 'Admin Added Publication', 212, 'Publication', 'admin_id=1; added for lecturer_id=2 (Abd Samad bin Hasan Basari); auto-approved', '2026-06-13 23:00:44'),
(30, 1, 'Admin Deleted Publication', 212, 'Publication', 'soft-deleted record for Abd Samad bin Hasan Basari (data_id=212)', '2026-06-14 08:16:24'),
(31, 1, 'Admin Deleted Publication', 88, 'Publication', 'soft-deleted record for Rozlini binti Mohamed (data_id=88)', '2026-06-14 08:24:33'),
(32, 1, 'Admin Added Publication', 214, 'Publication', 'admin_id=1; added for lecturer_id=2 (Abd Samad bin Hasan Basari); auto-approved', '2026-06-14 15:44:29'),
(33, 1, 'Edited Publication Type', 111, 'Publication', 'admin_id=1; pub_type=Journal', '2026-06-14 16:00:27'),
(34, 1, 'Generated Report', NULL, 'Report', 'type=comprehensive year=2026 faculty=all format=Excel', '2026-06-14 16:20:16'),
(35, 1, 'Generated Report', NULL, 'Report', 'type=individual year=2026 faculty=all format=Excel', '2026-06-14 16:20:35'),
(36, 1, 'Generated Report', NULL, 'Report', 'type=comprehensive year=2026 faculty=all format=PDF', '2026-06-15 10:57:03'),
(37, 1, 'Generated Report', NULL, 'Report', 'type=comprehensive year=2026 faculty=all format=PDF', '2026-06-15 11:07:02'),
(38, 1, 'Generated Report', NULL, 'Report', 'type=comprehensive year=2026 faculty=all format=PDF', '2026-06-15 11:11:49'),
(39, 1, 'Generated Report', NULL, 'Report', 'type=comprehensive year=2026 faculty=all format=PDF', '2026-06-15 11:17:16'),
(40, 1, 'Generated Report', NULL, 'Report', 'type=comprehensive year=2026 faculty=all format=PDF', '2026-06-15 11:21:35'),
(41, 1, 'Generated Report', NULL, 'Report', 'type=comprehensive year=2026 faculty=all format=PDF', '2026-06-15 11:25:29'),
(42, 1, 'Generated Report', NULL, 'Report', 'type=comprehensive year=2026 faculty=all format=PDF', '2026-06-15 11:28:53'),
(43, 1, 'Generated Report', NULL, 'Report', 'type=comprehensive year=2026 faculty=all format=PDF', '2026-06-15 11:31:29'),
(44, 1, 'Generated Report', NULL, 'Report', 'type=comprehensive year=2026 faculty=all format=PDF', '2026-06-15 11:34:45'),
(45, 1, 'Generated Report', NULL, 'Report', 'type=comprehensive year=2026 faculty=all format=Excel', '2026-06-15 11:35:08'),
(46, 1, 'Generated Report', NULL, 'Report', 'type=comprehensive year=2026 faculty=all format=PDF', '2026-06-15 11:35:30'),
(47, 1, 'Generated Report', NULL, 'Report', 'type=comprehensive year=2026 faculty=all format=PDF', '2026-06-15 11:39:27'),
(48, 1, 'Generated Report', NULL, 'Report', 'type=comprehensive year=2026 faculty=all format=PDF', '2026-06-15 16:55:52'),
(49, 1, 'Generated Report', NULL, 'Report', 'type=researchgroup year=2026 faculty=all format=PDF', '2026-06-15 17:10:48'),
(50, 1, 'Generated Report', NULL, 'Report', 'type=comprehensive year=2026 faculty=all format=Excel', '2026-06-15 17:11:16'),
(51, 1, 'Generated Report', NULL, 'Report', 'type=researchgroup year=2026 faculty=all format=Excel', '2026-06-15 17:11:27'),
(52, 1, 'Generated Report', NULL, 'Report', 'type=comprehensive year=2026 faculty=all format=Excel', '2026-06-15 17:11:30'),
(53, 1, 'Generated Report', NULL, 'Report', 'type=comprehensive year=2026 faculty=all format=Excel', '2026-06-15 17:11:35'),
(54, 1, 'Generated Report', NULL, 'Report', 'type=comprehensive year=2026 faculty=all format=PDF', '2026-06-15 17:11:39'),
(55, 1, 'Generated Report', NULL, 'Report', 'type=researchgroup year=2026 faculty=all format=PDF', '2026-06-15 17:11:49'),
(56, 1, 'Generated Report', NULL, 'Report', 'type=grants year=2026 faculty=all format=PDF', '2026-06-15 17:48:57'),
(57, 1, 'Generated Report', NULL, 'Report', 'type=publications year=2026 faculty=all format=PDF', '2026-06-16 08:42:51'),
(58, 1, 'Generated Report', NULL, 'Report', 'type=publications year=2026 faculty=all format=PDF', '2026-06-16 13:38:17'),
(59, 1, 'Generated Report', NULL, 'Report', 'type=researchgroup year=2026 faculty=all format=Excel', '2026-06-16 13:39:01'),
(60, 1, 'Generated Report', NULL, 'Report', 'type=comprehensive year=2026 faculty=all format=PDF', '2026-06-16 13:39:17'),
(61, 1, 'Generated Report', NULL, 'Report', 'type=researchgroup year=2026 faculty=all format=PDF', '2026-06-16 13:39:36'),
(62, 1, 'Generated Report', NULL, 'Report', 'type=faculty year=2026 faculty=all format=PDF', '2026-06-17 06:42:05'),
(63, 1, 'Generated Report', NULL, 'Report', 'type=comprehensive year=2026 faculty=all format=PDF', '2026-06-17 10:22:21'),
(64, 1, 'Generated Report', NULL, 'Report', 'type=comprehensive year=2026 faculty=all format=PDF', '2026-06-17 11:35:43'),
(65, 1, 'Generated Report', NULL, 'Report', 'type=hindex year=2026 faculty=all format=PDF', '2026-06-17 16:22:25'),
(66, 1, 'Generated Report', NULL, 'Report', 'type=grants year=2026 faculty=all format=PDF', '2026-06-17 16:22:37'),
(67, 1, 'Generated Report', NULL, 'Report', 'type=researchgroup year=2026 faculty=all format=PDF', '2026-06-17 16:22:53'),
(68, 1, 'Generated Report', NULL, 'Report', 'type=faculty year=2026 faculty=all format=PDF', '2026-06-17 16:23:01'),
(69, 1, 'Generated Report', NULL, 'Report', 'type=awards year=2026 faculty=all format=PDF', '2026-06-17 16:24:53'),
(70, 1, 'Generated Report', NULL, 'Report', 'type=awards year=2026 faculty=all format=PDF', '2026-06-17 16:30:25'),
(71, 1, 'Generated Report', NULL, 'Report', 'type=grants year=2025 faculty=all format=PDF', '2026-06-17 16:31:32'),
(72, 1, 'Generated Report', NULL, 'Report', 'type=comprehensive year=2026 faculty=all format=Excel', '2026-06-17 16:31:37'),
(73, 1, 'Generated Report', NULL, 'Report', 'type=comprehensive year=2026 faculty=all format=Excel', '2026-06-17 16:31:43'),
(74, 1, 'Generated Report', NULL, 'Report', 'type=grants year=2026 faculty=all format=Excel', '2026-06-17 16:31:57'),
(75, 1, 'Generated Report', NULL, 'Report', 'type=grants year=2026 faculty=all format=PDF', '2026-06-17 16:34:48'),
(76, 1, 'Generated Report', NULL, 'Report', 'type=grants year=2026 faculty=1 format=PDF', '2026-06-17 16:35:08'),
(77, 1, 'Admin Added Publication', 292, 'Publication', 'admin_id=1; added for lecturer_id=1 (Rozlini binti Mohamed); auto-approved', '2026-06-17 18:23:25'),
(78, 1, 'Generated Report', NULL, 'Report', 'type=comprehensive year=2026 faculty=all format=PDF', '2026-06-17 18:24:19'),
(79, 1, 'Logged In', 1, 'User', 'Role: Admin', '2026-06-19 02:59:24'),
(80, 1, 'Transferred Faculty', 13, 'Lecturer', 'from_faculty_id=2; to_faculty_id=1; remarks=-', '2026-06-19 03:01:23'),
(81, 13, 'Logged In', 13, 'User', 'Role: TDPP', '2026-06-19 03:02:07'),
(82, 1, 'Logged In', 1, 'User', 'Role: Admin', '2026-06-19 03:02:34'),
(83, 1, 'Transferred Faculty', 13, 'Lecturer', 'from_faculty_id=1; to_faculty_id=11; remarks=-', '2026-06-19 03:02:52'),
(84, 1, 'Transferred Faculty', 13, 'Lecturer', 'from_faculty_id=11; to_faculty_id=1; remarks=-', '2026-06-19 03:04:15'),
(85, 12, 'Logged In', 12, 'User', 'Role: Lecturer', '2026-06-19 03:04:46'),
(86, 1, 'Logged In', 1, 'User', 'Role: Admin', '2026-06-19 03:05:14'),
(87, 1, 'Transferred Faculty', 1, 'Lecturer', 'from_faculty_id=1; to_faculty_id=6; remarks=-', '2026-06-19 03:06:00'),
(88, 2, 'Logged In', 2, 'User', 'Role: Lecturer', '2026-06-19 03:06:12'),
(89, 15, 'Logged In', 15, 'User', 'Role: TDPP', '2026-06-19 03:06:44'),
(90, 2, 'Logged In', 2, 'User', 'Role: Lecturer', '2026-06-19 03:07:16'),
(91, 1, 'Logged In', 1, 'User', 'Role: Admin', '2026-06-19 03:08:01'),
(92, 2, 'Logged In', 2, 'User', 'Role: Lecturer', '2026-06-19 03:14:44'),
(93, 15, 'Logged In', 15, 'User', 'Role: TDPP', '2026-06-19 03:15:21'),
(94, 2, 'Logged In', 2, 'User', 'Role: Lecturer', '2026-06-21 13:07:01'),
(95, 1, 'Logged In', 1, 'User', 'Role: Admin', '2026-06-21 13:07:13'),
(96, 1, 'Logged In', 1, 'User', 'Role: Admin', '2026-06-21 13:34:50'),
(97, 113, 'Logged In', 113, 'User', 'Role: Lecturer', '2026-06-21 13:36:13'),
(98, 1, 'Logged In', 1, 'User', 'Role: Admin', '2026-06-21 13:37:22'),
(99, 114, 'Logged In', 114, 'User', 'Role: Lecturer', '2026-06-21 14:05:54'),
(100, 113, 'Logged In', 113, 'User', 'Role: Lecturer', '2026-06-21 14:11:36'),
(101, 2, 'Logged In', 2, 'User', 'Role: Lecturer', '2026-06-21 15:42:19'),
(102, 2, 'Logged In', 2, 'User', 'Role: Lecturer', '2026-06-23 14:54:03');

-- --------------------------------------------------------

--
-- Table structure for table `tbl_award`
--

CREATE TABLE `tbl_award` (
  `award_id` int(11) NOT NULL,
  `award_name` varchar(300) NOT NULL,
  `award_type` varchar(100) DEFAULT NULL COMMENT 'e.g. Gold, Silver, Special Award',
  `organiser` varchar(200) DEFAULT NULL,
  `level` enum('University','National','International') NOT NULL DEFAULT 'University',
  `award_year` year(4) NOT NULL,
  `lecturer_id` int(11) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci COMMENT='Awards and recognition received by lecturers';

--
-- Dumping data for table `tbl_award`
--

INSERT INTO `tbl_award` (`award_id`, `award_name`, `award_type`, `organiser`, `level`, `award_year`, `lecturer_id`) VALUES
(1, 'International Research and Innovation Symposium Competition RISE 2025', 'Gold', 'RISE 2025', 'International', '2025', 1),
(2, 'Artificial Intelligence for Madani', 'Special Award', 'International Research and Innovation Symposium Competition RISE 2025', 'International', '2025', 1),
(3, 'International Research and Innovation Symposium and Exposition (RISE) 2024', 'Gold', 'UTHM', 'International', '2024', 1),
(4, 'Anugerah Taat Setia', NULL, 'UTHM', 'University', '2022', 1),
(5, 'Anugerah Perkhidmatan Cemerlang', NULL, 'UTHM', 'University', '2016', 1),
(6, 'Research and Innovation Festival — Silver Medal', 'Silver', 'UTHM', 'University', '2015', 1),
(7, 'Anugerah Jasa Bakti', NULL, 'UTHM', 'University', '2012', 1),
(8, 'Best Paper - 8th International Conference on Engineering, Technology and Industrial Application (ICETIA 2021)', 'Best Paper', 'Universitas Muhammadiyah Surakarta', 'International', '2021', 14),
(9, 'Anugerah Hubungan Universiti Cemerlang', 'Excellence Award', 'UTHM', 'University', '2022', 14),
(10, 'Best Paper - 11th International Conference in Applied Science and Technology 2022', 'Best Paper', 'Academic Research Malaysia', 'International', '2022', 14),
(14, 'Research & Innovative Technology Competition (RITEC 2021) - Design of Banana Slicing Machine', 'Gold', 'UTHM', 'University', '2021', 15),
(15, 'Bronze Medal - Malaysian Association of Research Scientists', 'Bronze', 'Malaysian Association of Research Scientists', 'National', '2015', 15),
(16, 'Anugerah Jasa Bakti', 'Service Award', 'UTHM', 'University', '2018', 15),
(17, 'Anugerah Perkhidmatan Cemerlang', 'Excellence Award', 'UTHM', 'University', '2011', 15),
(18, 'Anugerah Jasa Bakti', 'Service Award', 'UTHM', 'University', '2023', 16),
(19, 'Anugerah Khas Panel Pembangunan Sumber Manusia', 'Special Award', 'UTHM', 'University', '2023', 17),
(20, 'Anugerah Taat Setia', 'Loyalty Award', 'UTHM', 'University', '2022', 17),
(21, 'Anugerah Perkhidmatan Cemerlang', 'Excellence Award', 'UTHM', 'University', '2016', 17),
(22, 'Anugerah Jasa Bakti', 'Service Award', 'UTHM', 'University', '2012', 17),
(23, 'Gold - Artificial Intelligence in Civil Engineering and Architecture (AI-CEA) 2025', 'Gold', 'UTHM', 'National', '2025', 18),
(24, 'Gold - 35th International Invention, Innovation, Technology Competition and Exhibition Malaysia', 'Gold', 'Malaysian Invention and Design Society', 'International', '2024', 18),
(25, 'Best Paper Award - 3rd International Conference on Built Environment and Engineering 2022 (IconBEE 2022)', 'Best Paper', 'UiTM', 'International', '2022', 18),
(26, 'Anugerah Perkhidmatan Cemerlang', 'Excellence Award', 'UTHM', 'University', '2020', 18),
(27, 'Gold - Pembangunan Prototaip Link Concrete Bending Tools Bagi Tujuan Pembinaan (iDRIVE 2024)', 'Gold', 'iDRIVE', 'International', '2024', 19),
(28, 'Silver - Smart Trash Bins (Robobin) in Tourist Area (iDRIVE 2024)', 'Silver', 'iDRIVE', 'International', '2024', 19),
(29, 'Anugerah Taat Setia', 'Loyalty Award', 'UTHM', 'University', '2023', 20),
(30, 'Anugerah Perkhidmatan Cemerlang', 'Excellence Award', 'UTHM', 'University', '2015', 20),
(31, 'Anugerah Jasa Bakti', 'Service Award', 'UTHM', 'University', '2013', 20),
(32, 'Anugerah Taat Setia (ATS)', 'Loyalty Award', 'UTHM', 'University', '2024', 21),
(33, 'Anugerah Perkhidmatan Cemerlang (APC)', 'Excellence Award', 'UTHM', 'University', '2024', 21),
(34, 'Anugerah Jasa Bakti', 'Service Award', 'UTHM', 'University', '2014', 21);

-- --------------------------------------------------------

--
-- Table structure for table `tbl_faculty`
--

CREATE TABLE `tbl_faculty` (
  `faculty_id` int(11) NOT NULL,
  `faculty_code` varchar(10) NOT NULL,
  `faculty_name` varchar(150) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci COMMENT='UTHM Faculty reference list';

--
-- Dumping data for table `tbl_faculty`
--

INSERT INTO `tbl_faculty` (`faculty_id`, `faculty_code`, `faculty_name`) VALUES
(1, 'FSKTM', 'Faculty of Computer Science and Information Technology'),
(2, 'FKEE', 'Faculty of Electrical and Electronic Engineering'),
(3, 'FKMP', 'Faculty of Mechanical and Manufacturing Engineering'),
(4, 'FKAAS', 'Faculty of Applied Sciences and Technology'),
(5, 'FKTN', 'Faculty of Engineering Technology'),
(6, 'FKAAB', 'Faculty of Civil Engineering and Built Environment'),
(7, 'FPTP', 'Faculty of Technology Management and Business'),
(8, 'FPTV', 'Faculty of Technical and Vocational Education'),
(9, 'JBS', 'Johor Business School'),
(10, 'CLS', 'Centre For Language Studies'),
(11, 'CDS', 'Centre For Diploma Studies'),
(12, 'CGSC', 'Centre for General Studies and Co-Curricular');

-- --------------------------------------------------------

--
-- Table structure for table `tbl_faculty_transfer`
--

CREATE TABLE `tbl_faculty_transfer` (
  `transfer_id` int(11) NOT NULL,
  `lecturer_id` int(11) NOT NULL,
  `from_faculty_id` int(11) DEFAULT NULL,
  `to_faculty_id` int(11) NOT NULL,
  `transferred_at` datetime NOT NULL DEFAULT current_timestamp(),
  `transferred_by` int(11) DEFAULT NULL COMMENT 'admin user_id who performed the transfer',
  `remarks` varchar(255) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `tbl_faculty_transfer`
--

INSERT INTO `tbl_faculty_transfer` (`transfer_id`, `lecturer_id`, `from_faculty_id`, `to_faculty_id`, `transferred_at`, `transferred_by`, `remarks`) VALUES
(1, 13, 2, 1, '2026-06-19 03:01:23', 1, NULL),
(2, 13, 1, 11, '2026-06-19 03:02:52', 1, NULL),
(3, 13, 11, 1, '2026-06-19 03:04:15', 1, NULL),
(4, 1, 1, 6, '2026-06-19 03:06:00', 1, NULL);

-- --------------------------------------------------------

--
-- Table structure for table `tbl_grant`
--

CREATE TABLE `tbl_grant` (
  `grant_id` int(11) NOT NULL,
  `grant_title` varchar(500) NOT NULL,
  `grant_code` varchar(100) DEFAULT NULL COMMENT 'Official funder reference e.g. FRGS/1/2023/ICT02/UTHM/01/1',
  `funder` varchar(200) DEFAULT NULL COMMENT 'e.g. MOHE, MOSTI, UTHM Internal, Industry',
  `grant_category` varchar(50) NOT NULL DEFAULT 'Others' COMMENT 'FRT grant type, scoped by grant_level in the form',
  `grant_level` varchar(30) DEFAULT NULL,
  `role` enum('PI','Co-I','Member') NOT NULL DEFAULT 'Member' COMMENT 'PI = Principal Investigator, critical for income attribution',
  `amount` decimal(15,2) DEFAULT NULL COMMENT 'Total approved grant amount in RM',
  `start_date` date DEFAULT NULL,
  `end_date` date DEFAULT NULL,
  `status` enum('Active','Completed','Terminated','Pending Approval') NOT NULL DEFAULT 'Active',
  `mygrants_id` varchar(50) DEFAULT NULL COMMENT 'ID from mygrants.gov.my portal',
  `data_id` int(11) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci COMMENT='Research grants and funding received';

--
-- Dumping data for table `tbl_grant`
--

INSERT INTO `tbl_grant` (`grant_id`, `grant_title`, `grant_code`, `funder`, `grant_category`, `grant_level`, `role`, `amount`, `start_date`, `end_date`, `status`, `mygrants_id`, `data_id`) VALUES
(1, 'Enhancing Online Examinations Through AI-Powered Intelligent Systems for Automated Subjective Assessment', 'Q930', 'UTHM Internal (VoT)', 'UTHM Internal (VoT)', NULL, 'Member', 35000.00, NULL, '2027-05-31', 'Active', NULL, 1),
(2, 'Development of a Mobile Application for Malay Language Learning', 'Q938', 'UTHM Internal (VoT)', 'UTHM Internal (VoT)', NULL, 'PI', 35000.00, NULL, '2027-05-31', 'Active', NULL, 2),
(3, 'Dynamic Fleet Routing Optimization Using Reinforcement Learning and Evolutionary Algorithms', 'Q940', 'UTHM Internal (VoT)', 'UTHM Internal (VoT)', NULL, 'Member', 35000.00, NULL, '2027-05-31', 'Active', NULL, 3),
(4, 'Integrating rule-based inference with certainty factor in diagnosing pet diseases remotely', 'H942', 'UTHM Internal (VoT)', 'UTHM Internal (VoT)', NULL, 'Member', 35000.00, NULL, '2023-12-31', 'Completed', NULL, 4),
(5, 'Constructing Training Dataset for Grammar Correcting App using Machine Learning', 'M071', 'UTHM Internal (VoT)', 'UTHM Internal (VoT)', NULL, 'Member', 35000.00, NULL, '2023-03-31', 'Completed', NULL, 5),
(6, 'Improved Spatio-Temporal Data Modelling with Spiking Neural Network Methods for Environmental Event Prediction', '1612', 'UTHM Internal (VoT)', 'UTHM Internal (VoT)', NULL, 'Member', 35000.00, NULL, '2019-01-31', 'Completed', NULL, 6),
(7, 'The Efficiency of Bat and PSO Algorithm in Selecting Optimal Features for High Dimensionality Dataset', 'U539', 'UTHM Internal (VoT)', 'UTHM Internal (VoT)', NULL, 'PI', 35000.00, NULL, '2018-03-31', 'Completed', NULL, 7),
(8, 'Improvement Of Case Retrieval Using CBR-PSO For Medical Data Classification', 'E053', 'UTHM Internal (VoT)', 'UTHM Internal (VoT)', NULL, 'Member', 35000.00, NULL, '2017-02-28', 'Completed', NULL, 8),
(9, 'Development And Validation Of Assessment Rubrics For Computer Programming Courses', 'U240', 'UTHM Internal (VoT)', 'UTHM Internal (VoT)', NULL, 'Member', 35000.00, NULL, '2016-01-31', 'Completed', NULL, 9),
(10, 'A Novel Augmented Analytics System for Intensive Care Unit Admission in Hospital Using the Fuzzy Clustering C-Regression Least Quartile Difference Model (FCCRLM)', 'K594', 'UTHM Internal (VoT)', 'UTHM Internal (VoT)', NULL, 'Member', 35000.00, NULL, '2027-11-30', 'Active', NULL, 28),
(11, 'Business Intelligence Dashboards for Real Estate Management Using Blockchain Technology', 'J122', 'UTHM Internal (VoT)', 'UTHM Internal (VoT)', NULL, 'Member', 35000.00, NULL, '2027-08-31', 'Active', NULL, 29),
(12, 'Dynamic Fleet Routing Optimization Using Reinforcement Learning and Evolutionary Algorithms', 'Q940', 'UTHM Internal (VoT)', 'UTHM Internal (VoT)', NULL, 'Member', 35000.00, NULL, '2027-05-31', 'Active', NULL, 30),
(13, 'Implementation of RFID-Based Identification and Management System for Goats and Cows in Livestock Farming', 'Q941', 'UTHM Internal (VoT)', 'UTHM Internal (VoT)', NULL, 'Member', 35000.00, NULL, '2027-05-31', 'Active', NULL, 31),
(14, 'Enhancing Community Resilience Through Big Data Analytics in Flood Disaster Preparedness and Response using Integrated Flood Management System: Analitik Data Ekosistem Banjir (ADEBA)', 'Q849', 'UTHM Internal (VoT)', 'UTHM Internal (VoT)', NULL, 'PI', 35000.00, NULL, '2027-03-31', 'Active', NULL, 32),
(15, 'Research and Innovation Data Intelligence (REDI)', 'K603', 'UTHM Internal (VoT)', 'UTHM Internal (VoT)', NULL, 'PI', 35000.00, NULL, '2027-02-28', 'Active', NULL, 33),
(16, 'Kajian Permurnian Kriteria Kenaikan Pangkat dan Prestasi Tahunan Staf Akademik UTHM', 'Q848', 'UTHM Internal (VoT)', 'UTHM Internal (VoT)', NULL, 'Member', 35000.00, NULL, '2026-03-31', 'Active', NULL, 34),
(17, 'Kajian Perlaksanaan Tiga (3) Semester Pengajian dalam setahun di Universiti Tun Hussein Onn Malaysia (UTHM)', 'Q835', 'UTHM Internal (VoT)', 'UTHM Internal (VoT)', NULL, 'Member', 35000.00, NULL, '2025-10-31', 'Completed', NULL, 35),
(18, 'A Hybrid String Distance and Dissimilarity Approach for Test Case Prioritization for Software Product Line', 'K421', 'UTHM Internal (VoT)', 'UTHM Internal (VoT)', NULL, 'Member', 35000.00, NULL, '2025-02-28', 'Completed', NULL, 36),
(19, 'Multi Hexagonal - Region of Interests(MultiHexa-ROI) with Convolution Neural Network (CNN) for animals Image Identification and elimination with IoT surveillance in durian farming', 'H940', 'UTHM Internal (VoT)', 'UTHM Internal (VoT)', NULL, 'Member', 35000.00, NULL, '2024-03-30', 'Completed', NULL, 37),
(20, 'Reusable core assets identification approach for model-based smart farming software product line', 'H937', 'UTHM Internal (VoT)', 'UTHM Internal (VoT)', NULL, 'Member', 35000.00, NULL, '2023-12-31', 'Completed', NULL, 38),
(21, 'A Novel Augmented Analytics System for Intensive Care Unit Admission in Hospital Using the Fuzzy Clustering C-Regression Least Quartile Difference Model (FCCRLM)', 'K594', 'UTHM Internal (VoT)', 'UTHM Internal (VoT)', NULL, 'Member', 35000.00, NULL, '2027-11-30', 'Active', NULL, 56),
(22, 'Business Intelligence Dashboards for Real Estate Management Using Blockchain Technology', 'J122', 'UTHM Internal (VoT)', 'UTHM Internal (VoT)', NULL, 'Member', 35000.00, NULL, '2027-08-31', 'Active', NULL, 57),
(23, 'Dynamic Fleet Routing Optimization Using Reinforcement Learning and Evolutionary Algorithms', 'Q940', 'UTHM Internal (VoT)', 'UTHM Internal (VoT)', NULL, 'Member', 35000.00, NULL, '2027-05-31', 'Active', NULL, 58),
(24, 'Implementation of RFID-Based Identification and Management System for Goats and Cows in Livestock Farming', 'Q941', 'UTHM Internal (VoT)', 'UTHM Internal (VoT)', NULL, 'Member', 35000.00, NULL, '2027-05-31', 'Active', NULL, 59),
(25, 'Enhancing Community Resilience Through Big Data Analytics in Flood Disaster Preparedness and Response using Integrated Flood Management System: Analitik Data Ekosistem Banjir (ADEBA)', 'Q849', 'UTHM Internal (VoT)', 'UTHM Internal (VoT)', NULL, 'PI', 35000.00, NULL, '2027-03-31', 'Active', NULL, 60),
(26, 'Research and Innovation Data Intelligence (REDI)', 'K603', 'UTHM Internal (VoT)', 'UTHM Internal (VoT)', NULL, 'PI', 35000.00, NULL, '2027-02-28', 'Active', NULL, 61),
(27, 'Kajian Permurnian Kriteria Kenaikan Pangkat dan Prestasi Tahunan Staf Akademik UTHM', 'Q848', 'UTHM Internal (VoT)', 'UTHM Internal (VoT)', NULL, 'Member', 35000.00, NULL, '2026-03-31', 'Active', NULL, 62),
(28, 'Kajian Perlaksanaan Tiga (3) Semester Pengajian dalam setahun di Universiti Tun Hussein Onn Malaysia (UTHM)', 'Q835', 'UTHM Internal (VoT)', 'UTHM Internal (VoT)', NULL, 'Member', 35000.00, NULL, '2025-10-31', 'Completed', NULL, 63),
(29, 'A Hybrid String Distance and Dissimilarity Approach for Test Case Prioritization for Software Product Line', 'K421', 'UTHM Internal (VoT)', 'UTHM Internal (VoT)', NULL, 'Member', 35000.00, NULL, '2025-02-28', 'Completed', NULL, 64),
(30, 'Multi Hexagonal - Region of Interests(MultiHexa-ROI) with Convolution Neural Network (CNN) for animals Image Identification and elimination with IoT surveillance in durian farming', 'H940', 'UTHM Internal (VoT)', 'UTHM Internal (VoT)', NULL, 'Member', 35000.00, NULL, '2024-03-30', 'Completed', NULL, 65),
(31, 'Reusable core assets identification approach for model-based smart farming software product line', 'H937', 'UTHM Internal (VoT)', 'UTHM Internal (VoT)', NULL, 'Member', 35000.00, NULL, '2023-12-31', 'Completed', NULL, 66),
(53, 'A Holistic Study on Building Facility Management for Improving User Service Effectiveness', 'M212', 'UTHM', 'UTHM Internal (VoT)', 'Universiti', 'Member', 35000.00, NULL, '2028-01-11', 'Active', NULL, 12),
(54, 'Projek Perlaksanaan Sistem Wireless Bridging Di Keningau Sabah', 'K500', 'Akademi Sains Malaysia', '', 'National', 'Member', 30000.00, NULL, '2026-10-31', 'Active', NULL, 53),
(55, 'Teknologi Wireless Bridging System', 'A170', 'Akademi Sains Malaysia', '', 'National', 'Member', 30000.00, NULL, '2025-12-30', 'Active', NULL, 54),
(56, 'Residual Capacity of Corroded Reinforced Concrete Slab', 'Q013', 'UTHM', 'UTHM Internal (VoT)', 'Universiti', 'Member', 35000.00, NULL, '2023-10-31', 'Completed', NULL, 55),
(57, 'PLUS Expressway Research on Development of a Comprehensive Model for Structural Strength Assessment by Using Acoustic Emission and Thermal Sensor for Bridge Defects Monitoring', 'M007', 'PLUS Expressway', '', 'Industries', 'Member', 30000.00, NULL, '2021-05-31', 'Completed', NULL, 56),
(58, 'Development of Risk Assessment Tool Using Energy Damage Model Concept and Argumentation Theory for Evaluating IBS Occupational Safety and Health (OSH) Risks', '1579', 'KPM', 'FRGS', 'National', 'Member', 120000.00, NULL, '2020-01-31', 'Completed', NULL, 57),
(59, 'Potentials of Pennisetum Perpereum Ash (PPA) as Cement Replacement Materials', 'U453', 'UTHM', 'UTHM Internal (VoT)', 'Universiti', 'Member', 35000.00, NULL, '2017-02-28', 'Completed', NULL, 58),
(60, 'Wildfire Burn Detection Using Deep Learning', 'Q376', 'UTHM', 'UTHM Internal (VoT)', 'University', 'PI', 35000.00, NULL, '2025-10-31', 'Active', NULL, 94),
(61, 'Smart Water Detector Using IoT to Monitor Quality and Water Level at River', 'Q647', 'UTHM', 'UTHM Internal (VoT)', 'University', 'Member', 35000.00, NULL, '2026-11-30', 'Active', NULL, 95),
(62, 'Data-Driven Precision Agro-IoT: Real-Time Nutrient Optimization', 'J039', 'UTHM', 'UTHM Internal (VoT)', 'University', 'Member', 35000.00, NULL, '2026-11-30', 'Active', NULL, 96),
(63, 'Traffic Management & Routing Solution CCTV with Analytical Tool', 'U855', 'UTHM', 'UTHM Internal (VoT)', 'University', 'PI', 35000.00, NULL, '2019-08-31', 'Active', NULL, 97),
(68, 'Development of Mechanical Screen for Sewerage Treatment Plant (STP)', 'M062', 'UTHM', 'UTHM Internal (VoT)', 'University', 'Member', 35000.00, NULL, '2023-08-28', 'Active', NULL, 122),
(69, 'Pemotong Kerepek Pisang Semi-Automatic', 'B096', 'UTHM', 'UTHM Internal (VoT)', 'University', 'Member', 35000.00, NULL, '2022-10-31', 'Active', NULL, 123),
(70, 'Absorption of CO2 into Steelmaking Slag Using Low Energy Vibration Mill', 'U356', 'UTHM', 'UTHM Internal (VoT)', 'University', 'PI', 35000.00, NULL, '2017-08-31', 'Active', NULL, 124),
(71, 'Process Improvement for Production of Tepung Peneram', 'A122', 'UTHM', 'UTHM Internal (VoT)', 'University', 'Member', 35000.00, NULL, '2018-04-15', 'Active', NULL, 125),
(72, 'Novel Hot Air Generator using Void-flame Combustor', 'Q493', 'UTHM', 'UTHM Internal (VoT)', 'University', 'PI', 35000.00, NULL, '2025-12-31', 'Active', NULL, 132),
(73, 'Implementation of Energy Efficiency and Renewable Energy in Malaysia: Towards a Sustainable Future', 'M136', 'UTHM', 'UTHM Internal (VoT)', 'University', 'Member', 35000.00, NULL, '2025-05-31', 'Active', NULL, 133),
(74, 'Drying Characteristics of Decanter Cake from Palm Oil Waste', 'M080', 'UTHM', 'UTHM Internal (VoT)', 'University', 'Member', 35000.00, NULL, '2023-12-31', 'Active', NULL, 134),
(75, 'Hot Air Generator System', 'I028', 'UTHM', 'UTHM Internal (VoT)', 'University', 'Member', 35000.00, NULL, '2022-12-14', 'Active', NULL, 135),
(76, 'Development of Heritage Building Maintenance Driven Digitalization Framework Towards Effective Practices in Malaysia', 'Q886', 'UTHM', 'UTHM Internal (VoT)', 'University', 'Member', 35000.00, NULL, '2027-05-31', 'Active', NULL, 144),
(77, 'Incorporation of Industry Case Study for Practice-oriented Learning Enrichment of Civil Engineering Studies (FKAAB)', 'Q739', 'UTHM', 'UTHM Internal (VoT)', 'University', 'PI', 35000.00, NULL, '2026-06-30', 'Active', NULL, 145),
(78, 'Sustainable Maintenance Approach for Heritage Building Through Green Maintenance Concept Model', 'Q044', 'UTHM', 'UTHM Internal (VoT)', 'University', 'PI', 35000.00, NULL, '2024-04-30', 'Active', NULL, 146),
(79, 'Criteria for Adaptive Reuse of Old Shop Houses', 'U933', 'UTHM', 'UTHM Internal (VoT)', 'University', 'PI', 35000.00, NULL, '2018-08-31', 'Active', NULL, 147),
(80, 'Crack Detection and Classification in Structure Using Computer Vision', 'J034', 'UTHM', 'UTHM Internal (VoT)', 'University', 'PI', 35000.00, NULL, '2026-11-30', 'Active', NULL, 158),
(81, 'Surface Alteration of Palm Oil Crop Waste Fiber by Sodium Hydroxide and Hot Water Treatment for Heat and Sound Insulation', 'K329', 'UTHM', 'UTHM Internal (VoT)', 'University', 'PI', 35000.00, NULL, '2023-10-31', 'Active', NULL, 159),
(82, 'Utilizing Coconut Coir Fibre and Empty Fruit Bunch as Sustainable Acoustic Material', 'U791', 'UTHM', 'UTHM Internal (VoT)', 'University', 'PI', 35000.00, NULL, '2019-08-31', 'Active', NULL, 160),
(83, 'Assessing and Improving Classroom Acoustics in Malaysian Public Schools', 'J105', 'UTHM', 'UTHM Internal (VoT)', 'University', 'Member', 35000.00, NULL, '2027-08-31', 'Active', NULL, 161),
(84, 'Kajian Tekanan Psikologi terhadap Industri Pembinaan dalam Era Pasca Pandemik', 'Q419', 'UTHM', 'UTHM Internal (VoT)', 'University', 'PI', 35000.00, NULL, '2025-10-31', 'Active', NULL, 169),
(85, 'Pembangunan dan Keberkesanan Teknologi Augmented Reality G-kod dalam Pengaturcaraan Mesin Larik CNC', 'Q502', 'UTHM', 'UTHM Internal (VoT)', 'University', 'Member', 35000.00, NULL, '2025-12-31', 'Active', NULL, 170),
(86, 'E-Learning Development Using Needham Model Five Phase for Teacher Graduate Program (PPG)', 'K023', 'UTHM', 'UTHM Internal (VoT)', 'University', 'PI', 35000.00, NULL, '2021-02-28', 'Active', NULL, 171),
(87, 'Faktor-Faktor Mempengaruhi Reka Bentuk MOOC dalam Kalangan Pelajar Pendidikan Teknikal dan Vokasional', 'U646', 'UTHM', 'UTHM Internal (VoT)', 'University', 'PI', 35000.00, NULL, '2018-12-31', 'Active', NULL, 172),
(88, 'Kajian Keperluan dan Jenis Latihan Kemahiran TVET ke arah Pembangunan Kompetensi Kerjaya bagi Komuniti Belia Lepasan SPM di Daerah Batu Pahat', 'Q749', 'UTHM', 'UTHM Internal (VoT)', 'University', 'PI', 35000.00, NULL, '2026-06-30', 'Active', NULL, 186),
(89, 'Pembangunan Profil Kompetensi Teknologis Pembuatan Bidang Pemesinan Industri', 'J067', 'UTHM', 'UTHM Internal (VoT)', 'University', 'Member', 35000.00, NULL, '2026-11-30', 'Active', NULL, 187),
(90, 'Kemahiran Teknikal dan Bukan Teknikal Yang Penting Bagi PKS Pada Era Revolusi Industri 4.0', 'Q420', 'UTHM', 'UTHM Internal (VoT)', 'University', 'Member', 35000.00, NULL, '2025-10-31', 'Active', NULL, 188),
(91, 'Pembangunan Kerangka Peningkatan Kompetensi Guru Lepasan PPG UTHM', 'V006', 'UTHM', 'UTHM Internal (VoT)', 'University', 'PI', 35000.00, NULL, '2018-08-15', 'Active', NULL, 189),
(92, 'Kajian Atribut Kebolehgajian Siswazah (Graduate Employability) bagi Meningkatkan Kadar Kebolehgajian Siswazah UTHM', 'H874', 'UTHM', 'UTHM Internal (VoT)', 'University', 'PI', 35000.00, NULL, '2022-12-31', 'Active', NULL, 198),
(93, 'A CIPP-Model Driven Assessment System for Malaysia-Indonesia TVET Program Quality Evaluation', 'Q616', 'UTHM', 'UTHM Internal (VoT)', 'University', 'Member', 35000.00, NULL, '2025-05-15', 'Active', NULL, 199),
(94, 'Meneroka Atribut Taksonomi Domain Psikomotor untuk Mentaksir Hasil Pembelajaran Kursus bagi Program TVET di UTHM', 'Q423', 'UTHM', 'UTHM Internal (VoT)', 'University', 'Member', 35000.00, NULL, '2025-04-30', 'Active', NULL, 200),
(95, 'A Study on Assessing PPG Students Critical Thinking and Problem Solving Skills', 'V024', 'UTHM', 'UTHM Internal (VoT)', 'University', 'PI', 35000.00, NULL, '2019-10-31', 'Active', NULL, 201),
(96, 'test', 'ssadsadsa', 'asdad', 'RE-GG', 'Universiti', 'Co-I', 200.00, '2026-06-13', '2027-06-07', 'Completed', '', 211);

-- --------------------------------------------------------

--
-- Table structure for table `tbl_hindex`
--

CREATE TABLE `tbl_hindex` (
  `hindex_id` int(11) NOT NULL,
  `record_year` year(4) NOT NULL COMMENT 'Year the H-Index value was recorded',
  `hindex_value` int(5) NOT NULL,
  `citation_count` int(10) DEFAULT NULL COMMENT 'Total citations as of this year',
  `source` enum('Scopus','WoS','Google Scholar','Others') NOT NULL DEFAULT 'Scopus',
  `data_id` int(11) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci COMMENT='Annual H-Index and citation records';

--
-- Dumping data for table `tbl_hindex`
--

INSERT INTO `tbl_hindex` (`hindex_id`, `record_year`, `hindex_value`, `citation_count`, `source`, `data_id`) VALUES
(1, '2025', 11, 640, 'Scopus', 27),
(2, '2025', 18, 1820, 'Scopus', 55),
(3, '2025', 18, 1820, 'Scopus', 83),
(4, '2026', 16, 1022, 'Scopus', 104),
(5, '2026', 3, 15, 'Scopus', 131),
(6, '2026', 7, 129, 'Scopus', 142),
(7, '2026', 6, 0, 'Scopus', 154),
(8, '2026', 5, 91, 'Scopus', 168),
(9, '2026', 4, 27, 'Scopus', 179),
(10, '2026', 2, 17, 'Scopus', 196),
(11, '2026', 15, 1132, 'Scopus', 215),
(12, '2026', 5, 103, 'Scopus', 216),
(13, '2026', 15, 849, 'Scopus', 217),
(14, '2026', 4, 182, 'Scopus', 218),
(15, '2026', 8, 252, 'Scopus', 219),
(16, '2026', 7, 139, 'Scopus', 220),
(17, '2026', 10, 223, 'Scopus', 221),
(18, '2026', 9, 298, 'Scopus', 222),
(19, '2026', 9, 316, 'Scopus', 223),
(20, '2026', 5, 63, 'Scopus', 224),
(21, '2026', 1, 6, 'Scopus', 225),
(22, '2026', 3, 17, 'Scopus', 226),
(23, '2026', 7, 125, 'Scopus', 227),
(24, '2026', 0, 0, 'Scopus', 228),
(25, '2026', 1, 5, 'Scopus', 229),
(26, '2026', 3, 20, 'Scopus', 230),
(27, '2026', 6, 97, 'Scopus', 231),
(28, '2026', 2, 11, 'Scopus', 232),
(29, '2026', 15, 434, 'Scopus', 233),
(30, '2026', 5, 102, 'Scopus', 234),
(31, '2026', 10, 283, 'Scopus', 235),
(32, '2026', 6, 72, 'Scopus', 236),
(33, '2026', 5, 77, 'Scopus', 237),
(34, '2026', 6, 177, 'Scopus', 238),
(35, '2026', 10, 276, 'Scopus', 239),
(36, '2026', 7, 112, 'Scopus', 240),
(37, '2026', 2, 19, 'Scopus', 241),
(38, '2026', 6, 255, 'Scopus', 242),
(39, '2026', 8, 226, 'Scopus', 243),
(40, '2026', 5, 60, 'Scopus', 244),
(41, '2026', 9, 292, 'Scopus', 245),
(42, '2026', 10, 240, 'Scopus', 246),
(43, '2026', 3, 33, 'Scopus', 247),
(44, '2026', 6, 112, 'Scopus', 248),
(45, '2026', 9, 222, 'Scopus', 249),
(46, '2026', 12, 388, 'Scopus', 250),
(47, '2026', 3, 27, 'Scopus', 251),
(48, '2026', 4, 71, 'Scopus', 252),
(49, '2026', 1, 3, 'Scopus', 253),
(50, '2026', 3, 30, 'Scopus', 254),
(51, '2026', 12, 476, 'Scopus', 255),
(52, '2026', 5, 67, 'Scopus', 256),
(53, '2026', 17, 1034, 'Scopus', 257),
(54, '2026', 10, 255, 'Scopus', 258),
(55, '2026', 6, 122, 'Scopus', 259),
(56, '2026', 3, 27, 'Scopus', 260),
(57, '2026', 2, 14, 'Scopus', 261),
(58, '2026', 8, 258, 'Scopus', 262),
(59, '2026', 9, 186, 'Scopus', 263),
(60, '2026', 10, 242, 'Scopus', 264),
(61, '2026', 2, 13, 'Scopus', 265),
(62, '2026', 8, 261, 'Scopus', 266),
(63, '2026', 27, 2791, 'Scopus', 267),
(64, '2026', 24, 1787, 'Scopus', 268),
(65, '2026', 2, 6, 'Scopus', 269),
(66, '2026', 6, 121, 'Scopus', 270),
(67, '2026', 7, 0, 'Scopus', 271),
(68, '2026', 2, 11, 'Scopus', 272),
(69, '2026', 8, 283, 'Scopus', 273),
(70, '2026', 5, 61, 'Scopus', 274),
(71, '2026', 5, 62, 'Scopus', 275),
(72, '2026', 7, 137, 'Scopus', 276),
(73, '2026', 9, 428, 'Scopus', 277),
(74, '2026', 0, 0, 'Scopus', 278),
(75, '2026', 9, 206, 'Scopus', 279),
(76, '2026', 4, 0, 'Scopus', 280),
(77, '2026', 1, 13, 'Scopus', 281),
(78, '2026', 3, 24, 'Scopus', 282),
(79, '2026', 4, 27, 'Scopus', 283),
(80, '2026', 4, 51, 'Scopus', 284),
(81, '2026', 1, 9, 'Scopus', 285),
(82, '2026', 1, 1, 'Scopus', 286),
(83, '2026', 6, 0, 'Scopus', 287),
(84, '2026', 2, 0, 'Scopus', 288),
(85, '2026', 7, 0, 'Scopus', 289),
(86, '2026', 2, 0, 'Scopus', 290),
(87, '2026', 4, 0, 'Scopus', 291);

-- --------------------------------------------------------

--
-- Table structure for table `tbl_ip_record`
--

CREATE TABLE `tbl_ip_record` (
  `ip_id` int(11) NOT NULL,
  `ip_title` varchar(500) NOT NULL,
  `ip_type` enum('Patent','Copyright','Trademark','Industrial Design','Trade Secret','Others') NOT NULL DEFAULT 'Patent',
  `ip_number` varchar(100) DEFAULT NULL COMMENT 'MyIPO registration number e.g. PI2024XXXXXX',
  `inventors` text DEFAULT NULL COMMENT 'All inventor names in order',
  `country` varchar(50) DEFAULT NULL COMMENT 'e.g. Malaysia, USA, PCT International',
  `filing_date` date DEFAULT NULL,
  `grant_date` date DEFAULT NULL COMMENT 'Date IP was granted or registered',
  `registration_status` varchar(20) NOT NULL DEFAULT 'Filed' COMMENT 'FRT IP status: Filed / Awarded',
  `data_id` int(11) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci COMMENT='Intellectual property records (patents, copyrights, trademarks)';

--
-- Dumping data for table `tbl_ip_record`
--

INSERT INTO `tbl_ip_record` (`ip_id`, `ip_title`, `ip_type`, `ip_number`, `inventors`, `country`, `filing_date`, `grant_date`, `registration_status`, `data_id`) VALUES
(1, 'Outdoor Parking Management System', 'Copyright', 'LY2019007707', 'Abd Kadir Mahamad', 'Malaysia', NULL, NULL, 'Awarded', 89),
(2, 'Indoor Locating Based on Bluetooth Low Energy (BLE)', 'Copyright', 'LY2019005562', 'Abd Kadir Mahamad', 'Malaysia', NULL, NULL, 'Awarded', 90),
(3, 'Indoor Notification System for Blind People using Visible Light Communication', 'Copyright', 'LY2019005564', 'Abd Kadir Mahamad', 'Malaysia', NULL, NULL, 'Awarded', 91),
(4, 'Barcode Document Tracking System', 'Copyright', 'LY2018005482', 'Abd Kadir Mahamad', 'Malaysia', NULL, NULL, 'Awarded', 92),
(5, 'MP3 Player: Point to Point Data Communication Via Visible Light', 'Copyright', 'LY2018005485', 'Abd Kadir Mahamad', 'Malaysia', NULL, NULL, 'Awarded', 93),
(11, 'Feeder of Banana Slicing Machine', 'Copyright', 'LY2021J04394', 'Abd Khalil bin Abd Rahim', 'Malaysia', NULL, NULL, 'Awarded', 120),
(12, 'Semi-Automatic Boiler Machine for Producing Peneram Flour', 'Copyright', 'LY2020000788', 'Abd Khalil bin Abd Rahim', 'Malaysia', NULL, NULL, 'Awarded', 121),
(13, 'Sakti Sang Lebah', 'Copyright', 'LY2021J01932', 'Azeanita Suratkon', 'Malaysia', NULL, NULL, 'Awarded', 143),
(14, 'Dasar Pembangunan Pelajar: Kerangka Perancangan Strategik Model Hussein Global', 'Copyright', 'LY2026J01759', 'Emedya Murniwaty Samsudin', 'Malaysia', NULL, NULL, 'Awarded', 155),
(15, 'Student Development: A Holistic Approach to Empowerment, Innovation and Global Entrepreneurship', 'Copyright', 'LY2025M03089', 'Emedya Murniwaty Samsudin', 'Malaysia', NULL, NULL, 'Awarded', 156),
(16, 'A Composition and Method for Producing a Cement Fibre Board', 'Patent', 'PI2021003860', 'Emedya Murniwaty Samsudin', 'Malaysia', NULL, NULL, 'Filed', 157),
(17, 'Buku Panduan Konstruk Dan Dimensi Dalam Pengukuran Indeks Paradigma Tauhid', 'Copyright', 'LY2022J00882', 'Azman Hasan', 'Malaysia', NULL, NULL, 'Awarded', 180),
(18, 'Buku Panduan Indeks Paradigma Tauhid', 'Copyright', 'LY2022J00883', 'Azman Hasan', 'Malaysia', NULL, NULL, 'Awarded', 181),
(19, 'Analisis Keputusan Bagi Elemen Pengukuran Indeks Paradigma Tauhid UTHM', 'Copyright', 'LY2022J00886', 'Azman Hasan', 'Malaysia', NULL, NULL, 'Awarded', 182),
(20, 'Model Paradigma Tauhid UTHM', 'Copyright', 'LY2022J00884', 'Azman Hasan', 'Malaysia', NULL, NULL, 'Awarded', 183),
(21, 'Instrumen Pengukuran Indeks Paradigma Tauhid', 'Copyright', 'LY2022J00885', 'Azman Hasan', 'Malaysia', NULL, NULL, 'Awarded', 184),
(22, 'Kerangka Konsep Penerapan Elemen-Elemen Paradigma Tauhid Dalam Kalangan Pelajar', 'Copyright', 'LY2022J00881', 'Azman Hasan', 'Malaysia', NULL, NULL, 'Awarded', 185),
(23, 'Instrumen Penilaian Kualiti Program TVET', 'Copyright', 'LY2025J01423', 'Azmanirah Ab Rahman', 'Malaysia', NULL, NULL, 'Awarded', 197);

-- --------------------------------------------------------

--
-- Table structure for table `tbl_kpi_target`
--

CREATE TABLE `tbl_kpi_target` (
  `kpi_id` int(11) NOT NULL,
  `year` year(4) NOT NULL,
  `faculty_id` int(11) DEFAULT NULL COMMENT 'NULL = institution-wide target',
  `metric` enum('Publications','Grants','H-Index','Research Income (RM)','IP Records','Q1 Publications','Q2 Publications') NOT NULL,
  `target_value` decimal(15,2) NOT NULL,
  `description` varchar(255) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci COMMENT='TNCPI annual KPI targets for dashboard progress tracking';

--
-- Dumping data for table `tbl_kpi_target`
--

INSERT INTO `tbl_kpi_target` (`kpi_id`, `year`, `faculty_id`, `metric`, `target_value`, `description`) VALUES
(1, '2025', NULL, 'Publications', 600.00, 'UTHM institution-wide publication target 2025'),
(2, '2025', NULL, 'Q1 Publications', 80.00, 'Minimum Q1 publications institution-wide'),
(3, '2025', NULL, 'Q2 Publications', 150.00, 'Minimum Q2 publications institution-wide'),
(4, '2025', NULL, 'Grants', 200.00, 'Total active grants institution-wide'),
(5, '2025', NULL, 'H-Index', 12.00, 'Average H-Index target across all lecturers'),
(6, '2025', NULL, 'Research Income (RM)', 5000000.00, 'Total research income target in RM'),
(7, '2025', NULL, 'IP Records', 30.00, 'Minimum IP registrations institution-wide'),
(8, '2025', 1, 'Publications', 80.00, 'FSKTM publication target 2025'),
(9, '2025', 1, 'Q1 Publications', 10.00, 'FSKTM Q1 publication target 2025'),
(10, '2025', 1, 'Grants', 25.00, 'FSKTM active grant target 2025'),
(11, '2025', 1, 'H-Index', 10.00, 'FSKTM average H-Index target 2025'),
(12, '2025', 1, 'Research Income (RM)', 500000.00, 'FSKTM research income target 2025');

-- --------------------------------------------------------

--
-- Table structure for table `tbl_kpi_task`
--

CREATE TABLE `tbl_kpi_task` (
  `task_id` int(11) NOT NULL,
  `tdpp_id` int(11) NOT NULL,
  `lecturer_id` int(11) NOT NULL,
  `task_title` varchar(255) NOT NULL,
  `task_desc` text DEFAULT NULL,
  `task_type` enum('Publication','Grant','H-Index','Research Income','IP','Award') NOT NULL,
  `target_count` int(11) NOT NULL DEFAULT 1,
  `criteria_quartile` enum('Any','Q1','Q2','Q3','Q4') DEFAULT 'Any',
  `criteria_indexing` enum('Any','WOS','Scopus','MyCite') DEFAULT 'Any',
  `criteria_grant_level` enum('Any','Universiti','National','International','Industries') DEFAULT 'Any',
  `criteria_min_amount` decimal(12,2) DEFAULT 0.00,
  `assigned_date` date NOT NULL DEFAULT curdate(),
  `deadline` date NOT NULL,
  `status` enum('Pending','In Progress','Completed','Completed (Late)','Overdue') NOT NULL DEFAULT 'Pending',
  `progress_count` int(11) NOT NULL DEFAULT 0,
  `completed_date` date DEFAULT NULL,
  `created_at` datetime NOT NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `tbl_kpi_task`
--

INSERT INTO `tbl_kpi_task` (`task_id`, `tdpp_id`, `lecturer_id`, `task_title`, `task_desc`, `task_type`, `target_count`, `criteria_quartile`, `criteria_indexing`, `criteria_grant_level`, `criteria_min_amount`, `assigned_date`, `deadline`, `status`, `progress_count`, `completed_date`, `created_at`) VALUES
(1, 1, 1, 'Publish 1 Scopus paper', '', 'Publication', 1, 'Any', 'Any', 'Any', 0.00, '2026-05-23', '2026-09-30', 'Completed', 19, '2026-05-24', '2026-05-23 20:00:08'),
(6, 1, 2, 'Submit 1 publication', '', 'Publication', 1, 'Q3', 'Scopus', 'Any', 0.00, '2026-05-28', '2027-11-30', 'Pending', 0, NULL, '2026-05-28 13:38:48'),
(7, 1, 3, 'Submit 1 publication', '', 'Publication', 1, 'Q3', 'Scopus', 'Any', 0.00, '2026-05-28', '2027-11-30', 'Pending', 0, NULL, '2026-05-28 13:38:48'),
(8, 1, 4, 'Submit 1 publication', '', 'Publication', 1, 'Q3', 'Scopus', 'Any', 0.00, '2026-05-28', '2027-11-30', 'Pending', 0, NULL, '2026-05-28 13:38:48'),
(9, 1, 6, 'Submit 1 publication', '', 'Publication', 1, 'Q3', 'Scopus', 'Any', 0.00, '2026-05-28', '2027-11-30', 'Pending', 0, NULL, '2026-05-28 13:38:48'),
(10, 1, 1, 'Submit 1 publication', '', 'Publication', 1, 'Q3', 'Scopus', 'Any', 0.00, '2026-05-28', '2027-11-30', 'Completed', 3, '2026-05-28', '2026-05-28 13:38:48'),
(11, 1, 5, 'Submit 1 publication', '', 'Publication', 1, 'Q3', 'Scopus', 'Any', 0.00, '2026-05-28', '2027-11-30', 'Pending', 0, NULL, '2026-05-28 13:38:48'),
(12, 1, 1, 'publish 1 publication', '', 'Publication', 1, 'Q1', 'Scopus', 'Any', 0.00, '2026-06-06', '2027-01-06', 'Completed', 1, '2026-06-06', '2026-06-06 19:16:10'),
(13, 3, 1, 'test', '', 'Publication', 1, 'Any', 'Any', 'Any', 0.00, '2026-06-19', '2026-06-27', 'Pending', 0, NULL, '2026-06-19 03:07:05');

-- --------------------------------------------------------

--
-- Table structure for table `tbl_lecturer`
--

CREATE TABLE `tbl_lecturer` (
  `lecturer_id` int(11) NOT NULL,
  `staff_no` varchar(20) NOT NULL COMMENT 'e.g. UTH980234',
  `full_name` varchar(150) NOT NULL,
  `title` varchar(50) DEFAULT NULL COMMENT 'e.g. Dr., Prof., Ts.',
  `position` varchar(100) DEFAULT NULL COMMENT 'e.g. Senior Lecturer, Associate Professor',
  `grade` varchar(10) DEFAULT NULL COMMENT 'JPA grade e.g. DS45, DH52',
  `phone` varchar(20) DEFAULT NULL,
  `faculty_id` int(11) NOT NULL,
  `department` varchar(100) DEFAULT NULL,
  `specialisation` varchar(200) DEFAULT NULL COMMENT 'Field of research expertise',
  `scopus_id` varchar(30) DEFAULT NULL COMMENT 'Scopus Author ID',
  `orcid_id` varchar(30) DEFAULT NULL COMMENT 'ORCID ID e.g. 0000-0002-XXXX-XXXX',
  `researcher_id` varchar(30) DEFAULT NULL COMMENT 'WoS ResearcherID / Publons',
  `lens_id` varchar(30) DEFAULT NULL COMMENT 'Lens.org ID',
  `google_scholar` varchar(255) DEFAULT NULL COMMENT 'Google Scholar profile URL',
  `profile_photo` varchar(255) DEFAULT NULL,
  `research_centre` varchar(150) DEFAULT NULL COMMENT 'COE / COR / Focus Group affiliation',
  `research_group_id` int(11) DEFAULT NULL COMMENT 'FK to tbl_research_group when category=FG',
  `managerial_position` tinyint(1) DEFAULT 0,
  `research_group_category` varchar(20) DEFAULT NULL,
  `status_researcher` varchar(50) DEFAULT NULL,
  `cv_url` varchar(255) DEFAULT NULL COMMENT 'Link to community.uthm.edu.my profile',
  `user_id` int(11) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci COMMENT='UTHM Lecturer profiles';

--
-- Dumping data for table `tbl_lecturer`
--

INSERT INTO `tbl_lecturer` (`lecturer_id`, `staff_no`, `full_name`, `title`, `position`, `grade`, `phone`, `faculty_id`, `department`, `specialisation`, `scopus_id`, `orcid_id`, `researcher_id`, `lens_id`, `google_scholar`, `profile_photo`, `research_centre`, `research_group_id`, `managerial_position`, `research_group_category`, `status_researcher`, `cv_url`, `user_id`) VALUES
(1, 'UTH-ROZLINI', 'Rozlini binti Mohamed', 'Puan', 'Pensyarah Kanan (Senior Lecturer)', 'DS13', '07-4533771', 6, 'Jabatan Kejuruteraan Perisian (Department of Software Engineering)', 'Management Information System; Information Systems; Machine Learning; Bat Algorithm; Feature Selection', '36782800400', '0000-0002-6592-5632', 'AAP-7087-2021', '467113541', '', 'profile_1_1776631348.png', 'Applied Information System (AiS)', NULL, 0, '', '', 'https://community.uthm.edu.my/rozlini', 2),
(2, 'UTH-03341', 'Abd Samad bin Hasan Basari', 'Prof. Dr.', 'Professor', 'VK7', '', 1, 'Jabatan Kejuruteraan Perisian', 'Artificial Intelligence; Predictive Analytics; Soft Computing; Data Mining', '57188671418', '0000-0002-7895-6585', 'AAL-7526-2021', '462115374', NULL, 'profile_2_1776639450.png', 'Soft Computing and Data Mining Centre (SMC)', NULL, 0, NULL, 'Active Researcher', 'https://community.uthm.edu.my/abdsamad', 3),
(3, 'UTH-00685', 'Azizan bin Ismail', 'Encik', 'Lecturer', NULL, NULL, 1, 'Jabatan Teknologi Maklumat', 'ICT; Information Technology', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 0, NULL, NULL, 'https://community.uthm.edu.my/azizan', 4),
(4, 'UTH-00758', 'Azizul Azhar bin Ramli', 'Prof. Madya Ts. Dr.', 'Associate Professor', NULL, NULL, 1, 'Jabatan Sains Komputer', 'Soft Computing; Neural Networks', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 0, NULL, NULL, 'https://community.uthm.edu.my/azizulazhar', 5),
(5, 'UTH-SHUHAIDA', 'Shuhaida binti Ismail', 'Dr.', 'Senior Lecturer', NULL, NULL, 1, 'Jabatan Kejuruteraan Perisian', 'Information Systems; Software Engineering', NULL, NULL, NULL, NULL, NULL, NULL, 'Applied Information System (AiS)', NULL, 0, NULL, NULL, 'https://community.uthm.edu.my/shuhaida', 6),
(6, 'UTH-NUREIZE', 'Nureize binti Arbaiy', 'Prof. Madya Dr.', 'Associate Professor', NULL, NULL, 1, 'Jabatan Sains Komputer', 'Fuzzy Systems; Decision Making', NULL, NULL, NULL, NULL, NULL, NULL, 'Artificial Intelligence and Data Mining Centre (AIMC)', NULL, 0, NULL, NULL, 'https://community.uthm.edu.my/nureize', 7),
(7, 'UTH2355', 'Dr. Amir Syahmi', NULL, 'Lecturer', NULL, '0189199054', 3, '', 'Management Information System; Information Systems; Machine Learning; Bat Algorithm; Feature Selection', '', '', '', NULL, '', 'profile_7_1776635032.jpeg', '', NULL, 0, NULL, NULL, NULL, 8),
(8, 'UTH-AIMAN', 'Dr. Aiman Hairudin', NULL, 'Lecturer', NULL, '', 2, '', 'IOT', '', '', '', '', NULL, 'profile_8_1776837885.jpg', '', NULL, 0, '', '', NULL, 10),
(12, 'UTH0001', 'Abdul Halim bin Abdul Ghani', 'PROF. MADYA Ir. Ts. Dr.', 'Profesor Madya', 'DS14', '07-4564312', 6, 'Jabatan Kejuruteraan Awam', 'Construction Processes, Structural Engineering, Civil Engineering', NULL, NULL, NULL, NULL, NULL, NULL, 'Structural Dynamics & Computational Engineering (StrucDyCE)', NULL, 1, 'CoR', 'Principal Researcher', NULL, 11),
(13, '12345', 'PM Dr Muaz', NULL, 'Associate Professor', NULL, NULL, 1, NULL, 'IOT, Sensor', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 0, NULL, NULL, NULL, 12),
(14, 'UTH-KADIR', 'Abd Kadir bin Mahamad', 'Prof. Madya Ir. Dr.', 'Associate Professor', 'DS14', '07-4537000', 2, 'Jabatan Kejuruteraan Elektronik', 'Internet of Things; Artificial Intelligence; Deep Learning; Engineering Science', '26423181700', '0000-0002-3985-6549', 'AAK-6589-2020', '461326987', NULL, NULL, 'Internet of Things (IoT) Focus Group', NULL, 1, 'Focus Group', 'Principal Researcher', NULL, 27),
(15, 'UTH-KHALIL', 'Abd Khalil bin Abd Rahmi', 'Hj.', 'Jurutera Pengajar', 'DV10', '07-4538673', 3, 'Jabatan Kejuruteraan Mekanikal', 'Machine Design; CAD; Solid Modelling; Mechanical Engineering', '57193070657', '0000-0002-3160-3651', 'AAR-6414-2021', NULL, NULL, NULL, 'Engineering Design Research Group (EDRG)', NULL, 0, 'Focus Group', 'Principal Researcher', NULL, 28),
(16, 'UTH-ADAM', 'Adam bin Kasani', 'Dr.', 'Senior Lecturer', 'DS13', NULL, 3, 'Jabatan Teknologi Mekanikal', 'Green Energy; Combustion; Flameless Combustor; Thermodynamics', '55190655700', '0000-0002-9551-9774', 'ABC-1646-2021', NULL, NULL, NULL, 'Combustion Research Group (CRG)', NULL, 1, 'Focus Group', 'Principal Researcher', NULL, 29),
(17, 'UTH-AZEANITA', 'Azeanita binti Suratkon', 'Prof. Madya Ts. Dr.', 'Associate Professor', 'DS14', '07-4564226', 6, 'Jabatan Kejuruteraan Awam', 'Construction Management; Sustainable Construction; Heritage Building; Procurement', '56119395100', '0000-0002-4794-3482', 'AAQ-8630-2021', '476723257', NULL, NULL, 'Advanced Built Environment Sustainability (ADVANCED BESTy)', NULL, 1, 'Focus Group', 'Principal Researcher', NULL, 30),
(18, 'UTH-EMEDYA', 'Emedya Murniwaty binti Samsudin', 'Dr.', 'Senior Lecturer', 'DS13', '07-4564323', 6, 'Jabatan Kejuruteraan Awam', 'Acoustics; Natural Fibre Materials; Sound Absorption; Building Services', '57188744291', '0000-0002-7603-9206', 'AAP-6390-2021', '462110459', NULL, NULL, 'Vibration Acoustics and Sound Testing Specialist (VAStest)', NULL, 1, 'Focus Group', 'Principal Researcher', NULL, 31),
(19, 'UTH-HASNIDA', 'Arihasnida binti Ariffin', 'Dr.', 'Senior Lecturer', 'DS13', NULL, 8, 'Jabatan Pendidikan Vokasional', 'Instructional Design and Technology (IDT); TVET; Problem-Based Learning; Web-Based Learning', '57195115083', '0000-0001-9453-9530', 'AAQ-4651-2021', '468484644', NULL, NULL, 'Instructional Design and Technology (IDT)', NULL, 1, 'Focus Group', 'Principal Researcher', NULL, 32),
(20, 'UTH-AZMAN', 'Azman bin Hasan', 'Assoc. Prof. Ts. Dr.', 'Associate Professor', 'DS14', '07-4564120', 8, 'Jabatan Pendidikan Vokasional', 'TVET; Green Competency; Research Methodology; Competency-Based Training; Tawhidic Paradigm', '59211173000', '0000-0002-9672-0576', 'Hasan, A', NULL, NULL, NULL, 'Experiential Learning (ExL)', NULL, 1, 'Focus Group', 'Principal Researcher', NULL, 33),
(21, 'UTH-AZMANIRAH', 'Azmanirah binti Ab Rahman', 'Ts. Dr.', 'Senior Lecturer', 'DS13', NULL, 8, 'Jabatan Pendidikan Vokasional', 'Measurement and Evaluation; TVET Assessment; Rasch Measurement Model; Competency Assessment; Rubric Development', '57198347588', '0000-0003-2903-5242', 'AAQ-8520-2021', '487996227', NULL, NULL, 'Testing, Evaluation, Assessment and Measurement (TEAM)', NULL, 1, 'Focus Group', 'Principal Researcher', NULL, 34),
(22, '00242', 'Hatijah binti Basri', NULL, NULL, 'DS53/54', NULL, 4, 'JTS', NULL, '55146341100', '0000-0002-0211-7267', 'AAP-6327-2021', '461993640', NULL, NULL, NULL, 11, 1, 'FG', 'Principal Researcher', NULL, 35),
(23, '00287', 'Mohamad Zaky bin Noh', NULL, NULL, 'DS53/54', NULL, 4, 'JFK', NULL, '23098329900', '0000-0003-1404-6301', 'AAS-9412-2021', '483102953', NULL, NULL, NULL, 4, 1, 'FG', 'Principal Researcher', NULL, 36),
(24, '00289', 'Zaidi bin Embong', NULL, NULL, 'VK07', NULL, 4, 'JFK', NULL, '57190288286', '0000-0003-0841-7890', 'AAF-8380-2019', '415633779', NULL, NULL, 'Others', NULL, 1, 'External', 'Others', NULL, 37),
(25, '00301', 'Rosmila binti Abdul Kahar', NULL, NULL, 'DS53/54', NULL, 4, 'JFK', NULL, '51565390000', '0000-0003-3561-1381', 'AAO-9778-2021', '462935141', NULL, NULL, NULL, 3, 0, 'CoR', 'Principal Researcher', NULL, 38),
(26, '00370', 'Fazlina binti Aman', NULL, NULL, 'DS53/54', NULL, 4, 'JMS', NULL, '36190370300', '0000-0002-7310-106X', 'K-3446-2016', '461978213', NULL, NULL, NULL, 1, 0, 'CoR', 'Principal Researcher', NULL, 39),
(27, '00388', 'Zalilah Murni binti Mat Ali @ Yunus', NULL, NULL, 'DS51/52', NULL, 4, 'JFK', NULL, '15749649400', '0000-0002-1510-7965', 'AAP-6317-2021', '388085427', NULL, NULL, NULL, 6, 1, 'FG', 'Principal Researcher', NULL, 40),
(28, '00397', 'Mohd Arif bin Agam', NULL, NULL, 'VK07', NULL, 4, 'JFK', NULL, '23992016400', '0000-0002-2014-0428', 'E-2172-2016', '473234267', NULL, NULL, NULL, 4, 0, 'FG', 'Principal Researcher', NULL, 41),
(29, '00409', 'Mohd Kamarulzaki bin Mustafa', NULL, NULL, 'VK07', NULL, 4, 'JFK', NULL, '35243257700', '0000-0003-2451-8595', 'AAO-9802-2021', '46298967', NULL, NULL, NULL, 3, 1, 'CoR', 'Principal Researcher', NULL, 42),
(30, '00417', 'Azme bin Khamis', NULL, NULL, 'VU06', NULL, 4, 'JMS', NULL, '12783981300', '0000-0003-2097-0074', 'AAR-6882-2021', '462926783', NULL, NULL, NULL, 9, 1, 'FG', 'Principal Researcher', NULL, 43),
(31, '00742', 'Kek Sie Long', NULL, NULL, 'DS51/52', NULL, 4, 'JMS', NULL, '35776335100', '0000-0003-0425-4422', 'H-6498-2011', '459168865', NULL, NULL, NULL, 7, 1, 'FG', 'Head of the Group', NULL, 44),
(32, '00749', 'Cik Sri Mazzura binti Muhammad Basri', NULL, NULL, 'DS51/52', NULL, 4, 'JMS', NULL, '57200528355', '0000-0001-6732-9749', 'AAP-8159-2021', '463182786', NULL, NULL, NULL, 7, 0, 'FG', 'Principal Researcher', NULL, 45),
(33, '00750', 'Sabariah binti Saharan', NULL, NULL, 'DS51/52', NULL, 4, 'JMS', NULL, '57191258736', '0000-0002-6590-0267', 'AAR-5000-2021', '462930063', NULL, NULL, NULL, 9, 1, 'FG', 'Principal Researcher', NULL, 46),
(34, '00751', 'Mahathir bin Mohamad', NULL, NULL, 'DS51/52', NULL, 4, 'JMS', NULL, '56654903900', '0000-0002-0838-0277', 'AAR-6726-2021', NULL, NULL, NULL, NULL, 7, 0, 'FG', 'Principal Researcher', NULL, 47),
(35, '00784', 'Noor Azliza binti Abd Latif', NULL, NULL, 'DS51/52', NULL, 4, 'JMS', NULL, NULL, '0000-0002-5924-2982', NULL, NULL, NULL, NULL, NULL, 7, 0, 'FG', 'Principal Researcher', NULL, 48),
(36, '00815', 'Noorzehan Fazahiyah binti Md Shab', NULL, NULL, 'DS51/52', NULL, 4, 'JMS', NULL, '57194325563', '0000-0002-6791-8292', 'AAQ-6949-2021', '462933959', NULL, NULL, NULL, 7, 0, 'FG', 'Principal Researcher', NULL, 49),
(37, '00867', 'Norhaidah binti Mohd Asrah', NULL, NULL, 'DS51/52', NULL, 4, 'JMS', NULL, '55569934500', '0000-0002-9769-0962', 'AAP-1571-2020', '462932260', NULL, NULL, NULL, 9, 1, 'FG', 'Principal Researcher', NULL, 50),
(38, '00922', 'Muhamad Ghazali bin Kamardan', NULL, NULL, 'DS51/52', NULL, 4, 'JMS', NULL, '51565390000', '0000-0002-0017-5770', 'ABE-1548-2021', NULL, NULL, NULL, NULL, 7, 0, 'FG', 'Principal Researcher', NULL, 51),
(39, '01003', 'Syahirbanun binti Isa', NULL, NULL, 'DS51/52', NULL, 4, 'JMS', NULL, '36806239200', '0000-0002-4378-3223', 'AAF-7697-2019', '463768086', NULL, NULL, NULL, 8, 0, 'FG', 'Principal Researcher', NULL, 52),
(40, '01045', 'Phang Chang', NULL, NULL, 'DS53/54', NULL, 4, 'JMS', NULL, '57189006041', '0000-0002-0291-3327', 'O-5449-2019', '462267924', NULL, NULL, NULL, 1, 1, 'CoR', 'Head of the Group', NULL, 53),
(41, '01104', 'Maria Elena binti Nor', NULL, NULL, 'DS51/52', NULL, 4, 'JMS', NULL, '55354107200', '0000-0003-2269-9329', 'AAR-5835-2021', '473259042', NULL, NULL, NULL, 9, 0, 'FG', 'Principal Researcher', NULL, 54),
(42, '01120', 'Mohd Saifullah bin Rusiman', NULL, NULL, 'DS53/54', NULL, 4, 'JMS', NULL, '55062179100', '0000-0001-8255-9884', 'R-6396-2019', '411269639', NULL, NULL, NULL, 12, 1, 'FG', 'Principal Researcher', NULL, 55),
(43, '01136', 'Kamil bin Khalid', NULL, NULL, 'DS51/52', NULL, 4, 'JMS', NULL, '57191261704', '0000-0002-2169-2099', 'AAS-8510-2021', NULL, NULL, NULL, NULL, 8, 0, 'FG', 'Principal Researcher', NULL, 56),
(44, '01150', 'Norziha binti Che Him', NULL, NULL, 'DS51/52', NULL, 4, 'JMS', NULL, '57194396660', '0000-0001-9668-0490', 'AAP-8136-2021', '462942019', NULL, NULL, NULL, 9, 0, 'FG', 'Principal Researcher', NULL, 57),
(45, '01404', 'Ahmad Hadi bin Ali', NULL, NULL, 'DS53/54', NULL, 4, 'JFK', NULL, '37012579400', '0000-0003-2945-1000', 'O-7860-2018', '446318621', NULL, NULL, NULL, 3, 1, 'CoR', 'Head of the Group', NULL, 58),
(46, '01414', 'Balkis binti Haji A.talip', NULL, NULL, 'DS53/54', NULL, 4, 'JTS', NULL, '57196043795', '0000-0001-7197-6375', 'AAM-8209-2021', '463182045', NULL, NULL, NULL, 11, 1, 'FG', 'Principal Researcher', NULL, 59),
(47, '01466', 'Hamizah binti Mohd Safuan', NULL, NULL, 'DS53/54', NULL, 4, 'JMS', NULL, '55131002800', '0000-0002-3761-8096', 'A-6502-2016', '446449160', NULL, NULL, NULL, 1, 0, 'CoR', 'Principal Researcher', NULL, 60),
(48, '01529', 'Lee Siaw Chong', NULL, NULL, 'DS45', NULL, 4, 'JMS', NULL, '19640154500', '0000-0001-6280-3309', 'AAP-8132-2021', '473125781', NULL, NULL, NULL, 7, 0, 'FG', 'Principal Researcher', NULL, 61),
(49, '01587', 'Fahmiruddin bin Esa', NULL, NULL, 'DS51/52', NULL, 4, 'JFK', NULL, '54388708000', '0000-0003-3368-179X', 'AAQ-4711-2021', '483058968', NULL, NULL, NULL, 4, 1, 'FG', 'Principal Researcher', NULL, 62),
(50, '01602', 'Syahira binti Mansur', NULL, NULL, 'DS51/52', NULL, 4, 'JMS', NULL, '55669906600', '0000-0003-0057-9035', 'AAH-4368-2021', '446464713', NULL, NULL, NULL, 1, 1, 'CoR', 'Principal Researcher', NULL, 63),
(51, '01613', 'Mohd Asrul Affendi bin Abdullah', NULL, NULL, 'DS53/54', NULL, 4, 'JMS', NULL, '57191261364', '0000-0003-0044-8289', 'H 81102018', '463043655', NULL, NULL, NULL, 9, 1, 'FG', 'Principal Researcher', NULL, 64),
(52, '01679', 'Noor Azura binti Awang', NULL, NULL, 'DS53/54', NULL, 4, 'JFK', NULL, '6503953753', '0000-0001-6146-3728', 'F-7746-2019', '473130359', NULL, NULL, NULL, 3, 1, 'CoR', 'Principal Researcher', NULL, 65),
(53, '01890', 'Faridah binti Abu Bakar', NULL, NULL, 'DS51/52', NULL, 4, 'JFK', NULL, '55821024400', '0000-0002-5368-9425', 'AAD-7610-2019', '461990717', NULL, NULL, NULL, 3, 1, 'CoR', 'Principal Researcher', NULL, 66),
(54, '01891', 'Mohd Zul Hilmi bin Mayzan', NULL, NULL, 'DS51/52', NULL, 4, 'JFK', NULL, '36995970700', '0000-0002-5801-9498', 'AAR-5462-2021', '476883082', NULL, NULL, NULL, 4, 0, 'FG', 'Principal Researcher', NULL, 67),
(55, '01894', 'Siti Suhana binti Jamaian', NULL, NULL, 'DS53/54', NULL, 4, 'JMS', NULL, '37016249500', '0000-0002-1609-4625', 'AAH-4877-2021', '446721672', NULL, NULL, NULL, 1, 1, 'CoR', 'Principal Researcher', NULL, 68),
(56, '01900', 'Amira Saryati binti Ameruddin', NULL, NULL, 'DS51/52', NULL, 4, 'JFK', NULL, '36611206900', '0000-0001-8988-5535', 'ABE-1556-2021', '470006684', NULL, NULL, NULL, 3, 0, 'CoR', 'Principal Researcher', NULL, 69),
(57, '01913', 'Suliadi Firdaus bin Sufahani', NULL, NULL, 'DS53/54', NULL, 4, 'JMS', NULL, '55382337600', '0000-0001-9723-1494', 'AAQ-3087-2021', '468418264', NULL, NULL, NULL, 12, 1, 'FG', 'Principal Researcher', NULL, 70),
(58, '01915', 'Rohayu binti Mohd Salleh', NULL, NULL, 'DS51/52', NULL, 4, 'JMS', NULL, '57058678300', '0000-0002-1158-5679', 'AAR-5762-2021', '462928776', NULL, NULL, NULL, 9, 1, 'FG', 'Head of the Group', NULL, 71),
(59, '02005', 'Siti Noor Asyikin binti Mohd Razali', NULL, NULL, 'DS51/52', NULL, 4, 'JMS', NULL, '57192414066', '0000-0001-5754-7371', 'ABE-1553-2021', '473258708', NULL, NULL, NULL, 8, 1, 'FG', 'Head of the Group', NULL, 72),
(60, '02007', 'Norzuria binti Ibrahim', NULL, NULL, 'DS51/52', NULL, 4, 'JMS', NULL, '57215610095', '0000-0002-1383-8772', 'AAP-8258-2021', '507035548', NULL, NULL, NULL, 8, 1, 'FG', 'Principal Researcher', NULL, 73),
(61, '02051', 'Azila binti Md Sudin', NULL, NULL, 'DS45', NULL, 4, 'JMS', NULL, '57214958446', '0000-0003-2616-1067', 'AAR-7131-2021', NULL, NULL, NULL, NULL, 1, 0, 'CoR', 'Principal Researcher', NULL, 74),
(62, '02072', 'Kavikumar S/o Jacob', NULL, NULL, 'DS53/54', NULL, 4, 'JMS', NULL, '36182909800', '0000-0002-2314-4600', 'D-2886-2012', '411270071', NULL, NULL, NULL, 8, 0, 'FG', 'Principal Researcher', NULL, 75),
(63, '02102', 'Shakila binti Abdullah', NULL, NULL, 'DS51/52', NULL, 4, 'JFK', NULL, '57008734700', '0000-0002-2643-1410', 'AAO-9786-2021', '462087941', NULL, NULL, NULL, 6, 1, 'FG', 'Head of the Group', NULL, 76),
(64, '02142', 'Rozaini bin Roslan', NULL, NULL, 'VK07', NULL, 4, 'JMS', NULL, '36911710300', '0000-0003-1526-4183', 'A-7110-2016', '412300427', NULL, NULL, NULL, 1, 1, 'CoR', 'Principal Researcher', NULL, 77),
(65, '02239', 'Saliza binti Asman', NULL, NULL, 'DS51/52', NULL, 4, 'JFK', NULL, '52163230500', '0000-0002-2084-3342', 'E-9343-2018', '464370112', NULL, NULL, NULL, 4, 1, 'FG', 'Head of the Group', NULL, 78),
(66, '02307', 'Syazwan Hanani binti Meriam Suhaimy', NULL, NULL, 'DS51/52', NULL, 4, 'JFK', NULL, '55936678900', '0000-0001-8879-0200', 'A-9809-2019', '462415323', NULL, NULL, NULL, 6, 0, 'FG', 'Principal Researcher', NULL, 79),
(67, '02308', 'Ahmad Hassan Sallehudin bin Mohd Sarif', NULL, NULL, 'DS51/52', NULL, 4, 'JFK', NULL, '24465026300', '0000-0001-7613-1742', 'AAP-8199-2021', '459656133', NULL, NULL, NULL, 5, 0, 'FG', 'Principal Researcher', NULL, 80),
(68, '02447', 'Khuneswari a/p P Gopal Pillay', NULL, NULL, 'DS51/52', NULL, 4, 'JMS', NULL, '57205118961', '0000-0001-9111-0931', 'AAP-9184-2021', '463035628', NULL, NULL, NULL, 9, 0, 'FG', 'Principal Researcher', NULL, 81),
(69, '02512', 'Nurun Najwa binti Ruslan', NULL, NULL, 'DS51/52', NULL, 4, 'JFK', NULL, '56866139000', '0000-0002-4705-3498', 'AAO-9796-2021', '462093410', NULL, NULL, NULL, 6, 1, 'FG', 'Principal Researcher', NULL, 82),
(70, '02531', 'Siti Fatimah binti Sabran', NULL, NULL, 'DS51/52', NULL, 4, 'JTS', NULL, '57015258200', '0000-0002-8221-6256', 'AAM-1513-2021', '476953069', NULL, NULL, NULL, 10, 1, 'FG', 'Principal Researcher', NULL, 83),
(71, '02551', 'Siti Fatimah Zaharah binti Mohamad Fuzi', NULL, NULL, 'DS53/54', NULL, 4, 'JTS', NULL, '37107609900', '0000-0003-3802-043X', 'AAS-8831-2021', '389733614', NULL, NULL, NULL, 11, 0, 'FG', 'Principal Researcher', NULL, 84),
(72, '02596', 'Siti Amira binti Othman', NULL, NULL, 'DS51/52', NULL, 4, 'JFK', NULL, '36675405500', '0000-0003-1772-9167', 'AAN-2580-2020', '459169470', NULL, NULL, NULL, 5, 1, 'FG', 'Head of the Group', NULL, 85),
(73, '02597', 'Faridah binti Kormin', NULL, NULL, 'DS53/54', NULL, 4, 'JTS', NULL, '36602782100', '0000-0001-5043-5289', 'AAR-4472-2021', '462949826', NULL, NULL, NULL, 11, 1, 'FG', 'Principal Researcher', NULL, 86),
(74, '02598', 'Aida binti Mustapha', NULL, NULL, 'DS53/54', NULL, 4, 'JMS', NULL, '57200530694', '0000-0002-9077-4995', 'D-1091-2013', '446313323', NULL, NULL, NULL, 1, 1, 'CoR', 'Principal Researcher', NULL, 87),
(75, '02614', 'Mohd Fadzelly bin Abu Bakar', NULL, NULL, 'DS53/54', NULL, 4, 'JTS', NULL, '57218216427', '0000-0002-3589-9533', 'Q-2597-2015', '459169147', NULL, NULL, NULL, 10, 0, 'FG', 'Principal Researcher', NULL, 88),
(76, '02650', 'Suhadir bin Shamsuddin', NULL, NULL, 'DS51/52', NULL, 4, 'JFK', NULL, '57202359117', '0000-0001-6600-8222', 'AAK-2230-2021', '477076823', NULL, NULL, NULL, 4, 1, 'FG', 'Principal Researcher', NULL, 89),
(77, '02664', 'Norhayati binti Muhammad', NULL, NULL, 'DS53/54', NULL, 4, 'JTS', NULL, '54920228700', '0000-0003-2761-0813', 'AAQ-1818-2021', '462952123', NULL, NULL, NULL, 10, 0, 'FG', 'Principal Researcher', NULL, 90),
(78, '02688', 'Norazlin binti Abdullah', NULL, NULL, 'DS51/52', NULL, 4, 'JTS', NULL, '55433263600', '0000-0001-8828-8966', 'J-1745-2017', '462953351', NULL, NULL, NULL, 11, 1, 'FG', 'Head of the Group', NULL, 91),
(79, '02724', 'Furzani binti Pa\'ee', NULL, NULL, 'DS51/52', NULL, 4, 'JTS', NULL, '57196042552', '0000-0002-9449-4544', 'AAQ-6301-2021', '469328474', NULL, NULL, NULL, 10, 0, 'FG', 'Principal Researcher', NULL, 92),
(80, '02727', 'Muhammad Abdul Latiff bin Abu Bakar', NULL, NULL, 'DS53/54', NULL, 4, 'JTS', NULL, '56156779600', '0000-0001-9551-8571', 'N-5021-2016', '469443997', NULL, NULL, NULL, 12, 0, 'FG', 'Principal Researcher', NULL, 93),
(81, '02819', 'Nurul Nadia binti Adnan', NULL, NULL, 'DS51/52', NULL, 4, 'JFK', NULL, '56708365000', '0000-0002-1109-0983', 'AAO-9777-2021', '462942622', NULL, NULL, NULL, 3, 0, 'CoR', 'Principal Researcher', NULL, 94),
(82, '02839', 'Nor Atiqah binti Norazlimi', NULL, NULL, 'DS51/52', NULL, 4, 'JTS', NULL, '56809422200', '0000-0003-3675-2354', 'AAO-9785-2021', '469325525', NULL, NULL, NULL, 12, 0, 'FG', 'Principal Researcher', NULL, 95),
(83, '02994', 'Afishah binti Alias', NULL, NULL, 'DS51/52', NULL, 4, 'JFK', NULL, '37161039900', '0000-0001-9578-6656', 'AAO-9827-2021', '474173929', NULL, NULL, NULL, 3, 0, 'CoR', 'Principal Researcher', NULL, 96),
(84, '03087', 'Kamarul Rahim bin Kamarudin', NULL, NULL, 'DS51/52', NULL, 4, 'JTS', NULL, '57219201202', '0000-0001-5695-838X', 'B-4550-2010', '446313987', NULL, NULL, NULL, 2, 0, 'CoR', 'Principal Researcher', NULL, 97),
(85, '03138', 'Isaudin bin Ismail', NULL, NULL, 'DS51/52', NULL, 4, 'JMS', NULL, NULL, '0000-0002-1966-1672', 'AAY-8503-2021', '344099605', NULL, NULL, NULL, 7, 0, 'FG', 'Principal Researcher', NULL, 98),
(86, '03163', 'Syed Zuhaib Haider Rizvi', NULL, NULL, 'DS51/52', NULL, 4, 'JFK', NULL, '55566509500', '0000-0002-2289-7192', 'AAX-5572-2020', '470022153', NULL, NULL, NULL, 3, 0, 'CoR', 'Principal Researcher', NULL, 99),
(87, '03175', 'Nazirah binti Mohamad Abdullah', NULL, NULL, 'DS51/52', NULL, 4, 'JTS', NULL, '56503115600', '0000-0003-2760-6750', 'AAP-6421-2021', '462937796', NULL, NULL, 'Others', NULL, 0, 'External', 'Others', NULL, 100),
(88, '03234', 'Yap Jing Wei', NULL, NULL, 'DS51/52', NULL, 4, 'JTS', NULL, '57203221499', '0000-0002-3706-5954', 'AAP-9928-2021', NULL, NULL, NULL, NULL, 2, 0, 'CoR', 'Principal Researcher', NULL, 101),
(89, '03279', 'Nur Hafizah binti Malik', NULL, NULL, 'DS51/52', NULL, 4, 'JTS', NULL, '57206357029', '0000-0002-0928-1692', 'AAP-8375-2021', '393292807', NULL, NULL, NULL, 11, 0, 'FG', 'Principal Researcher', NULL, 102),
(90, '03292', 'Aqilah binti Awg Abdul Rahman', NULL, NULL, 'DS51/52', NULL, 4, 'JTS', NULL, '57203587089', '0000-0001-5898-3132', 'ABA-2829-2021', '469327649', NULL, NULL, NULL, 2, 1, 'CoR', 'Head of the Group', NULL, 103),
(91, '03294', 'Munira binti Zainal Abidin', NULL, NULL, 'DS51/52', NULL, 4, 'JTS', NULL, '57220528209', '0000-0002-2784-3732', 'AAP-8185-2021', '471155579', NULL, NULL, NULL, 11, 0, 'FG', 'Principal Researcher', NULL, 104),
(92, '03314', 'Arney binti Sapaat', NULL, NULL, 'DS51/52', NULL, 4, 'JTS', NULL, '55497313000', '0000-0003-1003-7301', 'AAZ-8742-2021', '463086381', NULL, NULL, NULL, 2, 0, 'CoR', 'Principal Researcher', NULL, 105),
(93, '03349', 'Noraini binti Ruslan', NULL, NULL, 'DS51/52', NULL, 4, 'JTS', NULL, '57392166100', '0000-0001-8163-634X', 'AAP-8134-2021', '463086381', NULL, NULL, NULL, 12, 1, 'FG', 'Head of the Group', NULL, 106),
(94, '03363', 'Fazleen Izzany binti Abu Bakar', NULL, NULL, 'DS51/52', NULL, 4, 'JTS', NULL, '57197806258', '0000-0001-5366-0991', 'AAL-1405-2020', '459283577', NULL, NULL, NULL, 10, 1, 'FG', 'Head of the Group', NULL, 107),
(95, '03448', 'Salasiah binti Mohamad', NULL, NULL, 'DS51/52', NULL, 4, 'JTS', NULL, '57220809270', '0000-0003-0767-3198', 'GMX-4380-2022', '461965789', NULL, NULL, NULL, 2, 0, 'CoR', 'Principal Researcher', NULL, 108),
(96, '03542', 'Mohammad Arif Budiman bin Pauzan', NULL, NULL, 'DS45', NULL, 4, 'JFK', NULL, '57194108635', '0000-0002-0882-0711', 'HGE-1637-2022', '486608738', NULL, NULL, NULL, 6, 0, 'FG', 'Principal Researcher', NULL, 109),
(97, '03601', 'Shahidah binti Md. Nor', NULL, NULL, 'DS51/52', NULL, 4, 'JTS', NULL, '57216343068', '0000-0001-6968-6723', 'GLN-5368-2022', '501393552', NULL, NULL, NULL, 11, 0, 'FG', 'Principal Researcher', NULL, 110),
(98, '03499', 'Noor Ummi Hazirah Hani binti Zalkepali @ Zulkefli', NULL, NULL, 'DS45', NULL, 4, 'JFK', NULL, '57204725460', 'nil', 'nil', 'nil', NULL, NULL, 'Others', NULL, 0, 'External', 'Others', NULL, 111),
(99, 'DI230004', 'Muaz Ramzi', NULL, 'Professor', NULL, '0189199054', 3, 'Jabatan Kejuruteraan Perisian (Department of Software Engineering)', 'Software Engineering', '', '', '', '', NULL, 'profile_99_1781690552.jpg', 'Applied Information System (AiS)', NULL, 0, 'FG', 'Principal Researcher', NULL, 112),
(100, 'UTH-ALIF', 'alif maula', NULL, 'Lecturer', NULL, '', 1, '', '', '', '', '', '', NULL, NULL, '', 2, 0, 'FG', '', NULL, 113),
(101, 'UTH-FAEZAH', 'faezah', NULL, 'Professor', NULL, '', 1, '', '', '', '', '', '', NULL, NULL, '', 9, 0, 'FG', '', NULL, 114);

-- --------------------------------------------------------

--
-- Table structure for table `tbl_login_attempt`
--

CREATE TABLE `tbl_login_attempt` (
  `attempt_id` int(11) NOT NULL,
  `ip_address` varchar(45) NOT NULL COMMENT 'IPv4/IPv6 of the request',
  `email` varchar(100) DEFAULT NULL COMMENT 'Email that was tried (for reference)',
  `attempted_at` datetime NOT NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci COMMENT='Failed login attempts for brute-force rate limiting';

-- --------------------------------------------------------

--
-- Table structure for table `tbl_notification`
--

CREATE TABLE `tbl_notification` (
  `notif_id` int(11) NOT NULL,
  `user_id` int(11) NOT NULL,
  `message` text NOT NULL,
  `is_read` tinyint(1) NOT NULL DEFAULT 0,
  `created_at` datetime NOT NULL DEFAULT current_timestamp(),
  `data_id` int(11) DEFAULT NULL COMMENT 'Related research data record if applicable'
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci COMMENT='In-system notifications for submission and validation events';

--
-- Dumping data for table `tbl_notification`
--

INSERT INTO `tbl_notification` (`notif_id`, `user_id`, `message`, `is_read`, `created_at`, `data_id`) VALUES
(1, 2, 'Your publication \"An Improve Unsupervised Discretization...\" has been approved.', 1, '2026-04-20 03:03:29', 10),
(2, 2, 'Your grant Q938 (Mobile Application for Malay Language Learning) has been approved.', 1, '2026-04-20 03:03:29', 2),
(3, 2, 'Your H-Index record for 2025 has been approved.', 0, '2026-04-20 03:03:29', 27),
(4, 1, 'New submission pending validation from Rozlini Mohamed.', 1, '2026-04-20 03:03:29', NULL),
(5, 1, 'New Income submission pending validation from Rozlini binti Mohamed', 0, '2026-04-20 10:46:30', 84),
(6, 9, 'New Income submission pending validation from Rozlini binti Mohamed', 0, '2026-04-20 10:46:30', 84),
(8, 1, 'New Publication submission pending validation from Rozlini binti Mohamed', 0, '2026-04-20 11:12:08', 85),
(9, 9, 'New Publication submission pending validation from Rozlini binti Mohamed', 0, '2026-04-20 11:12:08', 85),
(11, 1, 'New Income submission pending validation from Rozlini binti Mohamed', 0, '2026-04-20 11:12:44', 86),
(12, 9, 'New Income submission pending validation from Rozlini binti Mohamed', 0, '2026-04-20 11:12:44', 86),
(14, 2, 'Your research submission (ID: 85) has been approved.', 0, '2026-04-20 11:15:46', 85),
(15, 1, 'New Publication submission pending validation from Dr. Aiman Hairudin', 0, '2026-04-22 14:05:35', 87),
(16, 9, 'New Publication submission pending validation from Dr. Aiman Hairudin', 0, '2026-04-22 14:05:35', 87),
(18, 10, 'Your research submission (ID: 87) has been approved.', 0, '2026-04-22 14:06:22', 87),
(19, 2, 'New KPI task assigned: Submit 1 publication', 0, '2026-05-23 20:00:08', NULL),
(20, 1, 'New Publication submission pending validation from Rozlini binti Mohamed', 0, '2026-05-24 12:37:51', 88),
(21, 9, 'New Publication submission pending validation from Rozlini binti Mohamed', 0, '2026-05-24 12:37:51', 88),
(23, 2, 'Your research submission (ID: 88) has been approved.', 0, '2026-05-24 12:59:05', 88),
(24, 2, 'KPI task auto-completed (Completed): Submit 1 publication', 0, '2026-05-24 12:59:05', NULL),
(25, 13, 'Lecturer completed KPI (Completed): Submit 1 publication', 0, '2026-05-24 12:59:05', NULL),
(26, 2, 'New KPI task assigned: TEST overdue task', 0, '2026-05-24 19:13:12', NULL),
(27, 3, 'New KPI task assigned: Publish 1 paper (bulk test)', 0, '2026-05-24 19:25:47', NULL),
(28, 4, 'New KPI task assigned: Publish 1 paper (bulk test)', 0, '2026-05-24 19:25:47', NULL),
(29, 5, 'New KPI task assigned: Publish 1 paper (bulk test)', 0, '2026-05-24 19:25:47', NULL),
(30, 3, 'New KPI task assigned: Submit 1 publication', 0, '2026-05-28 13:38:48', NULL),
(31, 4, 'New KPI task assigned: Submit 1 publication', 0, '2026-05-28 13:38:48', NULL),
(32, 5, 'New KPI task assigned: Submit 1 publication', 0, '2026-05-28 13:38:48', NULL),
(33, 7, 'New KPI task assigned: Submit 1 publication', 0, '2026-05-28 13:38:48', NULL),
(34, 2, 'New KPI task assigned: Submit 1 publication', 0, '2026-05-28 13:38:48', NULL),
(35, 6, 'New KPI task assigned: Submit 1 publication', 0, '2026-05-28 13:38:48', NULL),
(36, 2, 'Your research submission (ID: 84) has been approved.', 0, '2026-05-28 18:25:13', 84),
(37, 2, 'KPI task auto-completed (Completed): Submit 1 publication', 0, '2026-05-28 18:25:13', NULL),
(38, 13, 'Lecturer completed KPI (Completed): Submit 1 publication', 0, '2026-05-28 18:25:13', NULL),
(39, 2, 'Your research submission (ID: 86) has been approved.', 0, '2026-05-28 18:25:16', 86),
(40, 1, 'New Publication submission pending validation from Rozlini binti Mohamed', 0, '2026-06-02 15:57:53', 208),
(41, 9, 'New Publication submission pending validation from Rozlini binti Mohamed', 0, '2026-06-02 15:57:53', 208),
(42, 2, 'New KPI task assigned: publish 1 publication', 0, '2026-06-06 19:16:10', NULL),
(43, 1, 'New Publication submission pending validation from Rozlini binti Mohamed', 0, '2026-06-06 19:19:58', 209),
(44, 9, 'New Publication submission pending validation from Rozlini binti Mohamed', 0, '2026-06-06 19:19:58', 209),
(46, 2, 'Your research submission (ID: 209) has been approved.', 0, '2026-06-06 19:20:34', 209),
(47, 2, 'KPI task auto-completed (Completed): publish 1 publication', 0, '2026-06-06 19:20:34', NULL),
(48, 13, 'Lecturer completed KPI (Completed): publish 1 publication', 0, '2026-06-06 19:20:34', NULL),
(49, 2, 'Your research submission (ID: 208) has been rejected. Reason: Need proof', 0, '2026-06-06 19:20:53', 208),
(50, 1, 'New Publication submission pending validation from Rozlini binti Mohamed', 0, '2026-06-13 22:41:41', 210),
(51, 9, 'New Publication submission pending validation from Rozlini binti Mohamed', 0, '2026-06-13 22:41:41', 210),
(53, 1, 'New Grant submission pending validation from Rozlini binti Mohamed', 0, '2026-06-13 22:58:47', 211),
(54, 9, 'New Grant submission pending validation from Rozlini binti Mohamed', 0, '2026-06-13 22:58:47', 211),
(55, 1, 'New Publication submission pending validation from Rozlini binti Mohamed', 0, '2026-06-14 15:42:50', 213),
(56, 9, 'New Publication submission pending validation from Rozlini binti Mohamed', 0, '2026-06-14 15:42:50', 213),
(57, 2, 'New KPI task assigned: test', 0, '2026-06-19 03:07:05', NULL),
(58, 1, 'New Publication submission pending validation from Rozlini binti Mohamed', 0, '2026-06-19 03:15:06', 293),
(59, 9, 'New Publication submission pending validation from Rozlini binti Mohamed', 0, '2026-06-19 03:15:06', 293);

-- --------------------------------------------------------

--
-- Table structure for table `tbl_password_reset`
--

CREATE TABLE `tbl_password_reset` (
  `reset_id` int(11) NOT NULL,
  `email` varchar(100) NOT NULL COMMENT 'Email that requested the reset (matches tbl_user.email)',
  `otp_hash` varchar(255) NOT NULL COMMENT 'bcrypt hash of the 6-digit code (never store the code in plain text)',
  `expires_at` datetime NOT NULL COMMENT 'Code is only valid until this time (e.g. +10 minutes)',
  `attempts` tinyint(4) NOT NULL DEFAULT 0 COMMENT 'How many times verification was tried (lock after a few)',
  `used` tinyint(1) NOT NULL DEFAULT 0 COMMENT '1 = code already consumed, cannot be reused',
  `created_at` datetime NOT NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci COMMENT='One-time codes for the Forgot Password / reset flow';

--
-- Dumping data for table `tbl_password_reset`
--

INSERT INTO `tbl_password_reset` (`reset_id`, `email`, `otp_hash`, `expires_at`, `attempts`, `used`, `created_at`) VALUES
(3, 'di230004@student.uthm.edu.my', '$2y$10$VfFmGLVRjX/lK5gj6KALWOaS5BY6jKiE5W7iaDJTnkr/CGrIJUwli', '2026-06-17 18:23:35', 0, 1, '2026-06-17 18:13:35');

-- --------------------------------------------------------

--
-- Table structure for table `tbl_publication`
--

CREATE TABLE `tbl_publication` (
  `publication_id` int(11) NOT NULL,
  `title` varchar(500) NOT NULL,
  `authors` text DEFAULT NULL COMMENT 'All author names in order',
  `author_role` varchar(50) NOT NULL DEFAULT 'Co-Author' COMMENT 'FRT author role',
  `student_author` tinyint(1) DEFAULT 0,
  `national_collaboration` tinyint(1) DEFAULT 0,
  `international_collaboration` tinyint(1) DEFAULT 0,
  `industries_collaboration` tinyint(1) DEFAULT 0,
  `journal_name` varchar(255) DEFAULT NULL,
  `country` varchar(100) DEFAULT NULL COMMENT 'Country of publication / journal (FRT)',
  `issn` varchar(20) DEFAULT NULL,
  `pub_year` year(4) NOT NULL,
  `volume` varchar(20) DEFAULT NULL,
  `issue` varchar(20) DEFAULT NULL,
  `pages` varchar(30) DEFAULT NULL,
  `pub_type` varchar(50) NOT NULL DEFAULT 'Journal' COMMENT 'FRT publication type',
  `indexing_type` set('Scopus','WoS','MyCite','ERA','ERIC','Others') NOT NULL DEFAULT 'Scopus' COMMENT 'Can be multiple e.g. Scopus,WoS',
  `quartile` enum('Q1','Q2','Q3','Q4','N/A') NOT NULL DEFAULT 'N/A' COMMENT 'SJR / JCR quartile — critical for MyRA KPI scoring',
  `impact_factor` decimal(6,3) DEFAULT NULL COMMENT 'Journal Impact Factor from JCR/Clarivate',
  `doi` varchar(255) DEFAULT NULL COMMENT 'Digital Object Identifier',
  `url` varchar(500) DEFAULT NULL COMMENT 'Full URL to the published paper',
  `data_id` int(11) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci COMMENT='Academic publications — journals, conferences, books';

--
-- Dumping data for table `tbl_publication`
--

INSERT INTO `tbl_publication` (`publication_id`, `title`, `authors`, `author_role`, `student_author`, `national_collaboration`, `international_collaboration`, `industries_collaboration`, `journal_name`, `country`, `issn`, `pub_year`, `volume`, `issue`, `pages`, `pub_type`, `indexing_type`, `quartile`, `impact_factor`, `doi`, `url`, `data_id`) VALUES
(1, 'An Improve Unsupervised Discretization Using Optimization Algorithms For Classification Problems', 'Rozlini Mohamed, Noor Azah Samsudin', 'Corresponding Author', 0, 0, 0, 0, 'Indonesian Journal of Electrical Engineering and Computer Science (IJEECS)', NULL, '25024752', '2024', NULL, '5', '1344', 'Journal', 'Scopus', 'Q3', NULL, NULL, NULL, 10),
(2, 'Analysis And Design Of Diagnosing Pet Diseases Remotely By Fusing Ruled-Based Inference', 'Hanayanti Hafit, Nur Liesa Mohammad Azemi, Ng Ling Li, Munirah Mohd Yusof, Rozlini Mohamed, Ruhaya Ab. Aziz, Ratih Larasati', 'Co-Author', 0, 0, 0, 0, 'Journal of Advanced Research in Applied Sciences and Engineering Technology', NULL, '24621943', '2024', NULL, '10', '207', 'Journal', 'Scopus', 'N/A', NULL, NULL, NULL, 11),
(3, 'A New Discretization Approach Of Bat And K-Means', 'Rozlini Mohamed, Noor Azah Samsudin', 'Corresponding Author', 0, 0, 0, 0, 'International Journal of Advanced Computer Science and Applications (IJACSA)', NULL, '21565570', '2021', NULL, '1', '510', 'Journal', 'Scopus', 'Q2', NULL, NULL, NULL, 12),
(4, 'Malay SMS Spam Detection Tool Using Keyword Filtering Technique', 'Ellya Izatty Hanif, Cik Feresa Mohd Foozy, Isredza Rahmi A. Hamid, Rozlini Mohamed, Munirah Mohd Yusof, Ruhaya Ab. Aziz, Palaniappan Shamala', 'Co-Author', 0, 0, 0, 0, 'Journal of Physics: Conference Series', NULL, '17426596', '2021', NULL, '2', '1', 'Proceeding / Seminar', 'Scopus', 'N/A', NULL, NULL, NULL, 13),
(5, 'Bat Algorithm And K-Means Techniques For Classification Performance Improvement', 'Rozlini Mohamed, Noorhaniza Wahid, Norhanifah Murli, Munirah Mohd Yusof, Muhaini Othman', 'Corresponding Author', 0, 0, 0, 0, 'Indonesian Journal of Electrical Engineering and Computer Science', NULL, '25024752', '2019', NULL, '9', '1411', 'Journal', 'Scopus', 'Q3', NULL, NULL, NULL, 14),
(6, 'Cakelicious: Web App For Designing A Customised Wedding Cakes', 'Muhaini Othman, Mohd Shuqor Nordin, Mohd Hafizul Afifi Abdullah, Munirah Mohd Yusof, Rozlini Mohamed', 'Co-Author', 0, 0, 0, 0, 'International Journal on Informatics Visualization', NULL, '25499610', '2017', NULL, '11', '236', 'Journal', 'Others', 'N/A', NULL, NULL, NULL, 15),
(7, 'Human Resource Management On Cloud', 'Muhaini Othman, Mastura Arif, Mohd Hafizul Afifi Abdullah, Munirah Mohd Yusof, Rozlini Mohamed', 'Co-Author', 0, 0, 0, 0, 'International Journal on Informatics Visualization', NULL, '25499610', '2017', NULL, '11', '260', 'Journal', 'Others', 'N/A', NULL, NULL, NULL, 16),
(8, 'iBid: A Competitive Bidding Environment For Multiscale Tailor', 'Muhaini Othman, Siti Najiha Shamsudin, Mohd Hafizul Afifi Abdullah, Munirah Mohd Yusof, Rozlini Mohamed', 'Co-Author', 0, 0, 0, 0, 'International Journal on Informatics Visualization', NULL, '25499610', '2017', NULL, '11', '256', 'Journal', 'Others', 'N/A', NULL, NULL, NULL, 17),
(9, 'The Effect Of Entry Requirement For Civil Engineering Student Performance', 'Rozlini Mohamed, Amran Ab. Ghani', 'Corresponding Author', 0, 0, 0, 0, 'Journal of Science and Technology', NULL, '2229-846', '2017', '12', NULL, '44', 'Journal', 'MyCite', 'N/A', NULL, NULL, NULL, 18),
(10, 'A Comparative Analysis On Feature Selection Techniques For Classification Problems', 'Munirah M.Y., Rozlini M., Nawi N.M., Wahid N., Shukran M.A.M.', 'Co-Author', 0, 0, 0, 0, 'Journal of Engineering and Applied Sciences', NULL, '1819-6608', '2016', NULL, '11', '13176', 'Journal', 'Others', 'N/A', NULL, NULL, NULL, 19),
(11, 'Generic Assessment Rubric For Computer Programming Courses', 'Aida Mustapha, Noor Azah Samsudin, Nureize Arbaiy, Rozlini Mohamed, Israhmi Hamid', 'Co-Author', 0, 0, 0, 0, 'Turkish Online Journal of Educational Technologies', NULL, '1303-6521', '2016', NULL, '1', '53', 'Journal', 'Scopus', 'Q3', NULL, NULL, NULL, 20),
(12, 'Bat With Dempster Theory For Feature Selection: A Framework', 'Rozlini M., Munirah M.Y., Nawi N.M., Wahid N.', 'Corresponding Author', 0, 0, 0, 0, 'Journal of Scientific Research and Development', NULL, '1115-7569', '2015', NULL, '12', '158', 'Journal', 'Others', 'N/A', NULL, NULL, NULL, 21),
(13, 'Logical Method For Logical Operation Operations Based On Evidential Reasoning', 'R. Mohamed, Junzo Watada', 'Corresponding Author', 0, 0, 0, 0, 'International Journal of Knowledge Engineering and Soft Data Paradigms', NULL, '1755-3210', '2009', NULL, '1', '151', 'Journal', 'Others', 'N/A', NULL, NULL, NULL, 22),
(14, 'Basic Data Type Using C Programming By Example', 'Rozlini Mohamed, Munirah Mohd Yusof', 'Corresponding Author', 0, 0, 0, 0, 'InTouch Publication (ISBN: 9786299616818)', NULL, NULL, '2025', NULL, NULL, NULL, 'Book', 'Others', 'N/A', NULL, NULL, NULL, 23),
(15, 'A Comparison Of Search Engine In Machine Learning Perspectives: Google Search And Bing Search', 'Mohamad Zikri Mohamad Fadzil, Cik Feresa Mohd Foozy, Rozlini Mohamed', 'Co-Author', 0, 0, 0, 0, 'Computational Intelligence Applications Series 3 (UTHM, ISBN: 9789672975571)', NULL, NULL, '2021', NULL, NULL, NULL, 'Book Chapter', 'Others', 'N/A', NULL, NULL, NULL, 24),
(16, 'Android Based Application For Monitoring Patients Health And Medicine Intake', 'Muhaini Othman, Munirah Mohd Yusof, Rozlini Mohamed', 'Co-Author', 0, 0, 0, 0, 'Selected Topics In Information Technology Series 1 (UTHM, ISBN: 9789672110019)', NULL, NULL, '2017', NULL, NULL, NULL, 'Book Chapter', 'Others', 'N/A', NULL, NULL, NULL, 25),
(17, 'Spiking Neural Network: A Review', 'Muhaini Othman, Munirah Mohd Yusof, Rozlini Mohamed', 'Co-Author', 0, 0, 0, 0, 'Computational Intelligence Applications Series 1 (UTHM, ISBN: 9789672110606)', NULL, NULL, '2017', NULL, NULL, NULL, 'Book Chapter', 'Others', 'N/A', NULL, NULL, NULL, 26),
(18, 'Arduino-Based Fingerprint Attendance System: Enhancing Security And Record Integrity In Educational Institutions Through Biometric Technology', 'Ariff Idris, Hanis Syuhada Harrun, Mohd Rizuan Baharon, Yogan Jaya Kumar, Zaheera Zainal Abidin, Abd Samad Hasan Basari et al.', 'Co-Author', 0, 0, 0, 0, 'International Journal of Research and Innovation in Social Science (IJRISS)', NULL, '24546186', '2025', '9', NULL, '5884', 'Journal', 'Scopus', 'Q3', NULL, NULL, NULL, 39),
(19, 'Hybrid Of Viola-Jones And Multi-Block Local Binary Pattern Based On Machine Learning Method For Multiple Angles Rotation Face Detection', 'Waleed Saeed Mahmoud Mahmoud Ali, Abd Samad Hasan Basari, Wan Zulaikha Wan Yaacob, Mohamed Doheir', 'Co-Author', 0, 0, 0, 0, 'International Journal of Engineering Trends and Technology', NULL, '22315381', '2025', '6', NULL, '8', 'Journal', 'Scopus', 'Q3', NULL, NULL, NULL, 40),
(20, 'Impact Of Data Quality Types On Computational Time In Data Source Selection Using Ant Colony Optimization', 'Nor Amalina Mohd Sabri, Abd Samad Hasan Basari, Nurul Akmar Emran', 'Co-Author', 0, 0, 0, 0, 'Journal of Informatics and Web Engineering', NULL, '2821370X', '2025', '10', NULL, '408', 'Journal', 'Scopus', 'N/A', NULL, NULL, NULL, 41),
(21, 'Societies Funds Management System Using Blockchain', 'Jun Xiang Lau, Nur Ziadah Harun, Suziyanti Marjudi, Abd Samad Hasan Basari, Nur Amlya Abd Majid, Roziyani Setik', 'Co-Author', 0, 0, 0, 0, 'Journal of Informatics and Web Engineering', NULL, '2821370X', '2025', '10', NULL, '441', 'Journal', 'Scopus', 'N/A', NULL, NULL, NULL, 42),
(22, 'The Hybrid Local Maximum Distance Algorithm With Dissimilarity-Based Test Case Prioritization For Software Product Line Testing', 'Siti Hawa Mohamed Shareef, Rabatul Aduni Sulaiman, Abd Samad Hasan Basari, Muhammad Arif Shah', 'Co-Author', 0, 0, 0, 0, 'Journal of Soft Computing and Data Mining', NULL, '2716621X', '2025', '12', NULL, '135', 'Journal', 'Scopus', 'N/A', NULL, NULL, NULL, 43),
(23, 'A Systematic Literature Review Of Test Case Prioritization Technique On Software Product Line Testing', 'Siti Hawa Mohamed Shareef, Rabatul Aduni Sulaiman, Abd Samad Hasan Basari', 'Co-Author', 0, 0, 0, 0, 'KSII Transactions on Internet and Information Systems', NULL, '19767277', '2024', '10', NULL, '2872', 'Journal', 'Scopus', 'Q3', NULL, NULL, NULL, 44),
(24, 'Factors And Theoretical Framework That Influence User Acceptance For Electronic Personalized Health Records', 'Yaacob N.M., Basari A.S.H., Ghani M.K.A., Doheir M., Elzamly A.', 'Co-Author', 0, 0, 0, 0, 'Personal and Ubiquitous Computing', NULL, '16174909', '2024', '2', NULL, '29', 'Journal', 'Scopus,WoS', 'Q2', NULL, NULL, NULL, 45),
(25, 'Alleviating Digital Anxiety In Online Teaching: Assessing The Academics Challenges In Digital Transformation', 'Siti Noorsiah Jamaludin, Gede Pramudya Ananta, Abd Samad Hasan Basari', 'Co-Author', 0, 0, 0, 0, 'Journal of Theoretical and Applied Information Technology', NULL, '19928645', '2023', '3', NULL, '2412', 'Journal', 'Scopus', 'Q3', NULL, NULL, NULL, 46),
(26, 'Demystifying Digital Resilience In Online Teaching: Using The Technology Acceptance Model To Magnify Human Factors', 'Siti Noorsiah Jamaludin, Gede Pramudya Ananta, Abd Samad Hasan Basari', 'Co-Author', 0, 0, 0, 0, 'International Journal of Engineering Trends and Technology', NULL, '22315381', '2023', '5', NULL, '197', 'Journal', 'Scopus', 'Q3', NULL, NULL, NULL, 47),
(27, 'Pilot Study On The Adoption Of Cloud Computing In UAE Large Business Organizations', 'Waleed Saeed Mahmoud Mahmoud Ali, Abd Samad Hasan Basari, Zeratul Izzah Mohd Yusoh, Mohamed Doheir', 'Co-Author', 0, 0, 0, 0, 'International Journal of Engineering Trends and Technology', NULL, '23490918', '2023', '3', NULL, '17', 'Journal', 'Scopus', 'Q3', NULL, NULL, NULL, 48),
(28, 'The Hybrid Jaro-Winkler And Manhattan Distance Using Dissimilarity Measure For Test Case Prioritization Approach', 'Siti Hawa Mohamed Shareef, Rabatul Aduni Sulaiman, Abd Samad Hasan Basari', 'Co-Author', 0, 0, 0, 0, 'International Journal of Advanced Computer Science and Applications', NULL, '21565570', '2023', '11', NULL, '1118', 'Journal', 'Scopus', 'Q2', NULL, NULL, NULL, 49),
(29, 'Digital Transformation Strategy: A Systematic Literature Review', 'Siti Noorsiah Jamaludin, Abd Samad Hasan Basari', 'Co-Author', 0, 0, 0, 0, 'Social and Management Research Journal', NULL, '16757017', '2022', '2', NULL, '35', 'Journal', 'MyCite', 'N/A', NULL, NULL, NULL, 50),
(30, 'Novel Hybrid Trauma Injury Classification Based On Trauma Revise Injury Severity Score (TRISS) And Visum Et Repertum (VER) Features', 'Mohd Hadyan Wardhana, Abd Samad Hasan Basari, Nuzulha Khilwani Ibrahim, Wan Zulaikha Wan Yaacob', 'Co-Author', 0, 0, 0, 0, 'International Journal of Engineering Trends and Technology', NULL, '22315831', '2022', '7', NULL, '462', 'Journal', 'Scopus', 'Q3', NULL, NULL, NULL, 51),
(31, 'Acceptance Of Electronic Health Records In Traditional Malay Medicine: An Exploratory Prototyping Approach', 'Ikram R.R.R., Ghani M.K.A., Salahuddin L., Naim M.H.M., Idris A., Choon N.H., Kanchymalay K., Basari A.S.H. et al.', 'Co-Author', 0, 0, 0, 0, 'International Journal of Integrated Engineering', NULL, '2229838X', '2021', NULL, NULL, '40', 'Journal', 'Scopus', 'N/A', NULL, NULL, NULL, 52),
(32, 'Enhancement Face Detection Using Viola-Jones And Multi-Block Local Binary Pattern', 'Yaacob W.Z.W., Basari A.S.H., Ibrahim N.K., Idris A.', 'Co-Author', 0, 0, 0, 0, 'International Journal of Engineering Trends and Technology', NULL, '23490918', '2021', NULL, NULL, '114', 'Journal', 'Scopus', 'Q3', NULL, NULL, NULL, 53),
(33, 'Technology Acceptance Model (TAM) For Mobile Durian Plantation Apps (Pro Durian): The Analysis For Malaysian Farmers', 'Noraziahtulhidayu Kamarudin, Aiman Yusoff, Abd Samad Hasan Basari, Noor Zuraidin bin Mohd Safar, Mohd Hatta Hussin', 'Co-Author', 0, 0, 0, 0, 'IEEE Conference Proceedings', NULL, '9798350337525', '2023', NULL, NULL, '1', 'Proceeding / Seminar', 'Scopus', 'N/A', NULL, NULL, NULL, 54),
(34, 'Arduino-Based Fingerprint Attendance System: Enhancing Security And Record Integrity In Educational Institutions Through Biometric Technology', 'Ariff Idris, Hanis Syuhada Harrun, Mohd Rizuan Baharon, Yogan Jaya Kumar, Zaheera Zainal Abidin, Abd Samad Hasan Basari et al.', 'Co-Author', 0, 0, 0, 0, 'International Journal of Research and Innovation in Social Science (IJRISS)', NULL, '24546186', '2025', '9', NULL, '5884', 'Journal', 'Scopus', 'Q3', NULL, NULL, NULL, 67),
(35, 'Hybrid Of Viola-Jones And Multi-Block Local Binary Pattern Based On Machine Learning Method For Multiple Angles Rotation Face Detection', 'Waleed Saeed Mahmoud Mahmoud Ali, Abd Samad Hasan Basari, Wan Zulaikha Wan Yaacob, Mohamed Doheir', 'Co-Author', 0, 0, 0, 0, 'International Journal of Engineering Trends and Technology', NULL, '22315381', '2025', '6', NULL, '8', 'Journal', 'Scopus', 'Q3', NULL, NULL, NULL, 68),
(36, 'Impact Of Data Quality Types On Computational Time In Data Source Selection Using Ant Colony Optimization', 'Nor Amalina Mohd Sabri, Abd Samad Hasan Basari, Nurul Akmar Emran', 'Co-Author', 0, 0, 0, 0, 'Journal of Informatics and Web Engineering', NULL, '2821370X', '2025', '10', NULL, '408', 'Journal', 'Scopus', 'N/A', NULL, NULL, NULL, 69),
(37, 'Societies Funds Management System Using Blockchain', 'Jun Xiang Lau, Nur Ziadah Harun, Suziyanti Marjudi, Abd Samad Hasan Basari, Nur Amlya Abd Majid, Roziyani Setik', 'Co-Author', 0, 0, 0, 0, 'Journal of Informatics and Web Engineering', NULL, '2821370X', '2025', '10', NULL, '441', 'Journal', 'Scopus', 'N/A', NULL, NULL, NULL, 70),
(38, 'The Hybrid Local Maximum Distance Algorithm With Dissimilarity-Based Test Case Prioritization For Software Product Line Testing', 'Siti Hawa Mohamed Shareef, Rabatul Aduni Sulaiman, Abd Samad Hasan Basari, Muhammad Arif Shah', 'Co-Author', 0, 0, 0, 0, 'Journal of Soft Computing and Data Mining', NULL, '2716621X', '2025', '12', NULL, '135', 'Journal', 'Scopus', 'N/A', NULL, NULL, NULL, 71),
(39, 'A Systematic Literature Review Of Test Case Prioritization Technique On Software Product Line Testing', 'Siti Hawa Mohamed Shareef, Rabatul Aduni Sulaiman, Abd Samad Hasan Basari', 'Co-Author', 0, 0, 0, 0, 'KSII Transactions on Internet and Information Systems', NULL, '19767277', '2024', '10', NULL, '2872', 'Journal', 'Scopus', 'Q3', NULL, NULL, NULL, 72),
(40, 'Factors And Theoretical Framework That Influence User Acceptance For Electronic Personalized Health Records', 'Yaacob N.M., Basari A.S.H., Ghani M.K.A., Doheir M., Elzamly A.', 'Co-Author', 0, 0, 0, 0, 'Personal and Ubiquitous Computing', NULL, '16174909', '2024', '2', NULL, '29', 'Journal', 'Scopus,WoS', 'Q2', NULL, NULL, NULL, 73),
(41, 'Alleviating Digital Anxiety In Online Teaching: Assessing The Academics Challenges In Digital Transformation', 'Siti Noorsiah Jamaludin, Gede Pramudya Ananta, Abd Samad Hasan Basari', 'Co-Author', 0, 0, 0, 0, 'Journal of Theoretical and Applied Information Technology', NULL, '19928645', '2023', '3', NULL, '2412', 'Journal', 'Scopus', 'Q3', NULL, NULL, NULL, 74),
(42, 'Demystifying Digital Resilience In Online Teaching: Using The Technology Acceptance Model To Magnify Human Factors', 'Siti Noorsiah Jamaludin, Gede Pramudya Ananta, Abd Samad Hasan Basari', 'Co-Author', 0, 0, 0, 0, 'International Journal of Engineering Trends and Technology', NULL, '22315381', '2023', '5', NULL, '197', 'Journal', 'Scopus', 'Q3', NULL, NULL, NULL, 75),
(43, 'Pilot Study On The Adoption Of Cloud Computing In UAE Large Business Organizations', 'Waleed Saeed Mahmoud Mahmoud Ali, Abd Samad Hasan Basari, Zeratul Izzah Mohd Yusoh, Mohamed Doheir', 'Co-Author', 0, 0, 0, 0, 'International Journal of Engineering Trends and Technology', NULL, '23490918', '2023', '3', NULL, '17', 'Journal', 'Scopus', 'Q3', NULL, NULL, NULL, 76),
(44, 'The Hybrid Jaro-Winkler And Manhattan Distance Using Dissimilarity Measure For Test Case Prioritization Approach', 'Siti Hawa Mohamed Shareef, Rabatul Aduni Sulaiman, Abd Samad Hasan Basari', 'Co-Author', 0, 0, 0, 0, 'International Journal of Advanced Computer Science and Applications', NULL, '21565570', '2023', '11', NULL, '1118', 'Journal', 'Scopus', 'Q2', NULL, NULL, NULL, 77),
(45, 'Digital Transformation Strategy: A Systematic Literature Review', 'Siti Noorsiah Jamaludin, Abd Samad Hasan Basari', 'Co-Author', 0, 0, 0, 0, 'Social and Management Research Journal', NULL, '16757017', '2022', '2', NULL, '35', 'Journal', 'MyCite', 'N/A', NULL, NULL, NULL, 78),
(46, 'Novel Hybrid Trauma Injury Classification Based On Trauma Revise Injury Severity Score (TRISS) And Visum Et Repertum (VER) Features', 'Mohd Hadyan Wardhana, Abd Samad Hasan Basari, Nuzulha Khilwani Ibrahim, Wan Zulaikha Wan Yaacob', 'Co-Author', 0, 0, 0, 0, 'International Journal of Engineering Trends and Technology', NULL, '22315831', '2022', '7', NULL, '462', 'Journal', 'Scopus', 'Q3', NULL, NULL, NULL, 79),
(47, 'Acceptance Of Electronic Health Records In Traditional Malay Medicine: An Exploratory Prototyping Approach', 'Ikram R.R.R., Ghani M.K.A., Salahuddin L., Naim M.H.M., Idris A., Choon N.H., Kanchymalay K., Basari A.S.H. et al.', 'Co-Author', 0, 0, 0, 0, 'International Journal of Integrated Engineering', NULL, '2229838X', '2021', NULL, NULL, '40', 'Journal', 'Scopus', 'N/A', NULL, NULL, NULL, 80),
(48, 'Enhancement Face Detection Using Viola-Jones And Multi-Block Local Binary Pattern', 'Yaacob W.Z.W., Basari A.S.H., Ibrahim N.K., Idris A.', 'Co-Author', 0, 0, 0, 0, 'International Journal of Engineering Trends and Technology', NULL, '23490918', '2021', NULL, NULL, '114', 'Journal', 'Scopus', 'Q3', NULL, NULL, NULL, 81),
(49, 'Technology Acceptance Model (TAM) For Mobile Durian Plantation Apps (Pro Durian): The Analysis For Malaysian Farmers', 'Noraziahtulhidayu Kamarudin, Aiman Yusoff, Abd Samad Hasan Basari, Noor Zuraidin bin Mohd Safar, Mohd Hatta Hussin', 'Co-Author', 0, 0, 0, 0, 'IEEE Conference Proceedings', NULL, '9798350337525', '2023', NULL, NULL, '1', 'Proceeding / Seminar', 'Scopus', 'N/A', NULL, NULL, NULL, 82),
(50, 'AI analysis', 'rozlina', 'Co-Author', 0, 0, 0, 0, 'Journal', NULL, '', '2026', '', '', '', 'Journal', 'Scopus', 'N/A', NULL, '10.23.456', '', 85),
(51, 'AI Research', 'Aiman', '', 1, 0, 0, 0, 'Journal', NULL, '', '2026', '', '', '', 'Book Chapter', 'WoS', 'Q1', NULL, '', '', 87),
(52, 'sdfsdf', 'author1', 'Co-Author', 0, 0, 0, 0, 'journal', NULL, '', '2026', '', '', '', '', 'Scopus', 'N/A', NULL, '', '', 88),
(53, 'Optimization of Coagulation Process in Water Treatment Plant Using Artificial Intelligence: A Systematic Literature Review', 'Affan Bachri, Abd Kadir Mahamad, Wahyu Mulyo Utomo, Sharifah Saon', 'Co-Author', 0, 0, 0, 0, 'Journal of Robotics and Control (JRC)', NULL, '27155072', '2025', NULL, NULL, NULL, 'Journal', 'Scopus', 'Q2', NULL, NULL, NULL, 98),
(54, 'The Development of Stacking Techniques in Machine Learning for Breast Cancer Detection', 'Lucky Lhaura Van FC, M. Khairul Anam, Saiful Bukhori, Abd Kadir Mahamad, Sharifah Saon', 'Co-Author', 0, 0, 0, 0, 'Journal of Applied Data Sciences', NULL, '27236471', '2025', NULL, NULL, NULL, 'Journal', 'Scopus', 'Q3', NULL, NULL, NULL, 99),
(55, 'A Review: Current Trend of Immersive Technologies for Indoor Navigation and the Algorithms', 'Muhammad Shazmin Sariman, Maisara Othman, Rohaida Mat Akir, Abd Kadir Mahamad', 'Co-Author', 0, 0, 0, 0, 'Pertanika Journal of Science and Technology', NULL, '01287680', '2024', NULL, NULL, NULL, 'Journal', 'Scopus', 'Q3', NULL, NULL, NULL, 100),
(56, 'LoRa Mesh-Based IoT GPS Tracking System for Mountain Climbers', 'Muladi, Hisyam Wijaya, Singgih Dwi Prasetyo, Shipun Anuar Hamzah, Abd Kadir Mahamad', 'Co-Author', 0, 0, 0, 0, 'International Journal of Safety and Security Engineering', NULL, '20419031', '2024', NULL, NULL, NULL, 'Journal', 'Scopus', 'Q3', NULL, NULL, NULL, 101),
(57, 'Aquaponic Monitoring System and Fish Feeding with Favoriot', 'Muhammad Azeem Syazwan Mohd Noordin, Sharifah Saon, Abd Kadir Mahamad, Mazlan Abbas', 'Co-Author', 0, 0, 0, 0, 'International Journal of Interactive Mobile Technologies', NULL, '18657923', '2023', NULL, NULL, NULL, 'Journal', 'Scopus', 'Q3', NULL, NULL, NULL, 102),
(58, 'Interpretation of Bahasa Isyarat Malaysia (BIM) Using SSD-MobileNet-V2 FPNLite and COCO mAP', 'Saiful Bahri I.Z., Saon S., Mahamad A.K., Isa K., Fadlilah U.', 'Co-Author', 0, 0, 0, 0, 'MDPI Information', NULL, '20782489', '2023', NULL, NULL, NULL, 'Journal', 'Scopus', 'Q2', NULL, NULL, NULL, 103),
(65, 'A New Design of Automatic Rabbit Feeding System', 'Mahmod Abd Hakim Mohamad, Mohd Shahir Yahya, Hafsa Mohammad Noor, Abd Khalil Abd Rahim', 'Co-Author', 0, 0, 0, 0, 'International Journal of Business and Technology Management', NULL, '26827646', '2023', NULL, NULL, NULL, 'Journal', 'Scopus', 'N/A', NULL, NULL, NULL, 126),
(66, 'Evaluation of the Banana Slicing Machine Structure Design', 'Mahmod Abd Hakim Mohamad, Yahaya Ramli, Abd Khalil Abd Rahim, Mohd Shahir Yahya', 'Co-Author', 0, 0, 0, 0, 'International Journal of Nanoelectronics and Materials', NULL, '19855761', '2022', NULL, NULL, NULL, 'Journal', 'Scopus', 'Q4', NULL, NULL, NULL, 127),
(67, 'The Effect of Microstructures and Hardness Characteristics of Recycling Aluminium Chip AA6061/Al Powder on Various Sintering Temperatures', 'Muhammad Irfan Ab Kadir, Mohammad Sukri Mustapa, Abd Khalil Abd Rahim', 'Co-Author', 0, 0, 0, 0, 'International Journal of Integrated Engineering', NULL, '26007916', '2018', NULL, NULL, NULL, 'Journal', 'Scopus', 'Q3', NULL, NULL, NULL, 128),
(68, 'Feasibility Study of Waste Printed Circuit Board Recycling Through Manual Dismantling and Hydrometallurgical Process', 'Shafizan Jaibee, Nik Hisyamudin Muhd Nor, Abd Khalil Abd Rahim, Fariza Mohammad', 'Co-Author', 0, 0, 0, 0, 'ARPN Journal of Engineering and Applied Sciences', NULL, '18196608', '2016', NULL, NULL, NULL, 'Journal', 'Scopus', 'Q3', NULL, NULL, NULL, 129),
(69, 'The Effectiveness of Portable Training Set for Hajj Course (P.A.H.A.M) Toward Increasing the Pilgrims Understanding: A Survey', 'Mohd Shahir Yahya, Musli Mohammad, Mustaffa Ibrahim, Abd Khalil Abd Rahim', 'Co-Author', 0, 0, 0, 0, 'ARPN Journal of Engineering and Applied Sciences', NULL, '18196608', '2016', NULL, NULL, NULL, 'Journal', 'Scopus', 'Q3', NULL, NULL, NULL, 130),
(70, 'Experimental Investigation of Flame Stability and Temperature Profiles in an LPG-Fuelled Combustion System for Industrial Hot Air Generation', 'Tiew Por Xiong, Adam Kasani, Shahrin Hisham Amirnordin, Mohd Faizal Mohideen Batcha, Amir Khalid', 'Co-Author', 0, 0, 0, 0, 'Journal of Advanced Research Design', NULL, '22897984', '2026', NULL, NULL, NULL, 'Journal', 'Scopus', 'Q4', NULL, NULL, NULL, 136),
(71, 'Combustion Characteristic of Empty Fruit Bunch from Palm Oil Mill Waste', 'Timothy Otthniel Francio Andu, Shahrin Hisham Amirnordin, Mohd Faizal Mohideen Batcha, Adam Kasani, Amir Khalid', 'Co-Author', 0, 0, 0, 0, 'Journal of Industry, Engineering and Innovation', NULL, '26727382', '2023', NULL, NULL, NULL, 'Journal', 'Scopus', 'N/A', NULL, NULL, NULL, 137),
(72, 'Flow and Thermal Characteristics of Empty Fruit Bunch Drying System Using 3D Simulation Software', 'Khong Wei Ming, Shahrin Hisham Amirnordin, Mohd Faizal Mohideen Batcha, Adam Kasani, Amir Khalid', 'Co-Author', 0, 0, 0, 0, 'Journal of Industry, Engineering and Innovation', NULL, '26727382', '2023', NULL, NULL, NULL, 'Journal', 'Scopus', 'N/A', NULL, NULL, NULL, 138),
(73, 'Experimental Analysis of Dual Inlet Cyclone Separator', 'Amirul Baharuddin, Shahrin Hisham Amirnordin, Adam Kasani, Mohd Faizal Mohideen Batcha', 'Co-Author', 0, 0, 0, 0, 'Journal of Advanced Research in Applied Sciences and Engineering Technology', NULL, '24621943', '2022', NULL, NULL, NULL, 'Journal', 'Scopus', 'Q3', NULL, NULL, NULL, 139),
(74, 'On the Effects of Tangential Air Inlets Distribution Configurations to the Combustion Characteristics of a Direct Injection Liquid Fueled Swirl Flameless Combustor (SFC)', 'Adam K., M. A. Wahid', 'Co-Author', 0, 0, 0, 0, 'Evergreen - Joint Journal of Novel Carbon Resource Sciences & Green Asia Strategy', NULL, '21890420', '2021', NULL, NULL, NULL, 'Journal', 'Scopus', 'Q3', NULL, NULL, NULL, 140),
(75, 'The Effects of Multiple Swirl Generator Inlets Circumferential Distribution to a Liquid Fuelled Ultra-High Swirl Flameless Combustion Characteristics', 'Kasani A., Wahid M.A., Ghazali A.D., Abdulrahman M.B.', 'Co-Author', 0, 0, 0, 0, 'Journal of Advanced Research in Fluid Mechanics and Thermal Sciences', NULL, '22897879', '2020', NULL, NULL, NULL, 'Journal', 'Scopus', 'Q3', NULL, NULL, NULL, 141),
(76, 'Analyzing Criteria for Potential Adaptive Reuse of Pre-War Shophouses: A Multiple Linear Regression Approach', 'Nur Ain Ebas, Suratkon A., Ramlan N.S., Mohd Abdullah M.S., Shafi M.A., Rusiman M.S.', 'Co-Author', 0, 0, 0, 0, 'Journal of Advanced Research Design', NULL, '22897984', '2025', NULL, NULL, NULL, 'Journal', 'Scopus', 'Q4', NULL, NULL, NULL, 148),
(77, 'Evaluating Adaptive Reuse Criteria for Malaysia Pre-War Shophouses: A Correlation Analysis', 'Nur Ain Ebas, Azeanita Suratkon, Muhamad Shahril Mohd Abdullah, Siti Afiqah Muhamad Jamil', 'Co-Author', 0, 0, 0, 0, 'International Journal of Sustainable Construction Engineering and Technology (IJSCET)', NULL, '21803242', '2024', NULL, NULL, NULL, 'Journal', 'Scopus', 'Q3', NULL, NULL, NULL, 149),
(78, 'Tourists Perspectives on Condition of Heritage Buildings and Resiliency of the Heritage Tourism Industry in Melaka', 'Syed Burhanuddin Hilmi Syed Mohamad, Mohammad Ashraf Abdul Rahman, Azeanita Suratkon, Farah Shahrin', 'Co-Author', 0, 0, 0, 0, 'International Journal of Sustainable Construction Engineering and Technology (IJSCET)', NULL, '21803242', '2023', NULL, NULL, NULL, 'Journal', 'Scopus', 'Q3', NULL, NULL, NULL, 150),
(79, 'Working From Home (WFH): Challenges and Practicality for Construction Professional Personnel', 'Azeanita Suratkon, Atiqah Syahmina Azlan', 'Co-Author', 0, 0, 0, 0, 'International Journal of Sustainable Construction Engineering and Technology (IJSCET)', NULL, '21803242', '2021', NULL, NULL, NULL, 'Journal', 'Scopus', 'Q3', NULL, NULL, NULL, 151),
(80, 'Characteristics of Procurement Methods in Malaysia: Comparing Design-Bid-Build, Design-Build and Construction Management', 'Azeanita Suratkon, Riduan Yunus, Rafikullah Deraman', 'Co-Author', 0, 0, 0, 0, 'International Journal of Sustainable Construction Engineering and Technology', NULL, '21803242', '2020', NULL, NULL, NULL, 'Journal', 'Scopus', 'Q3', NULL, NULL, NULL, 152),
(81, 'Indicators for Measuring Satisfaction Towards Design Quality of Building', 'Azeanita Suratkon, Chee-Ming Chan, Safuan Jusoh', 'Co-Author', 0, 0, 0, 0, 'International Journal of GEOMATE', NULL, '21862982', '2016', NULL, NULL, NULL, 'Journal', 'Scopus', 'Q3', NULL, NULL, NULL, 153),
(82, 'A Systematic Literature Review on Factors Affecting the Compatibility of Natural Fibre as Cement Board Reinforcement', 'Hasniza Abu Bakar, Lokman Hakim Ismail, Emedya Murniwaty Samsudin, Nik Mohd Zaini Nik Soh', 'Co-Author', 0, 0, 0, 0, 'Pertanika Journal of Science and Technology', NULL, '22318526', '2025', NULL, NULL, NULL, 'Journal', 'Scopus', 'Q3', NULL, NULL, NULL, 162),
(83, 'Effects of Density Variation on the Physical and Mechanical Properties of Empty Fruit Bunch Cement Board (EFBCB)', 'Mohammad Nasrullah Ridzuan, Hasniza Abu Bakar, Emedya Murniwaty Samsudin, Nik Mohd Zaini Nik Soh', 'Co-Author', 0, 0, 0, 0, 'Pertanika Journal of Science and Technology', NULL, '01287680', '2023', NULL, NULL, NULL, 'Journal', 'Scopus', 'Q3', NULL, NULL, NULL, 163),
(84, 'Effects of Kenaf Fiber Strand Treatment by Sodium Hydroxide on Sound Absorption', 'Nasidi I.N., Ismail L.H., Samsudin E.M., Jaffar M.I.', 'Co-Author', 0, 0, 0, 0, 'Journal of Natural Fibers', NULL, '15440478', '2022', NULL, NULL, NULL, 'Journal', 'Scopus', 'Q1', NULL, NULL, NULL, 164),
(85, 'Effect of Sodium Hydroxide (NaOH) Treatment on Coconut Coir Fibre and Its Effectiveness on Enhancing Sound Absorption Properties', 'Samsudin E.M., Nasidi I.N., Ismail L.H.', 'Co-Author', 0, 0, 0, 0, 'Pertanika Journal of Science and Technology', NULL, '22318534', '2021', NULL, NULL, NULL, 'Journal', 'Scopus', 'Q3', NULL, NULL, NULL, 165),
(86, 'Urban Planning of Sustainable Development Model for Libyan Cities', 'Ahmed A. Elgadi, Izudinshah Abd Wahab, Lokman Hakim Ismail, Fatma Abbas, Emedya Murniwaty Samsudin', 'Co-Author', 0, 0, 0, 0, 'Journal of Islamic Architecture', NULL, '23564644', '2021', NULL, NULL, NULL, 'Journal', 'Scopus', 'Q3', NULL, NULL, NULL, 166),
(87, 'A Review on Physical Factors Influencing Absorption Performance of Fibrous Sound Absorption Material from Natural Fibers', 'Samsudin E.M., Ismail L.H., Kadir A.A.', 'Co-Author', 0, 0, 0, 0, 'ARPN Journal of Engineering and Applied Sciences', NULL, '18196608', '2016', NULL, NULL, NULL, 'Journal', 'Scopus', 'Q3', NULL, NULL, NULL, 167),
(88, 'Revolutionizing Assessment: Unveiling the Collaborative Portfolio Assessment Learning System Prototype Through Feminist Pedagogy', 'Xu Wenjun, Arihasnida Ariffin, Khairul Anuar Abdul Rahman, Suhaizal Hashim', 'Co-Author', 0, 0, 0, 0, 'Journal of Advanced Research Design', NULL, '22897984', '2026', NULL, NULL, NULL, 'Journal', 'Scopus', 'Q4', NULL, NULL, NULL, 173),
(89, 'Integrating Feminist Pedagogy with Digital Innovation in Advertising Art Design Programs in Chinese Higher Vocational and Technical Education', 'Xu Wenjun, Arihasnida Ariffin, Khairul Anuar Abdul Rahman', 'Co-Author', 0, 0, 0, 0, 'Journal of Information Systems Engineering and Management', NULL, '24684376', '2025', NULL, NULL, NULL, 'Journal', 'Scopus', 'Q3', NULL, NULL, NULL, 174),
(90, 'Psychological Stress and Role Management on Construction Technology Industry: Post-Pandemic Challenges', 'Arihasnida Ariffin, Nur Nadia Mohd Faisal, Siti Nur Kamariah Rubani, Norhasyimah Hamzah, Normah Zakaria', 'Co-Author', 0, 0, 0, 0, 'Journal of Advanced Research in Applied Sciences and Engineering Technology', NULL, '24621943', '2024', NULL, NULL, NULL, 'Journal', 'Scopus', 'Q3', NULL, NULL, NULL, 175),
(91, 'Development Augmented Reality of CNC Lathe G-Code Programming', 'Siti Nur Kamariah Rubani, Iffah Izyan Faisal, Arihasnida Ariffin, Norhasyimah Hamzah, Normah Zakaria', 'Co-Author', 0, 0, 0, 0, 'Paper Asia', NULL, '02184540', '2024', NULL, NULL, NULL, 'Journal', 'Scopus', 'N/A', NULL, NULL, NULL, 176),
(92, 'Gender Analysis of Work Readiness Among Vocational Students: A Case Study', 'Mohd Erfy Ismail, Suhaizal Hashim, Anies Faziehan Zakaria, Arihasnida Ariffin, Mohd Hasril Amiruddin', 'Co-Author', 0, 0, 0, 0, 'Journal of Technical Education and Training', NULL, '22298932', '2020', NULL, NULL, NULL, 'Journal', 'Scopus', 'Q3', NULL, NULL, NULL, 177),
(93, 'Visualization Skills Among Engineering Students Using Problem Based Learning Fogarty Model', 'Arihasnida Ariffin, Mohd Ali Samsudin, Ahmad Nurulazam Md Zain, Norhasyimah Hamzah, Mohd Erfy Ismail', 'Co-Author', 0, 0, 0, 0, 'Journal of Technical Education and Training', NULL, '22298932', '2020', NULL, NULL, NULL, 'Journal', 'Scopus', 'Q3', NULL, NULL, NULL, 178),
(94, 'Exploring Domains and Elements for Students Career Pathways in TVET Through an Asset-Based Approach', 'Khairol Anuar Kamri, Azman Hasan, Hairulnizam Mahdin, Yuslizar Kamaruddin, Amir Zal', 'Co-Author', 0, 0, 0, 0, 'Journal of Technical Education and Training', NULL, '22298932', '2025', NULL, NULL, NULL, 'Journal', 'Scopus', 'Q3', NULL, NULL, NULL, 190),
(95, 'Predictive Analytics for Employability in Malaysian TVET with a Hybrid of Regression and Clustering Methods', 'Hairulnizam Mahdin, Heru Nurwarsito, Zirawani Baharum, Khairol Anuar Kamri, Azman Hasan, Su-Cheng Haw', 'Co-Author', 0, 0, 0, 0, 'International Journal on Informatics Visualization', NULL, '25499904', '2025', NULL, NULL, NULL, 'Journal', 'Scopus', 'Q3', NULL, NULL, NULL, 191),
(96, 'The Impact of Competency-Based Training Towards Technical Skills Mastery Among Vocational Education Students', 'Saiful Hadi Masran, Muhammad Hafizul Iskandar Zulkiffle, Azman Hasan, Shinobu Yume Yamaguchi, Fairuz Marian', 'Co-Author', 0, 0, 0, 0, 'Journal of Technical Education and Training', NULL, '22298932', '2025', NULL, NULL, NULL, 'Journal', 'Scopus', 'Q3', NULL, NULL, NULL, 192),
(97, 'Tawhidic Paradigm Index as a Measuring Tool of Tawhidic Practice: A Research in Universiti Tun Hussein Onn Malaysia', 'Halimi Mohd Khalid, Azman Hassan, Shakila Ahmad, Hemmy Abdul Jalal', 'Co-Author', 0, 0, 0, 0, 'Advances in Humanities and Contemporary Studies', NULL, '27734781', '2022', NULL, NULL, NULL, 'Journal', 'Scopus', 'N/A', NULL, NULL, NULL, 193),
(98, 'Teaching Strategies in Mathematics', 'Mohd Bekri Rahim, Jopri Hairunissa, Azman Hassan, Faizal Amin Nur Yunus', 'Co-Author', 0, 0, 0, 0, 'Journal of Advanced Research in Dynamical & Control Systems', NULL, '1943023X', '2020', NULL, NULL, NULL, 'Journal', 'Scopus', 'Q4', NULL, NULL, NULL, 194),
(99, 'Technical Competency for Diploma in Mechatronic Engineering at Polytechnics Malaysia', 'Azman Hasan, Sharifah Nurulhuda Tuan Mohd Yasin, Mohd Fauzi Mohd Yunus', 'Co-Author', 0, 0, 0, 0, 'International Review of Management and Marketing', NULL, '21464405', '2016', NULL, NULL, NULL, 'Journal', 'Scopus', 'Q3', NULL, NULL, NULL, 195),
(100, 'Level of Knowledge in Test Item Construction Among TVET Lecturers', 'Asyiqqin Mazlan, Azmanirah Ab Rahman', 'Co-Author', 0, 0, 0, 0, 'Online Journal for TVET Practitioners', NULL, '22897410', '2025', NULL, NULL, NULL, 'Journal', 'Scopus', 'Q4', NULL, NULL, NULL, 202),
(101, 'Exploring a Necessity of Technical Skills for an Informal Roadside Metalwork Fabrication Apprenticeship Practice', 'Halizah Awang, Jamilu Danyaro Kankia, Rohayu Roddin, Zawawi Daud, Azmanirah Abd Rahman, Zurina Yasak', 'Co-Author', 0, 0, 0, 0, 'Journal of Technical Education and Training', NULL, '22298932', '2021', NULL, NULL, NULL, 'Journal', 'Scopus', 'Q3', NULL, NULL, NULL, 203),
(102, 'Critical Thinking and Problem Solving Skills Comprehension Level Among Vocational Education Undergraduates', 'M. Z. Sharif, M. F. Lee, A. Ab Rahman', 'Co-Author', 0, 0, 0, 0, 'Estudios de Economia Aplicada', NULL, '11333197', '2021', NULL, NULL, NULL, 'Journal', 'Scopus', 'Q4', NULL, NULL, NULL, 204),
(103, 'The Effect of Rubric on Raters Severity and Bias in TVET Laboratory Practice Assessment: Analysis Using Many-Facet Rasch Measurement', 'Azmanirah Ab Rahman, Nurfirdawati Muhammad Hanafi, Yusmarwati Yusof, Marina Ibrahim Mukhtar, Halizah Awang, Anizam Mohamed Yusof', 'Co-Author', 0, 0, 0, 0, 'Journal of Technical Education and Training', NULL, '22298932', '2020', NULL, NULL, NULL, 'Journal', 'Scopus', 'Q3', NULL, NULL, NULL, 205),
(104, 'Exploring the Mastery Level of Critical Thinking and Problem Solving Skill Among the Technical Undergraduate', 'Ming Foong Lee, Siti Nooridayu Mohd Sohod, Azmanirah Ab Rahman', 'Co-Author', 0, 0, 0, 0, 'Journal of Technical Education and Training', NULL, '22298932', '2019', NULL, NULL, NULL, 'Journal', 'Scopus', 'Q3', NULL, NULL, NULL, 206),
(105, 'Investigating Central Tendency in Competency Assessment of Design Electronic Circuit: Analysis Using Many Facet Rasch Measurement (MFRM)', 'Azmanirah Ab Rahman, Jamil Ahmad, Ruhizan Mohamad Yasin, Nurfirdawati Muhamad Hanafi', 'Co-Author', 0, 0, 0, 0, 'International Journal of Information and Education Technology', NULL, '20103689', '2016', NULL, NULL, NULL, 'Journal', 'Scopus', 'N/A', NULL, NULL, NULL, 207),
(106, 'Analysis and design of diagnosing diseases', 'author1', '', 0, 0, 0, 0, 'Journal', NULL, '', '2026', '', '', '', 'Book Chapter', 'Scopus', 'Q1', NULL, '', '', 208),
(107, 'Deep Learning Approaches for Predicting Student Performance in Higher Education', 'Rozlini M., Muaz R', '', 0, 0, 0, 0, 'IEEE Acess', NULL, '', '2026', '', '', '', '', 'Scopus', 'Q1', NULL, '10.1109/CCESS.2025.1234567', '', 209),
(108, 'test', 'Rozlini M., Muaz R', 'UTHM - First Author', 0, 0, 0, 0, 'Journal', 'Malaysia', '', '2026', '', '', '', 'Proceeding / Seminar', 'Scopus', 'Q1', NULL, '', '', 210),
(109, 'test audit', '', 'Corresponding Author', 0, 0, 0, 0, 'Journal', 'Malaysia', '', '2026', '', '', '', 'Book Chapter', 'Scopus,WoS', 'Q2', 999.999, '', '', 212),
(110, 'test testt', 'Aiman', 'Corresponding Author', 0, 0, 0, 0, 'IEEE Acess', 'Malaysia', '', '2026', '', '', '', 'Journal', 'Scopus,WoS', 'Q4', NULL, '', '', 213),
(111, 'abang try', 'Rozlini M., Muaz R', 'Co-Author', 0, 0, 0, 0, 'IEEE Acess', 'Malaysia', '', '2026', '', '', '', 'Journal', 'Scopus', 'N/A', NULL, '', '', 214),
(112, 'research pool', 'Rozlini M.', 'Corresponding Author', 0, 0, 0, 0, 'IEEE Acess', 'Malaysia', '', '2024', '', '', '', 'Others', 'MyCite', 'Q2', NULL, '', '', 292),
(113, 'publication', 'Rozlini M., Muaz R', 'Co-Author', 0, 0, 0, 0, 'IEEE Acess', 'Malaysia', '', '2026', '', '', '', 'Journal', 'Scopus', 'N/A', NULL, '', '', 293);

-- --------------------------------------------------------

--
-- Table structure for table `tbl_report`
--

CREATE TABLE `tbl_report` (
  `report_id` int(11) NOT NULL,
  `report_type` enum('Annual Research Report','Publications Summary','Grants Summary','H-Index Report','Research Income Report','Faculty Performance Report','Individual Lecturer Report') NOT NULL DEFAULT 'Annual Research Report',
  `report_year` year(4) DEFAULT NULL,
  `faculty_filter` varchar(100) DEFAULT NULL COMMENT 'NULL = all faculties',
  `format` enum('Excel','PDF','CSV') NOT NULL DEFAULT 'Excel',
  `date_generated` datetime NOT NULL DEFAULT current_timestamp(),
  `admin_id` int(11) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci COMMENT='Generated institutional research performance reports';

--
-- Dumping data for table `tbl_report`
--

INSERT INTO `tbl_report` (`report_id`, `report_type`, `report_year`, `faculty_filter`, `format`, `date_generated`, `admin_id`) VALUES
(1, '', '2026', '1', 'PDF', '2026-04-20 03:39:32', 1),
(2, '', '2026', NULL, 'Excel', '2026-04-21 17:48:55', 1),
(3, '', '2026', '1', 'Excel', '2026-04-21 18:03:23', 1),
(4, '', '2026', NULL, 'PDF', '2026-04-21 18:03:27', 1),
(5, '', '2026', NULL, 'Excel', '2026-04-21 18:06:58', 1),
(6, '', '2026', '1', 'Excel', '2026-04-21 18:13:48', 1),
(7, '', '2026', NULL, 'Excel', '2026-04-21 18:14:06', 1),
(8, '', '2026', NULL, 'Excel', '2026-04-21 18:14:15', 1),
(9, '', '2026', NULL, 'PDF', '2026-04-21 18:14:24', 1),
(10, 'Individual Lecturer Report', '2026', '1', 'PDF', '2026-04-21 18:15:04', 1),
(11, '', '2026', NULL, 'Excel', '2026-05-20 16:15:16', 1),
(12, '', '2026', NULL, 'PDF', '2026-06-06 19:23:57', 1),
(13, 'Individual Lecturer Report', '2026', NULL, 'PDF', '2026-06-13 16:50:41', 1),
(14, '', '2026', NULL, 'Excel', '2026-06-14 16:20:16', 1),
(15, 'Individual Lecturer Report', '2026', NULL, 'Excel', '2026-06-14 16:20:35', 1),
(16, '', '2026', NULL, 'PDF', '2026-06-15 10:57:03', 1),
(17, '', '2026', NULL, 'PDF', '2026-06-15 11:07:02', 1),
(18, '', '2026', NULL, 'PDF', '2026-06-15 11:11:49', 1),
(19, '', '2026', NULL, 'PDF', '2026-06-15 11:17:16', 1),
(20, '', '2026', NULL, 'PDF', '2026-06-15 11:21:35', 1),
(21, '', '2026', NULL, 'PDF', '2026-06-15 11:25:29', 1),
(22, '', '2026', NULL, 'PDF', '2026-06-15 11:28:53', 1),
(23, '', '2026', NULL, 'PDF', '2026-06-15 11:31:29', 1),
(24, '', '2026', NULL, 'PDF', '2026-06-15 11:34:45', 1),
(25, '', '2026', NULL, 'Excel', '2026-06-15 11:35:07', 1),
(26, '', '2026', NULL, 'PDF', '2026-06-15 11:35:30', 1),
(27, '', '2026', NULL, 'PDF', '2026-06-15 11:39:27', 1),
(28, '', '2026', NULL, 'PDF', '2026-06-15 16:55:52', 1),
(29, '', '2026', NULL, 'PDF', '2026-06-15 17:10:48', 1),
(30, '', '2026', NULL, 'Excel', '2026-06-15 17:11:16', 1),
(31, '', '2026', NULL, 'Excel', '2026-06-15 17:11:27', 1),
(32, '', '2026', NULL, 'Excel', '2026-06-15 17:11:30', 1),
(33, '', '2026', NULL, 'Excel', '2026-06-15 17:11:35', 1),
(34, '', '2026', NULL, 'PDF', '2026-06-15 17:11:39', 1),
(35, '', '2026', NULL, 'PDF', '2026-06-15 17:11:49', 1),
(36, '', '2026', NULL, 'PDF', '2026-06-15 17:48:57', 1),
(37, '', '2026', NULL, 'PDF', '2026-06-16 08:42:51', 1),
(38, '', '2026', NULL, 'PDF', '2026-06-16 13:38:17', 1),
(39, '', '2026', NULL, 'Excel', '2026-06-16 13:39:01', 1),
(40, '', '2026', NULL, 'PDF', '2026-06-16 13:39:17', 1),
(41, '', '2026', NULL, 'PDF', '2026-06-16 13:39:36', 1),
(42, 'Faculty Performance Report', '2026', NULL, 'PDF', '2026-06-17 06:42:05', 1),
(43, '', '2026', NULL, 'PDF', '2026-06-17 10:22:21', 1),
(44, '', '2026', NULL, 'PDF', '2026-06-17 11:35:43', 1),
(45, '', '2026', NULL, 'PDF', '2026-06-17 16:22:25', 1),
(46, '', '2026', NULL, 'PDF', '2026-06-17 16:22:37', 1),
(47, '', '2026', NULL, 'PDF', '2026-06-17 16:22:53', 1),
(48, 'Faculty Performance Report', '2026', NULL, 'PDF', '2026-06-17 16:23:01', 1),
(49, '', '2026', NULL, 'PDF', '2026-06-17 16:24:53', 1),
(50, '', '2026', NULL, 'PDF', '2026-06-17 16:30:25', 1),
(51, '', '2025', NULL, 'PDF', '2026-06-17 16:31:32', 1),
(52, '', '2026', NULL, 'Excel', '2026-06-17 16:31:37', 1),
(53, '', '2026', NULL, 'Excel', '2026-06-17 16:31:43', 1),
(54, '', '2026', NULL, 'Excel', '2026-06-17 16:31:57', 1),
(55, '', '2026', NULL, 'PDF', '2026-06-17 16:34:48', 1),
(56, '', '2026', '1', 'PDF', '2026-06-17 16:35:08', 1),
(57, '', '2026', NULL, 'PDF', '2026-06-17 18:24:19', 1);

-- --------------------------------------------------------

--
-- Table structure for table `tbl_research_data`
--

CREATE TABLE `tbl_research_data` (
  `data_id` int(11) NOT NULL,
  `submission_date` date NOT NULL DEFAULT curdate(),
  `status` enum('Pending','Approved','Rejected') NOT NULL DEFAULT 'Pending',
  `is_deleted` tinyint(1) NOT NULL DEFAULT 0,
  `deleted_at` datetime DEFAULT NULL,
  `deleted_by` int(11) DEFAULT NULL COMMENT 'admin user_id who soft-deleted',
  `remarks` text DEFAULT NULL COMMENT 'Admin feedback / rejection reason',
  `validated_at` datetime DEFAULT NULL COMMENT 'Timestamp of approval or rejection',
  `lecturer_id` int(11) NOT NULL,
  `faculty_id` int(11) DEFAULT NULL,
  `admin_id` int(11) DEFAULT NULL COMMENT 'NULL until admin takes action'
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci COMMENT='Parent research submission record — links to Publication, Grant, HIndex, IP, Income';

--
-- Dumping data for table `tbl_research_data`
--

INSERT INTO `tbl_research_data` (`data_id`, `submission_date`, `status`, `is_deleted`, `deleted_at`, `deleted_by`, `remarks`, `validated_at`, `lecturer_id`, `faculty_id`, `admin_id`) VALUES
(1, '2024-01-01', 'Approved', 0, NULL, NULL, NULL, NULL, 1, 1, 1),
(2, '2024-01-01', 'Approved', 0, NULL, NULL, NULL, NULL, 1, 1, 1),
(3, '2024-01-01', 'Approved', 0, NULL, NULL, NULL, NULL, 1, 1, 1),
(4, '2022-01-01', 'Approved', 0, NULL, NULL, NULL, NULL, 1, 1, 1),
(5, '2021-01-01', 'Approved', 0, NULL, NULL, NULL, NULL, 1, 1, 1),
(6, '2017-01-01', 'Approved', 0, NULL, NULL, NULL, NULL, 1, 1, 1),
(7, '2016-01-01', 'Approved', 0, NULL, NULL, NULL, NULL, 1, 1, 1),
(8, '2015-01-01', 'Approved', 0, NULL, NULL, NULL, NULL, 1, 1, 1),
(9, '2014-01-01', 'Approved', 0, NULL, NULL, NULL, NULL, 1, 1, 1),
(10, '2024-01-01', 'Approved', 0, NULL, NULL, NULL, NULL, 1, 1, 1),
(11, '2024-01-01', 'Approved', 0, NULL, NULL, NULL, NULL, 1, 1, 1),
(12, '2021-01-01', 'Approved', 0, NULL, NULL, NULL, NULL, 1, 1, 1),
(13, '2021-01-01', 'Approved', 0, NULL, NULL, NULL, NULL, 1, 1, 1),
(14, '2019-01-01', 'Approved', 0, NULL, NULL, NULL, NULL, 1, 1, 1),
(15, '2017-01-01', 'Approved', 0, NULL, NULL, NULL, NULL, 1, 1, 1),
(16, '2017-01-01', 'Approved', 0, NULL, NULL, NULL, NULL, 1, 1, 1),
(17, '2017-01-01', 'Approved', 0, NULL, NULL, NULL, NULL, 1, 1, 1),
(18, '2017-01-01', 'Approved', 0, NULL, NULL, NULL, NULL, 1, 1, 1),
(19, '2016-01-01', 'Approved', 0, NULL, NULL, NULL, NULL, 1, 1, 1),
(20, '2016-01-01', 'Approved', 0, NULL, NULL, NULL, NULL, 1, 1, 1),
(21, '2015-01-01', 'Approved', 0, NULL, NULL, NULL, NULL, 1, 1, 1),
(22, '2009-01-01', 'Approved', 0, NULL, NULL, NULL, NULL, 1, 1, 1),
(23, '2025-01-01', 'Approved', 0, NULL, NULL, NULL, NULL, 1, 1, 1),
(24, '2021-01-01', 'Approved', 0, NULL, NULL, NULL, NULL, 1, 1, 1),
(25, '2017-01-01', 'Approved', 0, NULL, NULL, NULL, NULL, 1, 1, 1),
(26, '2017-01-01', 'Approved', 0, NULL, NULL, NULL, NULL, 1, 1, 1),
(27, '2025-01-01', 'Approved', 0, NULL, NULL, NULL, NULL, 1, 1, 1),
(28, '2024-01-01', 'Approved', 0, NULL, NULL, NULL, NULL, 2, 1, 1),
(29, '2024-01-01', 'Approved', 0, NULL, NULL, NULL, NULL, 2, 1, 1),
(30, '2024-01-01', 'Approved', 0, NULL, NULL, NULL, NULL, 2, 1, 1),
(31, '2024-01-01', 'Approved', 0, NULL, NULL, NULL, NULL, 2, 1, 1),
(32, '2024-01-01', 'Approved', 0, NULL, NULL, NULL, NULL, 2, 1, 1),
(33, '2024-01-01', 'Approved', 0, NULL, NULL, NULL, NULL, 2, 1, 1),
(34, '2024-01-01', 'Approved', 0, NULL, NULL, NULL, NULL, 2, 1, 1),
(35, '2024-01-01', 'Approved', 0, NULL, NULL, NULL, NULL, 2, 1, 1),
(36, '2023-01-01', 'Approved', 0, NULL, NULL, NULL, NULL, 2, 1, 1),
(37, '2022-01-01', 'Approved', 0, NULL, NULL, NULL, NULL, 2, 1, 1),
(38, '2022-01-01', 'Approved', 0, NULL, NULL, NULL, NULL, 2, 1, 1),
(39, '2025-01-01', 'Approved', 0, NULL, NULL, NULL, NULL, 2, 1, 1),
(40, '2025-01-01', 'Approved', 0, NULL, NULL, NULL, NULL, 2, 1, 1),
(41, '2025-01-01', 'Approved', 0, NULL, NULL, NULL, NULL, 2, 1, 1),
(42, '2025-01-01', 'Approved', 0, NULL, NULL, NULL, NULL, 2, 1, 1),
(43, '2025-01-01', 'Approved', 0, NULL, NULL, NULL, NULL, 2, 1, 1),
(44, '2024-01-01', 'Approved', 0, NULL, NULL, NULL, NULL, 2, 1, 1),
(45, '2024-01-01', 'Approved', 0, NULL, NULL, NULL, NULL, 2, 1, 1),
(46, '2023-01-01', 'Approved', 0, NULL, NULL, NULL, NULL, 2, 1, 1),
(47, '2023-01-01', 'Approved', 0, NULL, NULL, NULL, NULL, 2, 1, 1),
(48, '2023-01-01', 'Approved', 0, NULL, NULL, NULL, NULL, 2, 1, 1),
(49, '2023-01-01', 'Approved', 0, NULL, NULL, NULL, NULL, 2, 1, 1),
(50, '2022-01-01', 'Approved', 0, NULL, NULL, NULL, NULL, 2, 1, 1),
(51, '2022-01-01', 'Approved', 0, NULL, NULL, NULL, NULL, 2, 1, 1),
(52, '2021-01-01', 'Approved', 0, NULL, NULL, NULL, NULL, 2, 1, 1),
(53, '2021-01-01', 'Approved', 0, NULL, NULL, NULL, NULL, 2, 1, 1),
(54, '2023-01-01', 'Approved', 0, NULL, NULL, NULL, NULL, 2, 1, 1),
(55, '2025-01-01', 'Approved', 0, NULL, NULL, NULL, NULL, 2, 1, 1),
(56, '2024-01-01', 'Approved', 0, NULL, NULL, NULL, NULL, 2, 1, 1),
(57, '2024-01-01', 'Approved', 0, NULL, NULL, NULL, NULL, 2, 1, 1),
(58, '2024-01-01', 'Approved', 0, NULL, NULL, NULL, NULL, 2, 1, 1),
(59, '2024-01-01', 'Approved', 0, NULL, NULL, NULL, NULL, 2, 1, 1),
(60, '2024-01-01', 'Approved', 0, NULL, NULL, NULL, NULL, 2, 1, 1),
(61, '2024-01-01', 'Approved', 0, NULL, NULL, NULL, NULL, 2, 1, 1),
(62, '2024-01-01', 'Approved', 0, NULL, NULL, NULL, NULL, 2, 1, 1),
(63, '2024-01-01', 'Approved', 0, NULL, NULL, NULL, NULL, 2, 1, 1),
(64, '2023-01-01', 'Approved', 0, NULL, NULL, NULL, NULL, 2, 1, 1),
(65, '2022-01-01', 'Approved', 0, NULL, NULL, NULL, NULL, 2, 1, 1),
(66, '2022-01-01', 'Approved', 0, NULL, NULL, NULL, NULL, 2, 1, 1),
(67, '2025-01-01', 'Approved', 0, NULL, NULL, NULL, NULL, 2, 1, 1),
(68, '2025-01-01', 'Approved', 0, NULL, NULL, NULL, NULL, 2, 1, 1),
(69, '2025-01-01', 'Approved', 0, NULL, NULL, NULL, NULL, 2, 1, 1),
(70, '2025-01-01', 'Approved', 0, NULL, NULL, NULL, NULL, 2, 1, 1),
(71, '2025-01-01', 'Approved', 0, NULL, NULL, NULL, NULL, 2, 1, 1),
(72, '2024-01-01', 'Approved', 0, NULL, NULL, NULL, NULL, 2, 1, 1),
(73, '2024-01-01', 'Approved', 0, NULL, NULL, NULL, NULL, 2, 1, 1),
(74, '2023-01-01', 'Approved', 0, NULL, NULL, NULL, NULL, 2, 1, 1),
(75, '2023-01-01', 'Approved', 0, NULL, NULL, NULL, NULL, 2, 1, 1),
(76, '2023-01-01', 'Approved', 0, NULL, NULL, NULL, NULL, 2, 1, 1),
(77, '2023-01-01', 'Approved', 0, NULL, NULL, NULL, NULL, 2, 1, 1),
(78, '2022-01-01', 'Approved', 0, NULL, NULL, NULL, NULL, 2, 1, 1),
(79, '2022-01-01', 'Approved', 0, NULL, NULL, NULL, NULL, 2, 1, 1),
(80, '2021-01-01', 'Approved', 0, NULL, NULL, NULL, NULL, 2, 1, 1),
(81, '2021-01-01', 'Approved', 0, NULL, NULL, NULL, NULL, 2, 1, 1),
(82, '2023-01-01', 'Approved', 0, NULL, NULL, NULL, NULL, 2, 1, 1),
(83, '2025-01-01', 'Approved', 0, NULL, NULL, NULL, NULL, 2, 1, 1),
(84, '2026-04-20', 'Approved', 0, NULL, NULL, '', '2026-05-28 18:25:13', 1, 1, NULL),
(85, '2026-04-20', 'Approved', 0, NULL, NULL, '', '2026-04-20 11:15:46', 1, 1, 1),
(86, '2026-04-20', 'Approved', 0, NULL, NULL, '', '2026-05-28 18:25:16', 1, 1, NULL),
(87, '2026-04-22', 'Approved', 0, NULL, NULL, '', '2026-04-22 14:06:22', 8, 2, 1),
(88, '2026-05-24', 'Approved', 1, '2026-06-14 08:24:33', 1, '', '2026-05-24 12:59:05', 1, 1, NULL),
(89, '2026-05-26', 'Approved', 0, NULL, NULL, NULL, '2026-05-26 21:00:38', 14, 2, NULL),
(90, '2026-05-26', 'Approved', 0, NULL, NULL, NULL, '2026-05-26 21:00:38', 14, 2, NULL),
(91, '2026-05-26', 'Approved', 0, NULL, NULL, NULL, '2026-05-26 21:00:38', 14, 2, NULL),
(92, '2026-05-26', 'Approved', 0, NULL, NULL, NULL, '2026-05-26 21:00:38', 14, 2, NULL),
(93, '2026-05-26', 'Approved', 0, NULL, NULL, NULL, '2026-05-26 21:00:38', 14, 2, NULL),
(94, '2026-05-26', 'Approved', 0, NULL, NULL, NULL, '2026-05-26 21:00:38', 14, 2, NULL),
(95, '2026-05-26', 'Approved', 0, NULL, NULL, NULL, '2026-05-26 21:00:38', 14, 2, NULL),
(96, '2026-05-26', 'Approved', 0, NULL, NULL, NULL, '2026-05-26 21:00:38', 14, 2, NULL),
(97, '2026-05-26', 'Approved', 0, NULL, NULL, NULL, '2026-05-26 21:00:38', 14, 2, NULL),
(98, '2026-05-26', 'Approved', 0, NULL, NULL, NULL, '2026-05-26 21:00:38', 14, 2, NULL),
(99, '2026-05-26', 'Approved', 0, NULL, NULL, NULL, '2026-05-26 21:00:38', 14, 2, NULL),
(100, '2026-05-26', 'Approved', 0, NULL, NULL, NULL, '2026-05-26 21:00:38', 14, 2, NULL),
(101, '2026-05-26', 'Approved', 0, NULL, NULL, NULL, '2026-05-26 21:00:38', 14, 2, NULL),
(102, '2026-05-26', 'Approved', 0, NULL, NULL, NULL, '2026-05-26 21:00:38', 14, 2, NULL),
(103, '2026-05-26', 'Approved', 0, NULL, NULL, NULL, '2026-05-26 21:00:38', 14, 2, NULL),
(104, '2026-05-27', 'Approved', 0, NULL, NULL, NULL, '2026-05-27 02:36:16', 14, 2, NULL),
(120, '2026-05-27', 'Approved', 0, NULL, NULL, NULL, '2026-05-27 02:44:13', 15, 3, NULL),
(121, '2026-05-27', 'Approved', 0, NULL, NULL, NULL, '2026-05-27 02:44:13', 15, 3, NULL),
(122, '2026-05-27', 'Approved', 0, NULL, NULL, NULL, '2026-05-27 02:44:13', 15, 3, NULL),
(123, '2026-05-27', 'Approved', 0, NULL, NULL, NULL, '2026-05-27 02:44:13', 15, 3, NULL),
(124, '2026-05-27', 'Approved', 0, NULL, NULL, NULL, '2026-05-27 02:44:13', 15, 3, NULL),
(125, '2026-05-27', 'Approved', 0, NULL, NULL, NULL, '2026-05-27 02:44:13', 15, 3, NULL),
(126, '2026-05-27', 'Approved', 0, NULL, NULL, NULL, '2026-05-27 02:44:13', 15, 3, NULL),
(127, '2026-05-27', 'Approved', 0, NULL, NULL, NULL, '2026-05-27 02:44:13', 15, 3, NULL),
(128, '2026-05-27', 'Approved', 0, NULL, NULL, NULL, '2026-05-27 02:44:13', 15, 3, NULL),
(129, '2026-05-27', 'Approved', 0, NULL, NULL, NULL, '2026-05-27 02:44:13', 15, 3, NULL),
(130, '2026-05-27', 'Approved', 0, NULL, NULL, NULL, '2026-05-27 02:44:13', 15, 3, NULL),
(131, '2026-05-27', 'Approved', 0, NULL, NULL, NULL, '2026-05-27 02:52:04', 16, 3, NULL),
(132, '2026-05-27', 'Approved', 0, NULL, NULL, NULL, '2026-05-27 02:52:04', 16, 3, NULL),
(133, '2026-05-27', 'Approved', 0, NULL, NULL, NULL, '2026-05-27 02:52:04', 16, 3, NULL),
(134, '2026-05-27', 'Approved', 0, NULL, NULL, NULL, '2026-05-27 02:52:04', 16, 3, NULL),
(135, '2026-05-27', 'Approved', 0, NULL, NULL, NULL, '2026-05-27 02:52:04', 16, 3, NULL),
(136, '2026-05-27', 'Approved', 0, NULL, NULL, NULL, '2026-05-27 02:52:04', 16, 3, NULL),
(137, '2026-05-27', 'Approved', 0, NULL, NULL, NULL, '2026-05-27 02:52:04', 16, 3, NULL),
(138, '2026-05-27', 'Approved', 0, NULL, NULL, NULL, '2026-05-27 02:52:04', 16, 3, NULL),
(139, '2026-05-27', 'Approved', 0, NULL, NULL, NULL, '2026-05-27 02:52:04', 16, 3, NULL),
(140, '2026-05-27', 'Approved', 0, NULL, NULL, NULL, '2026-05-27 02:52:04', 16, 3, NULL),
(141, '2026-05-27', 'Approved', 0, NULL, NULL, NULL, '2026-05-27 02:52:04', 16, 3, NULL),
(142, '2026-05-27', 'Approved', 0, NULL, NULL, NULL, '2026-05-27 02:56:43', 17, 6, NULL),
(143, '2026-05-27', 'Approved', 0, NULL, NULL, NULL, '2026-05-27 02:56:43', 17, 6, NULL),
(144, '2026-05-27', 'Approved', 0, NULL, NULL, NULL, '2026-05-27 02:56:43', 17, 6, NULL),
(145, '2026-05-27', 'Approved', 0, NULL, NULL, NULL, '2026-05-27 02:56:43', 17, 6, NULL),
(146, '2026-05-27', 'Approved', 0, NULL, NULL, NULL, '2026-05-27 02:56:43', 17, 6, NULL),
(147, '2026-05-27', 'Approved', 0, NULL, NULL, NULL, '2026-05-27 02:56:43', 17, 6, NULL),
(148, '2026-05-27', 'Approved', 0, NULL, NULL, NULL, '2026-05-27 02:56:43', 17, 6, NULL),
(149, '2026-05-27', 'Approved', 0, NULL, NULL, NULL, '2026-05-27 02:56:43', 17, 6, NULL),
(150, '2026-05-27', 'Approved', 0, NULL, NULL, NULL, '2026-05-27 02:56:43', 17, 6, NULL),
(151, '2026-05-27', 'Approved', 0, NULL, NULL, NULL, '2026-05-27 02:56:43', 17, 6, NULL),
(152, '2026-05-27', 'Approved', 0, NULL, NULL, NULL, '2026-05-27 02:56:43', 17, 6, NULL),
(153, '2026-05-27', 'Approved', 0, NULL, NULL, NULL, '2026-05-27 02:56:43', 17, 6, NULL),
(154, '2026-05-27', 'Approved', 0, NULL, NULL, NULL, '2026-05-27 04:07:12', 18, 6, NULL),
(155, '2026-05-27', 'Approved', 0, NULL, NULL, NULL, '2026-05-27 04:07:12', 18, 6, NULL),
(156, '2026-05-27', 'Approved', 0, NULL, NULL, NULL, '2026-05-27 04:07:12', 18, 6, NULL),
(157, '2026-05-27', 'Approved', 0, NULL, NULL, NULL, '2026-05-27 04:07:12', 18, 6, NULL),
(158, '2026-05-27', 'Approved', 0, NULL, NULL, NULL, '2026-05-27 04:07:12', 18, 6, NULL),
(159, '2026-05-27', 'Approved', 0, NULL, NULL, NULL, '2026-05-27 04:07:12', 18, 6, NULL),
(160, '2026-05-27', 'Approved', 0, NULL, NULL, NULL, '2026-05-27 04:07:12', 18, 6, NULL),
(161, '2026-05-27', 'Approved', 0, NULL, NULL, NULL, '2026-05-27 04:07:12', 18, 6, NULL),
(162, '2026-05-27', 'Approved', 0, NULL, NULL, NULL, '2026-05-27 04:07:12', 18, 6, NULL),
(163, '2026-05-27', 'Approved', 0, NULL, NULL, NULL, '2026-05-27 04:07:12', 18, 6, NULL),
(164, '2026-05-27', 'Approved', 0, NULL, NULL, NULL, '2026-05-27 04:07:12', 18, 6, NULL),
(165, '2026-05-27', 'Approved', 0, NULL, NULL, NULL, '2026-05-27 04:07:12', 18, 6, NULL),
(166, '2026-05-27', 'Approved', 0, NULL, NULL, NULL, '2026-05-27 04:07:12', 18, 6, NULL),
(167, '2026-05-27', 'Approved', 0, NULL, NULL, NULL, '2026-05-27 04:07:12', 18, 6, NULL),
(168, '2026-05-27', 'Approved', 0, NULL, NULL, NULL, '2026-05-27 04:13:38', 19, 8, NULL),
(169, '2026-05-27', 'Approved', 0, NULL, NULL, NULL, '2026-05-27 04:13:38', 19, 8, NULL),
(170, '2026-05-27', 'Approved', 0, NULL, NULL, NULL, '2026-05-27 04:13:38', 19, 8, NULL),
(171, '2026-05-27', 'Approved', 0, NULL, NULL, NULL, '2026-05-27 04:13:38', 19, 8, NULL),
(172, '2026-05-27', 'Approved', 0, NULL, NULL, NULL, '2026-05-27 04:13:38', 19, 8, NULL),
(173, '2026-05-27', 'Approved', 0, NULL, NULL, NULL, '2026-05-27 04:13:38', 19, 8, NULL),
(174, '2026-05-27', 'Approved', 0, NULL, NULL, NULL, '2026-05-27 04:13:38', 19, 8, NULL),
(175, '2026-05-27', 'Approved', 0, NULL, NULL, NULL, '2026-05-27 04:13:38', 19, 8, NULL),
(176, '2026-05-27', 'Approved', 0, NULL, NULL, NULL, '2026-05-27 04:13:38', 19, 8, NULL),
(177, '2026-05-27', 'Approved', 0, NULL, NULL, NULL, '2026-05-27 04:13:38', 19, 8, NULL),
(178, '2026-05-27', 'Approved', 0, NULL, NULL, NULL, '2026-05-27 04:13:38', 19, 8, NULL),
(179, '2026-05-27', 'Approved', 0, NULL, NULL, NULL, '2026-05-27 04:22:26', 20, 8, NULL),
(180, '2026-05-27', 'Approved', 0, NULL, NULL, NULL, '2026-05-27 04:22:26', 20, 8, NULL),
(181, '2026-05-27', 'Approved', 0, NULL, NULL, NULL, '2026-05-27 04:22:26', 20, 8, NULL),
(182, '2026-05-27', 'Approved', 0, NULL, NULL, NULL, '2026-05-27 04:22:26', 20, 8, NULL),
(183, '2026-05-27', 'Approved', 0, NULL, NULL, NULL, '2026-05-27 04:22:26', 20, 8, NULL),
(184, '2026-05-27', 'Approved', 0, NULL, NULL, NULL, '2026-05-27 04:22:26', 20, 8, NULL),
(185, '2026-05-27', 'Approved', 0, NULL, NULL, NULL, '2026-05-27 04:22:26', 20, 8, NULL),
(186, '2026-05-27', 'Approved', 0, NULL, NULL, NULL, '2026-05-27 04:22:26', 20, 8, NULL),
(187, '2026-05-27', 'Approved', 0, NULL, NULL, NULL, '2026-05-27 04:22:26', 20, 8, NULL),
(188, '2026-05-27', 'Approved', 0, NULL, NULL, NULL, '2026-05-27 04:22:26', 20, 8, NULL),
(189, '2026-05-27', 'Approved', 0, NULL, NULL, NULL, '2026-05-27 04:22:26', 20, 8, NULL),
(190, '2026-05-27', 'Approved', 0, NULL, NULL, NULL, '2026-05-27 04:22:26', 20, 8, NULL),
(191, '2026-05-27', 'Approved', 0, NULL, NULL, NULL, '2026-05-27 04:22:26', 20, 8, NULL),
(192, '2026-05-27', 'Approved', 0, NULL, NULL, NULL, '2026-05-27 04:22:26', 20, 8, NULL),
(193, '2026-05-27', 'Approved', 0, NULL, NULL, NULL, '2026-05-27 04:22:26', 20, 8, NULL),
(194, '2026-05-27', 'Approved', 0, NULL, NULL, NULL, '2026-05-27 04:22:26', 20, 8, NULL),
(195, '2026-05-27', 'Approved', 0, NULL, NULL, NULL, '2026-05-27 04:22:26', 20, 8, NULL),
(196, '2026-05-27', 'Approved', 0, NULL, NULL, NULL, '2026-05-27 04:26:22', 21, 8, NULL),
(197, '2026-05-27', 'Approved', 0, NULL, NULL, NULL, '2026-05-27 04:26:22', 21, 8, NULL),
(198, '2026-05-27', 'Approved', 0, NULL, NULL, NULL, '2026-05-27 04:26:22', 21, 8, NULL),
(199, '2026-05-27', 'Approved', 0, NULL, NULL, NULL, '2026-05-27 04:26:22', 21, 8, NULL),
(200, '2026-05-27', 'Approved', 0, NULL, NULL, NULL, '2026-05-27 04:26:22', 21, 8, NULL),
(201, '2026-05-27', 'Approved', 0, NULL, NULL, NULL, '2026-05-27 04:26:22', 21, 8, NULL),
(202, '2026-05-27', 'Approved', 0, NULL, NULL, NULL, '2026-05-27 04:26:22', 21, 8, NULL),
(203, '2026-05-27', 'Approved', 0, NULL, NULL, NULL, '2026-05-27 04:26:22', 21, 8, NULL),
(204, '2026-05-27', 'Approved', 0, NULL, NULL, NULL, '2026-05-27 04:26:22', 21, 8, NULL),
(205, '2026-05-27', 'Approved', 0, NULL, NULL, NULL, '2026-05-27 04:26:22', 21, 8, NULL),
(206, '2026-05-27', 'Approved', 0, NULL, NULL, NULL, '2026-05-27 04:26:22', 21, 8, NULL),
(207, '2026-05-27', 'Approved', 0, NULL, NULL, NULL, '2026-05-27 04:26:22', 21, 8, NULL),
(208, '2026-06-02', 'Rejected', 0, NULL, NULL, 'Need proof', '2026-06-06 19:20:53', 1, 1, NULL),
(209, '2026-06-06', 'Approved', 0, NULL, NULL, '', '2026-06-06 19:20:34', 1, 1, NULL),
(210, '2026-06-13', 'Pending', 0, NULL, NULL, NULL, NULL, 1, 1, NULL),
(211, '2026-06-13', 'Pending', 0, NULL, NULL, NULL, NULL, 1, 1, NULL),
(212, '2026-06-13', 'Approved', 1, '2026-06-14 08:16:24', 1, NULL, '2026-06-13 23:00:44', 2, 1, 1),
(213, '2026-06-14', 'Pending', 0, NULL, NULL, NULL, NULL, 1, 1, NULL),
(214, '2026-06-14', 'Approved', 0, NULL, NULL, NULL, '2026-06-14 15:44:29', 2, 1, 1),
(215, '2026-01-01', 'Approved', 0, NULL, NULL, NULL, '2026-06-16 13:46:37', 22, 4, 1),
(216, '2026-01-01', 'Approved', 0, NULL, NULL, NULL, '2026-06-16 13:46:37', 23, 4, 1),
(217, '2026-01-01', 'Approved', 0, NULL, NULL, NULL, '2026-06-16 13:46:37', 24, 4, 1),
(218, '2026-01-01', 'Approved', 0, NULL, NULL, NULL, '2026-06-16 13:46:37', 25, 4, 1),
(219, '2026-01-01', 'Approved', 0, NULL, NULL, NULL, '2026-06-16 13:46:37', 26, 4, 1),
(220, '2026-01-01', 'Approved', 0, NULL, NULL, NULL, '2026-06-16 13:46:37', 27, 4, 1),
(221, '2026-01-01', 'Approved', 0, NULL, NULL, NULL, '2026-06-16 13:46:37', 28, 4, 1),
(222, '2026-01-01', 'Approved', 0, NULL, NULL, NULL, '2026-06-16 13:46:37', 29, 4, 1),
(223, '2026-01-01', 'Approved', 0, NULL, NULL, NULL, '2026-06-16 13:46:37', 30, 4, 1),
(224, '2026-01-01', 'Approved', 0, NULL, NULL, NULL, '2026-06-16 13:46:37', 31, 4, 1),
(225, '2026-01-01', 'Approved', 0, NULL, NULL, NULL, '2026-06-16 13:46:37', 32, 4, 1),
(226, '2026-01-01', 'Approved', 0, NULL, NULL, NULL, '2026-06-16 13:46:37', 33, 4, 1),
(227, '2026-01-01', 'Approved', 0, NULL, NULL, NULL, '2026-06-16 13:46:37', 34, 4, 1),
(228, '2026-01-01', 'Approved', 0, NULL, NULL, NULL, '2026-06-16 13:46:37', 35, 4, 1),
(229, '2026-01-01', 'Approved', 0, NULL, NULL, NULL, '2026-06-16 13:46:37', 36, 4, 1),
(230, '2026-01-01', 'Approved', 0, NULL, NULL, NULL, '2026-06-16 13:46:37', 37, 4, 1),
(231, '2026-01-01', 'Approved', 0, NULL, NULL, NULL, '2026-06-16 13:46:37', 38, 4, 1),
(232, '2026-01-01', 'Approved', 0, NULL, NULL, NULL, '2026-06-16 13:46:37', 39, 4, 1),
(233, '2026-01-01', 'Approved', 0, NULL, NULL, NULL, '2026-06-16 13:46:37', 40, 4, 1),
(234, '2026-01-01', 'Approved', 0, NULL, NULL, NULL, '2026-06-16 13:46:37', 41, 4, 1),
(235, '2026-01-01', 'Approved', 0, NULL, NULL, NULL, '2026-06-16 13:46:37', 42, 4, 1),
(236, '2026-01-01', 'Approved', 0, NULL, NULL, NULL, '2026-06-16 13:46:38', 43, 4, 1),
(237, '2026-01-01', 'Approved', 0, NULL, NULL, NULL, '2026-06-16 13:46:38', 44, 4, 1),
(238, '2026-01-01', 'Approved', 0, NULL, NULL, NULL, '2026-06-16 13:46:38', 45, 4, 1),
(239, '2026-01-01', 'Approved', 0, NULL, NULL, NULL, '2026-06-16 13:46:38', 46, 4, 1),
(240, '2026-01-01', 'Approved', 0, NULL, NULL, NULL, '2026-06-16 13:46:38', 47, 4, 1),
(241, '2026-01-01', 'Approved', 0, NULL, NULL, NULL, '2026-06-16 13:46:38', 48, 4, 1),
(242, '2026-01-01', 'Approved', 0, NULL, NULL, NULL, '2026-06-16 13:46:38', 49, 4, 1),
(243, '2026-01-01', 'Approved', 0, NULL, NULL, NULL, '2026-06-16 13:46:38', 50, 4, 1),
(244, '2026-01-01', 'Approved', 0, NULL, NULL, NULL, '2026-06-16 13:46:38', 51, 4, 1),
(245, '2026-01-01', 'Approved', 0, NULL, NULL, NULL, '2026-06-16 13:46:38', 52, 4, 1),
(246, '2026-01-01', 'Approved', 0, NULL, NULL, NULL, '2026-06-16 13:46:38', 53, 4, 1),
(247, '2026-01-01', 'Approved', 0, NULL, NULL, NULL, '2026-06-16 13:46:38', 54, 4, 1),
(248, '2026-01-01', 'Approved', 0, NULL, NULL, NULL, '2026-06-16 13:46:38', 55, 4, 1),
(249, '2026-01-01', 'Approved', 0, NULL, NULL, NULL, '2026-06-16 13:46:38', 56, 4, 1),
(250, '2026-01-01', 'Approved', 0, NULL, NULL, NULL, '2026-06-16 13:46:38', 57, 4, 1),
(251, '2026-01-01', 'Approved', 0, NULL, NULL, NULL, '2026-06-16 13:46:38', 58, 4, 1),
(252, '2026-01-01', 'Approved', 0, NULL, NULL, NULL, '2026-06-16 13:46:38', 59, 4, 1),
(253, '2026-01-01', 'Approved', 0, NULL, NULL, NULL, '2026-06-16 13:46:38', 60, 4, 1),
(254, '2026-01-01', 'Approved', 0, NULL, NULL, NULL, '2026-06-16 13:46:38', 61, 4, 1),
(255, '2026-01-01', 'Approved', 0, NULL, NULL, NULL, '2026-06-16 13:46:38', 62, 4, 1),
(256, '2026-01-01', 'Approved', 0, NULL, NULL, NULL, '2026-06-16 13:46:38', 63, 4, 1),
(257, '2026-01-01', 'Approved', 0, NULL, NULL, NULL, '2026-06-16 13:46:38', 64, 4, 1),
(258, '2026-01-01', 'Approved', 0, NULL, NULL, NULL, '2026-06-16 13:46:38', 65, 4, 1),
(259, '2026-01-01', 'Approved', 0, NULL, NULL, NULL, '2026-06-16 13:46:38', 66, 4, 1),
(260, '2026-01-01', 'Approved', 0, NULL, NULL, NULL, '2026-06-16 13:46:38', 67, 4, 1),
(261, '2026-01-01', 'Approved', 0, NULL, NULL, NULL, '2026-06-16 13:46:38', 68, 4, 1),
(262, '2026-01-01', 'Approved', 0, NULL, NULL, NULL, '2026-06-16 13:46:38', 69, 4, 1),
(263, '2026-01-01', 'Approved', 0, NULL, NULL, NULL, '2026-06-16 13:46:38', 70, 4, 1),
(264, '2026-01-01', 'Approved', 0, NULL, NULL, NULL, '2026-06-16 13:46:38', 71, 4, 1),
(265, '2026-01-01', 'Approved', 0, NULL, NULL, NULL, '2026-06-16 13:46:38', 72, 4, 1),
(266, '2026-01-01', 'Approved', 0, NULL, NULL, NULL, '2026-06-16 13:46:38', 73, 4, 1),
(267, '2026-01-01', 'Approved', 0, NULL, NULL, NULL, '2026-06-16 13:46:38', 74, 4, 1),
(268, '2026-01-01', 'Approved', 0, NULL, NULL, NULL, '2026-06-16 13:46:38', 75, 4, 1),
(269, '2026-01-01', 'Approved', 0, NULL, NULL, NULL, '2026-06-16 13:46:38', 76, 4, 1),
(270, '2026-01-01', 'Approved', 0, NULL, NULL, NULL, '2026-06-16 13:46:38', 77, 4, 1),
(271, '2026-01-01', 'Approved', 0, NULL, NULL, NULL, '2026-06-16 13:46:39', 78, 4, 1),
(272, '2026-01-01', 'Approved', 0, NULL, NULL, NULL, '2026-06-16 13:46:39', 79, 4, 1),
(273, '2026-01-01', 'Approved', 0, NULL, NULL, NULL, '2026-06-16 13:46:39', 80, 4, 1),
(274, '2026-01-01', 'Approved', 0, NULL, NULL, NULL, '2026-06-16 13:46:39', 81, 4, 1),
(275, '2026-01-01', 'Approved', 0, NULL, NULL, NULL, '2026-06-16 13:46:39', 82, 4, 1),
(276, '2026-01-01', 'Approved', 0, NULL, NULL, NULL, '2026-06-16 13:46:39', 83, 4, 1),
(277, '2026-01-01', 'Approved', 0, NULL, NULL, NULL, '2026-06-16 13:46:39', 84, 4, 1),
(278, '2026-01-01', 'Approved', 0, NULL, NULL, NULL, '2026-06-16 13:46:39', 85, 4, 1),
(279, '2026-01-01', 'Approved', 0, NULL, NULL, NULL, '2026-06-16 13:46:39', 86, 4, 1),
(280, '2026-01-01', 'Approved', 0, NULL, NULL, NULL, '2026-06-16 13:46:39', 87, 4, 1),
(281, '2026-01-01', 'Approved', 0, NULL, NULL, NULL, '2026-06-16 13:46:39', 88, 4, 1),
(282, '2026-01-01', 'Approved', 0, NULL, NULL, NULL, '2026-06-16 13:46:39', 89, 4, 1),
(283, '2026-01-01', 'Approved', 0, NULL, NULL, NULL, '2026-06-16 13:46:39', 90, 4, 1),
(284, '2026-01-01', 'Approved', 0, NULL, NULL, NULL, '2026-06-16 13:46:39', 91, 4, 1),
(285, '2026-01-01', 'Approved', 0, NULL, NULL, NULL, '2026-06-16 13:46:39', 92, 4, 1),
(286, '2026-01-01', 'Approved', 0, NULL, NULL, NULL, '2026-06-16 13:46:39', 93, 4, 1),
(287, '2026-01-01', 'Approved', 0, NULL, NULL, NULL, '2026-06-16 13:46:39', 94, 4, 1),
(288, '2026-01-01', 'Approved', 0, NULL, NULL, NULL, '2026-06-16 13:46:39', 95, 4, 1),
(289, '2026-01-01', 'Approved', 0, NULL, NULL, NULL, '2026-06-16 13:46:39', 96, 4, 1),
(290, '2026-01-01', 'Approved', 0, NULL, NULL, NULL, '2026-06-16 13:46:39', 97, 4, 1),
(291, '2026-01-01', 'Approved', 0, NULL, NULL, NULL, '2026-06-16 13:46:39', 98, 4, 1),
(292, '2026-06-17', 'Approved', 0, NULL, NULL, NULL, '2026-06-17 18:23:25', 1, 1, 1),
(293, '2026-06-19', 'Pending', 0, NULL, NULL, NULL, NULL, 1, 6, NULL);

-- --------------------------------------------------------

--
-- Table structure for table `tbl_research_group`
--

CREATE TABLE `tbl_research_group` (
  `group_id` int(11) NOT NULL,
  `group_code` varchar(30) DEFAULT NULL COMMENT 'short code e.g. DASM, CERCOM',
  `group_name` varchar(150) NOT NULL,
  `faculty_id` int(11) DEFAULT NULL COMMENT 'owning faculty; NULL = university-wide',
  `is_active` tinyint(1) NOT NULL DEFAULT 1,
  `created_at` timestamp NOT NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci COMMENT='Research groups / focus groups master list';

--
-- Dumping data for table `tbl_research_group`
--

INSERT INTO `tbl_research_group` (`group_id`, `group_code`, `group_name`, `faculty_id`, `is_active`, `created_at`) VALUES
(1, 'CERCOM', 'Center of Research for Computational Mathematics (CERCOM)', 4, 1, '2026-06-13 09:24:20'),
(2, 'COR-SUNR', 'Centre of Research Sustainable Uses of Natural Resources (COR-SUNR)', 4, 1, '2026-06-13 09:24:20'),
(3, 'PDSR', 'Photonics Devices and Sensors Research Center (PDSR)', 4, 1, '2026-06-13 09:24:20'),
(4, 'CerAm', 'Ceramic and Amorphous (CerAm)', 4, 1, '2026-06-13 09:24:20'),
(5, 'RaMP', 'Radiation Monitoring and Protection (RaMP)', 4, 1, '2026-06-13 09:24:20'),
(6, 'AdEC', 'Advanced Analytical and Environmental Chemistry (AdEC)', 4, 1, '2026-06-13 09:24:20'),
(7, 'NSA', 'Numerical Simulation and Applications (NSA)', 4, 1, '2026-06-13 09:24:20'),
(8, 'FMA', 'Fuzzy Mathematics and Applications (FMA)', 4, 1, '2026-06-13 09:24:20'),
(9, 'DASM', 'Data Analytics, Sciences and Modeling (DASM)', 4, 1, '2026-06-13 09:24:20'),
(10, 'AdHerb', 'Advanced Herbal and Ethnomedical Research (AdHerb)', 4, 1, '2026-06-13 09:24:20'),
(11, 'Future Food', 'Future Food Research and Innovation (Future Food)', 4, 1, '2026-06-13 09:24:20'),
(12, 'eNCORe', 'Environmental Management and Conservation Research Unit (eNCORe)', 4, 1, '2026-06-13 09:24:20'),
(13, 'AI.DA', 'Akademik Intelek dan Data Analitik (AI.DA)', 4, 1, '2026-06-13 09:24:20');

-- --------------------------------------------------------

--
-- Table structure for table `tbl_research_income`
--

CREATE TABLE `tbl_research_income` (
  `income_id` int(11) NOT NULL,
  `source` varchar(200) NOT NULL COMMENT 'Name of funder / company',
  `income_category` varchar(50) NOT NULL DEFAULT 'Research Grant' COMMENT 'FRT income generation type',
  `amount` decimal(15,2) NOT NULL COMMENT 'Actual amount received in RM',
  `year_received` year(4) NOT NULL,
  `related_grant_id` int(11) DEFAULT NULL COMMENT 'FK to Tbl_Grant if income is from a grant',
  `data_id` int(11) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci COMMENT='Research income received from grants, consultancy, commercialisation';

--
-- Dumping data for table `tbl_research_income`
--

INSERT INTO `tbl_research_income` (`income_id`, `source`, `income_category`, `amount`, `year_received`, `related_grant_id`, `data_id`) VALUES
(1, 'MOHE Research', 'Research Grant', 20000.00, '2026', NULL, 84),
(2, 'mohe research', 'Contract Research', 60000.00, '2026', NULL, 86),
(3, 'UTHM Internal (VoT)', 'Research Grant', 35000.00, '2027', 1, 1),
(4, 'UTHM Internal (VoT)', 'Research Grant', 35000.00, '2027', 2, 2),
(5, 'UTHM Internal (VoT)', 'Research Grant', 35000.00, '2027', 3, 3),
(6, 'UTHM Internal (VoT)', 'Research Grant', 35000.00, '2023', 4, 4),
(7, 'UTHM Internal (VoT)', 'Research Grant', 35000.00, '2023', 5, 5),
(8, 'UTHM Internal (VoT)', 'Research Grant', 35000.00, '2019', 6, 6),
(9, 'UTHM Internal (VoT)', 'Research Grant', 35000.00, '2018', 7, 7),
(10, 'UTHM Internal (VoT)', 'Research Grant', 35000.00, '2017', 8, 8),
(11, 'UTHM Internal (VoT)', 'Research Grant', 35000.00, '2016', 9, 9),
(12, 'UTHM Internal (VoT)', 'Research Grant', 35000.00, '2027', 10, 28),
(13, 'UTHM Internal (VoT)', 'Research Grant', 35000.00, '2027', 11, 29),
(14, 'UTHM Internal (VoT)', 'Research Grant', 35000.00, '2027', 12, 30),
(15, 'UTHM Internal (VoT)', 'Research Grant', 35000.00, '2027', 13, 31),
(16, 'UTHM Internal (VoT)', 'Research Grant', 35000.00, '2027', 14, 32),
(17, 'UTHM Internal (VoT)', 'Research Grant', 35000.00, '2027', 15, 33),
(18, 'UTHM Internal (VoT)', 'Research Grant', 35000.00, '2026', 16, 34),
(19, 'UTHM Internal (VoT)', 'Research Grant', 35000.00, '2025', 17, 35),
(20, 'UTHM Internal (VoT)', 'Research Grant', 35000.00, '2025', 18, 36),
(21, 'UTHM Internal (VoT)', 'Research Grant', 35000.00, '2024', 19, 37),
(22, 'UTHM Internal (VoT)', 'Research Grant', 35000.00, '2023', 20, 38),
(23, 'UTHM Internal (VoT)', 'Research Grant', 35000.00, '2027', 21, 56),
(24, 'UTHM Internal (VoT)', 'Research Grant', 35000.00, '2027', 22, 57),
(25, 'UTHM Internal (VoT)', 'Research Grant', 35000.00, '2027', 23, 58),
(26, 'UTHM Internal (VoT)', 'Research Grant', 35000.00, '2027', 24, 59),
(27, 'UTHM Internal (VoT)', 'Research Grant', 35000.00, '2027', 25, 60),
(28, 'UTHM Internal (VoT)', 'Research Grant', 35000.00, '2027', 26, 61),
(29, 'UTHM Internal (VoT)', 'Research Grant', 35000.00, '2026', 27, 62),
(30, 'UTHM Internal (VoT)', 'Research Grant', 35000.00, '2025', 28, 63),
(31, 'UTHM Internal (VoT)', 'Research Grant', 35000.00, '2025', 29, 64),
(32, 'UTHM Internal (VoT)', 'Research Grant', 35000.00, '2024', 30, 65),
(33, 'UTHM Internal (VoT)', 'Research Grant', 35000.00, '2023', 31, 66),
(34, 'UTHM', 'Research Grant', 35000.00, '2028', 53, 12),
(35, 'Akademi Sains Malaysia', 'Research Grant', 30000.00, '2026', 54, 53),
(36, 'Akademi Sains Malaysia', 'Research Grant', 30000.00, '2025', 55, 54),
(37, 'UTHM', 'Research Grant', 35000.00, '2023', 56, 55),
(38, 'PLUS Expressway', 'Research Grant', 30000.00, '2021', 57, 56),
(39, 'KPM', 'Research Grant', 120000.00, '2020', 58, 57),
(40, 'UTHM', 'Research Grant', 35000.00, '2017', 59, 58),
(41, 'UTHM', 'Research Grant', 35000.00, '2025', 60, 94),
(42, 'UTHM', 'Research Grant', 35000.00, '2026', 61, 95),
(43, 'UTHM', 'Research Grant', 35000.00, '2026', 62, 96),
(44, 'UTHM', 'Research Grant', 35000.00, '2019', 63, 97),
(45, 'UTHM', 'Research Grant', 35000.00, '2023', 68, 122),
(46, 'UTHM', 'Research Grant', 35000.00, '2022', 69, 123),
(47, 'UTHM', 'Research Grant', 35000.00, '2017', 70, 124),
(48, 'UTHM', 'Research Grant', 35000.00, '2018', 71, 125),
(49, 'UTHM', 'Research Grant', 35000.00, '2025', 72, 132),
(50, 'UTHM', 'Research Grant', 35000.00, '2025', 73, 133),
(51, 'UTHM', 'Research Grant', 35000.00, '2023', 74, 134),
(52, 'UTHM', 'Research Grant', 35000.00, '2022', 75, 135),
(53, 'UTHM', 'Research Grant', 35000.00, '2027', 76, 144),
(54, 'UTHM', 'Research Grant', 35000.00, '2026', 77, 145),
(55, 'UTHM', 'Research Grant', 35000.00, '2024', 78, 146),
(56, 'UTHM', 'Research Grant', 35000.00, '2018', 79, 147),
(57, 'UTHM', 'Research Grant', 35000.00, '2026', 80, 158),
(58, 'UTHM', 'Research Grant', 35000.00, '2023', 81, 159),
(59, 'UTHM', 'Research Grant', 35000.00, '2019', 82, 160),
(60, 'UTHM', 'Research Grant', 35000.00, '2027', 83, 161),
(61, 'UTHM', 'Research Grant', 35000.00, '2025', 84, 169),
(62, 'UTHM', 'Research Grant', 35000.00, '2025', 85, 170),
(63, 'UTHM', 'Research Grant', 35000.00, '2021', 86, 171),
(64, 'UTHM', 'Research Grant', 35000.00, '2018', 87, 172),
(65, 'UTHM', 'Research Grant', 35000.00, '2026', 88, 186),
(66, 'UTHM', 'Research Grant', 35000.00, '2026', 89, 187),
(67, 'UTHM', 'Research Grant', 35000.00, '2025', 90, 188),
(68, 'UTHM', 'Research Grant', 35000.00, '2018', 91, 189),
(69, 'UTHM', 'Research Grant', 35000.00, '2022', 92, 198),
(70, 'UTHM', 'Research Grant', 35000.00, '2025', 93, 199),
(71, 'UTHM', 'Research Grant', 35000.00, '2025', 94, 200),
(72, 'UTHM', 'Research Grant', 35000.00, '2019', 95, 201);

-- --------------------------------------------------------

--
-- Table structure for table `tbl_tdpp`
--

CREATE TABLE `tbl_tdpp` (
  `tdpp_id` int(11) NOT NULL,
  `user_id` int(11) NOT NULL,
  `faculty_id` int(11) NOT NULL,
  `full_name` varchar(150) NOT NULL,
  `phone` varchar(30) DEFAULT NULL,
  `created_at` datetime NOT NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `tbl_tdpp`
--

INSERT INTO `tbl_tdpp` (`tdpp_id`, `user_id`, `faculty_id`, `full_name`, `phone`, `created_at`) VALUES
(1, 13, 1, 'Dr. TDPP FSKTM (Timbalan Dekan P&P)', '07-4537000', '2026-05-22 19:12:11'),
(2, 14, 2, 'Dr. TDPP FKEE', NULL, '2026-05-25 05:40:03'),
(3, 15, 6, 'Dr. TDPP FKAAB', NULL, '2026-05-25 05:40:03'),
(4, 16, 3, 'Dr. TDPP FKMP', NULL, '2026-05-25 05:40:03'),
(5, 17, 8, 'Dr. TDPP FPTV', NULL, '2026-05-25 05:40:03');

-- --------------------------------------------------------

--
-- Table structure for table `tbl_user`
--

CREATE TABLE `tbl_user` (
  `user_id` int(11) NOT NULL,
  `email` varchar(100) NOT NULL,
  `password` varchar(255) NOT NULL COMMENT 'bcrypt hashed password',
  `role` enum('Lecturer','Admin','TDPP') NOT NULL DEFAULT 'Lecturer',
  `is_active` tinyint(1) NOT NULL DEFAULT 1,
  `created_at` datetime NOT NULL DEFAULT current_timestamp(),
  `last_login` datetime DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci COMMENT='Login credentials for all ARAMS users';

--
-- Dumping data for table `tbl_user`
--

INSERT INTO `tbl_user` (`user_id`, `email`, `password`, `role`, `is_active`, `created_at`, `last_login`) VALUES
(1, 'admin.arams@uthm.edu.my', '$2y$10$qqEtZyjzhJ/ZfG0BP4ZYguhdMEXNrs0yAOHPrf0Nc1d3Lg84NVTjy', 'Admin', 1, '2026-04-20 03:03:29', '2026-06-21 13:37:22'),
(2, 'rozlini@uthm.edu.my', '$2y$10$vzs8yW.55NhR6njPuFeEhufDkQa2.WOo27erm7tIOJlHGSprU/kv.', 'Lecturer', 1, '2026-04-20 03:03:29', '2026-06-23 14:54:03'),
(3, 'abdsamad@uthm.edu.my', '$2y$10$dV6l6heJxhlsez8PZ475fuhYBciNmBLfis8mJScJoD.l5wa5osNgS', 'Lecturer', 1, '2026-04-20 03:03:29', '2026-04-20 06:57:03'),
(4, 'azizan@uthm.edu.my', '$2y$10$92IXUNpkjO0rOQ5byMi.Ye4oKoEa3Ro9llC/.og/at2.uheWG/igi', 'Lecturer', 1, '2026-04-20 03:03:29', '2026-06-02 16:05:42'),
(5, 'azizulazhar@uthm.edu.my', '$2y$10$92IXUNpkjO0rOQ5byMi.Ye4oKoEa3Ro9llC/.og/at2.uheWG/igi', 'Lecturer', 1, '2026-04-20 03:03:29', NULL),
(6, 'shuhaida@uthm.edu.my', '$2y$10$92IXUNpkjO0rOQ5byMi.Ye4oKoEa3Ro9llC/.og/at2.uheWG/igi', 'Lecturer', 1, '2026-04-20 03:03:29', NULL),
(7, 'nureize@uthm.edu.my', '$2y$10$92IXUNpkjO0rOQ5byMi.Ye4oKoEa3Ro9llC/.og/at2.uheWG/igi', 'Lecturer', 1, '2026-04-20 03:03:29', NULL),
(8, 'amir@uthm.edu.my', '$2y$10$G/To/iXJsZwudnQrVBnWa.Wa9ANEQudsV359DWJZPQMs6DY7CX0s.', 'Lecturer', 1, '2026-04-20 05:43:03', '2026-04-20 05:48:32'),
(9, 'iman.admin@uthm.edu.my', '$2y$10$mw.ecJDAISlr0wJt.pLUjeR/gpXLz1VVa4y.XdJpK/ho/sVqmkO6.', 'Admin', 1, '2026-04-20 06:01:59', '2026-04-20 06:02:26'),
(10, 'aiman@uthm.edu.my', '$2y$10$k1qacsNVrdmlIU7hYkozNO3QhkeCPCJg/LKbmf6B56QlUzP0Zicga', 'Lecturer', 1, '2026-04-22 14:04:09', '2026-04-22 14:04:22'),
(11, 'abdulhalim@uthm.edu.my', '$2y$10$92IXUNpkjO0rOQ5byMi.Ye4oKoEa3Ro9llC/.og/at2.uheWG/igi', 'Lecturer', 1, '2026-05-20 10:08:37', NULL),
(12, 'muaz@uthm.edu.my', '$2y$10$2swlUroLqYzR72EDMAKnbugHPm.yUjwfRowv04nKaVkVsbzM6kzby', 'Lecturer', 1, '2026-05-20 16:02:44', '2026-06-19 03:04:46'),
(13, 'tdpp@uthm.edu.my', '$2y$10$92IXUNpkjO0rOQ5byMi.Ye4oKoEa3Ro9llC/.og/at2.uheWG/igi', 'TDPP', 1, '2026-05-22 19:12:11', '2026-06-19 03:02:07'),
(14, 'tdpp.fkee@uthm.edu.my', '$2y$10$92IXUNpkjO0rOQ5byMi.Ye4oKoEa3Ro9llC/.og/at2.uheWG/igi', 'TDPP', 1, '2026-05-25 05:28:58', '2026-05-25 05:40:27'),
(15, 'tdpp.fkaab@uthm.edu.my', '$2y$10$92IXUNpkjO0rOQ5byMi.Ye4oKoEa3Ro9llC/.og/at2.uheWG/igi', 'TDPP', 1, '2026-05-25 05:28:58', '2026-06-19 03:15:21'),
(16, 'tdpp.fkmp@uthm.edu.my', '$2y$10$92IXUNpkjO0rOQ5byMi.Ye4oKoEa3Ro9llC/.og/at2.uheWG/igi', 'TDPP', 1, '2026-05-25 05:28:58', NULL),
(17, 'tdpp.fptv@uthm.edu.my', '$2y$10$92IXUNpkjO0rOQ5byMi.Ye4oKoEa3Ro9llC/.og/at2.uheWG/igi', 'TDPP', 1, '2026-05-25 05:28:58', '2026-05-28 03:52:44'),
(27, 'kadir@uthm.edu.my', '$2y$10$ITM6yMnYukUR4o5mXKD/4eD9Qd5W5 Vd2pwHTg0gOQHWXYABZUZ8K6', 'Lecturer', 1, '2026-05-26 21:00:38', NULL),
(28, 'khalil@uthm.edu.my', '$2y$10$ImTKQqKvMPo5/fX6Kg3Qkul53JMuDKwaGIY9Txe1ykuq8Rba./q6a', 'Lecturer', 1, '2026-05-27 02:42:12', NULL),
(29, 'adamk@uthm.edu.my', '$2y$10$aEVY76kSwzbqc5dl9lKE7uXURQ.fm9DTTJccNyjviGOrHSmJeUIHO', 'Lecturer', 1, '2026-05-27 02:50:32', NULL),
(30, 'azeanita@uthm.edu.my', '$2y$10$zkaHw4.g1voOzAFpp5CbkuiUn8CFvxdX5/MxLbsErfF1QkaSoPJHG', 'Lecturer', 1, '2026-05-27 02:55:19', NULL),
(31, 'emedya@uthm.edu.my', '$2y$10$TwM5Xwvwzq5VJrUBXnusreb5zxmX5lNL2WU0P8zDmd.6ppB9Vio6G', 'Lecturer', 1, '2026-05-27 04:05:40', NULL),
(32, 'hasnida@uthm.edu.my', '$2y$10$DI8wG.LHX9jSuWkMcwdhbudQ79yDeDinmKr1K4nIggngee1yCH1IG', 'Lecturer', 1, '2026-05-27 04:10:21', NULL),
(33, 'azmanh@uthm.edu.my', '$2y$10$B6ZKAcYP3jjWmUOzKr9U5.gYBVKvAubITNbbS6j2wbNNBO9HECw8m', 'Lecturer', 1, '2026-05-27 04:21:06', NULL),
(34, 'azmanira@uthm.edu.my', '$2y$10$2Ne1HgR69oVqm9NAtF4Dn.UA74jLUGJUuXruxcloTxgUobeO2EBc2', 'Lecturer', 1, '2026-05-27 04:25:05', NULL),
(35, 'staff00242@uthm.edu.my', '$2y$10$AAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAA', 'Lecturer', 0, '2026-06-16 13:36:22', NULL),
(36, 'staff00287@uthm.edu.my', '$2y$10$AAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAA', 'Lecturer', 0, '2026-06-16 13:36:22', NULL),
(37, 'staff00289@uthm.edu.my', '$2y$10$AAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAA', 'Lecturer', 0, '2026-06-16 13:36:22', NULL),
(38, 'staff00301@uthm.edu.my', '$2y$10$AAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAA', 'Lecturer', 0, '2026-06-16 13:36:22', NULL),
(39, 'staff00370@uthm.edu.my', '$2y$10$AAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAA', 'Lecturer', 0, '2026-06-16 13:36:22', NULL),
(40, 'staff00388@uthm.edu.my', '$2y$10$AAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAA', 'Lecturer', 0, '2026-06-16 13:36:22', NULL),
(41, 'staff00397@uthm.edu.my', '$2y$10$AAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAA', 'Lecturer', 0, '2026-06-16 13:36:22', NULL),
(42, 'staff00409@uthm.edu.my', '$2y$10$AAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAA', 'Lecturer', 0, '2026-06-16 13:36:22', NULL),
(43, 'staff00417@uthm.edu.my', '$2y$10$AAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAA', 'Lecturer', 0, '2026-06-16 13:36:22', NULL),
(44, 'staff00742@uthm.edu.my', '$2y$10$AAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAA', 'Lecturer', 0, '2026-06-16 13:36:22', NULL),
(45, 'staff00749@uthm.edu.my', '$2y$10$AAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAA', 'Lecturer', 0, '2026-06-16 13:36:22', NULL),
(46, 'staff00750@uthm.edu.my', '$2y$10$AAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAA', 'Lecturer', 0, '2026-06-16 13:36:22', NULL),
(47, 'staff00751@uthm.edu.my', '$2y$10$AAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAA', 'Lecturer', 0, '2026-06-16 13:36:22', NULL),
(48, 'staff00784@uthm.edu.my', '$2y$10$AAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAA', 'Lecturer', 0, '2026-06-16 13:36:22', NULL),
(49, 'staff00815@uthm.edu.my', '$2y$10$AAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAA', 'Lecturer', 0, '2026-06-16 13:36:22', NULL),
(50, 'staff00867@uthm.edu.my', '$2y$10$AAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAA', 'Lecturer', 0, '2026-06-16 13:36:22', NULL),
(51, 'staff00922@uthm.edu.my', '$2y$10$AAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAA', 'Lecturer', 0, '2026-06-16 13:36:22', NULL),
(52, 'staff01003@uthm.edu.my', '$2y$10$AAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAA', 'Lecturer', 0, '2026-06-16 13:36:22', NULL),
(53, 'staff01045@uthm.edu.my', '$2y$10$AAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAA', 'Lecturer', 0, '2026-06-16 13:36:22', NULL),
(54, 'staff01104@uthm.edu.my', '$2y$10$AAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAA', 'Lecturer', 0, '2026-06-16 13:36:22', NULL),
(55, 'staff01120@uthm.edu.my', '$2y$10$AAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAA', 'Lecturer', 0, '2026-06-16 13:36:22', NULL),
(56, 'staff01136@uthm.edu.my', '$2y$10$AAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAA', 'Lecturer', 0, '2026-06-16 13:36:22', NULL),
(57, 'staff01150@uthm.edu.my', '$2y$10$AAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAA', 'Lecturer', 0, '2026-06-16 13:36:22', NULL),
(58, 'staff01404@uthm.edu.my', '$2y$10$AAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAA', 'Lecturer', 0, '2026-06-16 13:36:22', NULL),
(59, 'staff01414@uthm.edu.my', '$2y$10$AAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAA', 'Lecturer', 0, '2026-06-16 13:36:22', NULL),
(60, 'staff01466@uthm.edu.my', '$2y$10$AAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAA', 'Lecturer', 0, '2026-06-16 13:36:22', NULL),
(61, 'staff01529@uthm.edu.my', '$2y$10$AAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAA', 'Lecturer', 0, '2026-06-16 13:36:22', NULL),
(62, 'staff01587@uthm.edu.my', '$2y$10$AAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAA', 'Lecturer', 0, '2026-06-16 13:36:22', NULL),
(63, 'staff01602@uthm.edu.my', '$2y$10$AAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAA', 'Lecturer', 0, '2026-06-16 13:36:22', NULL),
(64, 'staff01613@uthm.edu.my', '$2y$10$AAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAA', 'Lecturer', 0, '2026-06-16 13:36:22', NULL),
(65, 'staff01679@uthm.edu.my', '$2y$10$AAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAA', 'Lecturer', 0, '2026-06-16 13:36:22', NULL),
(66, 'staff01890@uthm.edu.my', '$2y$10$AAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAA', 'Lecturer', 0, '2026-06-16 13:36:22', NULL),
(67, 'staff01891@uthm.edu.my', '$2y$10$AAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAA', 'Lecturer', 0, '2026-06-16 13:36:22', NULL),
(68, 'staff01894@uthm.edu.my', '$2y$10$AAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAA', 'Lecturer', 0, '2026-06-16 13:36:22', NULL),
(69, 'staff01900@uthm.edu.my', '$2y$10$AAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAA', 'Lecturer', 0, '2026-06-16 13:36:22', NULL),
(70, 'staff01913@uthm.edu.my', '$2y$10$AAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAA', 'Lecturer', 0, '2026-06-16 13:36:22', NULL),
(71, 'staff01915@uthm.edu.my', '$2y$10$AAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAA', 'Lecturer', 0, '2026-06-16 13:36:22', NULL),
(72, 'staff02005@uthm.edu.my', '$2y$10$AAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAA', 'Lecturer', 0, '2026-06-16 13:36:22', NULL),
(73, 'staff02007@uthm.edu.my', '$2y$10$AAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAA', 'Lecturer', 0, '2026-06-16 13:36:22', NULL),
(74, 'staff02051@uthm.edu.my', '$2y$10$AAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAA', 'Lecturer', 0, '2026-06-16 13:36:22', NULL),
(75, 'staff02072@uthm.edu.my', '$2y$10$AAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAA', 'Lecturer', 0, '2026-06-16 13:36:22', NULL),
(76, 'staff02102@uthm.edu.my', '$2y$10$AAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAA', 'Lecturer', 0, '2026-06-16 13:36:22', NULL),
(77, 'staff02142@uthm.edu.my', '$2y$10$AAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAA', 'Lecturer', 0, '2026-06-16 13:36:22', NULL),
(78, 'staff02239@uthm.edu.my', '$2y$10$AAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAA', 'Lecturer', 0, '2026-06-16 13:36:22', NULL),
(79, 'staff02307@uthm.edu.my', '$2y$10$AAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAA', 'Lecturer', 0, '2026-06-16 13:36:22', NULL),
(80, 'staff02308@uthm.edu.my', '$2y$10$AAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAA', 'Lecturer', 0, '2026-06-16 13:36:22', NULL),
(81, 'staff02447@uthm.edu.my', '$2y$10$AAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAA', 'Lecturer', 0, '2026-06-16 13:36:22', NULL),
(82, 'staff02512@uthm.edu.my', '$2y$10$AAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAA', 'Lecturer', 0, '2026-06-16 13:36:22', NULL),
(83, 'staff02531@uthm.edu.my', '$2y$10$AAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAA', 'Lecturer', 0, '2026-06-16 13:36:22', NULL),
(84, 'staff02551@uthm.edu.my', '$2y$10$AAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAA', 'Lecturer', 0, '2026-06-16 13:36:22', NULL),
(85, 'staff02596@uthm.edu.my', '$2y$10$AAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAA', 'Lecturer', 0, '2026-06-16 13:36:22', NULL),
(86, 'staff02597@uthm.edu.my', '$2y$10$AAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAA', 'Lecturer', 0, '2026-06-16 13:36:22', NULL),
(87, 'staff02598@uthm.edu.my', '$2y$10$AAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAA', 'Lecturer', 0, '2026-06-16 13:36:22', NULL),
(88, 'staff02614@uthm.edu.my', '$2y$10$AAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAA', 'Lecturer', 0, '2026-06-16 13:36:22', NULL),
(89, 'staff02650@uthm.edu.my', '$2y$10$AAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAA', 'Lecturer', 0, '2026-06-16 13:36:22', NULL),
(90, 'staff02664@uthm.edu.my', '$2y$10$AAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAA', 'Lecturer', 0, '2026-06-16 13:36:22', NULL),
(91, 'staff02688@uthm.edu.my', '$2y$10$AAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAA', 'Lecturer', 0, '2026-06-16 13:36:22', NULL),
(92, 'staff02724@uthm.edu.my', '$2y$10$AAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAA', 'Lecturer', 0, '2026-06-16 13:36:22', NULL),
(93, 'staff02727@uthm.edu.my', '$2y$10$AAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAA', 'Lecturer', 0, '2026-06-16 13:36:22', NULL),
(94, 'staff02819@uthm.edu.my', '$2y$10$AAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAA', 'Lecturer', 0, '2026-06-16 13:36:22', NULL),
(95, 'staff02839@uthm.edu.my', '$2y$10$AAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAA', 'Lecturer', 0, '2026-06-16 13:36:22', NULL),
(96, 'staff02994@uthm.edu.my', '$2y$10$AAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAA', 'Lecturer', 0, '2026-06-16 13:36:22', NULL),
(97, 'staff03087@uthm.edu.my', '$2y$10$AAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAA', 'Lecturer', 0, '2026-06-16 13:36:22', NULL),
(98, 'staff03138@uthm.edu.my', '$2y$10$AAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAA', 'Lecturer', 0, '2026-06-16 13:36:22', NULL),
(99, 'staff03163@uthm.edu.my', '$2y$10$AAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAA', 'Lecturer', 0, '2026-06-16 13:36:22', NULL),
(100, 'staff03175@uthm.edu.my', '$2y$10$AAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAA', 'Lecturer', 0, '2026-06-16 13:36:22', NULL),
(101, 'staff03234@uthm.edu.my', '$2y$10$AAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAA', 'Lecturer', 0, '2026-06-16 13:36:22', NULL),
(102, 'staff03279@uthm.edu.my', '$2y$10$AAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAA', 'Lecturer', 0, '2026-06-16 13:36:22', NULL),
(103, 'staff03292@uthm.edu.my', '$2y$10$AAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAA', 'Lecturer', 0, '2026-06-16 13:36:22', NULL),
(104, 'staff03294@uthm.edu.my', '$2y$10$AAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAA', 'Lecturer', 0, '2026-06-16 13:36:22', NULL),
(105, 'staff03314@uthm.edu.my', '$2y$10$AAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAA', 'Lecturer', 0, '2026-06-16 13:36:22', NULL),
(106, 'staff03349@uthm.edu.my', '$2y$10$AAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAA', 'Lecturer', 0, '2026-06-16 13:36:22', NULL),
(107, 'staff03363@uthm.edu.my', '$2y$10$AAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAA', 'Lecturer', 0, '2026-06-16 13:36:22', NULL),
(108, 'staff03448@uthm.edu.my', '$2y$10$AAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAA', 'Lecturer', 0, '2026-06-16 13:36:22', NULL),
(109, 'staff03542@uthm.edu.my', '$2y$10$AAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAA', 'Lecturer', 0, '2026-06-16 13:36:22', NULL),
(110, 'staff03601@uthm.edu.my', '$2y$10$AAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAA', 'Lecturer', 0, '2026-06-16 13:36:22', NULL),
(111, 'staff03499@uthm.edu.my', '$2y$10$AAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAA', 'Lecturer', 0, '2026-06-16 13:36:22', NULL),
(112, 'di230004@student.uthm.edu.my', '$2y$10$tMr2TzGSb/cc7pksER.YAeHBVRG9thPzc2x3DnlQSMPthPKS4PiOG', 'Lecturer', 1, '2026-06-17 17:55:01', '2026-06-17 18:17:34'),
(113, 'alif@uthm.edu.my', '$2y$10$zA3Eh7.OVLGcYdUHamkSZuBMD6Bu6nhLJzV1nZBcas.QTN4xQcJX2', 'Lecturer', 1, '2026-06-21 13:35:53', '2026-06-21 14:11:36'),
(114, 'faezah@uthm.edu.my', '$2y$10$j04dU.xT1CH5T6RxF2TqouktD91BNWB9CVwznYR9ozx7rIsihDf.y', 'Lecturer', 1, '2026-06-21 14:02:59', '2026-06-21 14:05:53');

-- --------------------------------------------------------

--
-- Stand-in structure for view `vw_grant_summary`
-- (See below for the actual view)
--
CREATE TABLE `vw_grant_summary` (
`full_name` varchar(150)
,`faculty_code` varchar(10)
,`grant_category` varchar(50)
,`role` enum('PI','Co-I','Member')
,`status` enum('Active','Completed','Terminated','Pending Approval')
,`grant_count` bigint(21)
,`total_amount_rm` decimal(37,2)
);

-- --------------------------------------------------------

--
-- Stand-in structure for view `vw_lecturer_kpi`
-- (See below for the actual view)
--
CREATE TABLE `vw_lecturer_kpi` (
`lecturer_id` int(11)
,`full_name` varchar(150)
,`staff_no` varchar(20)
,`faculty_code` varchar(10)
,`total_publications` bigint(21)
,`q1_pubs` decimal(23,0)
,`q2_pubs` decimal(23,0)
,`total_grants` bigint(21)
,`grants_as_pi` decimal(22,0)
,`total_grant_amount_rm` decimal(37,2)
,`current_hindex` int(5)
,`total_citations` int(10)
,`total_ip` bigint(21)
,`total_income_rm` decimal(37,2)
);

-- --------------------------------------------------------

--
-- Stand-in structure for view `vw_pending_validation`
-- (See below for the actual view)
--
CREATE TABLE `vw_pending_validation` (
`data_id` int(11)
,`submission_date` date
,`status` enum('Pending','Approved','Rejected')
,`lecturer_name` varchar(150)
,`staff_no` varchar(20)
,`faculty_code` varchar(10)
,`record_type` varchar(15)
,`record_title` varchar(500)
);

-- --------------------------------------------------------

--
-- Stand-in structure for view `vw_pub_summary_by_year`
-- (See below for the actual view)
--
CREATE TABLE `vw_pub_summary_by_year` (
`full_name` varchar(150)
,`faculty_code` varchar(10)
,`pub_year` year(4)
,`total_pubs` bigint(21)
,`q1_count` decimal(23,0)
,`q2_count` decimal(23,0)
,`scopus_count` decimal(23,0)
,`wos_count` decimal(23,0)
);

-- --------------------------------------------------------

--
-- Structure for view `vw_grant_summary`
--
DROP TABLE IF EXISTS `vw_grant_summary`;

CREATE ALGORITHM=UNDEFINED DEFINER=`root`@`localhost` SQL SECURITY DEFINER VIEW `vw_grant_summary`  AS SELECT `l`.`full_name` AS `full_name`, `f`.`faculty_code` AS `faculty_code`, `g`.`grant_category` AS `grant_category`, `g`.`role` AS `role`, `g`.`status` AS `status`, count(`g`.`grant_id`) AS `grant_count`, sum(`g`.`amount`) AS `total_amount_rm` FROM (((`tbl_grant` `g` join `tbl_research_data` `rd` on(`g`.`data_id` = `rd`.`data_id`)) join `tbl_lecturer` `l` on(`rd`.`lecturer_id` = `l`.`lecturer_id`)) join `tbl_faculty` `f` on(`l`.`faculty_id` = `f`.`faculty_id`)) WHERE `rd`.`status` = 'Approved' AND `rd`.`is_deleted` = 0 GROUP BY `l`.`lecturer_id`, `g`.`grant_category`, `g`.`role`, `g`.`status` ;

-- --------------------------------------------------------

--
-- Structure for view `vw_lecturer_kpi`
--
DROP TABLE IF EXISTS `vw_lecturer_kpi`;

CREATE ALGORITHM=UNDEFINED DEFINER=`root`@`localhost` SQL SECURITY DEFINER VIEW `vw_lecturer_kpi`  AS SELECT `l`.`lecturer_id` AS `lecturer_id`, `l`.`full_name` AS `full_name`, `l`.`staff_no` AS `staff_no`, `f`.`faculty_code` AS `faculty_code`, count(distinct `p`.`publication_id`) AS `total_publications`, sum(`p`.`quartile` = 'Q1') AS `q1_pubs`, sum(`p`.`quartile` = 'Q2') AS `q2_pubs`, count(distinct `g`.`grant_id`) AS `total_grants`, sum(case when `g`.`role` = 'PI' then 1 else 0 end) AS `grants_as_pi`, sum(`g`.`amount`) AS `total_grant_amount_rm`, max(`h`.`hindex_value`) AS `current_hindex`, max(`h`.`citation_count`) AS `total_citations`, count(distinct `ip`.`ip_id`) AS `total_ip`, sum(`inc`.`amount`) AS `total_income_rm` FROM (((((((`tbl_lecturer` `l` join `tbl_faculty` `f` on(`l`.`faculty_id` = `f`.`faculty_id`)) left join `tbl_research_data` `rd` on(`rd`.`lecturer_id` = `l`.`lecturer_id` and `rd`.`status` = 'Approved' and `rd`.`is_deleted` = 0)) left join `tbl_publication` `p` on(`p`.`data_id` = `rd`.`data_id`)) left join `tbl_grant` `g` on(`g`.`data_id` = `rd`.`data_id`)) left join `tbl_hindex` `h` on(`h`.`data_id` = `rd`.`data_id`)) left join `tbl_ip_record` `ip` on(`ip`.`data_id` = `rd`.`data_id`)) left join `tbl_research_income` `inc` on(`inc`.`data_id` = `rd`.`data_id`)) GROUP BY `l`.`lecturer_id` ;

-- --------------------------------------------------------

--
-- Structure for view `vw_pending_validation`
--
DROP TABLE IF EXISTS `vw_pending_validation`;

CREATE ALGORITHM=UNDEFINED DEFINER=`root`@`localhost` SQL SECURITY DEFINER VIEW `vw_pending_validation`  AS SELECT `rd`.`data_id` AS `data_id`, `rd`.`submission_date` AS `submission_date`, `rd`.`status` AS `status`, `l`.`full_name` AS `lecturer_name`, `l`.`staff_no` AS `staff_no`, `f`.`faculty_code` AS `faculty_code`, CASE WHEN `p`.`publication_id` is not null THEN 'Publication' WHEN `g`.`grant_id` is not null THEN 'Grant' WHEN `h`.`hindex_id` is not null THEN 'H-Index' WHEN `ip`.`ip_id` is not null THEN 'IP Record' WHEN `inc`.`income_id` is not null THEN 'Research Income' ELSE 'Unknown' END AS `record_type`, coalesce(`p`.`title`,`g`.`grant_title`,concat('H-Index ',`h`.`record_year`),`ip`.`ip_title`,`inc`.`source`) AS `record_title` FROM (((((((`tbl_research_data` `rd` join `tbl_lecturer` `l` on(`rd`.`lecturer_id` = `l`.`lecturer_id`)) join `tbl_faculty` `f` on(`l`.`faculty_id` = `f`.`faculty_id`)) left join `tbl_publication` `p` on(`p`.`data_id` = `rd`.`data_id`)) left join `tbl_grant` `g` on(`g`.`data_id` = `rd`.`data_id`)) left join `tbl_hindex` `h` on(`h`.`data_id` = `rd`.`data_id`)) left join `tbl_ip_record` `ip` on(`ip`.`data_id` = `rd`.`data_id`)) left join `tbl_research_income` `inc` on(`inc`.`data_id` = `rd`.`data_id`)) WHERE `rd`.`status` = 'Pending' AND `rd`.`is_deleted` = 0 ORDER BY `rd`.`submission_date` ASC ;

-- --------------------------------------------------------

--
-- Structure for view `vw_pub_summary_by_year`
--
DROP TABLE IF EXISTS `vw_pub_summary_by_year`;

CREATE ALGORITHM=UNDEFINED DEFINER=`root`@`localhost` SQL SECURITY DEFINER VIEW `vw_pub_summary_by_year`  AS SELECT `l`.`full_name` AS `full_name`, `f`.`faculty_code` AS `faculty_code`, `p`.`pub_year` AS `pub_year`, count(`p`.`publication_id`) AS `total_pubs`, sum(`p`.`quartile` = 'Q1') AS `q1_count`, sum(`p`.`quartile` = 'Q2') AS `q2_count`, sum(`p`.`indexing_type` like '%Scopus%') AS `scopus_count`, sum(`p`.`indexing_type` like '%WoS%') AS `wos_count` FROM (((`tbl_publication` `p` join `tbl_research_data` `rd` on(`p`.`data_id` = `rd`.`data_id`)) join `tbl_lecturer` `l` on(`rd`.`lecturer_id` = `l`.`lecturer_id`)) join `tbl_faculty` `f` on(`l`.`faculty_id` = `f`.`faculty_id`)) WHERE `rd`.`status` = 'Approved' AND `rd`.`is_deleted` = 0 GROUP BY `l`.`lecturer_id`, `p`.`pub_year` ;

--
-- Indexes for dumped tables
--

--
-- Indexes for table `tbl_admin`
--
ALTER TABLE `tbl_admin`
  ADD PRIMARY KEY (`admin_id`),
  ADD KEY `fk_admin_user` (`user_id`);

--
-- Indexes for table `tbl_audit_log`
--
ALTER TABLE `tbl_audit_log`
  ADD PRIMARY KEY (`log_id`),
  ADD KEY `idx_log_user` (`user_id`),
  ADD KEY `idx_log_date` (`logged_at`);

--
-- Indexes for table `tbl_award`
--
ALTER TABLE `tbl_award`
  ADD PRIMARY KEY (`award_id`),
  ADD KEY `fk_award_lec` (`lecturer_id`),
  ADD KEY `idx_award_year` (`award_year`);

--
-- Indexes for table `tbl_faculty`
--
ALTER TABLE `tbl_faculty`
  ADD PRIMARY KEY (`faculty_id`),
  ADD UNIQUE KEY `faculty_code` (`faculty_code`);

--
-- Indexes for table `tbl_faculty_transfer`
--
ALTER TABLE `tbl_faculty_transfer`
  ADD PRIMARY KEY (`transfer_id`),
  ADD KEY `idx_ft_lecturer` (`lecturer_id`),
  ADD KEY `idx_ft_to` (`to_faculty_id`);

--
-- Indexes for table `tbl_grant`
--
ALTER TABLE `tbl_grant`
  ADD PRIMARY KEY (`grant_id`),
  ADD KEY `fk_grant_data` (`data_id`),
  ADD KEY `idx_grant_status` (`status`),
  ADD KEY `idx_grant_year` (`start_date`);

--
-- Indexes for table `tbl_hindex`
--
ALTER TABLE `tbl_hindex`
  ADD PRIMARY KEY (`hindex_id`),
  ADD UNIQUE KEY `uq_hindex_year_lecturer` (`record_year`,`data_id`),
  ADD KEY `fk_hi_data` (`data_id`),
  ADD KEY `idx_hindex_year` (`record_year`);

--
-- Indexes for table `tbl_ip_record`
--
ALTER TABLE `tbl_ip_record`
  ADD PRIMARY KEY (`ip_id`),
  ADD KEY `fk_ip_data` (`data_id`);

--
-- Indexes for table `tbl_kpi_target`
--
ALTER TABLE `tbl_kpi_target`
  ADD PRIMARY KEY (`kpi_id`),
  ADD UNIQUE KEY `uq_kpi` (`year`,`faculty_id`,`metric`),
  ADD KEY `fk_kpi_faculty` (`faculty_id`);

--
-- Indexes for table `tbl_kpi_task`
--
ALTER TABLE `tbl_kpi_task`
  ADD PRIMARY KEY (`task_id`),
  ADD KEY `idx_task_lecturer` (`lecturer_id`),
  ADD KEY `idx_task_tdpp` (`tdpp_id`),
  ADD KEY `idx_task_status` (`status`);

--
-- Indexes for table `tbl_lecturer`
--
ALTER TABLE `tbl_lecturer`
  ADD PRIMARY KEY (`lecturer_id`),
  ADD UNIQUE KEY `staff_no` (`staff_no`),
  ADD KEY `fk_lec_user` (`user_id`),
  ADD KEY `idx_staff_no` (`staff_no`),
  ADD KEY `idx_faculty_id` (`faculty_id`),
  ADD KEY `fk_lec_rgroup` (`research_group_id`);

--
-- Indexes for table `tbl_login_attempt`
--
ALTER TABLE `tbl_login_attempt`
  ADD PRIMARY KEY (`attempt_id`),
  ADD KEY `idx_ip_time` (`ip_address`,`attempted_at`);

--
-- Indexes for table `tbl_notification`
--
ALTER TABLE `tbl_notification`
  ADD PRIMARY KEY (`notif_id`),
  ADD KEY `idx_notif_user` (`user_id`),
  ADD KEY `idx_notif_read` (`is_read`);

--
-- Indexes for table `tbl_password_reset`
--
ALTER TABLE `tbl_password_reset`
  ADD PRIMARY KEY (`reset_id`),
  ADD KEY `idx_email_state` (`email`,`used`,`expires_at`);

--
-- Indexes for table `tbl_publication`
--
ALTER TABLE `tbl_publication`
  ADD PRIMARY KEY (`publication_id`),
  ADD KEY `fk_pub_data` (`data_id`),
  ADD KEY `idx_pub_year` (`pub_year`),
  ADD KEY `idx_quartile` (`quartile`);

--
-- Indexes for table `tbl_report`
--
ALTER TABLE `tbl_report`
  ADD PRIMARY KEY (`report_id`),
  ADD KEY `fk_report_admin` (`admin_id`),
  ADD KEY `idx_report_year` (`report_year`);

--
-- Indexes for table `tbl_research_data`
--
ALTER TABLE `tbl_research_data`
  ADD PRIMARY KEY (`data_id`),
  ADD KEY `fk_rd_admin` (`admin_id`),
  ADD KEY `idx_status` (`status`),
  ADD KEY `idx_lecturer_rd` (`lecturer_id`);

--
-- Indexes for table `tbl_research_group`
--
ALTER TABLE `tbl_research_group`
  ADD PRIMARY KEY (`group_id`),
  ADD UNIQUE KEY `uq_group_name` (`group_name`),
  ADD KEY `fk_rg_faculty` (`faculty_id`);

--
-- Indexes for table `tbl_research_income`
--
ALTER TABLE `tbl_research_income`
  ADD PRIMARY KEY (`income_id`),
  ADD KEY `fk_inc_data` (`data_id`),
  ADD KEY `fk_inc_grant` (`related_grant_id`),
  ADD KEY `idx_income_year` (`year_received`);

--
-- Indexes for table `tbl_tdpp`
--
ALTER TABLE `tbl_tdpp`
  ADD PRIMARY KEY (`tdpp_id`),
  ADD KEY `idx_tdpp_user` (`user_id`),
  ADD KEY `idx_tdpp_faculty` (`faculty_id`);

--
-- Indexes for table `tbl_user`
--
ALTER TABLE `tbl_user`
  ADD PRIMARY KEY (`user_id`),
  ADD UNIQUE KEY `email` (`email`),
  ADD KEY `idx_email` (`email`),
  ADD KEY `idx_role` (`role`);

--
-- AUTO_INCREMENT for dumped tables
--

--
-- AUTO_INCREMENT for table `tbl_admin`
--
ALTER TABLE `tbl_admin`
  MODIFY `admin_id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=3;

--
-- AUTO_INCREMENT for table `tbl_audit_log`
--
ALTER TABLE `tbl_audit_log`
  MODIFY `log_id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=103;

--
-- AUTO_INCREMENT for table `tbl_award`
--
ALTER TABLE `tbl_award`
  MODIFY `award_id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=35;

--
-- AUTO_INCREMENT for table `tbl_faculty`
--
ALTER TABLE `tbl_faculty`
  MODIFY `faculty_id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=13;

--
-- AUTO_INCREMENT for table `tbl_faculty_transfer`
--
ALTER TABLE `tbl_faculty_transfer`
  MODIFY `transfer_id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=5;

--
-- AUTO_INCREMENT for table `tbl_grant`
--
ALTER TABLE `tbl_grant`
  MODIFY `grant_id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=97;

--
-- AUTO_INCREMENT for table `tbl_hindex`
--
ALTER TABLE `tbl_hindex`
  MODIFY `hindex_id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=88;

--
-- AUTO_INCREMENT for table `tbl_ip_record`
--
ALTER TABLE `tbl_ip_record`
  MODIFY `ip_id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=24;

--
-- AUTO_INCREMENT for table `tbl_kpi_target`
--
ALTER TABLE `tbl_kpi_target`
  MODIFY `kpi_id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=13;

--
-- AUTO_INCREMENT for table `tbl_kpi_task`
--
ALTER TABLE `tbl_kpi_task`
  MODIFY `task_id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=14;

--
-- AUTO_INCREMENT for table `tbl_lecturer`
--
ALTER TABLE `tbl_lecturer`
  MODIFY `lecturer_id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=102;

--
-- AUTO_INCREMENT for table `tbl_login_attempt`
--
ALTER TABLE `tbl_login_attempt`
  MODIFY `attempt_id` int(11) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `tbl_notification`
--
ALTER TABLE `tbl_notification`
  MODIFY `notif_id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=60;

--
-- AUTO_INCREMENT for table `tbl_password_reset`
--
ALTER TABLE `tbl_password_reset`
  MODIFY `reset_id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=4;

--
-- AUTO_INCREMENT for table `tbl_publication`
--
ALTER TABLE `tbl_publication`
  MODIFY `publication_id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=114;

--
-- AUTO_INCREMENT for table `tbl_report`
--
ALTER TABLE `tbl_report`
  MODIFY `report_id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=58;

--
-- AUTO_INCREMENT for table `tbl_research_data`
--
ALTER TABLE `tbl_research_data`
  MODIFY `data_id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=294;

--
-- AUTO_INCREMENT for table `tbl_research_group`
--
ALTER TABLE `tbl_research_group`
  MODIFY `group_id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=14;

--
-- AUTO_INCREMENT for table `tbl_research_income`
--
ALTER TABLE `tbl_research_income`
  MODIFY `income_id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=73;

--
-- AUTO_INCREMENT for table `tbl_tdpp`
--
ALTER TABLE `tbl_tdpp`
  MODIFY `tdpp_id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=6;

--
-- AUTO_INCREMENT for table `tbl_user`
--
ALTER TABLE `tbl_user`
  MODIFY `user_id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=115;

--
-- Constraints for dumped tables
--

--
-- Constraints for table `tbl_admin`
--
ALTER TABLE `tbl_admin`
  ADD CONSTRAINT `fk_admin_user` FOREIGN KEY (`user_id`) REFERENCES `tbl_user` (`user_id`) ON DELETE CASCADE;

--
-- Constraints for table `tbl_audit_log`
--
ALTER TABLE `tbl_audit_log`
  ADD CONSTRAINT `fk_log_user` FOREIGN KEY (`user_id`) REFERENCES `tbl_user` (`user_id`);

--
-- Constraints for table `tbl_award`
--
ALTER TABLE `tbl_award`
  ADD CONSTRAINT `fk_award_lec` FOREIGN KEY (`lecturer_id`) REFERENCES `tbl_lecturer` (`lecturer_id`) ON DELETE CASCADE;

--
-- Constraints for table `tbl_grant`
--
ALTER TABLE `tbl_grant`
  ADD CONSTRAINT `fk_grant_data` FOREIGN KEY (`data_id`) REFERENCES `tbl_research_data` (`data_id`) ON DELETE CASCADE;

--
-- Constraints for table `tbl_hindex`
--
ALTER TABLE `tbl_hindex`
  ADD CONSTRAINT `fk_hi_data` FOREIGN KEY (`data_id`) REFERENCES `tbl_research_data` (`data_id`) ON DELETE CASCADE;

--
-- Constraints for table `tbl_ip_record`
--
ALTER TABLE `tbl_ip_record`
  ADD CONSTRAINT `fk_ip_data` FOREIGN KEY (`data_id`) REFERENCES `tbl_research_data` (`data_id`) ON DELETE CASCADE;

--
-- Constraints for table `tbl_kpi_target`
--
ALTER TABLE `tbl_kpi_target`
  ADD CONSTRAINT `fk_kpi_faculty` FOREIGN KEY (`faculty_id`) REFERENCES `tbl_faculty` (`faculty_id`) ON DELETE SET NULL;

--
-- Constraints for table `tbl_kpi_task`
--
ALTER TABLE `tbl_kpi_task`
  ADD CONSTRAINT `fk_task_lecturer` FOREIGN KEY (`lecturer_id`) REFERENCES `tbl_lecturer` (`lecturer_id`) ON DELETE CASCADE,
  ADD CONSTRAINT `fk_task_tdpp` FOREIGN KEY (`tdpp_id`) REFERENCES `tbl_tdpp` (`tdpp_id`) ON DELETE CASCADE;

--
-- Constraints for table `tbl_lecturer`
--
ALTER TABLE `tbl_lecturer`
  ADD CONSTRAINT `fk_lec_faculty` FOREIGN KEY (`faculty_id`) REFERENCES `tbl_faculty` (`faculty_id`),
  ADD CONSTRAINT `fk_lec_rgroup` FOREIGN KEY (`research_group_id`) REFERENCES `tbl_research_group` (`group_id`) ON DELETE SET NULL,
  ADD CONSTRAINT `fk_lec_user` FOREIGN KEY (`user_id`) REFERENCES `tbl_user` (`user_id`) ON DELETE CASCADE;

--
-- Constraints for table `tbl_notification`
--
ALTER TABLE `tbl_notification`
  ADD CONSTRAINT `fk_notif_user` FOREIGN KEY (`user_id`) REFERENCES `tbl_user` (`user_id`) ON DELETE CASCADE;

--
-- Constraints for table `tbl_publication`
--
ALTER TABLE `tbl_publication`
  ADD CONSTRAINT `fk_pub_data` FOREIGN KEY (`data_id`) REFERENCES `tbl_research_data` (`data_id`) ON DELETE CASCADE;

--
-- Constraints for table `tbl_report`
--
ALTER TABLE `tbl_report`
  ADD CONSTRAINT `fk_report_admin` FOREIGN KEY (`admin_id`) REFERENCES `tbl_admin` (`admin_id`);

--
-- Constraints for table `tbl_research_data`
--
ALTER TABLE `tbl_research_data`
  ADD CONSTRAINT `fk_rd_admin` FOREIGN KEY (`admin_id`) REFERENCES `tbl_admin` (`admin_id`),
  ADD CONSTRAINT `fk_rd_lecturer` FOREIGN KEY (`lecturer_id`) REFERENCES `tbl_lecturer` (`lecturer_id`);

--
-- Constraints for table `tbl_research_group`
--
ALTER TABLE `tbl_research_group`
  ADD CONSTRAINT `fk_rg_faculty` FOREIGN KEY (`faculty_id`) REFERENCES `tbl_faculty` (`faculty_id`) ON DELETE SET NULL;

--
-- Constraints for table `tbl_research_income`
--
ALTER TABLE `tbl_research_income`
  ADD CONSTRAINT `fk_inc_data` FOREIGN KEY (`data_id`) REFERENCES `tbl_research_data` (`data_id`) ON DELETE CASCADE,
  ADD CONSTRAINT `fk_inc_grant` FOREIGN KEY (`related_grant_id`) REFERENCES `tbl_grant` (`grant_id`) ON DELETE SET NULL;

--
-- Constraints for table `tbl_tdpp`
--
ALTER TABLE `tbl_tdpp`
  ADD CONSTRAINT `fk_tdpp_faculty` FOREIGN KEY (`faculty_id`) REFERENCES `tbl_faculty` (`faculty_id`),
  ADD CONSTRAINT `fk_tdpp_user` FOREIGN KEY (`user_id`) REFERENCES `tbl_user` (`user_id`) ON DELETE CASCADE;
COMMIT;

/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
