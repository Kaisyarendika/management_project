-- phpMyAdmin SQL Dump
-- version 5.2.1
-- https://www.phpmyadmin.net/
--
-- Host: 127.0.0.1:3307
-- Generation Time: Jul 20, 2025 at 05:55 AM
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
-- Database: `project_management2`
--

-- --------------------------------------------------------

--
-- Table structure for table `activity_logs`
--

CREATE TABLE `activity_logs` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `user_id` bigint(20) UNSIGNED DEFAULT NULL,
  `user_name` varchar(255) NOT NULL,
  `user_avatar` varchar(255) DEFAULT NULL,
  `user_color` varchar(255) DEFAULT NULL,
  `action` varchar(255) NOT NULL,
  `target` varchar(255) NOT NULL,
  `project` varchar(255) DEFAULT NULL,
  `type` enum('task','project','file','team','system') NOT NULL,
  `details` text DEFAULT NULL,
  `metadata` longtext CHARACTER SET utf8mb4 COLLATE utf8mb4_bin DEFAULT NULL CHECK (json_valid(`metadata`)),
  `ip_address` varchar(255) DEFAULT NULL,
  `user_agent` varchar(255) DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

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
('laravel_cache_app_settings', 'a:25:{s:11:\"companyName\";s:7:\"NexaPro\";s:12:\"companyEmail\";s:17:\"admin@nexapro.com\";s:8:\"timezone\";s:12:\"Asia/Jakarta\";s:10:\"dateFormat\";s:10:\"DD/MM/YYYY\";s:8:\"language\";s:2:\"en\";s:18:\"emailNotifications\";b:1;s:17:\"pushNotifications\";b:1;s:13:\"taskReminders\";b:1;s:14:\"projectUpdates\";b:1;s:13:\"weeklyReports\";b:0;s:13:\"twoFactorAuth\";b:0;s:14:\"sessionTimeout\";i:30;s:14:\"passwordExpiry\";i:90;s:13:\"loginAttempts\";i:5;s:5:\"theme\";s:5:\"light\";s:16:\"sidebarCollapsed\";b:0;s:11:\"compactMode\";b:0;s:16:\"slackIntegration\";b:0;s:17:\"githubIntegration\";b:0;s:14:\"googleCalendar\";b:0;s:15:\"jiraIntegration\";b:0;s:10:\"autoBackup\";b:1;s:15:\"backupFrequency\";s:5:\"daily\";s:13:\"dataRetention\";i:365;s:12:\"exportFormat\";s:3:\"csv\";}', 1752886795);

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
-- Table structure for table `custom_events`
--

CREATE TABLE `custom_events` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `title` varchar(255) NOT NULL,
  `description` text DEFAULT NULL,
  `date` date NOT NULL,
  `color` varchar(255) DEFAULT NULL,
  `type` varchar(255) NOT NULL DEFAULT 'custom',
  `created_by` bigint(20) UNSIGNED DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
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
-- Table structure for table `files`
--

CREATE TABLE `files` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `name` varchar(255) NOT NULL,
  `path` varchar(255) NOT NULL,
  `type` varchar(255) NOT NULL,
  `size` bigint(20) NOT NULL,
  `uploaded_by` varchar(255) NOT NULL,
  `uploaded_at` timestamp NOT NULL DEFAULT current_timestamp() ON UPDATE current_timestamp(),
  `tags` longtext CHARACTER SET utf8mb4 COLLATE utf8mb4_bin DEFAULT NULL CHECK (json_valid(`tags`)),
  `project_id` bigint(20) UNSIGNED DEFAULT NULL,
  `task_id` bigint(20) UNSIGNED DEFAULT NULL,
  `version` int(11) NOT NULL DEFAULT 1,
  `is_latest` tinyint(1) NOT NULL DEFAULT 1,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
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
-- Table structure for table `key_results`
--

CREATE TABLE `key_results` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `okr_id` bigint(20) UNSIGNED NOT NULL,
  `title` varchar(255) NOT NULL,
  `description` text DEFAULT NULL,
  `unit` varchar(255) NOT NULL,
  `target_value` decimal(15,2) NOT NULL,
  `current_value` decimal(15,2) NOT NULL DEFAULT 0.00,
  `baseline_value` decimal(15,2) NOT NULL DEFAULT 0.00,
  `direction` enum('increase','decrease','maintain') NOT NULL DEFAULT 'increase',
  `status` enum('active','completed','cancelled') NOT NULL DEFAULT 'active',
  `weight` int(11) NOT NULL DEFAULT 1,
  `metadata` longtext CHARACTER SET utf8mb4 COLLATE utf8mb4_bin DEFAULT NULL CHECK (json_valid(`metadata`)),
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `key_results`
--

INSERT INTO `key_results` (`id`, `okr_id`, `title`, `description`, `unit`, `target_value`, `current_value`, `baseline_value`, `direction`, `status`, `weight`, `metadata`, `created_at`, `updated_at`) VALUES
(1, 1, 'Increase Sales Revenue', 'Achieve 30% increase in total sales revenue', '$', 1500000.00, 1200000.00, 1000000.00, 'increase', 'active', 3, NULL, '2025-07-19 18:26:05', '2025-07-19 18:26:05'),
(2, 1, 'Acquire New Customers', 'Add 500 new customers to our database', 'customers', 500.00, 350.00, 200.00, 'increase', 'active', 2, NULL, '2025-07-19 18:26:05', '2025-07-19 18:26:05'),
(3, 1, 'Improve Customer Retention', 'Increase customer retention rate to 95%', '%', 95.00, 92.00, 90.00, 'increase', 'active', 2, NULL, '2025-07-19 18:26:05', '2025-07-19 18:26:05'),
(16, 6, 'dadad', 'addadada', '2', 5.00, 7.00, 0.00, 'increase', 'active', 1, NULL, '2025-07-19 19:16:48', '2025-07-19 19:16:48');

-- --------------------------------------------------------

--
-- Table structure for table `kpis`
--

CREATE TABLE `kpis` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `user_id` bigint(20) UNSIGNED NOT NULL,
  `project_id` bigint(20) UNSIGNED DEFAULT NULL,
  `name` varchar(255) NOT NULL,
  `description` text DEFAULT NULL,
  `category` varchar(255) NOT NULL DEFAULT 'general',
  `unit` varchar(255) NOT NULL,
  `target_value` decimal(15,2) NOT NULL,
  `current_value` decimal(15,2) NOT NULL DEFAULT 0.00,
  `baseline_value` decimal(15,2) NOT NULL DEFAULT 0.00,
  `frequency` enum('daily','weekly','monthly','quarterly','yearly') NOT NULL DEFAULT 'monthly',
  `direction` enum('increase','decrease','maintain') NOT NULL DEFAULT 'increase',
  `status` enum('active','paused','completed','cancelled') NOT NULL DEFAULT 'active',
  `start_date` date NOT NULL,
  `end_date` date DEFAULT NULL,
  `metadata` longtext CHARACTER SET utf8mb4 COLLATE utf8mb4_bin DEFAULT NULL CHECK (json_valid(`metadata`)),
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `kpis`
--

INSERT INTO `kpis` (`id`, `user_id`, `project_id`, `name`, `description`, `category`, `unit`, `target_value`, `current_value`, `baseline_value`, `frequency`, `direction`, `status`, `start_date`, `end_date`, `metadata`, `created_at`, `updated_at`) VALUES
(2, 1, NULL, 'Customer Satisfaction Score', 'Measure customer satisfaction through surveys and feedback', 'Customer Service', '%', 90.00, 87.00, 85.00, 'monthly', 'increase', 'active', '2025-01-01', '2025-12-31', NULL, '2025-07-19 18:26:02', '2025-07-19 18:26:02'),
(3, 1, NULL, 'Website Conversion Rate', 'Track website visitor to customer conversion rate', 'Marketing', '%', 3.50, 3.20, 2.80, 'weekly', 'increase', 'active', '2025-01-01', '2025-12-31', NULL, '2025-07-19 18:26:02', '2025-07-19 18:26:02'),
(6, 1, NULL, 'Operational Efficiency', 'Overall operational efficiency score', 'Operations', '%', 85.00, 82.00, 80.00, 'monthly', 'increase', 'active', '2025-01-01', '2025-12-31', NULL, '2025-07-19 18:26:02', '2025-07-19 18:26:02'),
(7, 1, NULL, 'Profit Margin', 'Net profit margin percentage', 'Finance', '%', 25.00, 23.00, 20.00, 'monthly', 'increase', 'active', '2025-01-01', '2025-12-31', NULL, '2025-07-19 18:26:02', '2025-07-19 18:26:02'),
(8, 1, NULL, 'Bug Resolution Time', 'Average time to resolve software bugs', 'Quality Assurance', 'hours', 24.00, 28.00, 48.00, 'weekly', 'decrease', 'active', '2025-01-01', '2025-12-31', NULL, '2025-07-19 18:26:02', '2025-07-19 18:26:02'),
(9, 1, NULL, 'addadadad', 'dadadada', 'Customer Service', '2', 5.00, 6.00, 1.00, 'monthly', 'increase', 'active', '2025-07-20', '2025-08-20', NULL, '2025-07-19 19:15:30', '2025-07-19 19:15:30');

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
(4, '2025_07_05_160108_create_projects_table', 1),
(5, '2025_07_07_095503_create_tasks_table', 1),
(6, '2025_07_07_120046_create_update_users_table_for_team', 1),
(7, '2025_07_07_125337_create_project_members_table', 1),
(8, '2025_07_15_000001_create_sessions_table', 1),
(9, '2025_07_17_082508_create_personal_access_tokens_table', 1),
(10, '2025_07_17_100000_create_custom_events_table', 1),
(11, '2025_07_18_000000_create_time_entries_table', 1),
(12, '2025_07_18_010000_create_files_table', 1),
(13, '2025_07_19_000000_create_permissions_tables', 2),
(14, '2025_07_19_213504_create_activity_logs_table', 3),
(16, '2025_07_20_001138_create_notifications_table', 4),
(17, '2025_07_20_004539_remove_comment_from_activity_logs_type_enum', 5),
(18, '2025_07_20_005755_create_kpis_table', 6),
(19, '2025_07_20_005759_create_okrs_table', 6);

-- --------------------------------------------------------

--
-- Table structure for table `notifications`
--

CREATE TABLE `notifications` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `user_id` bigint(20) UNSIGNED DEFAULT NULL,
  `user_name` varchar(255) NOT NULL,
  `action` varchar(255) NOT NULL,
  `target` varchar(255) NOT NULL,
  `type` varchar(255) NOT NULL,
  `details` text NOT NULL,
  `priority` enum('low','medium','high') NOT NULL DEFAULT 'medium',
  `read` tinyint(1) NOT NULL DEFAULT 0,
  `metadata` longtext CHARACTER SET utf8mb4 COLLATE utf8mb4_bin DEFAULT NULL CHECK (json_valid(`metadata`)),
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `notifications`
--

INSERT INTO `notifications` (`id`, `user_id`, `user_name`, `action`, `target`, `type`, `details`, `priority`, `read`, `metadata`, `created_at`, `updated_at`) VALUES
(1, NULL, 'John Doe', 'created task', 'UI Design Implementation', 'task', 'New task created for UI design phase with deadline next week', 'high', 0, '{\"task_id\":1,\"project_id\":1}', '2025-07-19 15:33:31', '2025-07-19 15:33:31'),
(2, NULL, 'Sarah Wilson', 'updated project', 'E-commerce Platform', 'project', 'Project progress updated to 75% completion', 'medium', 1, '{\"project_id\":2,\"progress\":75}', '2025-07-19 14:33:31', '2025-07-19 14:33:31'),
(3, NULL, 'Alex Johnson', 'uploaded file', 'design-mockups.zip', 'file', 'Design mockups uploaded (15.2 MB) for review', 'low', 0, '{\"file_size\":\"15.2 MB\",\"file_type\":\"zip\"}', '2025-07-19 13:33:31', '2025-07-19 13:33:31'),
(4, NULL, 'Tom Wilson', 'joined team', 'Development Team', 'team', 'New team member joined as Frontend Developer', 'medium', 1, '{\"team_id\":1,\"role\":\"Frontend Developer\"}', '2025-07-19 12:33:31', '2025-07-19 12:33:31'),
(5, NULL, 'System', 'maintenance scheduled', 'Server Maintenance', 'system', 'Scheduled maintenance on Sunday 2:00 AM - 4:00 AM', 'high', 0, '{\"maintenance_type\":\"server\",\"duration\":\"2 hours\"}', '2025-07-19 11:33:31', '2025-07-19 11:33:31'),
(6, NULL, 'Maria Garcia', 'commented on task', 'Database Schema Design', 'task', 'Added comment: \"Please review the new schema changes\"', 'medium', 0, '{\"task_id\":3,\"comment_id\":1}', '2025-07-19 16:33:31', '2025-07-19 16:33:31'),
(7, NULL, 'David Chen', 'completed milestone', 'Phase 1 Development', 'project', 'Successfully completed Phase 1 of the project', 'high', 0, '{\"project_id\":3,\"milestone_id\":1}', '2025-07-19 17:03:31', '2025-07-19 17:03:31'),
(8, NULL, 'Lisa Brown', 'shared document', 'Project Requirements.pdf', 'file', 'Shared project requirements document with the team', 'low', 1, '{\"file_id\":2,\"shared_with\":\"team\"}', '2025-07-19 09:33:31', '2025-07-19 09:33:31');

-- --------------------------------------------------------

--
-- Table structure for table `okrs`
--

CREATE TABLE `okrs` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `user_id` bigint(20) UNSIGNED NOT NULL,
  `project_id` bigint(20) UNSIGNED DEFAULT NULL,
  `objective` varchar(255) NOT NULL,
  `description` text DEFAULT NULL,
  `category` varchar(255) NOT NULL DEFAULT 'general',
  `type` enum('company','team','individual') NOT NULL DEFAULT 'individual',
  `status` enum('active','completed','cancelled') NOT NULL DEFAULT 'active',
  `start_date` date NOT NULL,
  `end_date` date DEFAULT NULL,
  `metadata` longtext CHARACTER SET utf8mb4 COLLATE utf8mb4_bin DEFAULT NULL CHECK (json_valid(`metadata`)),
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `okrs`
--

INSERT INTO `okrs` (`id`, `user_id`, `project_id`, `objective`, `description`, `category`, `type`, `status`, `start_date`, `end_date`, `metadata`, `created_at`, `updated_at`) VALUES
(1, 1, NULL, 'Increase Market Share by 25%', 'Expand our market presence and capture more customers in the target market', 'Business Growth', 'company', 'active', '2025-01-01', '2025-12-31', NULL, '2025-07-19 18:26:05', '2025-07-19 18:26:05'),
(6, 1, NULL, 'adaadad', 'adadadad', 'dadadada', 'team', 'active', '2025-07-20', '2025-07-26', NULL, '2025-07-19 19:16:48', '2025-07-19 19:16:48');

-- --------------------------------------------------------

--
-- Table structure for table `permissions`
--

CREATE TABLE `permissions` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `name` varchar(255) NOT NULL,
  `description` varchar(255) DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `permissions`
--

INSERT INTO `permissions` (`id`, `name`, `description`, `created_at`, `updated_at`) VALUES
(1, 'manage_users', 'Manage all users', '2025-07-18 14:23:00', '2025-07-18 14:23:00'),
(2, 'manage_projects', 'Create, edit, delete projects', '2025-07-18 14:23:00', '2025-07-18 14:23:00'),
(3, 'manage_tasks', 'Create, edit, delete tasks', '2025-07-18 14:23:00', '2025-07-18 14:23:00'),
(4, 'view_reports', 'View reports and analytics', '2025-07-18 14:23:00', '2025-07-18 14:23:00'),
(5, 'manage_settings', 'Change system settings', '2025-07-18 14:23:00', '2025-07-18 14:23:00'),
(6, 'track_time', 'Track and log time entries', '2025-07-18 14:23:00', '2025-07-18 14:23:00'),
(7, 'manage_team', 'Manage team members', '2025-07-18 14:23:00', '2025-07-18 14:23:00'),
(8, 'export_data', 'Export project or report data', '2025-07-18 14:23:00', '2025-07-18 14:23:00'),
(9, 'manage_integrations', 'Manage third-party integrations', '2025-07-18 14:23:00', '2025-07-18 14:23:00'),
(13, 'manage_own_tasks', 'Manage own assigned tasks', '2025-07-18 15:42:54', '2025-07-18 15:42:54'),
(14, 'view_projects', 'View project details', '2025-07-18 15:42:54', '2025-07-18 15:42:54'),
(19, 'manage_roles', 'Manage user roles and permissions', '2025-07-18 15:42:54', '2025-07-18 15:42:54'),
(22, 'assign_tasks', 'Assign tasks to team members', '2025-07-18 15:42:54', '2025-07-18 15:42:54'),
(23, 'comment_tasks', 'Add comments to tasks', '2025-07-18 15:42:54', '2025-07-18 15:42:54'),
(24, 'upload_files', 'Upload files to projects', '2025-07-18 15:42:54', '2025-07-18 15:42:54'),
(25, 'view_own_reports', 'View own task reports', '2025-07-18 15:42:54', '2025-07-18 15:42:54'),
(26, 'view_time_tracking', 'View time tracking data', '2025-07-18 15:42:54', '2025-07-18 15:42:54');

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

--
-- Dumping data for table `personal_access_tokens`
--

INSERT INTO `personal_access_tokens` (`id`, `tokenable_type`, `tokenable_id`, `name`, `token`, `abilities`, `last_used_at`, `expires_at`, `created_at`, `updated_at`) VALUES
(48, 'App\\Models\\User', 10, 'api-token', '7f903fa533f4284257e01f809adf8790d15be2410904a8a56d05d1d80fee4046', '[\"*\"]', NULL, NULL, '2025-07-19 20:34:05', '2025-07-19 20:34:05'),
(49, 'App\\Models\\User', 1, 'api-token', '688511c97c2a9a031e99e90f3d69d6c591aa30984e081a8bedd0af14893e07fd', '[\"*\"]', '2025-07-19 20:54:05', NULL, '2025-07-19 20:47:54', '2025-07-19 20:54:05');

-- --------------------------------------------------------

--
-- Table structure for table `projects`
--

CREATE TABLE `projects` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `name` varchar(255) NOT NULL,
  `description` text DEFAULT NULL,
  `status` enum('Planning','In Progress','Completed','On Hold') NOT NULL DEFAULT 'Planning',
  `priority` enum('Low','Medium','High') NOT NULL DEFAULT 'Medium',
  `progress` int(11) NOT NULL DEFAULT 0,
  `due_date` date DEFAULT NULL,
  `created_by` bigint(20) UNSIGNED DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `projects`
--

INSERT INTO `projects` (`id`, `name`, `description`, `status`, `priority`, `progress`, `due_date`, `created_by`, `created_at`, `updated_at`) VALUES
(1, 'Website Redesign', 'Redesign the company website with new branding and improved user experience. This includes updating the UI/UX, implementing responsive design, and optimizing for SEO.', 'In Progress', 'High', 75, '2025-08-02', NULL, '2025-07-18 13:08:52', '2025-07-18 13:08:52'),
(2, 'Mobile App Development', 'Develop a cross-platform mobile application for iOS and Android using React Native. The app will include user authentication, real-time notifications, and offline capabilities.', 'Planning', 'Medium', 25, '2025-09-16', NULL, '2025-07-18 13:08:52', '2025-07-18 13:08:52'),
(3, 'Marketing Campaign Q1', 'Launch a comprehensive digital marketing campaign for Q1 including social media advertising, email marketing, and content creation.', 'Completed', 'High', 100, '2025-07-13', NULL, '2025-07-18 13:08:52', '2025-07-18 13:08:52'),
(4, 'Database Migration', 'Migrate legacy database to new cloud infrastructure with improved performance and security. Includes data backup, migration scripts, and testing.', 'On Hold', 'Low', 40, '2025-10-16', NULL, '2025-07-18 13:08:52', '2025-07-18 13:08:52'),
(5, 'API Integration', 'Integrate third-party APIs for enhanced functionality including payment processing, email services, and analytics tracking.', 'In Progress', 'Medium', 60, '2025-08-17', NULL, '2025-07-18 13:08:52', '2025-07-18 13:08:52'),
(6, 'Security Audit', 'Comprehensive security audit and vulnerability assessment of all systems. Includes penetration testing and security recommendations.', 'Planning', 'High', 10, '2025-09-01', NULL, '2025-07-18 13:08:52', '2025-07-18 13:08:52'),
(7, 'Customer Support Portal', 'Build a self-service customer support portal with knowledge base, ticket system, and live chat functionality.', 'Planning', 'Medium', 5, '2025-11-15', NULL, '2025-07-18 13:08:52', '2025-07-18 13:08:52'),
(8, 'Performance Optimization', 'Optimize application performance including database queries, caching implementation, and code refactoring.', 'In Progress', 'High', 35, '2025-08-07', NULL, '2025-07-18 13:08:52', '2025-07-18 13:08:52'),
(9, 'coba coba', 'Project under Projects', 'Planning', 'Medium', 100, '2025-07-19', NULL, '2025-07-18 15:54:24', '2025-07-19 14:03:09'),
(10, 'jaisjaijisa', 'Project under Projects • Team: jamal@nexapro.com', 'Planning', 'High', 100, '2025-07-23', NULL, '2025-07-19 20:51:10', '2025-07-19 20:52:28');

-- --------------------------------------------------------

--
-- Table structure for table `project_members`
--

CREATE TABLE `project_members` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `project_id` bigint(20) UNSIGNED NOT NULL,
  `user_id` bigint(20) UNSIGNED NOT NULL,
  `role` varchar(255) NOT NULL DEFAULT 'Member',
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `role_permissions`
--

CREATE TABLE `role_permissions` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `role` enum('admin','project_manager','member') NOT NULL,
  `permission_id` bigint(20) UNSIGNED NOT NULL,
  `allowed` tinyint(1) NOT NULL DEFAULT 0,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `role_permissions`
--

INSERT INTO `role_permissions` (`id`, `role`, `permission_id`, `allowed`, `created_at`, `updated_at`) VALUES
(1, 'admin', 1, 1, '2025-07-18 16:35:14', '2025-07-18 16:35:14'),
(2, 'admin', 2, 1, '2025-07-18 16:35:14', '2025-07-18 16:35:14'),
(3, 'admin', 3, 1, '2025-07-18 16:35:14', '2025-07-18 16:35:14'),
(4, 'admin', 14, 1, '2025-07-18 16:35:14', '2025-07-18 16:35:14'),
(5, 'admin', 4, 1, '2025-07-18 16:35:14', '2025-07-18 16:35:14'),
(6, 'admin', 8, 1, '2025-07-18 16:35:14', '2025-07-18 16:35:14'),
(7, 'admin', 5, 1, '2025-07-18 16:35:14', '2025-07-18 16:35:14'),
(8, 'admin', 9, 1, '2025-07-18 16:35:14', '2025-07-18 16:35:14'),
(9, 'admin', 19, 1, '2025-07-18 16:35:14', '2025-07-18 16:35:14'),
(10, 'admin', 6, 1, '2025-07-18 16:35:14', '2025-07-18 16:35:14'),
(11, 'admin', 7, 1, '2025-07-18 16:35:14', '2025-07-18 16:35:14'),
(12, 'admin', 22, 1, '2025-07-18 16:35:14', '2025-07-18 16:35:14'),
(13, 'admin', 23, 1, '2025-07-18 16:35:14', '2025-07-18 16:35:14'),
(14, 'admin', 24, 1, '2025-07-18 16:35:14', '2025-07-18 16:35:14'),
(15, 'admin', 25, 1, '2025-07-18 16:35:14', '2025-07-18 16:35:14'),
(16, 'admin', 26, 1, '2025-07-18 16:35:14', '2025-07-18 16:35:14'),
(17, 'project_manager', 2, 1, '2025-07-18 16:35:14', '2025-07-18 16:35:14'),
(18, 'project_manager', 3, 1, '2025-07-18 16:35:14', '2025-07-18 16:35:14'),
(19, 'project_manager', 14, 1, '2025-07-18 16:35:14', '2025-07-18 16:35:14'),
(20, 'project_manager', 4, 1, '2025-07-18 16:35:14', '2025-07-18 16:35:14'),
(21, 'project_manager', 8, 1, '2025-07-18 16:35:14', '2025-07-18 16:35:14'),
(22, 'project_manager', 7, 1, '2025-07-18 16:35:14', '2025-07-18 16:35:14'),
(23, 'project_manager', 6, 1, '2025-07-18 16:35:14', '2025-07-18 16:35:14'),
(24, 'project_manager', 22, 1, '2025-07-18 16:35:14', '2025-07-18 16:35:14'),
(25, 'project_manager', 23, 1, '2025-07-18 16:35:14', '2025-07-18 16:35:14'),
(26, 'project_manager', 24, 1, '2025-07-18 16:35:14', '2025-07-18 16:35:14'),
(27, 'project_manager', 25, 1, '2025-07-18 16:35:14', '2025-07-18 16:35:14'),
(28, 'project_manager', 26, 1, '2025-07-18 16:35:14', '2025-07-18 16:35:14'),
(29, 'member', 14, 1, '2025-07-18 16:35:14', '2025-07-18 16:35:14'),
(30, 'member', 13, 1, '2025-07-18 16:35:14', '2025-07-18 16:35:14'),
(31, 'member', 23, 1, '2025-07-18 16:35:14', '2025-07-18 16:35:14'),
(32, 'member', 24, 1, '2025-07-18 16:35:14', '2025-07-18 16:35:14'),
(33, 'member', 6, 1, '2025-07-18 16:35:14', '2025-07-18 16:35:14'),
(34, 'member', 25, 1, '2025-07-18 16:35:14', '2025-07-18 16:35:14'),
(35, 'member', 1, 0, '2025-07-19 18:26:37', '2025-07-19 18:26:38');

-- --------------------------------------------------------

--
-- Table structure for table `sessions`
--

CREATE TABLE `sessions` (
  `id` varchar(255) NOT NULL,
  `user_id` bigint(20) UNSIGNED DEFAULT NULL,
  `ip_address` varchar(45) DEFAULT NULL,
  `user_agent` text DEFAULT NULL,
  `payload` text NOT NULL,
  `last_activity` int(11) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `tasks`
--

CREATE TABLE `tasks` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `title` varchar(255) NOT NULL,
  `description` text DEFAULT NULL,
  `project_id` bigint(20) UNSIGNED NOT NULL,
  `assignee_id` bigint(20) UNSIGNED DEFAULT NULL,
  `status` enum('Todo','In Progress','Completed') NOT NULL DEFAULT 'Todo',
  `priority` enum('Low','Medium','High') NOT NULL DEFAULT 'Medium',
  `due_date` date DEFAULT NULL,
  `progress` int(11) NOT NULL DEFAULT 0,
  `tags` longtext CHARACTER SET utf8mb4 COLLATE utf8mb4_bin DEFAULT NULL CHECK (json_valid(`tags`)),
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `tasks`
--

INSERT INTO `tasks` (`id`, `title`, `description`, `project_id`, `assignee_id`, `status`, `priority`, `due_date`, `progress`, `tags`, `created_at`, `updated_at`) VALUES
(1, 'kerjakan backend', 'perbaiki yg belum terconnect API', 9, 10, 'Completed', 'High', '2025-07-21', 100, '[]', '2025-07-19 13:53:38', '2025-07-19 14:30:27'),
(2, 'kaokaokoka', 'kokokokok', 10, 10, 'Completed', 'High', '2025-07-23', 100, '[]', '2025-07-19 20:52:10', '2025-07-19 20:52:28');

-- --------------------------------------------------------

--
-- Table structure for table `time_entries`
--

CREATE TABLE `time_entries` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `task_id` bigint(20) UNSIGNED NOT NULL,
  `user_id` bigint(20) UNSIGNED NOT NULL,
  `description` varchar(255) DEFAULT NULL,
  `start_time` timestamp NOT NULL DEFAULT current_timestamp() ON UPDATE current_timestamp(),
  `end_time` timestamp NULL DEFAULT NULL,
  `duration` int(11) DEFAULT NULL,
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
  `role` enum('admin','project_manager','member') NOT NULL DEFAULT 'member',
  `department` varchar(255) DEFAULT NULL,
  `avatar` varchar(255) DEFAULT NULL,
  `color` varchar(255) NOT NULL DEFAULT '#3B82F6',
  `status` enum('online','away','offline') NOT NULL DEFAULT 'offline',
  `join_date` date NOT NULL DEFAULT '2025-07-18',
  `last_active` timestamp NULL DEFAULT NULL,
  `projects` longtext CHARACTER SET utf8mb4 COLLATE utf8mb4_bin DEFAULT NULL CHECK (json_valid(`projects`)),
  `skills` longtext CHARACTER SET utf8mb4 COLLATE utf8mb4_bin DEFAULT NULL CHECK (json_valid(`skills`)),
  `tasks_completed` int(11) NOT NULL DEFAULT 0,
  `tasks_in_progress` int(11) NOT NULL DEFAULT 0,
  `performance` int(11) NOT NULL DEFAULT 85,
  `bio` text DEFAULT NULL,
  `phone` varchar(255) DEFAULT NULL,
  `avatar_url` varchar(255) DEFAULT NULL,
  `remember_token` varchar(100) DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `users`
--

INSERT INTO `users` (`id`, `name`, `email`, `email_verified_at`, `password`, `role`, `department`, `avatar`, `color`, `status`, `join_date`, `last_active`, `projects`, `skills`, `tasks_completed`, `tasks_in_progress`, `performance`, `bio`, `phone`, `avatar_url`, `remember_token`, `created_at`, `updated_at`) VALUES
(1, 'Super Admin', 'admin@company.com', NULL, '$2y$12$PqajrDX9x0/zjW.2Bb2vfOjz6cdxH84OrQ/3DxkFrG0EvP1HRZfDS', 'admin', 'Management', NULL, '#3B82F6', 'online', '2025-07-20', NULL, NULL, NULL, 0, 0, 85, NULL, NULL, NULL, NULL, '2025-07-19 19:07:17', '2025-07-19 19:07:17'),
(2, 'John Smith', 'john.smith@company.com', NULL, '$2y$12$x9M49c9aUTVG2tbmAT2JOuhtYfM5ySjlCUzXyj6GF/YD4.s4iRwjW', 'project_manager', 'Management', '/placeholder.svg?height=40&width=40', '#3B82F6', 'online', '2023-01-15', '2025-07-19 19:07:17', '[\"Web App\",\"Mobile App\",\"API Development\"]', '\"[\\\"Project Management\\\",\\\"Agile\\\",\\\"Scrum\\\",\\\"Leadership\\\"]\"', 45, 3, 95, 'Experienced project manager with 8+ years in software development.', '+1-555-0101', NULL, NULL, '2025-07-19 19:07:19', '2025-07-19 19:07:19'),
(9, 'Anna Thompson', 'anna.thompson@company.com', NULL, '$2y$12$s4bQtVNHH1llzInzfMQ9Gut.KaCVAZBYulN5q4yXk2yxhpWvR3J8q', 'member', 'Analytics', '/placeholder.svg?height=40&width=40', '#6366F1', 'offline', '2023-04-22', '2025-07-19 07:07:19', '[\"Analytics Dashboard\",\"Data Pipeline\"]', '\"[\\\"Python\\\",\\\"SQL\\\",\\\"Tableau\\\",\\\"Machine Learning\\\"]\"', 31, 2, 87, 'Data analyst transforming raw data into actionable business insights.', '+1-555-0108', NULL, NULL, '2025-07-19 19:07:19', '2025-07-19 19:07:19'),
(10, 'jamal', 'jamal@nexapro.com', NULL, '$2y$12$fyFpDvJ71ixzlZEpPV8FiumfQmbkbouzoMKDRjDtCNCK1pvcN/CGG', 'project_manager', 'Analytics', NULL, '#3B82F6', 'offline', '2025-07-18', NULL, NULL, NULL, 0, 0, 85, NULL, NULL, NULL, NULL, '2025-07-19 20:24:13', '2025-07-19 20:54:57');

--
-- Indexes for dumped tables
--

--
-- Indexes for table `activity_logs`
--
ALTER TABLE `activity_logs`
  ADD PRIMARY KEY (`id`),
  ADD KEY `activity_logs_type_created_at_index` (`type`,`created_at`),
  ADD KEY `activity_logs_user_id_created_at_index` (`user_id`,`created_at`);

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
-- Indexes for table `custom_events`
--
ALTER TABLE `custom_events`
  ADD PRIMARY KEY (`id`),
  ADD KEY `custom_events_created_by_foreign` (`created_by`);

--
-- Indexes for table `failed_jobs`
--
ALTER TABLE `failed_jobs`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `failed_jobs_uuid_unique` (`uuid`);

--
-- Indexes for table `files`
--
ALTER TABLE `files`
  ADD PRIMARY KEY (`id`);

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
-- Indexes for table `key_results`
--
ALTER TABLE `key_results`
  ADD PRIMARY KEY (`id`),
  ADD KEY `key_results_okr_id_status_index` (`okr_id`,`status`),
  ADD KEY `key_results_status_index` (`status`);

--
-- Indexes for table `kpis`
--
ALTER TABLE `kpis`
  ADD PRIMARY KEY (`id`),
  ADD KEY `kpis_user_id_status_index` (`user_id`,`status`),
  ADD KEY `kpis_project_id_status_index` (`project_id`,`status`),
  ADD KEY `kpis_category_status_index` (`category`,`status`),
  ADD KEY `kpis_start_date_index` (`start_date`),
  ADD KEY `kpis_end_date_index` (`end_date`);

--
-- Indexes for table `migrations`
--
ALTER TABLE `migrations`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `notifications`
--
ALTER TABLE `notifications`
  ADD PRIMARY KEY (`id`),
  ADD KEY `notifications_user_id_read_index` (`user_id`,`read`),
  ADD KEY `notifications_type_priority_index` (`type`,`priority`),
  ADD KEY `notifications_created_at_index` (`created_at`);

--
-- Indexes for table `okrs`
--
ALTER TABLE `okrs`
  ADD PRIMARY KEY (`id`),
  ADD KEY `okrs_user_id_status_index` (`user_id`,`status`),
  ADD KEY `okrs_project_id_status_index` (`project_id`,`status`),
  ADD KEY `okrs_type_status_index` (`type`,`status`),
  ADD KEY `okrs_start_date_index` (`start_date`),
  ADD KEY `okrs_end_date_index` (`end_date`);

--
-- Indexes for table `permissions`
--
ALTER TABLE `permissions`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `permissions_name_unique` (`name`);

--
-- Indexes for table `personal_access_tokens`
--
ALTER TABLE `personal_access_tokens`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `personal_access_tokens_token_unique` (`token`),
  ADD KEY `personal_access_tokens_tokenable_type_tokenable_id_index` (`tokenable_type`,`tokenable_id`);

--
-- Indexes for table `projects`
--
ALTER TABLE `projects`
  ADD PRIMARY KEY (`id`),
  ADD KEY `projects_created_by_foreign` (`created_by`);

--
-- Indexes for table `project_members`
--
ALTER TABLE `project_members`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `project_members_project_id_user_id_unique` (`project_id`,`user_id`),
  ADD KEY `project_members_project_id_index` (`project_id`),
  ADD KEY `project_members_user_id_index` (`user_id`);

--
-- Indexes for table `role_permissions`
--
ALTER TABLE `role_permissions`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `role_permissions_role_permission_id_unique` (`role`,`permission_id`),
  ADD KEY `role_permissions_permission_id_foreign` (`permission_id`);

--
-- Indexes for table `sessions`
--
ALTER TABLE `sessions`
  ADD PRIMARY KEY (`id`),
  ADD KEY `sessions_user_id_index` (`user_id`),
  ADD KEY `sessions_last_activity_index` (`last_activity`);

--
-- Indexes for table `tasks`
--
ALTER TABLE `tasks`
  ADD PRIMARY KEY (`id`),
  ADD KEY `tasks_project_id_foreign` (`project_id`),
  ADD KEY `tasks_assignee_id_foreign` (`assignee_id`);

--
-- Indexes for table `time_entries`
--
ALTER TABLE `time_entries`
  ADD PRIMARY KEY (`id`),
  ADD KEY `time_entries_task_id_foreign` (`task_id`),
  ADD KEY `time_entries_user_id_foreign` (`user_id`);

--
-- Indexes for table `users`
--
ALTER TABLE `users`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `users_email_unique` (`email`),
  ADD KEY `users_status_index` (`status`),
  ADD KEY `users_department_index` (`department`),
  ADD KEY `users_role_index` (`role`);

--
-- AUTO_INCREMENT for dumped tables
--

--
-- AUTO_INCREMENT for table `activity_logs`
--
ALTER TABLE `activity_logs`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `custom_events`
--
ALTER TABLE `custom_events`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `failed_jobs`
--
ALTER TABLE `failed_jobs`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `files`
--
ALTER TABLE `files`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=5;

--
-- AUTO_INCREMENT for table `jobs`
--
ALTER TABLE `jobs`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `key_results`
--
ALTER TABLE `key_results`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=17;

--
-- AUTO_INCREMENT for table `kpis`
--
ALTER TABLE `kpis`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=10;

--
-- AUTO_INCREMENT for table `migrations`
--
ALTER TABLE `migrations`
  MODIFY `id` int(10) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=20;

--
-- AUTO_INCREMENT for table `notifications`
--
ALTER TABLE `notifications`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=9;

--
-- AUTO_INCREMENT for table `okrs`
--
ALTER TABLE `okrs`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=7;

--
-- AUTO_INCREMENT for table `permissions`
--
ALTER TABLE `permissions`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=27;

--
-- AUTO_INCREMENT for table `personal_access_tokens`
--
ALTER TABLE `personal_access_tokens`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=50;

--
-- AUTO_INCREMENT for table `projects`
--
ALTER TABLE `projects`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=11;

--
-- AUTO_INCREMENT for table `project_members`
--
ALTER TABLE `project_members`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `role_permissions`
--
ALTER TABLE `role_permissions`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=36;

--
-- AUTO_INCREMENT for table `tasks`
--
ALTER TABLE `tasks`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=3;

--
-- AUTO_INCREMENT for table `time_entries`
--
ALTER TABLE `time_entries`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `users`
--
ALTER TABLE `users`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=11;

--
-- Constraints for dumped tables
--

--
-- Constraints for table `activity_logs`
--
ALTER TABLE `activity_logs`
  ADD CONSTRAINT `activity_logs_user_id_foreign` FOREIGN KEY (`user_id`) REFERENCES `users` (`id`) ON DELETE SET NULL;

--
-- Constraints for table `custom_events`
--
ALTER TABLE `custom_events`
  ADD CONSTRAINT `custom_events_created_by_foreign` FOREIGN KEY (`created_by`) REFERENCES `users` (`id`) ON DELETE SET NULL;

--
-- Constraints for table `key_results`
--
ALTER TABLE `key_results`
  ADD CONSTRAINT `key_results_okr_id_foreign` FOREIGN KEY (`okr_id`) REFERENCES `okrs` (`id`) ON DELETE CASCADE;

--
-- Constraints for table `kpis`
--
ALTER TABLE `kpis`
  ADD CONSTRAINT `kpis_project_id_foreign` FOREIGN KEY (`project_id`) REFERENCES `projects` (`id`) ON DELETE SET NULL,
  ADD CONSTRAINT `kpis_user_id_foreign` FOREIGN KEY (`user_id`) REFERENCES `users` (`id`) ON DELETE CASCADE;

--
-- Constraints for table `okrs`
--
ALTER TABLE `okrs`
  ADD CONSTRAINT `okrs_project_id_foreign` FOREIGN KEY (`project_id`) REFERENCES `projects` (`id`) ON DELETE SET NULL,
  ADD CONSTRAINT `okrs_user_id_foreign` FOREIGN KEY (`user_id`) REFERENCES `users` (`id`) ON DELETE CASCADE;

--
-- Constraints for table `projects`
--
ALTER TABLE `projects`
  ADD CONSTRAINT `projects_created_by_foreign` FOREIGN KEY (`created_by`) REFERENCES `users` (`id`) ON DELETE SET NULL;

--
-- Constraints for table `project_members`
--
ALTER TABLE `project_members`
  ADD CONSTRAINT `project_members_project_id_foreign` FOREIGN KEY (`project_id`) REFERENCES `projects` (`id`) ON DELETE CASCADE,
  ADD CONSTRAINT `project_members_user_id_foreign` FOREIGN KEY (`user_id`) REFERENCES `users` (`id`) ON DELETE CASCADE;

--
-- Constraints for table `role_permissions`
--
ALTER TABLE `role_permissions`
  ADD CONSTRAINT `role_permissions_permission_id_foreign` FOREIGN KEY (`permission_id`) REFERENCES `permissions` (`id`) ON DELETE CASCADE;

--
-- Constraints for table `tasks`
--
ALTER TABLE `tasks`
  ADD CONSTRAINT `tasks_assignee_id_foreign` FOREIGN KEY (`assignee_id`) REFERENCES `users` (`id`) ON DELETE SET NULL,
  ADD CONSTRAINT `tasks_project_id_foreign` FOREIGN KEY (`project_id`) REFERENCES `projects` (`id`) ON DELETE CASCADE;

--
-- Constraints for table `time_entries`
--
ALTER TABLE `time_entries`
  ADD CONSTRAINT `time_entries_task_id_foreign` FOREIGN KEY (`task_id`) REFERENCES `tasks` (`id`) ON DELETE CASCADE,
  ADD CONSTRAINT `time_entries_user_id_foreign` FOREIGN KEY (`user_id`) REFERENCES `users` (`id`) ON DELETE CASCADE;
COMMIT;

/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
