-- phpMyAdmin SQL Dump
-- version 5.2.1deb3
-- https://www.phpmyadmin.net/
--
-- Host: localhost:3306
-- Generation Time: Mar 11, 2026 at 06:00 AM
-- Server version: 8.0.45-0ubuntu0.24.04.1
-- PHP Version: 8.3.6

SET SQL_MODE = "NO_AUTO_VALUE_ON_ZERO";
START TRANSACTION;
SET time_zone = "+00:00";


/*!40101 SET @OLD_CHARACTER_SET_CLIENT=@@CHARACTER_SET_CLIENT */;
/*!40101 SET @OLD_CHARACTER_SET_RESULTS=@@CHARACTER_SET_RESULTS */;
/*!40101 SET @OLD_COLLATION_CONNECTION=@@COLLATION_CONNECTION */;
/*!40101 SET NAMES utf8mb4 */;

--
-- Database: `cogen`
--

-- --------------------------------------------------------

--
-- Table structure for table `accrual_logs`
--

CREATE TABLE `accrual_logs` (
  `id` int NOT NULL,
  `month_year` varchar(7) COLLATE utf8mb4_general_ci NOT NULL,
  `ran_at` datetime DEFAULT CURRENT_TIMESTAMP,
  `status` varchar(20) COLLATE utf8mb4_general_ci DEFAULT 'Success',
  `details` text COLLATE utf8mb4_general_ci,
  `tenant_id` int UNSIGNED NOT NULL DEFAULT '0'
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `accrual_logs`
--

INSERT INTO `accrual_logs` (`id`, `month_year`, `ran_at`, `status`, `details`, `tenant_id`) VALUES
(1, '2025-Q4', '2025-12-29 15:08:29', 'Success', 'Manual Quarterly Run: PL+1, CL+1.75, SL+1', 0),
(2, '2025-Q2', '2025-12-29 15:08:48', 'Success', 'Manual Quarterly Run: PL+1, CL+1.75, SL+1', 0),
(3, '2025-12', '2025-12-29 15:09:15', 'Success', 'Manual Monthly Run: PL+1, CL+1.75, SL+1', 0),
(4, '2025-11', '2025-12-29 15:12:01', 'Success', 'Manual Monthly Run: PL+1, CL+1.75, SL+1', 0),
(5, '2025-03', '2025-12-29 15:13:52', 'Success', 'Manual Monthly Run: PL+1, CL+1.75, SL+1', 0),
(6, '2025-10', '2025-12-30 14:40:10', 'Success', 'Manual Monthly Run: PL+1, CL+1.75, SL+1', 0),
(7, '2025-09', '2025-12-30 14:45:56', 'Success', 'Manual Monthly Run: PL+1, CL+1.75, SL+1', 0),
(8, '2025-08', '2025-12-30 15:03:10', 'Success', 'Manual Monthly Run: PL+1, CL+1.75, SL+1', 0),
(9, '2025-02', '2025-12-30 15:06:37', 'Success', 'Manual Monthly Run: PL+1, CL+1.75, SL+1', 0);

-- --------------------------------------------------------

--
-- Table structure for table `activity_logs`
--

CREATE TABLE `activity_logs` (
  `id` int UNSIGNED NOT NULL,
  `user_id` int NOT NULL,
  `tenant_id` int UNSIGNED NOT NULL,
  `event_type` enum('check_in','check_out','break_start','break_end','lunch_start','lunch_end') COLLATE utf8mb4_general_ci NOT NULL,
  `event_time` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `activity_logs`
--

INSERT INTO `activity_logs` (`id`, `user_id`, `tenant_id`, `event_type`, `event_time`) VALUES
(1, 6, 1, 'lunch_end', '2026-03-09 06:18:41'),
(2, 6, 1, 'break_start', '2026-03-09 06:18:52'),
(3, 6, 1, 'break_end', '2026-03-09 06:19:04'),
(4, 6, 1, 'check_in', '2026-03-10 04:15:57'),
(5, 6, 1, 'check_out', '2026-03-10 10:25:20'),
(6, 6, 1, 'check_in', '2026-03-11 05:49:21');

-- --------------------------------------------------------

--
-- Table structure for table `attendance`
--

CREATE TABLE `attendance` (
  `id` int UNSIGNED NOT NULL,
  `user_id` int DEFAULT NULL,
  `date` date DEFAULT NULL,
  `check_in_time` datetime DEFAULT NULL,
  `check_out_time` datetime DEFAULT NULL,
  `status` enum('Present','Late','Half-Day','Absent') COLLATE utf8mb4_general_ci DEFAULT 'Present',
  `lunch_start` datetime DEFAULT NULL,
  `lunch_end` datetime DEFAULT NULL,
  `break_start` datetime DEFAULT NULL,
  `break_end` datetime DEFAULT NULL,
  `total_break_seconds` int DEFAULT '0',
  `total_lunch_seconds` int DEFAULT '0',
  `checkout_type` varchar(50) COLLATE utf8mb4_general_ci DEFAULT NULL,
  `overtime_hours` decimal(5,2) DEFAULT '0.00',
  `tenant_id` int UNSIGNED NOT NULL DEFAULT '1'
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `attendance`
--

INSERT INTO `attendance` (`id`, `user_id`, `date`, `check_in_time`, `check_out_time`, `status`, `lunch_start`, `lunch_end`, `break_start`, `break_end`, `total_break_seconds`, `total_lunch_seconds`, `checkout_type`, `overtime_hours`, `tenant_id`) VALUES
(5, 3, '2025-12-22', '2025-12-22 10:10:53', '2025-12-22 23:59:59', 'Present', NULL, NULL, NULL, NULL, 1, 4, 'Regularized', 0.00, 1),
(7, 6, '2025-12-22', '2025-12-22 18:03:49', '2025-12-22 18:04:02', 'Late', NULL, NULL, NULL, NULL, 1, 3, 'Manual', 0.00, 1),
(8, 3, '2025-12-23', '2025-12-23 07:49:07', '2025-12-23 23:59:59', 'Present', NULL, NULL, NULL, NULL, 4, 7, 'Regularized', 1.00, 1),
(10, 7, '2025-12-24', '2025-12-24 16:08:41', '2025-12-24 23:59:59', 'Present', NULL, NULL, NULL, NULL, 44, 219, 'Regularized', 0.00, 1),
(11, 6, '2025-12-24', '2025-12-24 16:58:52', '2025-12-24 19:23:23', 'Late', NULL, NULL, NULL, NULL, 8, 69, 'Web', 0.00, 1),
(12, 3, '2025-12-24', '2025-12-24 17:18:37', '2025-12-24 19:03:56', 'Present', NULL, NULL, NULL, NULL, 3, 2, 'Regularized', 0.00, 1),
(13, 10, '2025-12-24', '2025-12-24 17:27:18', '2025-12-24 23:59:59', 'Late', NULL, NULL, NULL, NULL, 0, 0, 'Auto', 0.00, 1),
(14, 6, '2025-12-25', '2025-12-25 09:09:06', '2025-12-25 13:05:53', 'Present', NULL, NULL, NULL, NULL, 119, 31, 'Manual', 0.00, 1),
(15, 7, '2025-12-25', '2025-12-25 13:00:55', '2025-12-25 23:59:59', 'Late', NULL, NULL, NULL, NULL, 96, 121, 'Auto', 0.00, 1),
(16, 3, '2025-12-25', '2025-12-25 19:41:00', '2025-12-25 22:41:00', 'Half-Day', NULL, NULL, NULL, NULL, 0, 242, 'Regularized', 1.00, 1),
(17, 6, '2025-12-26', '2025-12-26 15:51:19', '2025-12-26 15:51:47', 'Late', NULL, NULL, NULL, NULL, 4, 10, 'Manual', 0.00, 1),
(18, 3, '2025-12-26', '2025-12-26 15:54:44', '2025-12-26 23:59:59', 'Late', NULL, NULL, NULL, NULL, 0, 0, 'Auto', 0.00, 1),
(19, 6, '2025-12-27', '2025-12-27 14:33:39', '2025-12-27 23:59:59', 'Late', NULL, NULL, NULL, NULL, 6, 3, 'Auto', 0.00, 1),
(20, 7, '2025-12-29', '2025-12-29 15:05:53', '2025-12-29 23:59:59', 'Late', NULL, NULL, NULL, NULL, 0, 3, 'Auto', 0.00, 1),
(21, 6, '2025-12-30', '2025-12-30 10:40:13', '2025-12-30 11:15:23', 'Present', NULL, NULL, NULL, NULL, 0, 0, 'Manual', 0.00, 1),
(22, 3, '2025-12-16', '2025-12-16 02:15:00', '2025-12-16 03:15:00', 'Present', NULL, NULL, NULL, NULL, 0, 0, 'Manual', 0.00, 1),
(23, 3, '2025-12-02', NULL, '2025-12-02 23:59:59', 'Present', NULL, NULL, NULL, NULL, 0, 0, 'Auto', 3.00, 1),
(24, 3, '2025-12-01', '2025-12-01 10:28:00', '2025-12-01 17:28:00', 'Present', NULL, NULL, NULL, NULL, 0, 0, 'Regularized', 0.00, 1),
(25, 10, '2026-01-19', '2026-01-19 11:04:44', '2026-01-19 20:47:11', 'Late', NULL, NULL, NULL, NULL, 0, 0, 'Manual', 0.00, 1),
(26, 3, '2026-01-22', '2026-01-22 11:47:50', '2026-01-22 11:48:01', 'Late', NULL, NULL, NULL, NULL, 2, 1, 'Manual', 0.00, 1),
(27, 6, '2026-01-22', '2026-01-22 11:55:29', '2026-01-22 12:01:54', 'Late', NULL, NULL, NULL, NULL, 0, 365, 'Manual', 0.00, 1),
(28, 10, '2026-01-22', '2026-01-22 13:08:21', '2026-01-22 23:59:59', 'Late', NULL, NULL, NULL, NULL, 12, 832, 'Auto', 0.00, 1),
(29, 10, '2026-01-21', '2026-01-21 13:10:00', '2026-01-21 13:11:00', 'Present', NULL, NULL, NULL, NULL, 0, 0, 'Manual', 0.00, 1),
(30, 3, '2026-02-05', '2026-02-05 15:10:36', '2026-02-05 15:13:39', 'Late', NULL, NULL, NULL, NULL, 2, 1, 'Manual', 0.00, 1),
(31, 6, '2026-02-05', '2026-02-05 15:12:53', '2026-02-05 23:59:59', 'Late', NULL, NULL, NULL, NULL, 0, 0, 'Auto', 0.00, 1),
(32, 3, '2026-02-22', '2026-02-22 10:30:37', '2026-02-22 10:30:41', 'Present', NULL, NULL, NULL, NULL, 0, 0, 'Manual', 0.00, 1),
(33, 6, '2026-02-23', '2026-02-23 11:35:19', '2026-02-23 23:59:59', 'Late', NULL, NULL, NULL, NULL, 0, 0, 'Auto', 0.00, 1),
(34, 6, '2026-02-25', '2026-02-25 11:15:02', '2026-02-25 23:59:59', 'Late', NULL, NULL, NULL, NULL, 0, 0, 'Auto', 0.00, 1),
(35, 6, '2026-03-05', '2026-03-05 15:50:20', '2026-03-05 15:58:53', 'Late', NULL, NULL, NULL, NULL, 5, 2, 'Manual', 0.00, 1),
(36, 6, '2026-03-07', '2026-03-07 16:13:18', '2026-03-07 23:59:59', 'Late', NULL, NULL, NULL, NULL, 0, 0, 'Auto', 0.00, 1),
(37, 6, '2026-03-08', '2026-03-08 09:08:26', '2026-03-08 09:55:00', 'Present', NULL, NULL, NULL, NULL, 3, 14, 'Manual', 0.00, 1),
(38, 6, '2026-03-09', '2026-03-09 10:01:48', '2026-03-09 23:59:59', 'Present', NULL, NULL, NULL, NULL, 630, 441, 'Auto', 0.00, 1),
(39, 6, '2026-03-10', '2026-03-10 09:45:57', '2026-03-10 15:55:20', 'Present', NULL, NULL, NULL, NULL, 0, 0, 'Manual', 0.00, 1),
(40, 6, '2026-03-11', '2026-03-11 11:19:21', NULL, 'Late', NULL, NULL, NULL, NULL, 0, 0, NULL, 0.00, 1);

-- --------------------------------------------------------

--
-- Table structure for table `attendance_requests`
--

CREATE TABLE `attendance_requests` (
  `id` int UNSIGNED NOT NULL,
  `user_id` int NOT NULL,
  `tenant_id` int UNSIGNED NOT NULL DEFAULT '0',
  `date` date NOT NULL,
  `check_in_time` time DEFAULT NULL,
  `check_out_time` time DEFAULT NULL,
  `reason` text COLLATE utf8mb4_general_ci,
  `status` enum('Pending','Approved','Rejected') COLLATE utf8mb4_general_ci DEFAULT 'Pending',
  `approved_by` int DEFAULT NULL,
  `created_at` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP,
  `admin_note` text COLLATE utf8mb4_general_ci,
  `type` varchar(50) COLLATE utf8mb4_general_ci DEFAULT 'Regularization'
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `attendance_requests`
--

INSERT INTO `attendance_requests` (`id`, `user_id`, `tenant_id`, `date`, `check_in_time`, `check_out_time`, `reason`, `status`, `approved_by`, `created_at`, `admin_note`, `type`) VALUES
(1, 3, 1, '2025-12-21', NULL, NULL, 'test', 'Approved', 1, '2025-12-22 15:07:16', NULL, 'Regularization'),
(3, 3, 1, '2025-12-22', NULL, NULL, 'test', 'Approved', 1, '2025-12-23 10:11:30', NULL, 'Regularization'),
(4, 7, 1, '2025-12-24', NULL, NULL, 'forgot', 'Approved', 6, '2025-12-24 10:26:09', NULL, 'Regularization'),
(5, 7, 1, '2025-12-24', NULL, NULL, 'ssss', 'Approved', 6, '2025-12-24 10:28:17', 'approve', 'Regularization'),
(6, 3, 1, '2025-12-24', NULL, NULL, 'for', 'Approved', 7, '2025-12-24 11:48:59', '', 'Regularization'),
(7, 3, 1, '2025-12-28', NULL, NULL, 'forgot to punch\r\n', 'Approved', 7, '2025-12-29 04:16:53', '', 'Regularization'),
(8, 3, 1, '2025-12-23', NULL, NULL, 'dadd', 'Approved', 7, '2025-12-29 04:21:04', '', 'Regularization'),
(9, 3, 1, '2025-12-17', NULL, NULL, 'adds', 'Approved', 7, '2025-12-29 04:23:55', '', 'Regularization'),
(10, 3, 1, '2025-12-19', NULL, NULL, 'daa', 'Rejected', 7, '2025-12-29 04:26:39', '', 'Regularization'),
(11, 3, 1, '2025-12-25', NULL, NULL, 'sfsf', 'Approved', 7, '2025-12-29 04:30:03', '', 'Regularization'),
(16, 3, 1, '2025-12-02', '20:40:00', '23:40:00', 'test', 'Approved', 6, '2025-12-30 06:10:34', '', 'Extra Hours'),
(17, 3, 1, '2025-12-25', '19:41:00', '22:41:00', 'dsd', 'Approved', 6, '2025-12-30 06:11:34', '', 'Regularization'),
(18, 3, 1, '2025-12-25', '22:44:00', '23:44:00', 'fsac', 'Approved', 6, '2025-12-30 06:14:25', '', 'Extra Hours'),
(19, 3, 1, '2025-12-01', '10:28:00', '17:28:00', 'forgot to punch', 'Approved', 6, '2025-12-30 06:59:05', '', 'Regularization'),
(20, 10, 1, '2026-01-21', '13:10:00', '13:11:00', 'sdhbfjs', 'Approved', 6, '2026-01-22 07:40:33', 'approve', 'Regularization'),
(21, 6, 1, '2026-03-04', NULL, NULL, 'ftytf', 'Pending', NULL, '2026-03-05 10:29:44', NULL, 'Regularization');

-- --------------------------------------------------------

--
-- Table structure for table `aws_accounts`
--

CREATE TABLE `aws_accounts` (
  `id` int NOT NULL,
  `client_name` varchar(100) COLLATE utf8mb4_general_ci NOT NULL,
  `account_id` varchar(20) COLLATE utf8mb4_general_ci NOT NULL,
  `alias` varchar(100) COLLATE utf8mb4_general_ci DEFAULT NULL,
  `region` varchar(50) COLLATE utf8mb4_general_ci DEFAULT 'us-east-1',
  `description` text COLLATE utf8mb4_general_ci,
  `created_at` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP,
  `primary_owner` varchar(255) COLLATE utf8mb4_general_ci DEFAULT NULL,
  `secondary_owner` varchar(255) COLLATE utf8mb4_general_ci DEFAULT NULL,
  `escalation_contact` varchar(255) COLLATE utf8mb4_general_ci DEFAULT NULL,
  `primary_email` varchar(255) COLLATE utf8mb4_general_ci DEFAULT NULL,
  `primary_phone` varchar(50) COLLATE utf8mb4_general_ci DEFAULT NULL,
  `secondary_email` varchar(255) COLLATE utf8mb4_general_ci DEFAULT NULL,
  `secondary_phone` varchar(50) COLLATE utf8mb4_general_ci DEFAULT NULL,
  `escalation_email` varchar(255) COLLATE utf8mb4_general_ci DEFAULT NULL,
  `escalation_phone` varchar(50) COLLATE utf8mb4_general_ci DEFAULT NULL,
  `tenant_id` int UNSIGNED NOT NULL DEFAULT '0'
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `aws_accounts`
--

INSERT INTO `aws_accounts` (`id`, `client_name`, `account_id`, `alias`, `region`, `description`, `created_at`, `primary_owner`, `secondary_owner`, `escalation_contact`, `primary_email`, `primary_phone`, `secondary_email`, `secondary_phone`, `escalation_email`, `escalation_phone`, `tenant_id`) VALUES
(1, 'hmc', '304003606207', '', 'ap-south-1', 'fasfaf', '2025-12-26 12:58:00', 'Nitish Pandey', '', 'Nitish/92347701717', 'nitish@cogen.in', '92347701717', '', '', '', '', 0);

-- --------------------------------------------------------

--
-- Table structure for table `cloud_incidents`
--

CREATE TABLE `cloud_incidents` (
  `id` int NOT NULL,
  `account_id` int NOT NULL,
  `title` varchar(255) COLLATE utf8mb4_general_ci NOT NULL,
  `severity` enum('Low','Medium','High','Critical') COLLATE utf8mb4_general_ci DEFAULT 'Low',
  `status` enum('Open','Investigating','Resolved') COLLATE utf8mb4_general_ci DEFAULT 'Open',
  `description` text COLLATE utf8mb4_general_ci,
  `created_at` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP,
  `created_by` int DEFAULT NULL,
  `tenant_id` int UNSIGNED NOT NULL DEFAULT '0'
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `cloud_incidents`
--

INSERT INTO `cloud_incidents` (`id`, `account_id`, `title`, `severity`, `status`, `description`, `created_at`, `created_by`, `tenant_id`) VALUES
(6, 1, 'test', 'Medium', 'Investigating', 'test', '2025-12-26 13:52:16', 7, 0),
(7, 1, 'HMC dowbn', 'Critical', 'Resolved', 'asdsf', '2025-12-30 02:44:29', 7, 0);

-- --------------------------------------------------------

--
-- Table structure for table `cloud_snippets`
--

CREATE TABLE `cloud_snippets` (
  `id` int NOT NULL,
  `title` varchar(255) COLLATE utf8mb4_general_ci NOT NULL,
  `code_snippet` text COLLATE utf8mb4_general_ci NOT NULL,
  `language` varchar(50) COLLATE utf8mb4_general_ci DEFAULT 'Bash',
  `description` text COLLATE utf8mb4_general_ci,
  `created_at` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP,
  `created_by` int DEFAULT NULL,
  `tenant_id` int UNSIGNED NOT NULL DEFAULT '0'
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `cloud_snippets`
--

INSERT INTO `cloud_snippets` (`id`, `title`, `code_snippet`, `language`, `description`, `created_at`, `created_by`, `tenant_id`) VALUES
(1, 'EC@ issue', 'test test', 'Bash', '', '2025-12-26 13:18:14', 7, 0);

-- --------------------------------------------------------

--
-- Table structure for table `holidays`
--

CREATE TABLE `holidays` (
  `id` int UNSIGNED NOT NULL,
  `title` varchar(255) COLLATE utf8mb4_general_ci NOT NULL,
  `holiday_date` date NOT NULL,
  `day_of_week` varchar(20) COLLATE utf8mb4_general_ci DEFAULT NULL,
  `type` varchar(50) COLLATE utf8mb4_general_ci DEFAULT 'Holiday',
  `created_at` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP,
  `tenant_id` int UNSIGNED NOT NULL DEFAULT '1'
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `holidays`
--

INSERT INTO `holidays` (`id`, `title`, `holiday_date`, `day_of_week`, `type`, `created_at`, `tenant_id`) VALUES
(2, 'Independence Day', '2025-08-15', 'Friday', 'Public Holiday', '2025-12-25 13:55:50', 1),
(3, 'tst day', '2025-12-30', 'Tuesday', 'Public Holiday', '2025-12-30 07:02:38', 1),
(4, 'Republic Day', '2026-01-26', 'Monday', 'Public Holiday', '2025-12-31 02:19:19', 1);

-- --------------------------------------------------------

--
-- Table structure for table `leave_logs`
--

CREATE TABLE `leave_logs` (
  `id` int NOT NULL,
  `user_id` int NOT NULL,
  `tenant_id` int UNSIGNED NOT NULL DEFAULT '0',
  `leave_type` varchar(20) COLLATE utf8mb4_general_ci NOT NULL,
  `change_amount` decimal(10,1) NOT NULL,
  `balance_after` decimal(10,1) NOT NULL,
  `description` varchar(255) COLLATE utf8mb4_general_ci DEFAULT NULL,
  `created_by` int DEFAULT NULL,
  `created_at` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `leave_logs`
--

INSERT INTO `leave_logs` (`id`, `user_id`, `tenant_id`, `leave_type`, `change_amount`, `balance_after`, `description`, `created_by`, `created_at`) VALUES
(1, 3, 1, 'CL', 1.0, 1.0, 'Accrual for December 2025 (CL +1)', NULL, '2025-12-23 01:49:51'),
(2, 3, 1, 'PL', 1.5, 1.5, 'Accrual for December 2025 (PL +1.5)', NULL, '2025-12-23 01:49:51'),
(3, 3, 1, 'SL', 1.0, 1.0, 'Accrual for December 2025 (SL +1)', NULL, '2025-12-23 01:49:51'),
(4, 3, 1, 'CL', -1.0, 0.0, 'Leave Deduction (CL) - Req #1', NULL, '2025-12-23 01:51:01'),
(8, 3, 1, 'CL', 1.0, 1.0, 'Accrual for February 2025 (CL +1)', NULL, '2025-12-23 02:06:11'),
(9, 3, 1, 'PL', 1.5, 3.0, 'Accrual for February 2025 (PL +1.5)', NULL, '2025-12-23 02:06:11'),
(10, 3, 1, 'SL', 1.0, 2.0, 'Accrual for February 2025 (SL +1)', NULL, '2025-12-23 02:06:11'),
(11, 3, 1, 'CL', 1.0, 2.0, 'Refund (Deletion) - Req #1', NULL, '2025-12-23 03:15:23'),
(12, 3, 1, 'CL', -1.0, 1.0, 'Leave Deduction (CL) - Req #2', NULL, '2025-12-23 10:07:11'),
(13, 3, 1, 'CL', 1.0, 2.0, 'Refund (Deletion) - Req #2', NULL, '2025-12-23 10:09:39'),
(14, 7, 1, 'CL', -0.5, 3.5, 'Leave Deduction (CL) - Req #3', NULL, '2025-12-24 10:08:14'),
(15, 7, 1, 'CL', 0.5, 4.0, 'Refund (Deletion) - Req #3', NULL, '2025-12-24 10:08:33'),
(16, 7, 1, 'CL', -1.0, 3.0, 'Leave Deduction (CL) - Req #4', NULL, '2025-12-24 10:12:08'),
(17, 3, 1, 'CL', -1.0, 1.0, 'Leave Deduction (Auto) - Req #6', NULL, '2025-12-24 10:15:27'),
(18, 7, 1, 'CL', -1.0, 2.0, 'Leave Deduction (CL) - Req #5', NULL, '2025-12-24 10:20:48'),
(19, 3, 1, 'CL', 1.0, 2.0, 'Refund (Deletion) - Req #6', NULL, '2025-12-24 10:21:26'),
(20, 7, 1, 'CL', -1.0, 1.0, 'Leave Deduction (CL) - Req #7', NULL, '2025-12-24 10:25:14'),
(21, 7, 1, 'CL', -1.0, 0.0, 'Leave Deduction (CL) - Req #8', NULL, '2025-12-24 11:45:28'),
(22, 7, 1, 'SL', -4.0, 0.0, 'Leave Deduction (Auto) - Req #9', NULL, '2025-12-24 11:50:07'),
(23, 7, 1, 'CL', 1.0, 1.0, 'Refund (Deletion) - Req #8', NULL, '2025-12-24 12:31:50'),
(24, 7, 1, 'SL', 4.0, 4.0, 'Refund (Deletion) - Req #9', NULL, '2025-12-24 12:31:53'),
(25, 7, 1, 'CL', 1.0, 2.0, 'Refund (Deletion) - Req #7', NULL, '2025-12-24 12:31:55'),
(26, 7, 1, 'CL', 1.0, 3.0, 'Refund (Deletion) - Req #5', NULL, '2025-12-24 12:31:57'),
(27, 7, 1, 'CL', 1.0, 4.0, 'Refund (Deletion) - Req #4', NULL, '2025-12-24 12:32:00'),
(28, 3, 1, 'CL', -1.0, 1.0, 'Leave Deduction (CL) - Req #10', NULL, '2025-12-25 03:36:27'),
(29, 3, 1, 'CL', 1.0, 2.0, 'Refund (Deletion) - Req #10', NULL, '2025-12-26 10:27:43'),
(30, 3, 1, 'CL', -2.0, 0.0, 'Leave Deduction (CL) - Req #11', NULL, '2025-12-27 09:11:51'),
(31, 3, 1, 'CL', 2.0, 2.0, 'Refund (Deletion) - Req #11', NULL, '2025-12-27 09:12:14'),
(32, 3, 1, 'CL', -1.0, 1.0, 'Leave Deduction (CL) - Req #12', NULL, '2025-12-29 03:14:16'),
(33, 3, 1, 'SL', -1.0, 1.0, 'Leave Deduction (SL) - Req #13', NULL, '2025-12-29 03:22:59'),
(34, 3, 1, 'SL', -1.0, 0.0, 'Leave Deduction (SL) - Req #14', NULL, '2025-12-29 03:34:42'),
(35, 3, 1, 'SL', 1.0, 1.0, 'Refund (Deletion) - Req #14', NULL, '2025-12-29 03:34:58'),
(36, 3, 1, 'SL', 1.0, 2.0, 'Refund (Deletion) - Req #13', NULL, '2025-12-29 03:35:01'),
(37, 3, 1, 'CL', 1.0, 2.0, 'Refund (Deletion) - Req #12', NULL, '2025-12-29 03:35:03'),
(38, 3, 1, 'SL', -1.0, 1.0, 'Leave Deduction (SL) - Req #23', NULL, '2025-12-29 03:56:19'),
(39, 3, 1, 'SL', 1.0, 2.0, 'Refund (Deletion) - Req #23', NULL, '2025-12-29 04:05:44'),
(40, 3, 1, 'SL', -1.0, 1.0, 'Leave Deduction (SL) - Req #24', NULL, '2025-12-29 04:07:50'),
(41, 3, 1, 'SL', 1.0, 2.0, 'Refund (Deletion) - Req #24', NULL, '2025-12-29 04:09:19'),
(42, 3, 1, 'CL', -1.0, 1.0, 'Leave Deduction (CL) - Req #25', NULL, '2025-12-29 04:10:46'),
(43, 3, 1, 'CL', 1.0, 2.0, 'Refund (Deletion) - Req #25', NULL, '2025-12-29 04:12:07'),
(44, 3, 1, 'SL', -1.0, 1.0, 'Leave Deduction (SL) - Req #26', NULL, '2025-12-29 04:13:40'),
(45, 3, 1, 'SL', 1.0, 2.0, 'Refund (Deletion) - Req #26', NULL, '2025-12-29 05:53:49'),
(46, 3, 1, 'CL', -1.0, 1.0, 'Leave Deduction (CL) - Req #27', NULL, '2025-12-29 05:55:42'),
(47, 3, 1, 'CL', 1.0, 17.2, 'Refund (Deletion) - Req #27', NULL, '2025-12-31 02:08:48'),
(48, 7, 1, 'LWP', -7.0, 0.0, 'Leave Approval (LWP) - Req #28', NULL, '2025-12-31 02:35:01'),
(49, 7, 1, 'CL', -1.0, 15.2, 'Leave Deduction (CL) - Req #29', NULL, '2025-12-31 02:39:04'),
(50, 6, 1, 'CL', -1.0, 18.8, 'Leave Deduction (CL) - Req #30', NULL, '2025-12-31 02:42:22'),
(51, 3, 1, 'CL', -1.0, 16.2, 'Leave Deduction (CL) - Req #31', NULL, '2026-01-22 07:43:25'),
(52, 3, 0, 'CL', 1.0, 17.2, 'Refund (Deletion) - Req #31', NULL, '2026-03-08 03:28:24');

-- --------------------------------------------------------

--
-- Table structure for table `leave_requests`
--

CREATE TABLE `leave_requests` (
  `id` int UNSIGNED NOT NULL,
  `user_id` int NOT NULL,
  `leave_type` varchar(20) COLLATE utf8mb4_general_ci NOT NULL,
  `start_date` date NOT NULL,
  `end_date` date NOT NULL,
  `duration` decimal(10,1) NOT NULL,
  `reason` text COLLATE utf8mb4_general_ci,
  `status` enum('Pending','Approved','Rejected','Cancelled') COLLATE utf8mb4_general_ci DEFAULT 'Pending',
  `admin_remarks` text COLLATE utf8mb4_general_ci,
  `medical_doc` varchar(255) COLLATE utf8mb4_general_ci DEFAULT NULL,
  `approved_by` int DEFAULT NULL,
  `created_at` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP,
  `admin_note` text COLLATE utf8mb4_general_ci,
  `tenant_id` int UNSIGNED NOT NULL DEFAULT '1'
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `leave_requests`
--

INSERT INTO `leave_requests` (`id`, `user_id`, `leave_type`, `start_date`, `end_date`, `duration`, `reason`, `status`, `admin_remarks`, `medical_doc`, `approved_by`, `created_at`, `admin_note`, `tenant_id`) VALUES
(28, 7, 'LWP', '2026-01-01', '2026-01-07', 7.0, 'adsdsad', 'Approved', NULL, NULL, 6, '2025-12-31 02:29:44', '', 1),
(29, 7, 'CL', '2026-01-01', '2026-01-01', 1.0, 'xsdas', 'Approved', NULL, NULL, 6, '2025-12-31 02:38:54', '', 1),
(30, 6, 'CL', '2026-01-01', '2026-01-01', 1.0, 'asda\'s', 'Approved', NULL, NULL, 6, '2025-12-31 02:42:08', '', 1);

-- --------------------------------------------------------

--
-- Table structure for table `login_attempts`
--

CREATE TABLE `login_attempts` (
  `id` int UNSIGNED NOT NULL,
  `ip_address` varchar(45) COLLATE utf8mb4_general_ci NOT NULL,
  `attempt_time` datetime NOT NULL,
  `is_blocked` tinyint(1) DEFAULT '0'
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `login_attempts`
--

INSERT INTO `login_attempts` (`id`, `ip_address`, `attempt_time`, `is_blocked`) VALUES
(1, '::1', '2026-03-07 09:30:33', 0),
(2, '::1', '2026-03-07 09:31:07', 0),
(3, '::1', '2026-03-07 09:31:30', 0),
(4, '::1', '2026-03-07 09:31:35', 0),
(5, '165.245.168.176', '2026-03-10 05:18:06', 0),
(6, '103.40.61.98', '2026-03-10 09:44:50', 0),
(7, '122.163.53.2', '2026-03-10 09:56:33', 0),
(8, '122.163.53.2', '2026-03-10 09:57:23', 0),
(9, '122.163.53.2', '2026-03-10 09:59:47', 0),
(10, '2401:4900:8837:e3ed:6df7:182f:9e6b:a44f', '2026-03-10 10:03:46', 0),
(11, '2401:4900:76de:c0b9:e811:98ff:fe90:21b4', '2026-03-10 12:06:10', 0),
(12, '2401:4900:76de:c0b9:e811:98ff:fe90:21b4', '2026-03-10 12:06:41', 0);

-- --------------------------------------------------------

--
-- Table structure for table `notifications`
--

CREATE TABLE `notifications` (
  `id` int UNSIGNED NOT NULL,
  `user_id` int NOT NULL,
  `type` varchar(50) COLLATE utf8mb4_general_ci NOT NULL,
  `message` text COLLATE utf8mb4_general_ci NOT NULL,
  `link` varchar(255) COLLATE utf8mb4_general_ci DEFAULT '#',
  `is_read` tinyint(1) DEFAULT '0',
  `created_at` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP,
  `tenant_id` int UNSIGNED NOT NULL DEFAULT '1'
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `notifications`
--

INSERT INTO `notifications` (`id`, `user_id`, `type`, `message`, `link`, `is_read`, `created_at`, `tenant_id`) VALUES
(2, 5, 'Leave Request', 'Arpan applied for CL leave (1.0 days)', 'leaves_admin.php', 0, '2025-12-29 03:13:31', 1),
(7, 5, 'Leave Request', 'Arpan applied for SL leave (1 days)', 'leaves_admin.php', 0, '2025-12-29 03:20:39', 1),
(12, 5, 'Leave Request', 'Arpan applied for SL leave (1 days)', 'leaves_admin.php', 0, '2025-12-29 03:28:27', 1),
(17, 5, 'Leave Request', 'Arpan applied for SL leave (2 days)', 'leaves_admin.php', 0, '2025-12-29 03:38:04', 1),
(33, 5, 'Leave Request', 'Arpan applied for SL leave (2 days)', 'leaves_admin.php', 0, '2025-12-29 03:40:36', 1),
(42, 5, 'Leave Request', 'Arpan applied for SL leave (1 days)', 'leaves_admin.php', 0, '2025-12-29 03:41:42', 1),
(46, 5, 'Leave Request', 'Arpan applied for SL leave (1 days)', 'leaves_admin.php', 0, '2025-12-29 03:43:16', 1),
(57, 5, 'Leave Request', 'Arpan applied for SL leave (1 days)', 'leaves_admin.php', 0, '2025-12-29 03:56:03', 1),
(62, 5, 'Leave Request', 'Arpan applied for SL leave (1 days)', 'leaves_admin.php', 0, '2025-12-29 04:07:21', 1),
(67, 5, 'Leave Request', 'Arpan applied for CL leave (1 days)', 'leaves_admin.php', 0, '2025-12-29 04:10:31', 1),
(72, 5, 'Leave Request', 'Arpan applied for SL leave (1 days)', 'leaves_admin.php', 0, '2025-12-29 04:13:28', 1),
(77, 5, 'info', 'Arpan applied for Regularization (2025-12-23)', 'attendance_requests.php', 0, '2025-12-29 04:21:04', 1),
(82, 5, 'info', 'Arpan applied for Regularization (2025-12-17)', 'attendance_requests.php', 0, '2025-12-29 04:23:55', 1),
(87, 5, 'info', 'Arpan applied for Regularization (2025-12-19)', 'attendance_requests.php', 0, '2025-12-29 04:26:39', 1),
(92, 5, 'info', 'Arpan applied for Regularization (2025-12-25)', 'attendance_requests.php', 0, '2025-12-29 04:30:03', 1),
(97, 5, 'Leave Request', 'Arpan applied for CL leave (1 days)', 'leaves_admin.php', 0, '2025-12-29 05:55:30', 1),
(106, 5, 'info', 'Arpan applied for Regularization (2025-12-29)', 'attendance_requests.php', 0, '2025-12-30 05:36:11', 1),
(111, 5, 'info', 'Arpan applied for Regularization (2025-12-24)', 'attendance_requests.php', 0, '2025-12-30 05:38:23', 1),
(116, 5, 'info', 'Arpan applied for Regularization (2025-12-16)', 'attendance_requests.php', 0, '2025-12-30 05:46:00', 1),
(120, 5, 'info', 'Arpan applied for Regularization (2025-12-23)', 'attendance_requests.php', 0, '2025-12-30 05:52:45', 1),
(125, 5, 'info', 'Arpan applied for Regularization (2025-12-02)', 'attendance_requests.php', 0, '2025-12-30 06:10:34', 1),
(130, 5, 'info', 'Arpan applied for Regularization (2025-12-25)', 'attendance_requests.php', 0, '2025-12-30 06:11:34', 1),
(135, 5, 'info', 'Arpan applied for Regularization (2025-12-25)', 'attendance_requests.php', 0, '2025-12-30 06:14:25', 1),
(140, 5, 'info', 'Arpan applied for Regularization (2025-12-01)', 'attendance_requests.php', 0, '2025-12-30 06:59:05', 1),
(145, 5, 'Leave Request', 'Nitish Kumar Pandey applied for LWP leave (7 days)', 'leaves_admin.php', 0, '2025-12-31 02:29:44', 1),
(148, 7, 'Leave Update', 'Your leave request for LWP was Approved.', 'leaves.php', 1, '2025-12-31 02:35:01', 1),
(149, 5, 'Leave Request', 'Nitish Kumar Pandey applied for CL leave (1 days)', 'leaves_admin.php', 0, '2025-12-31 02:38:54', 1),
(152, 7, 'Leave Update', 'Your leave request for CL was Approved.', 'leaves.php', 1, '2025-12-31 02:39:04', 1),
(153, 5, 'Leave Request', 'Ashish Das applied for CL leave (1 days)', 'leaves_admin.php', 0, '2025-12-31 02:42:08', 1),
(154, 7, 'Leave Request', 'Ashish Das applied for CL leave (1 days)', 'leaves_admin.php', 0, '2025-12-31 02:42:08', 1),
(157, 5, 'info', 'Sudipta Mitra applied for Regularization (2026-01-21)', 'attendance_requests.php', 0, '2026-01-22 07:40:33', 1),
(159, 7, 'info', 'Sudipta Mitra applied for Regularization (2026-01-21)', 'attendance_requests.php', 0, '2026-01-22 07:40:33', 1),
(160, 5, 'Leave Request', 'Arpan applied for CL leave (1 days)', 'leaves_admin.php', 0, '2026-01-22 07:43:08', 1),
(162, 7, 'Leave Request', 'Arpan applied for CL leave (1 days)', 'leaves_admin.php', 0, '2026-01-22 07:43:08', 1),
(163, 10, 'Leave Request', 'Arpan applied for CL leave (1 days)', 'leaves_admin.php', 1, '2026-01-22 07:43:08', 1),
(164, 3, 'Leave Update', 'Your leave request for CL was Approved. Note: approve', 'leaves.php', 0, '2026-01-22 07:43:25', 1),
(165, 5, 'info', 'Ashish Das applied for Regularization (2026-03-04)', 'attendance_requests.php', 0, '2026-03-05 10:29:44', 1),
(166, 7, 'info', 'Ashish Das applied for Regularization (2026-03-04)', 'attendance_requests.php', 0, '2026-03-05 10:29:44', 1),
(167, 10, 'info', 'Ashish Das applied for Regularization (2026-03-04)', 'attendance_requests.php', 0, '2026-03-05 10:29:44', 1);

-- --------------------------------------------------------

--
-- Table structure for table `overtime_requests`
--

CREATE TABLE `overtime_requests` (
  `id` int NOT NULL,
  `user_id` int NOT NULL,
  `tenant_id` int UNSIGNED NOT NULL DEFAULT '0',
  `work_date` date NOT NULL,
  `start_time` time NOT NULL,
  `end_time` time NOT NULL,
  `reason` text COLLATE utf8mb4_general_ci,
  `status` enum('Pending','Approved','Rejected') COLLATE utf8mb4_general_ci DEFAULT 'Pending',
  `manager_remark` text COLLATE utf8mb4_general_ci,
  `created_at` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `overtime_requests`
--

INSERT INTO `overtime_requests` (`id`, `user_id`, `tenant_id`, `work_date`, `start_time`, `end_time`, `reason`, `status`, `manager_remark`, `created_at`) VALUES
(1, 7, 1, '2025-12-30', '22:34:00', '23:34:00', 'sadasd', 'Pending', NULL, '2025-12-30 05:04:48'),
(2, 3, 1, '2025-12-29', '12:44:00', '00:44:00', 'adsadsa', 'Pending', NULL, '2025-12-30 05:14:48');

-- --------------------------------------------------------

--
-- Table structure for table `password_resets`
--

CREATE TABLE `password_resets` (
  `email` varchar(255) COLLATE utf8mb4_general_ci NOT NULL,
  `token` varchar(255) COLLATE utf8mb4_general_ci NOT NULL,
  `created_at` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP,
  `expires_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `password_resets`
--

INSERT INTO `password_resets` (`email`, `token`, `created_at`, `expires_at`) VALUES
('itexpress4u.cloud@gmail.com', '2a7469d1df22638e42fcc846d22f640f69f5e57f2b97ad3374d57fa9fb417795', '2025-12-23 13:55:24', '2025-12-23 10:25:24');

-- --------------------------------------------------------

--
-- Table structure for table `payroll`
--

CREATE TABLE `payroll` (
  `id` int UNSIGNED NOT NULL,
  `user_id` int DEFAULT NULL,
  `month_year` varchar(20) COLLATE utf8mb4_general_ci DEFAULT NULL,
  `basic_salary` decimal(10,2) DEFAULT NULL,
  `hra` varchar(255) COLLATE utf8mb4_general_ci DEFAULT NULL,
  `allowances` decimal(10,2) DEFAULT NULL,
  `deductions` decimal(10,2) DEFAULT NULL,
  `net_salary` decimal(10,2) DEFAULT NULL,
  `status` enum('Generated','Paid') COLLATE utf8mb4_general_ci DEFAULT 'Generated',
  `generated_on` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP,
  `days_worked` int DEFAULT '0',
  `basic` varchar(255) COLLATE utf8mb4_general_ci DEFAULT NULL,
  `conveyance` varchar(255) COLLATE utf8mb4_general_ci DEFAULT NULL,
  `other_allowance` varchar(255) COLLATE utf8mb4_general_ci DEFAULT NULL,
  `medical_allowance` varchar(255) COLLATE utf8mb4_general_ci DEFAULT NULL,
  `cca` varchar(255) COLLATE utf8mb4_general_ci DEFAULT NULL,
  `pf` varchar(255) COLLATE utf8mb4_general_ci DEFAULT NULL,
  `pt` varchar(255) COLLATE utf8mb4_general_ci DEFAULT NULL,
  `welfare` varchar(255) COLLATE utf8mb4_general_ci DEFAULT NULL,
  `total_earnings` varchar(255) COLLATE utf8mb4_general_ci DEFAULT NULL,
  `total_deductions` varchar(255) COLLATE utf8mb4_general_ci DEFAULT NULL,
  `net_pay` varchar(255) COLLATE utf8mb4_general_ci DEFAULT NULL,
  `account_no` varchar(255) COLLATE utf8mb4_general_ci DEFAULT NULL,
  `ifsc` varchar(20) COLLATE utf8mb4_general_ci DEFAULT NULL,
  `pan` varchar(20) COLLATE utf8mb4_general_ci DEFAULT NULL,
  `created_at` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP,
  `tenant_id` int UNSIGNED NOT NULL DEFAULT '1',
  `fathers_name` varchar(255) COLLATE utf8mb4_general_ci DEFAULT NULL,
  `pf_no` varchar(100) COLLATE utf8mb4_general_ci DEFAULT NULL,
  `uan` varchar(100) COLLATE utf8mb4_general_ci DEFAULT NULL,
  `esi_no` varchar(100) COLLATE utf8mb4_general_ci DEFAULT NULL,
  `pan_no` varchar(100) COLLATE utf8mb4_general_ci DEFAULT NULL,
  `aadhar_no` varchar(100) COLLATE utf8mb4_general_ci DEFAULT NULL,
  `vda` varchar(255) COLLATE utf8mb4_general_ci DEFAULT NULL,
  `tds` varchar(255) COLLATE utf8mb4_general_ci DEFAULT NULL,
  `advance` varchar(255) COLLATE utf8mb4_general_ci DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `payroll`
--

INSERT INTO `payroll` (`id`, `user_id`, `month_year`, `basic_salary`, `hra`, `allowances`, `deductions`, `net_salary`, `status`, `generated_on`, `days_worked`, `basic`, `conveyance`, `other_allowance`, `medical_allowance`, `cca`, `pf`, `pt`, `welfare`, `total_earnings`, `total_deductions`, `net_pay`, `account_no`, `ifsc`, `pan`, `created_at`, `tenant_id`, `fathers_name`, `pf_no`, `uan`, `esi_no`, `pan_no`, `aadhar_no`, `vda`, `tds`, `advance`) VALUES
(13, 3, '2026-02', NULL, 'cHg0cXdjWmtUdWY1blR2cEdpOG96UT09', NULL, NULL, NULL, 'Generated', '2026-03-11 02:33:10', 9, 'eHdxUnJRZzVrQlRDcjRReU1Ib0NNUT09', 'QW1JckJrM0lUaWF5QnpuL2ljcFhVUT09', 'd3M4QTVzTGIwU2NtbEpHWEh5SEFIZz09', 'OEp3bGlWWUwxTzhoY2E5RU4zUHB5QT09', 'bXkxdzdkUHNMdzExZHUzVjRNc1g2UT09', 'aHJPTzBGWnVtMUVMOGJxV1l0QlhZUT09', 'bXkxdzdkUHNMdzExZHUzVjRNc1g2UT09', 'bXkxdzdkUHNMdzExZHUzVjRNc1g2UT09', 'YWhzOEpPSzBZOVhjOVMvQWt1dWhpZz09', 'aHJPTzBGWnVtMUVMOGJxV1l0QlhZUT09', 'R2E0VEU4T2FidUdRU2F5dHdOM2VtZz09', 'NHo4MktPNUQrNE1nQ280Ymx3d0pzZ1BDUkRXd21jZnhUamM3Z0VpOUdBUGZxTFlCQnI1MGdTVm11a2k2alVVSQ==::7688', 'icic00823', '', '2026-03-11 02:33:10', 1, NULL, NULL, NULL, NULL, NULL, NULL, 'bXkxdzdkUHNMdzExZHUzVjRNc1g2UT09', 'bXkxdzdkUHNMdzExZHUzVjRNc1g2UT09', 'bXkxdzdkUHNMdzExZHUzVjRNc1g2UT09'),
(14, 7, '2026-02', NULL, 'TitDY05RejlkK2pBY0wrbU5HV0hwZz09', NULL, NULL, NULL, 'Generated', '2026-03-11 02:33:10', 8, 'QU5aenpsNW5keEZFYlQzaDZwM0J2QT09', 'WklmZTFMN3h1Q09zeGNXYytEc2JqUT09', 'REV2cmJ0ZFFlSnVpWlVvL1IrRTFRUT09', 'MXdjSzJQSFppRzhuZkJBamZLTTdGZz09', 'bXkxdzdkUHNMdzExZHUzVjRNc1g2UT09', 'TkhkUUE4bk1PZ2hkaFhWL201ZzhCUT09', 'bXkxdzdkUHNMdzExZHUzVjRNc1g2UT09', 'bXkxdzdkUHNMdzExZHUzVjRNc1g2UT09', 'NFRZUGRLdk1QMmNNcmIyd0FYNndqUT09', 'TkhkUUE4bk1PZ2hkaFhWL201ZzhCUT09', 'RHVKWHdXZEw4dW5FK2tFNTFJNGJUQT09', '', '', '', '2026-03-11 02:33:10', 1, NULL, NULL, NULL, NULL, NULL, NULL, 'bXkxdzdkUHNMdzExZHUzVjRNc1g2UT09', 'bXkxdzdkUHNMdzExZHUzVjRNc1g2UT09', 'bXkxdzdkUHNMdzExZHUzVjRNc1g2UT09');

-- --------------------------------------------------------

--
-- Table structure for table `platform_admins`
--

CREATE TABLE `platform_admins` (
  `id` int UNSIGNED NOT NULL,
  `name` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `email` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `password_hash` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `is_active` tinyint(1) NOT NULL DEFAULT '1',
  `last_login_at` timestamp NULL DEFAULT NULL,
  `created_at` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `platform_admins`
--

INSERT INTO `platform_admins` (`id`, `name`, `email`, `password_hash`, `is_active`, `last_login_at`, `created_at`) VALUES
(1, 'Platform Super Admin', 'platform@cogenerate.in', '$2y$12$CiVp2dmTcomYoEfT8xXVreIY07ZGqAs//wXFqNBA8aLEtJcrUxlvW', 1, '2026-03-09 06:30:11', '2026-03-06 04:10:03');

-- --------------------------------------------------------

--
-- Table structure for table `roster`
--

CREATE TABLE `roster` (
  `id` int UNSIGNED NOT NULL,
  `user_id` int NOT NULL,
  `date` date NOT NULL,
  `shift_type` enum('Office','WFH','Leave','WeeklyOff') COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT 'Office',
  `created_at` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP,
  `tenant_id` int UNSIGNED NOT NULL DEFAULT '1'
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `settings`
--

CREATE TABLE `settings` (
  `id` int UNSIGNED NOT NULL,
  `setting_key` varchar(50) COLLATE utf8mb4_general_ci NOT NULL,
  `setting_value` varchar(255) COLLATE utf8mb4_general_ci NOT NULL,
  `updated_at` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
  `tenant_id` int UNSIGNED NOT NULL DEFAULT '1'
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `settings`
--

INSERT INTO `settings` (`id`, `setting_key`, `setting_value`, `updated_at`, `tenant_id`) VALUES
(1, 'office_start_time', '10:30', '2025-12-23 05:03:53', 1),
(2, 'grace_period_mins', '20', '2025-12-24 12:30:43', 1),
(3, 'office_end_time', '18:30:00', '2025-12-22 15:02:24', 1),
(4, 'office_ip_global', '', '2025-12-25 14:08:54', 1),
(6, 'leave_accrual_frequency', 'Monthly', '2025-12-29 09:39:08', 1),
(7, 'accrual_amount_pl', '1', '2025-12-29 09:21:17', 1),
(8, 'accrual_amount_cl', '1.75', '2025-12-29 09:21:17', 1),
(9, 'accrual_amount_sl', '1', '2025-12-29 09:21:17', 1);

-- --------------------------------------------------------

--
-- Table structure for table `system_settings`
--

CREATE TABLE `system_settings` (
  `setting_key` varchar(50) COLLATE utf8mb4_general_ci NOT NULL,
  `setting_value` text COLLATE utf8mb4_general_ci,
  `updated_at` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
  `tenant_id` int UNSIGNED NOT NULL DEFAULT '1'
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `system_settings`
--

INSERT INTO `system_settings` (`setting_key`, `setting_value`, `updated_at`, `tenant_id`) VALUES
('active_festive_theme', 'Christmas', '2025-12-25 13:12:50', 1),
('dashboard_banner', '', '2026-01-22 07:53:13', 1),
('dashboard_banner_fit', 'natural', '2026-03-05 10:28:09', 1),
('dashboard_banner_image', '', '2026-03-05 10:28:24', 1),
('dashboard_banner_position', 'center', '2025-12-31 07:05:54', 1);

-- --------------------------------------------------------

--
-- Table structure for table `tenants`
--

CREATE TABLE `tenants` (
  `id` int UNSIGNED NOT NULL,
  `name` varchar(255) NOT NULL,
  `address` text,
  `email` varchar(255) DEFAULT NULL,
  `phone` varchar(30) DEFAULT NULL,
  `slug` varchar(100) NOT NULL,
  `plan` enum('starter','pro','enterprise') NOT NULL DEFAULT 'starter',
  `status` enum('trial','active','suspended','cancelled') NOT NULL DEFAULT 'trial',
  `features` longtext,
  `max_users` smallint UNSIGNED DEFAULT '50',
  `trial_ends_at` date DEFAULT NULL,
  `custom_domain` varchar(255) DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT CURRENT_TIMESTAMP,
  `updated_at` timestamp NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

--
-- Dumping data for table `tenants`
--

INSERT INTO `tenants` (`id`, `name`, `address`, `email`, `phone`, `slug`, `plan`, `status`, `features`, `max_users`, `trial_ends_at`, `custom_domain`, `created_at`, `updated_at`) VALUES
(1, 'Cogenerate (Internal)', NULL, NULL, NULL, 'cogenerate', 'enterprise', 'active', '{\"attendance\": true, \"leaves\": true, \"payroll\": true, \"cloud_ops\": true, \"org_chart\": true, \"bulk_import\": true}', 9999, NULL, NULL, '2026-03-06 04:10:03', '2026-03-06 04:10:03'),
(2, 'itexpress', NULL, NULL, NULL, 'itexpress', 'enterprise', 'active', '{\"attendance\":true,\"leaves\":true,\"payroll\":false,\"cloud_ops\":false,\"org_chart\":true,\"bulk_import\":true}', 50, '2027-01-06', NULL, '2026-03-06 04:29:53', '2026-03-06 04:41:58');

-- --------------------------------------------------------

--
-- Table structure for table `tenant_subscriptions`
--

CREATE TABLE `tenant_subscriptions` (
  `id` int UNSIGNED NOT NULL,
  `tenant_id` int UNSIGNED NOT NULL,
  `plan` enum('starter','pro','enterprise') COLLATE utf8mb4_unicode_ci NOT NULL,
  `billing_cycle` enum('monthly','annual') COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT 'monthly',
  `amount` decimal(10,2) NOT NULL DEFAULT '0.00',
  `currency` char(3) COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT 'INR',
  `status` enum('active','past_due','cancelled') COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT 'active',
  `starts_at` date NOT NULL,
  `ends_at` date DEFAULT NULL,
  `notes` text COLLATE utf8mb4_unicode_ci,
  `created_at` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `tenant_subscriptions`
--

INSERT INTO `tenant_subscriptions` (`id`, `tenant_id`, `plan`, `billing_cycle`, `amount`, `currency`, `status`, `starts_at`, `ends_at`, `notes`, `created_at`) VALUES
(1, 1, 'enterprise', 'annual', 0.00, 'INR', 'active', '2026-03-06', NULL, NULL, '2026-03-06 04:10:03');

-- --------------------------------------------------------

--
-- Table structure for table `users`
--

CREATE TABLE `users` (
  `id` int UNSIGNED NOT NULL,
  `full_name` varchar(100) COLLATE utf8mb4_general_ci NOT NULL,
  `email` varchar(100) COLLATE utf8mb4_general_ci NOT NULL,
  `password_hash` varchar(255) COLLATE utf8mb4_general_ci NOT NULL,
  `role` varchar(50) COLLATE utf8mb4_general_ci NOT NULL DEFAULT 'Employee',
  `manager_id` int DEFAULT NULL,
  `department` varchar(50) COLLATE utf8mb4_general_ci DEFAULT 'General',
  `designation` varchar(50) COLLATE utf8mb4_general_ci DEFAULT 'Staff',
  `work_location` varchar(100) COLLATE utf8mb4_general_ci DEFAULT 'Office',
  `base_salary` decimal(10,2) DEFAULT '0.00',
  `phone` varchar(15) COLLATE utf8mb4_general_ci DEFAULT NULL,
  `created_at` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP,
  `leave_balance` int DEFAULT '12',
  `avatar` varchar(255) COLLATE utf8mb4_general_ci DEFAULT NULL,
  `joining_date` date DEFAULT NULL,
  `bank_name` varchar(100) COLLATE utf8mb4_general_ci DEFAULT NULL,
  `bank_account_no` varchar(255) COLLATE utf8mb4_general_ci DEFAULT NULL,
  `ifsc_code` varchar(20) COLLATE utf8mb4_general_ci DEFAULT NULL,
  `balance_cl` int DEFAULT '4',
  `balance_sl` int DEFAULT '4',
  `balance_pl` int DEFAULT '4',
  `is_active` tinyint(1) DEFAULT '1',
  `profile_pic` varchar(255) COLLATE utf8mb4_general_ci DEFAULT NULL,
  `custom_start_time` time DEFAULT NULL,
  `dob` date DEFAULT NULL,
  `blood_group` varchar(10) COLLATE utf8mb4_general_ci DEFAULT NULL,
  `emp_code` varchar(50) COLLATE utf8mb4_general_ci DEFAULT NULL,
  `leave_balance_cl` decimal(10,1) DEFAULT '0.0',
  `leave_balance_pl` decimal(10,1) DEFAULT '0.0',
  `leave_balance_sl` decimal(10,1) DEFAULT '0.0',
  `permissions` text COLLATE utf8mb4_general_ci,
  `allowed_ips` text COLLATE utf8mb4_general_ci,
  `reset_token` varchar(255) COLLATE utf8mb4_general_ci DEFAULT NULL,
  `reset_expires` datetime DEFAULT NULL,
  `tenant_id` int UNSIGNED NOT NULL DEFAULT '1' COMMENT 'Tenant this user belongs to',
  `fathers_name` varchar(255) COLLATE utf8mb4_general_ci DEFAULT NULL,
  `pf_no` varchar(100) COLLATE utf8mb4_general_ci DEFAULT NULL,
  `uan` varchar(100) COLLATE utf8mb4_general_ci DEFAULT NULL,
  `esi_no` varchar(100) COLLATE utf8mb4_general_ci DEFAULT NULL,
  `pan_no` varchar(100) COLLATE utf8mb4_general_ci DEFAULT NULL,
  `aadhar_no` varchar(100) COLLATE utf8mb4_general_ci DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `users`
--

INSERT INTO `users` (`id`, `full_name`, `email`, `password_hash`, `role`, `manager_id`, `department`, `designation`, `work_location`, `base_salary`, `phone`, `created_at`, `leave_balance`, `avatar`, `joining_date`, `bank_name`, `bank_account_no`, `ifsc_code`, `balance_cl`, `balance_sl`, `balance_pl`, `is_active`, `profile_pic`, `custom_start_time`, `dob`, `blood_group`, `emp_code`, `leave_balance_cl`, `leave_balance_pl`, `leave_balance_sl`, `permissions`, `allowed_ips`, `reset_token`, `reset_expires`, `tenant_id`, `fathers_name`, `pf_no`, `uan`, `esi_no`, `pan_no`, `aadhar_no`) VALUES
(3, 'Arpan', 'arpan.mondal@cogenerate.in', '$2y$10$1XTxF//K.lzvO70yV9k2h.kLJ05xXSIRCD4.cTXN2lnDn924jHQoG', 'Employee', 10, 'IT', 'Senior Cloud Engineer', 'Remote', 534164.00, '345353454', '2025-12-22 03:18:24', 0, NULL, '2025-01-01', 'icici', 'TFZRUnkzOVhGVWk3M2xxbEdFaEtVZz09::7688', 'icic00823', 4, 2, 4, 1, NULL, NULL, NULL, NULL, 'C035', 17.2, 9.0, 9.0, 'manage_cloud_ops', '', '6c7d514d83140c184e5b074af1bca0b6441d08583728635da7e197a099f63c64', '2026-01-22 09:57:36', 1, NULL, NULL, NULL, NULL, NULL, NULL),
(5, 'HR', 'hr@cogen.in', '$2y$10$gxK2bHu8YykZivVFXGC.Ouroz3YxiHJ7g6aSpUsv..m0SuOp6PboW', 'HR', 6, 'HR', 'HR', 'Office', 0.00, NULL, '2025-12-22 06:29:52', 0, NULL, NULL, NULL, NULL, NULL, 4, 4, 4, 1, NULL, '10:00:00', '2025-12-03', 'AB-', 'C003', 19.8, 18.0, 12.6, 'manage_banner,view_payroll', '', NULL, NULL, 1, NULL, NULL, NULL, NULL, NULL, NULL),
(6, 'Ashish Das', 'ashish.das@cogenerate.in', '$2y$10$umHynuZwxkFAno62CqRqauzeLPmhhLvhnpGi.HlhvwswIZX.zGaK6', 'Super Admin', NULL, 'Management', 'MD', 'Office', 0.00, NULL, '2025-12-22 11:48:52', 0, NULL, NULL, 'ICICI', 'QnYrcjV2MmJIZHh6RVllSDR2eW1JQT09::6589', 'ICICI000923', 3, 4, 4, 1, 'profile_6_1766579207.png', NULL, NULL, NULL, 'SA001', 18.8, 18.0, 12.6, NULL, NULL, NULL, NULL, 1, NULL, NULL, NULL, NULL, NULL, NULL),
(7, 'Nitish Kumar Pandey', 'itexpress4u.cloud@gmail.com', '$2y$10$iFE42jLHeqq0dsyGdQrm3.nu8jciUqsjzN4pmzgFXenF.pZ40mCOq', 'Management', 10, 'IT', 'Senior Cloud Engineer', 'Office', 450000.00, '92345770553', '2025-12-23 13:47:33', 0, NULL, '2023-04-23', NULL, NULL, NULL, 4, 4, 4, 1, NULL, '10:00:00', '1998-04-08', 'O-', 'C002', 15.2, 9.0, 9.0, 'manage_attendance,manage_payroll_admin,manage_ips', '', NULL, NULL, 1, NULL, NULL, NULL, NULL, NULL, NULL),
(10, 'Sudipta Mitra', 'sudipta.mitra@cogenerate.in', '$2y$10$Tm6amgHXOcr2ApHS9TKTo.nmcFtjxdNtoxFDYU/qY9QGhA7pvuxd6', 'Super Admin', 6, 'IT', 'COO', '', 0.00, NULL, '2025-12-24 03:09:43', 13, NULL, NULL, NULL, NULL, NULL, 4, 4, 4, 1, NULL, NULL, NULL, NULL, 'C001', 2.0, 5.0, 6.0, 'manage_attendance,manage_payroll_admin,manage_ips', '', NULL, NULL, 1, NULL, NULL, NULL, NULL, NULL, NULL),
(11, 'test', 'ram@hmc.com', '$2y$12$CWndNF4mSRZE8iAN27XhBunp2uoWOArh8nzV9OgrAg4VmJXd8p5ma$2a$12$6fc3CqPOXYMtpsfj7UeeRejCE5o.iZqO/MRsuBWCrFibsPY0cZq7q', 'Tenant Admin', NULL, 'General', 'Staff', 'Office', 0.00, NULL, '2026-03-06 04:41:13', 12, NULL, NULL, NULL, NULL, NULL, 4, 4, 4, 1, NULL, NULL, NULL, NULL, 'TA0002', 4.0, 4.0, 4.0, NULL, NULL, NULL, NULL, 2, NULL, NULL, NULL, NULL, NULL, NULL),
(12, 'Kushal Nandi', 'kushal.nandi@cogenerate.in', '$2y$12$YdT7E0/Z.Rsiv6T.VgYqmOCF2ocHL.nnWEElguhw3qiufD3ewqmy.', 'Super Admin', NULL, '', '', 'Office', 0.00, NULL, '2026-03-10 10:02:55', 12, NULL, '2021-02-03', NULL, NULL, NULL, 4, 4, 4, 1, NULL, NULL, NULL, NULL, 'EMP002', 4.0, 4.0, 4.0, NULL, NULL, NULL, NULL, 1, NULL, NULL, NULL, NULL, NULL, NULL);

-- --------------------------------------------------------

--
-- Table structure for table `user_certifications`
--

CREATE TABLE `user_certifications` (
  `id` int NOT NULL,
  `user_id` int NOT NULL,
  `tenant_id` int UNSIGNED NOT NULL DEFAULT '0',
  `cert_name` varchar(100) COLLATE utf8mb4_general_ci NOT NULL,
  `validation_id` varchar(100) COLLATE utf8mb4_general_ci DEFAULT NULL,
  `expiry_date` date NOT NULL,
  `uploaded_file` varchar(255) COLLATE utf8mb4_general_ci DEFAULT NULL,
  `status` enum('Active','Expired') COLLATE utf8mb4_general_ci DEFAULT 'Active',
  `created_at` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `user_certifications`
--

INSERT INTO `user_certifications` (`id`, `user_id`, `tenant_id`, `cert_name`, `validation_id`, `expiry_date`, `uploaded_file`, `status`, `created_at`) VALUES
(1, 7, 1, 'AWS Certified Solutions Architect – Associate', '72784698126482t59171', '2025-03-16', NULL, 'Expired', '2025-12-26 13:18:45'),
(2, 6, 1, 'AWS Certified Developer – Associate', 'wegdgsdgsg', '2026-01-22', NULL, 'Active', '2025-12-31 02:11:26');

--
-- Indexes for dumped tables
--

--
-- Indexes for table `accrual_logs`
--
ALTER TABLE `accrual_logs`
  ADD PRIMARY KEY (`id`),
  ADD KEY `idx_tenant` (`tenant_id`);

--
-- Indexes for table `activity_logs`
--
ALTER TABLE `activity_logs`
  ADD PRIMARY KEY (`id`),
  ADD KEY `idx_user_tenant` (`user_id`,`tenant_id`),
  ADD KEY `idx_time` (`event_time`);

--
-- Indexes for table `attendance`
--
ALTER TABLE `attendance`
  ADD PRIMARY KEY (`id`),
  ADD KEY `idx_tenant` (`tenant_id`),
  ADD KEY `idx_user_date` (`user_id`,`date`);

--
-- Indexes for table `attendance_requests`
--
ALTER TABLE `attendance_requests`
  ADD PRIMARY KEY (`id`),
  ADD KEY `user_id` (`user_id`),
  ADD KEY `idx_tenant` (`tenant_id`);

--
-- Indexes for table `aws_accounts`
--
ALTER TABLE `aws_accounts`
  ADD PRIMARY KEY (`id`),
  ADD KEY `idx_tenant` (`tenant_id`);

--
-- Indexes for table `cloud_incidents`
--
ALTER TABLE `cloud_incidents`
  ADD PRIMARY KEY (`id`),
  ADD KEY `account_id` (`account_id`),
  ADD KEY `created_by` (`created_by`),
  ADD KEY `idx_tenant` (`tenant_id`);

--
-- Indexes for table `cloud_snippets`
--
ALTER TABLE `cloud_snippets`
  ADD PRIMARY KEY (`id`),
  ADD KEY `created_by` (`created_by`),
  ADD KEY `idx_tenant` (`tenant_id`);

--
-- Indexes for table `holidays`
--
ALTER TABLE `holidays`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `holiday_date` (`holiday_date`),
  ADD KEY `idx_tenant` (`tenant_id`);

--
-- Indexes for table `leave_logs`
--
ALTER TABLE `leave_logs`
  ADD PRIMARY KEY (`id`),
  ADD KEY `user_id` (`user_id`),
  ADD KEY `idx_tenant` (`tenant_id`);

--
-- Indexes for table `leave_requests`
--
ALTER TABLE `leave_requests`
  ADD PRIMARY KEY (`id`),
  ADD KEY `idx_tenant` (`tenant_id`),
  ADD KEY `idx_user_status` (`user_id`,`status`);

--
-- Indexes for table `login_attempts`
--
ALTER TABLE `login_attempts`
  ADD PRIMARY KEY (`id`),
  ADD KEY `idx_ip_time` (`ip_address`,`attempt_time`);

--
-- Indexes for table `notifications`
--
ALTER TABLE `notifications`
  ADD PRIMARY KEY (`id`),
  ADD KEY `user_id` (`user_id`),
  ADD KEY `is_read` (`is_read`),
  ADD KEY `idx_tenant` (`tenant_id`);

--
-- Indexes for table `overtime_requests`
--
ALTER TABLE `overtime_requests`
  ADD PRIMARY KEY (`id`),
  ADD KEY `user_id` (`user_id`),
  ADD KEY `idx_tenant` (`tenant_id`);

--
-- Indexes for table `password_resets`
--
ALTER TABLE `password_resets`
  ADD PRIMARY KEY (`token`),
  ADD KEY `email` (`email`);

--
-- Indexes for table `payroll`
--
ALTER TABLE `payroll`
  ADD PRIMARY KEY (`id`),
  ADD KEY `idx_tenant` (`tenant_id`),
  ADD KEY `idx_user_month` (`user_id`,`month_year`);

--
-- Indexes for table `platform_admins`
--
ALTER TABLE `platform_admins`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `email` (`email`);

--
-- Indexes for table `roster`
--
ALTER TABLE `roster`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `user_id` (`user_id`,`date`),
  ADD KEY `idx_roster_date` (`date`),
  ADD KEY `idx_tenant` (`tenant_id`);

--
-- Indexes for table `settings`
--
ALTER TABLE `settings`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `setting_key` (`setting_key`);

--
-- Indexes for table `system_settings`
--
ALTER TABLE `system_settings`
  ADD PRIMARY KEY (`setting_key`);

--
-- Indexes for table `tenants`
--
ALTER TABLE `tenants`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `slug` (`slug`),
  ADD KEY `idx_status` (`status`);

--
-- Indexes for table `tenant_subscriptions`
--
ALTER TABLE `tenant_subscriptions`
  ADD PRIMARY KEY (`id`),
  ADD KEY `idx_tenant` (`tenant_id`),
  ADD KEY `idx_status` (`status`);

--
-- Indexes for table `users`
--
ALTER TABLE `users`
  ADD PRIMARY KEY (`id`);

--
-- AUTO_INCREMENT for dumped tables
--

--
-- AUTO_INCREMENT for table `activity_logs`
--
ALTER TABLE `activity_logs`
  MODIFY `id` int UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=7;

--
-- AUTO_INCREMENT for table `attendance`
--
ALTER TABLE `attendance`
  MODIFY `id` int UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=41;

--
-- AUTO_INCREMENT for table `attendance_requests`
--
ALTER TABLE `attendance_requests`
  MODIFY `id` int UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=22;

--
-- AUTO_INCREMENT for table `holidays`
--
ALTER TABLE `holidays`
  MODIFY `id` int UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=5;

--
-- AUTO_INCREMENT for table `leave_requests`
--
ALTER TABLE `leave_requests`
  MODIFY `id` int UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=31;

--
-- AUTO_INCREMENT for table `login_attempts`
--
ALTER TABLE `login_attempts`
  MODIFY `id` int UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=13;

--
-- AUTO_INCREMENT for table `notifications`
--
ALTER TABLE `notifications`
  MODIFY `id` int UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=168;

--
-- AUTO_INCREMENT for table `payroll`
--
ALTER TABLE `payroll`
  MODIFY `id` int UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=15;

--
-- AUTO_INCREMENT for table `platform_admins`
--
ALTER TABLE `platform_admins`
  MODIFY `id` int UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=2;

--
-- AUTO_INCREMENT for table `roster`
--
ALTER TABLE `roster`
  MODIFY `id` int UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `settings`
--
ALTER TABLE `settings`
  MODIFY `id` int UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=11;

--
-- AUTO_INCREMENT for table `tenants`
--
ALTER TABLE `tenants`
  MODIFY `id` int UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=3;

--
-- AUTO_INCREMENT for table `tenant_subscriptions`
--
ALTER TABLE `tenant_subscriptions`
  MODIFY `id` int UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=2;

--
-- AUTO_INCREMENT for table `users`
--
ALTER TABLE `users`
  MODIFY `id` int UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=13;
COMMIT;

/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
