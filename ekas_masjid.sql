-- phpMyAdmin SQL Dump
-- version 5.2.1
-- https://www.phpmyadmin.net/
--
-- Host: 127.0.0.1
-- Waktu pembuatan: 17 Des 2026 pada 04.35
-- Versi server: 10.4.32-MariaDB
-- Versi PHP: 8.2.12

SET SQL_MODE = "NO_AUTO_VALUE_ON_ZERO";
START TRANSACTION;
SET time_zone = "+00:00";


/*!40101 SET @OLD_CHARACTER_SET_CLIENT=@@CHARACTER_SET_CLIENT */;
/*!40101 SET @OLD_CHARACTER_SET_RESULTS=@@CHARACTER_SET_RESULTS */;
/*!40101 SET @OLD_COLLATION_CONNECTION=@@COLLATION_CONNECTION */;
/*!40101 SET NAMES utf8mb4 */;

--
-- Database: `ekas_masjid`
--

-- --------------------------------------------------------

--
-- Struktur dari tabel `admin_email_otps`
--

CREATE TABLE `admin_email_otps` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `user_id` bigint(20) UNSIGNED NOT NULL,
  `code_hash` varchar(64) NOT NULL,
  `expires_at` datetime NOT NULL,
  `sent_at` datetime NOT NULL,
  `attempts` tinyint(3) UNSIGNED NOT NULL DEFAULT 0,
  `used_at` datetime DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data untuk tabel `admin_email_otps`
--

INSERT INTO `admin_email_otps` (`id`, `user_id`, `code_hash`, `expires_at`, `sent_at`, `attempts`, `used_at`, `created_at`, `updated_at`) VALUES
(2, 3, '264c47dc3a278e669cd441afd835a68a5f2976c67c37a58c3fb53550fdfd7971', '2026-12-17 05:01:17', '2026-12-17 04:56:17', 0, '2026-12-17 04:56:47', '2026-12-16 20:28:35', '2026-12-16 20:56:47');

-- --------------------------------------------------------

--
-- Struktur dari tabel `audit_logs`
--

CREATE TABLE `audit_logs` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `user_id` bigint(20) UNSIGNED DEFAULT NULL,
  `user_name` varchar(255) NOT NULL,
  `activity` varchar(100) NOT NULL,
  `object_type` varchar(100) DEFAULT NULL,
  `object_id` bigint(20) UNSIGNED DEFAULT NULL,
  `old_values` longtext CHARACTER SET utf8mb4 COLLATE utf8mb4_bin DEFAULT NULL CHECK (json_valid(`old_values`)),
  `new_values` longtext CHARACTER SET utf8mb4 COLLATE utf8mb4_bin DEFAULT NULL CHECK (json_valid(`new_values`)),
  `reason` text DEFAULT NULL,
  `ip_address` varchar(45) DEFAULT NULL,
  `user_agent` text DEFAULT NULL,
  `created_at` timestamp NOT NULL DEFAULT current_timestamp(),
  `event` varchar(100) DEFAULT NULL,
  `severity` varchar(20) NOT NULL DEFAULT 'info',
  `request_id` varchar(64) DEFAULT NULL,
  `route` varchar(255) DEFAULT NULL,
  `method` varchar(10) DEFAULT NULL,
  `status_code` smallint(5) UNSIGNED DEFAULT NULL,
  `previous_hash` varchar(64) DEFAULT NULL,
  `hash` varchar(64) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data untuk tabel `audit_logs`
--

INSERT INTO `audit_logs` (`id`, `user_id`, `user_name`, `activity`, `object_type`, `object_id`, `old_values`, `new_values`, `reason`, `ip_address`, `user_agent`, `created_at`, `event`, `severity`, `request_id`, `route`, `method`, `status_code`, `previous_hash`, `hash`) VALUES
(1, NULL, 'System', 'auth.login_failed', NULL, NULL, NULL, '{\"email\":\"jamaah@gmail.com\",\"portal\":\"jamaah\"}', NULL, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/158.0.0.0 Safari/537.36', '2026-12-09 05:36:21', 'auth.login_failed', 'info', 'ad407ba5-0b26-4152-8edb-e5378bcd52b7', 'login.role.attempt', 'POST', NULL, '0000000000000000000000000000000000000000000000000000000000000000', 'bae3eebf2e0e6489016f8393705f15e4019bf1432e69c08bc1003f61c9b1fab5'),
(2, NULL, 'System', 'auth.login_failed', NULL, NULL, NULL, '{\"email\":\"jamaah@gmail.com\",\"portal\":\"jamaah\"}', NULL, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/158.0.0.0 Safari/537.36', '2026-12-09 05:36:53', 'auth.login_failed', 'info', 'fcea89df-8335-4437-8c8b-ce5b336d73ef', 'login.role.attempt', 'POST', NULL, 'bae3eebf2e0e6489016f8393705f15e4019bf1432e69c08bc1003f61c9b1fab5', '5dc41b8cd58028848be2648119375dbc2266d8f1051284ba463126f8cb7b6f82'),
(3, NULL, 'System', 'auth.login_failed', NULL, NULL, NULL, '{\"email\":\"bendahara@ekasmasjid.test\",\"portal\":\"bendahara\"}', NULL, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/158.0.0.0 Safari/537.36', '2026-12-09 05:37:37', 'auth.login_failed', 'info', 'aaf2b297-efc8-46ad-b376-11e9ff0ca665', 'login.role.attempt', 'POST', NULL, '5dc41b8cd58028848be2648119375dbc2266d8f1051284ba463126f8cb7b6f82', '4113e06dcdfa37bd90fb8ecf03ea135f3777c8507bc930d04ddee69aa35cf702'),
(4, NULL, 'System', 'auth.login_failed', NULL, NULL, NULL, '{\"email\":\"bendahara@ekasmasjid.test\",\"portal\":\"bendahara\"}', NULL, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/158.0.0.0 Safari/537.36', '2026-12-09 05:38:47', 'auth.login_failed', 'info', '62e8c964-7e7b-4b5a-b134-7b777f4ecc63', 'login.role.attempt', 'POST', NULL, '4113e06dcdfa37bd90fb8ecf03ea135f3777c8507bc930d04ddee69aa35cf702', '8b1d9f32e5cad78e003b66c3b1c61f8d2191408bd4975d0d0730e549e954b34f'),
(5, NULL, 'System', 'auth.login_failed', NULL, NULL, NULL, '{\"email\":\"admin@ekasmasjid.test\",\"portal\":\"admin\"}', NULL, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/158.0.0.0 Safari/537.36', '2026-12-09 05:39:19', 'auth.login_failed', 'info', '1c2c8e63-e8af-49fc-b611-c7d052fc0ce8', 'login.role.attempt', 'POST', NULL, '8b1d9f32e5cad78e003b66c3b1c61f8d2191408bd4975d0d0730e549e954b34f', 'ee7d2db5547f67d468eb06490e64a9b4daff0dce13e0a8d1c959d7ae4e0e0f01'),
(6, 1, 'Ahmad Fauzi (Jamaah)', 'auth.login', 'App\\Models\\User', 1, NULL, '{\"portal\":\"jamaah\"}', NULL, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/158.0.0.0 Safari/537.36', '2026-12-09 05:43:08', 'auth.login', 'info', '1afc5c34-cb33-4977-858f-004494c61e44', 'login.role.attempt', 'POST', NULL, 'ee7d2db5547f67d468eb06490e64a9b4daff0dce13e0a8d1c959d7ae4e0e0f01', '12fb9c9a089404d6e601ca9e23ac303cfc5833e1e2251888678057e9f6c536ef'),
(7, 1, 'Ahmad Fauzi (Jamaah)', 'auth.logout', 'App\\Models\\User', 1, NULL, NULL, NULL, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/158.0.0.0 Safari/537.36', '2026-12-09 05:43:31', 'auth.logout', 'info', 'b8797574-4f83-4bae-a57a-c6cc406f1160', 'logout', 'POST', NULL, '12fb9c9a089404d6e601ca9e23ac303cfc5833e1e2251888678057e9f6c536ef', 'e23d1c8ec894b79815f7b398304093f9937f84e58dac464e78f2faa5be614bfd'),
(8, 2, 'H. Sulaiman (Bendahara)', 'auth.login', 'App\\Models\\User', 2, NULL, '{\"portal\":\"bendahara\"}', NULL, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/158.0.0.0 Safari/537.36', '2026-12-09 05:44:01', 'auth.login', 'info', '8e33968a-9347-4dd4-a168-874d9bcd4883', 'login.role.attempt', 'POST', NULL, 'e23d1c8ec894b79815f7b398304093f9937f84e58dac464e78f2faa5be614bfd', '6e64cfddd2de69e0488ba8585cc7bc8a94f987ae15545bc524f9ad95796a01c5'),
(9, 2, 'H. Sulaiman (Bendahara)', 'auth.logout', 'App\\Models\\User', 2, NULL, NULL, NULL, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/158.0.0.0 Safari/537.36', '2026-12-09 05:44:25', 'auth.logout', 'info', '451c9c42-2b95-404a-961c-163f635487a4', 'logout', 'POST', NULL, '6e64cfddd2de69e0488ba8585cc7bc8a94f987ae15545bc524f9ad95796a01c5', '340b5e7f4209719032908c156421cc379c5f5d3e458fdee82852c7ea213ac3ff'),
(10, NULL, 'System', 'auth.login_failed', NULL, NULL, NULL, '{\"email\":\"admin@ekasmasjid.test\",\"portal\":\"admin\"}', NULL, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/158.0.0.0 Safari/537.36', '2026-12-09 05:44:45', 'auth.login_failed', 'info', 'ab29b843-0e27-490c-97c7-4df81d9ede70', 'login.role.attempt', 'POST', NULL, '340b5e7f4209719032908c156421cc379c5f5d3e458fdee82852c7ea213ac3ff', 'f88bba627539ef21fc49520b4c4b9b5b5771443328ffb4e5d1aca4f2b9c5e722'),
(11, NULL, 'System', 'auth.login_failed', NULL, NULL, NULL, '{\"email\":\"admin@ekasmasjid.test\",\"portal\":\"admin\"}', NULL, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/158.0.0.0 Safari/537.36', '2026-12-09 05:45:02', 'auth.login_failed', 'info', '5ee2838e-723c-40d5-bd5b-acd927a3b009', 'login.role.attempt', 'POST', NULL, 'f88bba627539ef21fc49520b4c4b9b5b5771443328ffb4e5d1aca4f2b9c5e722', 'f70bc8be1c22465a31db17dfb200f07dbf79151efc0f79584c8cc692dad5d42c'),
(12, NULL, 'System', 'auth.login_failed', NULL, NULL, NULL, '{\"email\":\"admin@ekasmasjid.test\",\"portal\":\"admin\"}', NULL, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/158.0.0.0 Safari/537.36', '2026-12-09 05:59:00', 'auth.login_failed', 'info', 'd00bb627-541f-482a-8215-4acc38aee5a2', 'login.role.attempt', 'POST', NULL, 'f70bc8be1c22465a31db17dfb200f07dbf79151efc0f79584c8cc692dad5d42c', '31d13a63f49cd2a38cb10b280a4468ccdee6251bf775bd8c7832a54402b7910a'),
(13, 3, 'Ust. Ridwan Hakim (Administrator)', 'auth.login', 'App\\Models\\User', 3, NULL, '{\"portal\":\"admin\"}', NULL, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/158.0.0.0 Safari/537.36', '2026-12-09 05:59:37', 'auth.login', 'info', 'b23a9de8-154a-4259-bf2c-075848f30d65', 'login.role.attempt', 'POST', NULL, '31d13a63f49cd2a38cb10b280a4468ccdee6251bf775bd8c7832a54402b7910a', 'a61412680a6232a59a5adfa9ebc916b7b0855aff8721f7d84a27a8baf39feff6'),
(14, 3, 'Ust. Ridwan Hakim (Administrator)', 'auth.two_factor_setup_required', 'App\\Models\\User', 3, NULL, NULL, NULL, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/158.0.0.0 Safari/537.36', '2026-12-09 05:59:37', 'security.two_factor_setup_required', 'info', 'b23a9de8-154a-4259-bf2c-075848f30d65', 'login.role.attempt', 'POST', NULL, 'a61412680a6232a59a5adfa9ebc916b7b0855aff8721f7d84a27a8baf39feff6', '499302b63d09fcdd6226c95cd9a1b1285a52f7a5b347d4e7df4559fa4312ca15'),
(15, 3, 'Ust. Ridwan Hakim (Administrator)', 'auth.session_expired', 'App\\Models\\User', 3, NULL, '{\"reason\":\"idle_timeout\",\"idle_seconds\":71}', NULL, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/158.0.0.0 Safari/537.36', '2026-12-09 06:02:02', 'security.session_expired', 'warning', 'd8e46342-6366-4e6a-8e64-551b12d2b0ee', 'logout', 'POST', NULL, '499302b63d09fcdd6226c95cd9a1b1285a52f7a5b347d4e7df4559fa4312ca15', 'f149e1201c5862b4bb181508e876b82d19ec3cfae57e987a6acd114569f4e59b'),
(16, 3, 'Ust. Ridwan Hakim (Administrator)', 'auth.login', 'App\\Models\\User', 3, NULL, '{\"portal\":\"admin\"}', NULL, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/158.0.0.0 Safari/537.36', '2026-12-09 19:16:00', 'auth.login', 'info', 'edadbee4-4a2d-41ce-a59d-174f750e6bbd', 'login.role.attempt', 'POST', NULL, 'f149e1201c5862b4bb181508e876b82d19ec3cfae57e987a6acd114569f4e59b', 'a6442279b97c101d86b724d9554cf4ae10860ba681df3602ad38799d4e8725e7'),
(17, 3, 'Ust. Ridwan Hakim (Administrator)', 'auth.two_factor_setup_required', 'App\\Models\\User', 3, NULL, NULL, NULL, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/158.0.0.0 Safari/537.36', '2026-12-09 19:16:00', 'security.two_factor_setup_required', 'info', 'edadbee4-4a2d-41ce-a59d-174f750e6bbd', 'login.role.attempt', 'POST', NULL, 'a6442279b97c101d86b724d9554cf4ae10860ba681df3602ad38799d4e8725e7', '209aeb5857cd95527cf54f56d03031fd69bad778345204a73e039996af3c9035'),
(18, 3, 'Ust. Ridwan Hakim (Administrator)', 'auth.session_expired', 'App\\Models\\User', 3, NULL, '{\"reason\":\"idle_timeout\",\"idle_seconds\":63}', NULL, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/158.0.0.0 Safari/537.36', '2026-12-09 19:17:09', 'security.session_expired', 'warning', '67ad4d64-42c8-4e63-ae22-fb180fae69d0', 'logout', 'POST', NULL, '209aeb5857cd95527cf54f56d03031fd69bad778345204a73e039996af3c9035', 'f67eec84e187999e3ef47c44c8ed9bf2b9bb98bc87e0c27081052d48344dd05d'),
(19, 3, 'Ust. Ridwan Hakim (Administrator)', 'auth.login', 'App\\Models\\User', 3, NULL, '{\"portal\":\"admin\"}', NULL, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/158.0.0.0 Safari/537.36', '2026-12-09 19:24:31', 'auth.login', 'info', '7f20aa76-2ab7-46c7-9809-b01e6104c9fb', 'login.role.attempt', 'POST', NULL, 'f67eec84e187999e3ef47c44c8ed9bf2b9bb98bc87e0c27081052d48344dd05d', '41fb05ea03ba7da772162fe462ecb0cefbfb8296a22493912247f464cc4360a9'),
(20, 3, 'Ust. Ridwan Hakim (Administrator)', 'auth.two_factor_setup_required', 'App\\Models\\User', 3, NULL, NULL, NULL, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/158.0.0.0 Safari/537.36', '2026-12-09 19:24:31', 'security.two_factor_setup_required', 'info', '7f20aa76-2ab7-46c7-9809-b01e6104c9fb', 'login.role.attempt', 'POST', NULL, '41fb05ea03ba7da772162fe462ecb0cefbfb8296a22493912247f464cc4360a9', '71ad2a494f7dcbc10f767e014433058e15175e101d4a9b5b97de864a93c62f60'),
(21, 3, 'Ust. Ridwan Hakim (Administrator)', 'auth.two_factor_enabled', 'App\\Models\\User', 3, NULL, NULL, NULL, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/158.0.0.0 Safari/537.36', '2026-12-09 19:25:04', 'security.two_factor_enabled', 'info', '26e14641-d5b3-4200-b617-6d54bebda43b', 'two-factor.confirm', 'POST', NULL, '71ad2a494f7dcbc10f767e014433058e15175e101d4a9b5b97de864a93c62f60', '066a4b4417b876eb4fafe3a38c165052e6ca924678fc87ca5a9a6de44ddbbeb5'),
(22, 3, 'Ust. Ridwan Hakim (Administrator)', 'auth.two_factor_recovery_codes_regenerated', 'App\\Models\\User', 3, NULL, NULL, NULL, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/158.0.0.0 Safari/537.36', '2026-12-09 19:28:03', 'security.two_factor_recovery_codes_regenerated', 'warning', '617c1fe5-0af7-42f7-9aa4-d9ec24595c4d', 'two-factor.recovery-codes', 'POST', NULL, '066a4b4417b876eb4fafe3a38c165052e6ca924678fc87ca5a9a6de44ddbbeb5', '51cccc4cc5d700e6699ad68008fcb07af66663f30a7931c7edabf12760dad89a'),
(23, 3, 'Ust. Ridwan Hakim (Administrator)', 'auth.logout', 'App\\Models\\User', 3, NULL, NULL, NULL, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/158.0.0.0 Safari/537.36', '2026-12-09 19:28:50', 'auth.logout', 'info', '4a8f44e4-7498-4b22-b144-df63fdad37ee', 'logout', 'POST', NULL, '51cccc4cc5d700e6699ad68008fcb07af66663f30a7931c7edabf12760dad89a', 'bacd40b7664f6253f301431c3bf6a1151db1b22c732c0984d003c4f43690f60f'),
(24, 1, 'Ahmad Fauzi (Jamaah)', 'auth.login', 'App\\Models\\User', 1, NULL, '{\"portal\":\"jamaah\"}', NULL, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/158.0.0.0 Safari/537.36', '2026-12-09 19:29:08', 'auth.login', 'info', 'f1522257-7b41-49e7-a75d-ef7746ccd39f', 'login.role.attempt', 'POST', NULL, 'bacd40b7664f6253f301431c3bf6a1151db1b22c732c0984d003c4f43690f60f', 'f4a9d8402884e408137b0d02347f2a221c6786e4a6371306777be8f6adb600cd'),
(25, 1, 'Ahmad Fauzi (Jamaah)', 'auth.logout', 'App\\Models\\User', 1, NULL, NULL, NULL, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/158.0.0.0 Safari/537.36', '2026-12-09 19:29:22', 'auth.logout', 'info', 'ab01a108-1d5c-4eaa-94f9-d49a31288f01', 'logout', 'POST', NULL, 'f4a9d8402884e408137b0d02347f2a221c6786e4a6371306777be8f6adb600cd', 'e4daa650f3aa2de24486700917ba2475cd11f84af1e70fe1ba8e698f9766ea75'),
(26, 2, 'H. Sulaiman (Bendahara)', 'auth.login', 'App\\Models\\User', 2, NULL, '{\"portal\":\"bendahara\"}', NULL, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/158.0.0.0 Safari/537.36', '2026-12-09 19:45:54', 'auth.login', 'info', '6213d07a-3f2b-4a5f-99c2-4010071eb0ce', 'login.role.attempt', 'POST', NULL, 'e4daa650f3aa2de24486700917ba2475cd11f84af1e70fe1ba8e698f9766ea75', 'f94b63cd3cfe660d37e96788419c0ceec90d4a50377eedaa23267b709b586f5d'),
(27, 2, 'H. Sulaiman (Bendahara)', 'auth.logout', 'App\\Models\\User', 2, NULL, NULL, NULL, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/158.0.0.0 Safari/537.36', '2026-12-09 19:46:09', 'auth.logout', 'info', '17cf7538-7cc3-4749-8773-fb7535fed2c5', 'logout', 'POST', NULL, 'f94b63cd3cfe660d37e96788419c0ceec90d4a50377eedaa23267b709b586f5d', '13e2242c0ccc9b61d1048a64f856acfa08838fa69706766e8a1da2f52903c251'),
(28, 3, 'Ust. Ridwan Hakim (Administrator)', 'auth.login', 'App\\Models\\User', 3, NULL, '{\"portal\":\"admin\"}', NULL, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/158.0.0.0 Safari/537.36', '2026-12-09 21:43:00', 'auth.login', 'info', '35ec3569-02bc-43d1-a29b-d0184ad2c481', 'login.role.attempt', 'POST', NULL, '13e2242c0ccc9b61d1048a64f856acfa08838fa69706766e8a1da2f52903c251', 'ee498a53c439fb9364d323f72b010c729f065f0ee9f5b6a373a728dc5ce85aff'),
(29, 3, 'Ust. Ridwan Hakim (Administrator)', 'auth.two_factor_required', 'App\\Models\\User', 3, NULL, NULL, NULL, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/158.0.0.0 Safari/537.36', '2026-12-09 21:43:00', 'security.two_factor_required', 'info', '35ec3569-02bc-43d1-a29b-d0184ad2c481', 'login.role.attempt', 'POST', NULL, 'ee498a53c439fb9364d323f72b010c729f065f0ee9f5b6a373a728dc5ce85aff', '28deaae076559bb99151411951b35b73f9b3c1780a59e07292ba0f3d8dd52ffa'),
(30, 3, 'Ust. Ridwan Hakim (Administrator)', 'auth.two_factor_passed', 'App\\Models\\User', 3, NULL, NULL, NULL, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/158.0.0.0 Safari/537.36', '2026-12-09 21:43:25', 'security.two_factor_passed', 'info', '31b89610-6882-404f-9468-b806b77fda02', 'two-factor.verify', 'POST', NULL, '28deaae076559bb99151411951b35b73f9b3c1780a59e07292ba0f3d8dd52ffa', 'bd48bb9b8e5ff3be4ef435c96083be4f8a8bb433d068976562a717ec61ecadaa'),
(31, 3, 'Ust. Ridwan Hakim (Administrator)', 'auth.session_expired', 'App\\Models\\User', 3, NULL, '{\"reason\":\"idle_timeout\",\"idle_seconds\":61}', NULL, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/158.0.0.0 Safari/537.36', '2026-12-09 21:45:30', 'security.session_expired', 'warning', '9c8eea5b-b23a-4ce5-ae81-be0c7f315bc6', 'logout', 'POST', NULL, 'bd48bb9b8e5ff3be4ef435c96083be4f8a8bb433d068976562a717ec61ecadaa', 'e584d37f5a627746bac392e3ea18086b419303c0299024b056edde24f24200f7'),
(32, 3, 'Ust. Ridwan Hakim (Administrator)', 'auth.login', 'App\\Models\\User', 3, NULL, '{\"portal\":\"admin\"}', NULL, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Code/1.150.0 Chrome/150.0.7871.250 Electron/43.8.13 Safari/537.36', '2026-12-13 04:45:15', 'auth.login', 'info', '452383bd-d699-48b3-ad7d-bdab6f02f662', 'login.role.attempt', 'POST', NULL, 'e584d37f5a627746bac392e3ea18086b419303c0299024b056edde24f24200f7', 'cb06baf76ffb26c94ae1ac8d51adbe77a54559d50ec9069f0b15bc81953cff07'),
(33, 3, 'Ust. Ridwan Hakim (Administrator)', 'auth.two_factor_required', 'App\\Models\\User', 3, NULL, NULL, NULL, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Code/1.150.0 Chrome/150.0.7871.250 Electron/43.8.13 Safari/537.36', '2026-12-13 04:45:15', 'security.two_factor_required', 'info', '452383bd-d699-48b3-ad7d-bdab6f02f662', 'login.role.attempt', 'POST', NULL, 'cb06baf76ffb26c94ae1ac8d51adbe77a54559d50ec9069f0b15bc81953cff07', 'ebb8cc87574c64619c717a391cb64d1870ba4e158f75a31ceec61331965e8850'),
(34, 3, 'Ust. Ridwan Hakim (Administrator)', 'auth.two_factor_passed', 'App\\Models\\User', 3, NULL, NULL, NULL, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Code/1.150.0 Chrome/150.0.7871.250 Electron/43.8.13 Safari/537.36', '2026-12-13 04:45:39', 'security.two_factor_passed', 'info', '797e87ec-2a08-4156-adec-af3923b59fb5', 'two-factor.verify', 'POST', NULL, 'ebb8cc87574c64619c717a391cb64d1870ba4e158f75a31ceec61331965e8850', 'e4085750512e801bd0a7c9867b2001e211e996fc9fcfd2ae27c3b1749bfb0fd4'),
(35, 3, 'Ust. Ridwan Hakim (Administrator)', 'auth.two_factor_passed', 'App\\Models\\User', 3, NULL, NULL, NULL, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Code/1.150.0 Chrome/150.0.7871.250 Electron/43.8.13 Safari/537.36', '2026-12-13 04:45:41', 'security.two_factor_passed', 'info', '288aec0a-ac77-4c27-a067-dc0fb839f933', 'two-factor.verify', 'POST', NULL, 'e4085750512e801bd0a7c9867b2001e211e996fc9fcfd2ae27c3b1749bfb0fd4', '6fdef883440e2c39d2998e5f014292074269ca56bbb1d5ee0bd87341a7b28467'),
(36, 3, 'Ust. Ridwan Hakim (Administrator)', 'auth.session_expired', 'App\\Models\\User', 3, NULL, '{\"reason\":\"idle_timeout\",\"idle_seconds\":72}', NULL, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Code/1.150.0 Chrome/150.0.7871.250 Electron/43.8.13 Safari/537.36', '2026-12-13 04:47:30', 'security.session_expired', 'warning', '58268c6d-1bdb-4547-aca7-097cc86a71d9', 'logout', 'POST', NULL, '6fdef883440e2c39d2998e5f014292074269ca56bbb1d5ee0bd87341a7b28467', 'a716b915749084c0453c7cd33b78355877a98eb0ec7ecab049a39f1683108d96'),
(37, 3, 'Ust. Ridwan Hakim (Administrator)', 'auth.login', 'App\\Models\\User', 3, NULL, '{\"portal\":\"admin\"}', NULL, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Code/1.151.0 Chrome/150.0.7871.250 Electron/43.8.13 Safari/537.36', '2026-12-16 18:29:33', 'auth.login', 'info', '8b45258a-b435-468d-9805-f902d70cb3d2', 'login.role.attempt', 'POST', NULL, 'a716b915749084c0453c7cd33b78355877a98eb0ec7ecab049a39f1683108d96', '8a3a264e7aa1cc72a786a661e543afee98018cc14adaf90a3af03f5b7568f6ff'),
(38, 3, 'Ust. Ridwan Hakim (Administrator)', 'auth.login', 'App\\Models\\User', 3, NULL, '{\"portal\":\"admin\"}', NULL, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/159.0.0.0 Safari/537.36', '2026-12-16 20:28:35', 'auth.login', 'info', '7257a645-ff69-4bf9-bfb9-f5cebd56bf89', 'login.role.attempt', 'POST', NULL, '8a3a264e7aa1cc72a786a661e543afee98018cc14adaf90a3af03f5b7568f6ff', '1b344eb121812de512ae3ccbc03436af995823def46793c43ca25035d2a844cd'),
(39, 3, 'Ust. Ridwan Hakim (Administrator)', 'auth.admin_otp_sent', 'App\\Models\\User', 3, NULL, NULL, NULL, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/159.0.0.0 Safari/537.36', '2026-12-16 20:28:41', 'security.admin_otp_sent', 'info', '7257a645-ff69-4bf9-bfb9-f5cebd56bf89', 'login.role.attempt', 'POST', NULL, '1b344eb121812de512ae3ccbc03436af995823def46793c43ca25035d2a844cd', 'e2db0c079c7fc0e3aa18bb820658303bb9d1be4e0fa5d0bd636282a018d93aef'),
(40, NULL, 'System', 'auth.login_failed', NULL, NULL, NULL, '{\"email\":\"admin@ekasmasjid.test\",\"portal\":\"admin\"}', NULL, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Code/1.151.0 Chrome/150.0.7871.250 Electron/43.8.13 Safari/537.36', '2026-12-16 20:43:01', 'auth.login_failed', 'info', '703e071e-3116-4fe5-8641-d95dddb2bf84', 'login.role.attempt', 'POST', NULL, 'e2db0c079c7fc0e3aa18bb820658303bb9d1be4e0fa5d0bd636282a018d93aef', '77e7b2ba1d155e91fe49b5ad22321cdb6d68e6b93966c2546bea790ba5e4ed12'),
(41, 3, 'Ust. Ridwan Hakim (Administrator)', 'auth.login', 'App\\Models\\User', 3, NULL, '{\"portal\":\"admin\"}', NULL, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Code/1.151.0 Chrome/150.0.7871.250 Electron/43.8.13 Safari/537.36', '2026-12-16 20:43:30', 'auth.login', 'info', '78898f06-5eb8-4866-8e7e-9c7bd0892c91', 'login.role.attempt', 'POST', NULL, '77e7b2ba1d155e91fe49b5ad22321cdb6d68e6b93966c2546bea790ba5e4ed12', 'd66a380be7a612ca8161d22e34ac6cb92e550b4c0faa75988e7ef8987f1ed75d'),
(42, 3, 'Ust. Ridwan Hakim (Administrator)', 'auth.admin_otp_sent', 'App\\Models\\User', 3, NULL, NULL, NULL, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Code/1.151.0 Chrome/150.0.7871.250 Electron/43.8.13 Safari/537.36', '2026-12-16 20:43:35', 'security.admin_otp_sent', 'info', '78898f06-5eb8-4866-8e7e-9c7bd0892c91', 'login.role.attempt', 'POST', NULL, 'd66a380be7a612ca8161d22e34ac6cb92e550b4c0faa75988e7ef8987f1ed75d', 'f21296cd47150c460f2744934d6dc830115bc1db54e53565b3f5265f6dd56a60'),
(43, 3, 'Ust. Ridwan Hakim (Administrator)', 'auth.admin_otp_passed', 'App\\Models\\User', 3, NULL, NULL, NULL, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Code/1.151.0 Chrome/150.0.7871.250 Electron/43.8.13 Safari/537.36', '2026-12-16 20:44:02', 'security.admin_otp_passed', 'info', '806811ef-a78f-448c-94ca-151afc335711', 'admin.otp.verify', 'POST', NULL, 'f21296cd47150c460f2744934d6dc830115bc1db54e53565b3f5265f6dd56a60', '8f257e533d13a8448e35f028c4661adfce17b091f244cc5521f960ad1ad9523c'),
(44, 3, 'Ust. Ridwan Hakim (Administrator)', 'auth.session_revoked', 'App\\Models\\User', 3, NULL, '{\"reason\":\"logged_in_elsewhere\"}', NULL, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/159.0.0.0 Safari/537.36', '2026-12-16 20:45:23', 'security.session_revoked', 'warning', '0778052c-a2a1-4e42-9fb8-1fbcd9eebe66', 'public.home', 'GET', NULL, '8f257e533d13a8448e35f028c4661adfce17b091f244cc5521f960ad1ad9523c', 'd5a2fb4a2ab2d36ee706eaa5b9abcf83a5115f7636224afeacce9241a4f64167'),
(45, 3, 'Ust. Ridwan Hakim (Administrator)', 'auth.login', 'App\\Models\\User', 3, NULL, '{\"portal\":\"admin\"}', NULL, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/159.0.0.0 Safari/537.36', '2026-12-16 20:45:46', 'auth.login', 'info', 'b68303a6-089b-488a-9858-7f4169442227', 'login.role.attempt', 'POST', NULL, 'd5a2fb4a2ab2d36ee706eaa5b9abcf83a5115f7636224afeacce9241a4f64167', '47c5c96dcaad5b6b675a3cf49bb4ac771f5e9f3a5695dce77d02f0bd737049e4'),
(46, 3, 'Ust. Ridwan Hakim (Administrator)', 'auth.admin_otp_sent', 'App\\Models\\User', 3, NULL, NULL, NULL, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/159.0.0.0 Safari/537.36', '2026-12-16 20:45:50', 'security.admin_otp_sent', 'info', 'b68303a6-089b-488a-9858-7f4169442227', 'login.role.attempt', 'POST', NULL, '47c5c96dcaad5b6b675a3cf49bb4ac771f5e9f3a5695dce77d02f0bd737049e4', 'd96c1ad18299e4c0fa8a3b60cca958c6297a3f818f193623f2fcd8ab5d7d957b'),
(47, 3, 'Ust. Ridwan Hakim (Administrator)', 'auth.admin_otp_passed', 'App\\Models\\User', 3, NULL, NULL, NULL, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/159.0.0.0 Safari/537.36', '2026-12-16 20:46:14', 'security.admin_otp_passed', 'info', '1a36afa2-4fd8-4aca-b7b2-a48821e6cbe8', 'admin.otp.verify', 'POST', NULL, 'd96c1ad18299e4c0fa8a3b60cca958c6297a3f818f193623f2fcd8ab5d7d957b', '093d5b6709e5b492326a14f49c08ae8970efed7ffbf942012582d7b7b96d1eb7'),
(48, 3, 'Ust. Ridwan Hakim (Administrator)', 'auth.session_revoked', 'App\\Models\\User', 3, NULL, '{\"reason\":\"logged_in_elsewhere\"}', NULL, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Code/1.151.0 Chrome/150.0.7871.250 Electron/43.8.13 Safari/537.36', '2026-12-16 20:46:31', 'security.session_revoked', 'warning', '8d388e58-d343-4928-986e-980b1abe28c3', 'session.keep-alive', 'POST', NULL, '093d5b6709e5b492326a14f49c08ae8970efed7ffbf942012582d7b7b96d1eb7', '9f891d381f209eaa540a1279f3470e7b8c85ce4c8618e583e18a00caa1e2db60'),
(49, 3, 'Ust. Ridwan Hakim (Administrator)', 'auth.logout', 'App\\Models\\User', 3, NULL, NULL, NULL, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/159.0.0.0 Safari/537.36', '2026-12-16 20:50:15', 'auth.logout', 'info', 'e39a300f-b0b3-458c-b919-7990cbc8dbad', 'logout', 'POST', NULL, '9f891d381f209eaa540a1279f3470e7b8c85ce4c8618e583e18a00caa1e2db60', '92d9e6ac589375d7bf35a51a3687f3a8dde2ba38355daa7ceb8f4bf839296838'),
(50, 1, 'Ahmad Fauzi (Jamaah)', 'auth.login', 'App\\Models\\User', 1, NULL, '{\"portal\":\"jamaah\"}', NULL, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/159.0.0.0 Safari/537.36', '2026-12-16 20:50:42', 'auth.login', 'info', 'fae99bce-9306-4871-afd9-3d54e3183783', 'login.role.attempt', 'POST', NULL, '92d9e6ac589375d7bf35a51a3687f3a8dde2ba38355daa7ceb8f4bf839296838', 'ba4f24df6e9afd2f87cc7124085a0fc8e56776e6df6311037009f6426d1bb2b9'),
(51, 1, 'Ahmad Fauzi (Jamaah)', 'auth.logout', 'App\\Models\\User', 1, NULL, NULL, NULL, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/159.0.0.0 Safari/537.36', '2026-12-16 20:50:55', 'auth.logout', 'info', 'f52f852d-c923-44c0-8852-89e16a71ea3e', 'logout', 'POST', NULL, 'ba4f24df6e9afd2f87cc7124085a0fc8e56776e6df6311037009f6426d1bb2b9', 'a17b4419bb6c0193342f615cca62ed548b24087b21dc1c5769508f37165cfa92'),
(52, 2, 'H. Sulaiman (Bendahara)', 'auth.login', 'App\\Models\\User', 2, NULL, '{\"portal\":\"bendahara\"}', NULL, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/159.0.0.0 Safari/537.36', '2026-12-16 20:51:30', 'auth.login', 'info', 'bd426c68-61b9-4a05-a09f-b137297bca16', 'login.role.attempt', 'POST', NULL, 'a17b4419bb6c0193342f615cca62ed548b24087b21dc1c5769508f37165cfa92', '49da963f0166fa822d45bde752832d78658c504f9e5c37e6efdd79ddcc5cea60'),
(53, 2, 'H. Sulaiman (Bendahara)', 'auth.logout', 'App\\Models\\User', 2, NULL, NULL, NULL, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/159.0.0.0 Safari/537.36', '2026-12-16 20:52:01', 'auth.logout', 'info', 'faceca56-1331-4f0c-b948-2fd2402392b1', 'logout', 'POST', NULL, '49da963f0166fa822d45bde752832d78658c504f9e5c37e6efdd79ddcc5cea60', 'a67362b2f531389cbe918d268006c7f00bb100dce6c1b1d35aaa11c8829b2bb9'),
(54, 1, 'Ahmad Fauzi (Jamaah)', 'auth.login', 'App\\Models\\User', 1, NULL, '{\"portal\":\"jamaah\"}', NULL, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/159.0.0.0 Safari/537.36', '2026-12-16 20:54:11', 'auth.login', 'info', '1aae1b9d-0175-444a-89ce-00642bb2752c', 'login.role.attempt', 'POST', NULL, 'a67362b2f531389cbe918d268006c7f00bb100dce6c1b1d35aaa11c8829b2bb9', '64fd1f359b97b2f7702f8a87f2cf764280e8ec6f6101a209ff035ca321056bcf'),
(55, 1, 'Ahmad Fauzi (Jamaah)', 'auth.logout', 'App\\Models\\User', 1, NULL, NULL, NULL, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/159.0.0.0 Safari/537.36', '2026-12-16 20:54:40', 'auth.logout', 'info', '161e1d4e-4be7-4952-aafc-8331b5e97ab1', 'logout', 'POST', NULL, '64fd1f359b97b2f7702f8a87f2cf764280e8ec6f6101a209ff035ca321056bcf', 'b9a8cc9b23c7dbc9600c432043b711df7405d562e232566b99b6cdfefc75c5cb'),
(56, 3, 'Ust. Ridwan Hakim (Administrator)', 'auth.login', 'App\\Models\\User', 3, NULL, '{\"portal\":\"admin\"}', NULL, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/159.0.0.0 Safari/537.36', '2026-12-16 20:55:07', 'auth.login', 'info', '6f43b8cb-74c3-4729-87a7-10a48dfe2dfd', 'login.role.attempt', 'POST', NULL, 'b9a8cc9b23c7dbc9600c432043b711df7405d562e232566b99b6cdfefc75c5cb', '6e60b25dbf58fd0b5f7cc84f6f36a27aead8a60f0a502301c99452db1d9ff248'),
(57, 3, 'Ust. Ridwan Hakim (Administrator)', 'auth.admin_otp_sent', 'App\\Models\\User', 3, NULL, NULL, NULL, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/159.0.0.0 Safari/537.36', '2026-12-16 20:55:12', 'security.admin_otp_sent', 'info', '6f43b8cb-74c3-4729-87a7-10a48dfe2dfd', 'login.role.attempt', 'POST', NULL, '6e60b25dbf58fd0b5f7cc84f6f36a27aead8a60f0a502301c99452db1d9ff248', '017ac5b48cd55908d187870060f913ad40ffbc37d563564976cee685576a1776'),
(58, 3, 'Ust. Ridwan Hakim (Administrator)', 'auth.login', 'App\\Models\\User', 3, NULL, '{\"portal\":\"admin\"}', NULL, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/159.0.0.0 Safari/537.36', '2026-12-16 20:55:50', 'auth.login', 'info', 'c02786a8-bf08-4482-827b-940a768b4944', 'login.role.attempt', 'POST', NULL, '017ac5b48cd55908d187870060f913ad40ffbc37d563564976cee685576a1776', '7917880a1191b4493d1d61228cab68d10bfaf3313354f916f6b4c6f21aea8c6c'),
(59, 3, 'Ust. Ridwan Hakim (Administrator)', 'auth.login', 'App\\Models\\User', 3, NULL, '{\"portal\":\"admin\"}', NULL, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/159.0.0.0 Safari/537.36', '2026-12-16 20:56:17', 'auth.login', 'info', '3ccacd7c-83c5-43b2-86c5-8b9e0ae2debf', 'login.role.attempt', 'POST', NULL, '7917880a1191b4493d1d61228cab68d10bfaf3313354f916f6b4c6f21aea8c6c', 'a8c1933439e2a715e3937e6cb4b8cbe836e07fef64bb24aca8df1e81ecd39b7c'),
(60, 3, 'Ust. Ridwan Hakim (Administrator)', 'auth.admin_otp_sent', 'App\\Models\\User', 3, NULL, NULL, NULL, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/159.0.0.0 Safari/537.36', '2026-12-16 20:56:21', 'security.admin_otp_sent', 'info', '3ccacd7c-83c5-43b2-86c5-8b9e0ae2debf', 'login.role.attempt', 'POST', NULL, 'a8c1933439e2a715e3937e6cb4b8cbe836e07fef64bb24aca8df1e81ecd39b7c', 'd60cbfbf8fc7f4415df3d5fab29b123623f2d6abcfa07137993668474a8113bc'),
(61, 3, 'Ust. Ridwan Hakim (Administrator)', 'auth.admin_otp_passed', 'App\\Models\\User', 3, NULL, NULL, NULL, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/159.0.0.0 Safari/537.36', '2026-12-16 20:56:47', 'security.admin_otp_passed', 'info', '12b9ed80-fce2-403c-8c3f-5a60a22f3b35', 'admin.otp.verify', 'POST', NULL, 'd60cbfbf8fc7f4415df3d5fab29b123623f2d6abcfa07137993668474a8113bc', 'ad2616f2d16cfadee184ed48c7bdc2ee60c05ed84a214eba08794dfb1af4d4ca');

-- --------------------------------------------------------

--
-- Struktur dari tabel `cache`
--

CREATE TABLE `cache` (
  `key` varchar(255) NOT NULL,
  `value` mediumtext NOT NULL,
  `expiration` int(11) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data untuk tabel `cache`
--

INSERT INTO `cache` (`key`, `value`, `expiration`) VALUES
('1a5c1dcc4c008e439655fcb6ab5427e1', 'i:1;', 1797458267),
('1a5c1dcc4c008e439655fcb6ab5427e1:timer', 'i:1797458267;', 1797458267),
('335316f6c77e6c9d83891967f37697d1', 'i:1;', 1797457970),
('335316f6c77e6c9d83891967f37697d1:timer', 'i:1797457970;', 1797457970),
('4a6427e25ca41301c3c61609e0a653dc', 'i:1;', 1797458236),
('4a6427e25ca41301c3c61609e0a653dc:timer', 'i:1797458236;', 1797458236),
('56db2e31bb89ff8e1a9e836393c51e9e', 'i:5;', 1797457955),
('56db2e31bb89ff8e1a9e836393c51e9e:timer', 'i:1797457955;', 1797457955),
('7e53a5de17e646ce16cbc92960a20705', 'i:3;', 1797458714),
('7e53a5de17e646ce16cbc92960a20705:timer', 'i:1797458714;', 1797458714),
('e9c1623af38a988b6b62500ad943b979', 'i:2;', 1797458114),
('e9c1623af38a988b6b62500ad943b979:timer', 'i:1797458114;', 1797458114);

-- --------------------------------------------------------

--
-- Struktur dari tabel `cache_locks`
--

CREATE TABLE `cache_locks` (
  `key` varchar(255) NOT NULL,
  `owner` varchar(255) NOT NULL,
  `expiration` int(11) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Struktur dari tabel `categories`
--

CREATE TABLE `categories` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `name` varchar(100) NOT NULL,
  `type` enum('pemasukan','pengeluaran') NOT NULL,
  `description` text DEFAULT NULL,
  `is_active` tinyint(1) NOT NULL DEFAULT 1,
  `created_by` bigint(20) UNSIGNED DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Struktur dari tabel `failed_jobs`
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
-- Struktur dari tabel `jobs`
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
-- Struktur dari tabel `job_batches`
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
-- Struktur dari tabel `migrations`
--

CREATE TABLE `migrations` (
  `id` int(10) UNSIGNED NOT NULL,
  `migration` varchar(255) NOT NULL,
  `batch` int(11) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data untuk tabel `migrations`
--

INSERT INTO `migrations` (`id`, `migration`, `batch`) VALUES
(1, '0001_01_01_000000_create_users_table', 1),
(2, '0001_01_01_000001_create_cache_table', 1),
(3, '0001_01_01_000002_create_jobs_table', 1),
(4, '2026_01_01_000001_create_categories_table', 1),
(5, '2026_01_01_000002_create_transactions_table', 1),
(6, '2026_01_01_000003_create_transaction_corrections_table', 1),
(7, '2026_01_01_000004_create_audit_logs_table', 1),
(8, '2026_01_01_000005_create_system_settings_table', 1),
(9, '2026_12_03_000001_add_security_columns_to_users_table', 1),
(10, '2026_12_03_000002_add_hash_chain_to_audit_logs_table', 1),
(11, '2026_12_17_000001_create_admin_email_otps_table', 2);

-- --------------------------------------------------------

--
-- Struktur dari tabel `password_reset_tokens`
--

CREATE TABLE `password_reset_tokens` (
  `email` varchar(255) NOT NULL,
  `token` varchar(255) NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Struktur dari tabel `sessions`
--

CREATE TABLE `sessions` (
  `id` varchar(255) NOT NULL,
  `user_id` bigint(20) UNSIGNED DEFAULT NULL,
  `ip_address` varchar(45) DEFAULT NULL,
  `user_agent` text DEFAULT NULL,
  `payload` longtext NOT NULL,
  `last_activity` int(11) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data untuk tabel `sessions`
--

INSERT INTO `sessions` (`id`, `user_id`, `ip_address`, `user_agent`, `payload`, `last_activity`) VALUES
('GQKBqGst0SigVBjrvK9DiSpyWynD4kU6BjoUSFEA', 3, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/159.0.0.0 Safari/537.36', 'ZXlKcGRpSTZJbEp2WlVWWVFsQklNMGcyYWlzMmRHOUROSFJHYm1jOVBTSXNJblpoYkhWbElqb2lURmhpTVVaNmJtSlpaemhhZUhOT1YxTlRLMjFyT1c1eVoxVjJiRTFWTldKV09WWnFPR1pQVld4SFNraHFTbFZRVlRZd2NXY3ZOVFpoT0ZodlFUSk9RbGhpVEN0SGNpOHhRamgxVnpJMlYzTmxZVTFPUWtoM1JHeHJZV2RSWkRKV04xWlJVMk5KV2xZdlJHSmpTVFpEVUVsU1V5c3hWekZyTURSTllubHplRk5OZVZCUWQyRlFkbXQwTkd0ak1GZEJNVnBEY0hCTk9GSTJRa2tyTUdGTlQxZGtRblF4YlRCeWRESXpaMDVDVUZGb1pHZGtVR2xMYVZWUlNFMVNkSE5rTXpsVGVFbGlRbGR0VWxwV1dHZEZaa05hVFRoUmJuWmhTbUZEUVZaeFdGZFJhM0ZQWml0UVJVWXpjR05RTWtoMVZsaDZjRlZYWm1sa04zZERUVVpvWTNabU9WVjRTbWxLVEV0V1ZrZ3pia1JIVjFaaVVrbE1kVGhUTVV0YVpXdEROa1kwWVVvMVJGUndhVXhtT0ZKb1dFeHhOVEExUWtzMFUyTnNRV1kwTTBWSVdtVnFWVGcwT1hGUmRURnpOMkY0UjBabVJWcGhjV2xCUlRobU9VUklZbGMwTURCVGFITm9hVUk0VUV4NVlrdEZkREkyUVU1Vk1TdEVVSE5qWWxFcmVpODVaRXB0SzNjemFWZG1PSEJ5VGpkc1RGWllUVXBoYUVWRVYzUXJXa2h6UW5FemVUVnJRMmwwTDFwbGFHODFiRlowTkhwblRHcGxSMGNyVG5FM2VtbEhaVWwwTUdwaFNWRjVkMGsyU0V4dVl6TlNPV0ZEVEUweVlXcEJNVE56ZEZCamFYWjJRMjlLYTJoc1JYTlNMMHd6SzJoSmVFWjVaVzVXTVdadk5UTnJVelZMY201V2IxcHNURlZUVGxwdkszVkxlVlV2VUd0dVdrbEtPRll6Tml0c1VERmtSSGg1Wm5ORVVrNVpaMjVCZDNRNWFGWnJlbkozU0ZNMk5pOW9ibUZXVkhkaVkzRTBXRTExWVV4MVRFZzJXbFJXU1d3MlZtY3dOV2t2U2prMVZHVndiVkpVTTBaWFpWQm5kSEpZWlVwSlYwWTBZM2xLVVhkdk0zRnBNWHBpWmtGNlNEQTJlRlJvVUhvNGMzTTNSamc1WXk5U1NsVkhSMUExWm5aaFdXZDVUM1ZXUVZNMk1HbFpjVTVGUVM5V2FFeG5hVlp1WW01SFlpdFRibUlpTENKdFlXTWlPaUptTXpZNU5qbG1PVFJqWkRoalpqa3lPVGhtTXpjd04yTXhaVEZpTXpoaFpESTRNVEkzTVRNeE1HTXpPVFE1WTJSaE1HTXlZekE1TVRrek16RmpaV0V4SWl3aWRHRm5Jam9pSW4wPQ==', 1797458676),
('gycaw3ZzqhmLlVHbEyZOUlDPWOQbnBOuJWJLQ0zE', 3, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/159.0.0.0 Safari/537.36', 'ZXlKcGRpSTZJa3RtYW1wNGMyaFRabU5zZVdKelNtZzVaVU41ZGtFOVBTSXNJblpoYkhWbElqb2lkSFp5T1VwcGRsUXlRMWRxV21OVWMxUlFXbEJQVUNzM1dubERjSGRVU1hrMlpHUXhOV3RaWW5WTWMxWlFiVUV4Yms1WmRsZzNUa1pMWVVsVWVVSnFjMG95VmpJMEwwZElRWEppTkVoM1IwSTFORTFoVXpJeU5GTnhTR000YjFCMU1VZG1PRk5QVWs1cFRreHRaV3BEYTA5R1EwRXlaRnBUZERKRlExRktibVJhVUN0UVRWVlBWSGMyUzJJd1VWTm1kREpZVVdad2NGaEJSVU00VVcxUU5HVlpZeklyZG05NWIybDZWV2t2UTFsVVlXRkNTWFJ5YjI1c1RFeGpWVlF5YTBJemIxUXplVTVyWXpJd1drdDZRMGRFYW5WSVJYZ3dTRlVyT1M4M01GUjNRV1pQVFRnd1ZXcFVVSFZoV2s5SU4yOU5aa3czV1U5NmFHNHZZMk5FTWxCbGJESnVPRTg0TDJnMWNXRmtjRW8yZFUxMFZIbE5kRm94VDJ0MGRuWjVNR1paVW1OSFRIWjFRVGhzTVhSYVMyRnlaMFpSU0hoTVVIbDNiMXBqVW5VemRWTmFRV0ZIUVU1TlRHaGpiRGRSUmtSc05FUTRaa2RTZGtkTGNqWlZWR3RVYzB0TmJTdHZkQ3R0UldKWUwydzVSSFJyTTA4MVFVczNRa3hJVFZKVkwyNXlNMDl0ZWxadlUzZHliaTlCZEVaeVVFeFpPV1JGUkVoTlZtNUhSa2haVGpBek5XbHhUalZ4TDJjMVNtUTJSRTlYUkhFdlFWTlpUME0xTkUwMmJrWjRURGcxVm5KSGFVRlJNVk5HUVU5bE1rRlhSaXR6UW5ScFJVTXdkeTlJWXpNeWREVnNkVVJrY1dGNVZYVXZjVkZoYUVOVmIyaHBiRlZQVTFwM1R6a3plR1ZtZW5saFlWSXpUMFJSYkdONWRsSjVZakF3YjFNdmNHaEtORmt4VWxnNVRESTFWMVJQWnpack56VjNOMjlMVlU5aVIweFpWV3Q0UXpOVVRWZGtabE41U0ZkMmJrbzRUbU14ZGtSbWN6Sm1NVE5uSzNSSGNsZzVkbWszU25kUFdEQnRibEpuZFZWWWF6RlVVRmxRVGtwd1EwMURPVGgwVW5velQwcHNiemd3U1VJek1EVk1OM0EyWW5Ka1JqY3ZVRVZzTlZCSlJuVlpjV2RUSzNwbVpsUkVjVmxsUmtJdlNubzBXVGhtTDBsWWIyRkJlbmx6TUdkREwwMTBPSFVpTENKdFlXTWlPaUl4WldZek56VTFZMkZpTVRCalpUazRNMk5sT0RJMU1qVTJZV1F4TjJSaU1EYzJOV1F5TkRFNU5tSmxPVFU1TVRWbU5tRmtaVGxoTTJKak9ERTFaV1ZqSWl3aWRHRm5Jam9pSW4wPQ==', 1797457572),
('l735eZdBBSUNnknKh2DeqC35yOweRaEKcHzb8aru', NULL, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64; rv:143.0) Gecko/20100101 Firefox/143.0', 'ZXlKcGRpSTZJbU5DYm1odFRHdE1lVTU2UkZKeldXY3hNbUoyTTJjOVBTSXNJblpoYkhWbElqb2laa3BMZVRoWk5qaEVjbEpvYWpaUVpWaGxNVlpSVUdSTVpsbFJkMnB4YjNaMlFsSlJNRlZFTDFobldFWlVlSEJGY1VwT2FXVk9kSE5xV0RZemRUVnZjbEUwU1hGbk0wWlFiQzlLVmpSM2RtSXlPRXhxTDBkNGFYSktNbmxxTXpaRUwwTlJaMDVWZWsxNVFXcHlXR0UyU21GVE5uSlpkVkJSY2tKSGFXMXRORzUxTUc5eE5Vc3pMM2w2YTJKd1IyVmhRazA1V25KalVqZHVVRU5RVWtSU1kyWlFkRFZzV0VFM01IRlRaSE5VU1VKclkwSnpabmx1UVROWVNXVm9UamhNUVZKcGIyOVhVbEYxVjFKcFdXeEVRVVUwT1doMlFWbENiVkJtU2xac1dXVlpNMUp2WkVJMlRVRjFPWGRrYWxKVlJVdFVSV1pWVFRSMFJGSk5NVmQ0UkdoQllteFdiWEI1TlVoRmFsRm5XVFZFTDNoaU0wcHZjV2xSZEhGbk1rSktVakl2Y0dwclQyNXhkemRESzFnMU9FOUxkMHc1TDBwa1JERk1hMDFFU1ZZcmRYVm5kelk0VEUxMU4zVTNPRVJGY1M5eGJVRXplREpsVlVwbVRGQXJMMFFyUmk4NGNWWTBTRUZHTURCMFVrZFdOV1owVm5CTmJXTkZVVTlsUW1WVVZIWnRUR1ZxY2s4eUswMXZNbGhNV1Rsc1pIQjRTeTlTV1V4NlJGaGtWWGRqV1hRcmNWbEVlblU1VVQwaUxDSnRZV01pT2lJeVpUVmtNRGhoTmpZNFlXVTRZVFZqWkRNek9HRTBaakpoTnpnek5HVTVOVGc1TlRabU0ySTVaVGxtWkdFMU5ERTJNVGMyT0RZNE16ZzVaRFUyT0RVeUlpd2lkR0ZuSWpvaUluMD0=', 1797457647),
('MJcqLITGagVC9OIiA2uzySgxgDAImDFhphcclpU2', NULL, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64; rv:143.0) Gecko/20100101 Firefox/143.0', 'ZXlKcGRpSTZJbXd2UVVoR2MxVkJTRGR4UzBVMWFqZzNPVEU0VVhjOVBTSXNJblpoYkhWbElqb2laSEprTXpKck1WTXZiRVY0Y21rclZqTXhVMkpHYVdOWmMzRnhNVVZKV0dKSFREVkRhRmRhUTNaNU5FNU1PR3RYV2pGTFIzUTNWVVV5YTJ4aFEyeGhNbkJwZGtaVk5GSjFRMVZTVVRSRE5uRlBSemxFTm0xRWFEVTFXVUVyY1RaQlZtMUNUVUpzUjBkUmExbG9UblpLYkZOVWJrMTJOVFZQUVhOUlVIRkRZMGxuYVRCb1NsSkVjRU5qYkV4Mll6QTNWVlY2UWpBeFZFNUdURWRLZW0xMFJqbEdRVFE1TkhGa1pFTmtZWFk0ZVdWNFNGTjFXazF2VTJ0VlZXY3JhSEpGV0ZremRVaHVkbWRMZDNsaE9FbHJLMlJKZDJkek5GQjBVSEZEWTJwVmNETk1ZMmN2UVZwdVpYaHVRbWRPYTNsNUsySkxXREpTVDJ4NWNrRkVObWQyT0VGbVUzcGxUVlYxWW1FelZXVnZSVnBCUjFoaWVFNUtkRVppYTNsNlNHWjBNRU5qYm00MVkycEliVlU5SWl3aWJXRmpJam9pT0RObVpXTTNNREUxWXpOa01HRmlZamt3TlRBMU16UmlNelJqT0dFNE9XRmtaakEzTXpOa1pEQmxPVGN5TTJObFlqaGxNRFE0TXpRelpEUmhPR1V4TWlJc0luUmhaeUk2SWlKOQ==', 1797457913),
('oBsucRx7wvsoFHfRZVsOhw1YgOXibHR7nV778bS7', 3, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/159.0.0.0 Safari/537.36', 'ZXlKcGRpSTZJbloyYWpCNE0zY3hSbTV3VVM4d1ZFTllZbFZPYjJjOVBTSXNJblpoYkhWbElqb2lRVXd2VmtwT2JrVTJOekpzWW5WTFMwaG1ZbXR6VVhWVGREVnpXamxWZW5kMU9YVnlZbG93VVVkRU1VTm1Ubk5JWW1ocmJGTjJjMXBFY25KSmVYSlBUR2xtV0RGUVdITlhNRFZsTjJwVldqUkNXRWhvUlRjckszaERVVEJSVlV0VFNWcG5hbFpuTW04dk9VTlVURGQwWkhaNVN6UjFjMVpxVnk5alkyaHlWemxuU2tOa0swRkRTRm80Y25GdkswdDNaVEF3UkRSRlZXd3pVVzVMVGs5MmEySTBWa3hEYWxSTldXSXZXR016T0ZZd1J6a3lRbHBaVGk5eFFuTnBUbmROWld4WVRtNVFZV3htZDNGR1YyTnZhaXRCVFRoREwwMVRUbU50VWtod2MydGxOVlpyYURaVlNERmpUREZ6TUhab1ZuVlNNalZFV21Jd1JISXllRTltT0M4ME9EaHVjRmxrUTFoMUwxTnhaVWs1WWxwSGREaE1PSFYyYVV4YUt6SkZlR3BvTW1JeFVuZENhM2c0VmpGbFUybzFTVkJtTUZVM1ZGWnJLMHRyYTFGV1dEQk1UMFJIWlZWSFZrZDJRM040YmxNM2QzbHlTVEpLVjBGS2NWbE1TRU5TV1RCR1pYSklMMGgwYUdGeE1uQndSbGxWU2toaWMwWjFabEE0YkhSUVVtVndSR1pZTmtsTVMweFJaMmRCTldsWk1sYzBNalJMVDJwRlMxZHRTVkpTZFZVMlMwOHhlRVV5ZDFkclJTOHpRVzVtZFdVNWMwUXlUM1JzTDBoVVJHNW1NR1l6U1N0dFUybHJTV0pKTVdaRU1rWTBZV2hYWjFVNVRYUnFhVzlrTVc0dlNHNVpUVVpGZVRSVlZsUTBha2h5TVVGT1oyOTZiMjlxZGtsWGFXWlhUemR2T1d4UlZFTkJORVZYZG1WbFNqQTBjVE5rZEdSVVl6ZFdaa3RNTjFsR2FYUlBia1Y0U1dSdE5IVmpjVmxXU0ZGQmRWSjFTRXRXUW1wcWIyZDBhMnN6TDNKTmRqZFhRa3N4YlU1Q2REZHpObVJDYUdKb1RWTm1OMDEyY0d0c1NGbFplVUpxWmtjdldISnlTalJIVWtaWk1IQnZTQzlpTkZCclpWVlhNMGxtYVVOb2FrbFdhSEZsYlV0SVZsTlBUeTk2U1ZNdmFDOXVPRWtyZURFclMwTk5WMUlyZGtJd05qazRaVmxpVVcxNFYyRmpla2R6ZG5OS1oxRXdSa29pTENKdFlXTWlPaUl3TURGbU56YzROVGc1TkROallqTm1PVEF3WldJek56TmpNVEJrWWprNVptUmtPV1kwTUdFNE1XRmhaR1U1WW1KbVlqaGxZMlZpTVRVeFpXTmhPVGM0SWl3aWRHRm5Jam9pSW4wPQ==', 1797458205),
('S9KxnrE0oJyUWJu7cekvfrlLgkTHZmK1FyHrwxXT', NULL, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Code/1.151.0 Chrome/150.0.7871.250 Electron/43.8.13 Safari/537.36', 'ZXlKcGRpSTZJa3hNU20xSVFtZGlaMlZpUW1RNFpsaE5ibE12Y2xFOVBTSXNJblpoYkhWbElqb2laMmRxUTA0eWFGSjZjMms0YzB0YVRVZEJVVUoyYTNkdmVtMDNOVlV5ZWpCUVlrVnhNMW93YTJJelQwbFdaMWt3TmxkR2VEbExjbTV4VTFaaE1FaERlVWhPTUc5d1UzRnVTbko1YUdabU4yeENPR01yTTJ0V2JuQkxjVFZRSzFwVmNFRklORzEyUms5Uk5WbFNSR2N6YUhSVmJEbDJabGwyZGtKcFptSmtSV3RSTlZGalNFZHZZbGMxSzBaSGRrSnpPWFl6ZVRWck1IaDBVQzlWUVU5RlRFbFBXRnBQZVdWWFJWUjFZa0pYY0ZFemFHa3hSRFJMV2twd1pFeEtlRGxVV0V4QmJXSktiRWxrZVV0WU56WjVNQzlvYW5kTmJWRkNZV3g0TWpSWkwxZG5SaXRJVmxRM2JrVnBOMmx2TDNOT01uZFdNR2RIY25oaU5WSjVRVVF6YkZGalVtaG1iMk13Y0VkdFluSk5ZV055YzFORVMwbHpLM1ZFVGpCQlVtVkxMMmR2ZVdkc1NUbDNlazQ1TjJZMlZtTTJibTFsTmk4eFJWTXlWSEJvUm1SR056UjROMVV3VkRGUWRYQmtOVkYxTUM5aGExVXlNbXBwUlZSRlZqTnBkMWN2T1c0MlRFMVRhakpEVUZoYU5GbFVSR3BSVTBGMGJEUjZlVUU1Uld0c01HaG9Oa0o2WkZSRFVWZENlamxYV1ZCVWVIQXJTVTAwZG1aeFdYZE5hazFVY0hkd1NqZ3lhREZJZHowaUxDSnRZV01pT2lJM1pEY3lNR1E1WWpJd04yRm1NakF6WmprMU5qUXhabU0zTXpnMlptSm1ZelZpTmpSbFpEZGpaamhrTkdSaFltRmpaakZsTVdFMVlXWmpNelJoT0RneElpd2lkR0ZuSWpvaUluMD0=', 1797457591),
('YyOrPBlERiEkLVzkBLO87fH512poNy3tQlL4O5iX', 3, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/159.0.0.0 Safari/537.36', 'ZXlKcGRpSTZJbFo1TURseWQxUnBTRkZoT1RSeFlqazVRVkF6UmtFOVBTSXNJblpoYkhWbElqb2ljWFpyVWpONGMyMXJXVmxrTTI1ak5XVmFTRkJpU21kVk1tbGFVblZWWlhjeGFEVkhSM0ZtSzBWMFlUSlFjblpqZUhocFdHdEhVRkZ2Y0dkbUwzb3hjRWRNY1dOa01qSlRhMmhhYTA1YWVtSkxTRFI0Y201dVNIVnBVbXhRT1hGTk1qaFpVRzQzV1UweVRHdE9UVzl5ZWpVdlp6SktNekkwZDI5YVpVRmhia0YxWjNGRlVUWnpjVUkyUVZSMmFXa3hjSE56ZG5aNmMyRTNWM1F2Y25WTmIzbzJiRXhXZW5FeE1VbDJOVGN3UzA5bWRucExRVTE0ZHpsUVNWZFlhMmhoVkVVcmJ6TXJTbXQzYnpSWU9IcHJOMkZNUWt4bE5ERjFiVkZ5TmtReGNUaE1lREZzV2pKTVduRkdlSFpQUVVoQ1ZFZEpUMWhpUVVNeVJrWTFUbk5rUWxGTGVtZDVZelJvWWpGNWJEWlhUREp6UVZFM2VsVkhURk5zVUVScFNVWllaR3N5WkVad1ZXNVhNak5xZHpaV1dtMDJkblU1YXl0NGMxazNkelZuY0ZCU01tSk9PR2dyVDJaS1JuQm9jbXgyT1dJM2NrNXBUVlJHWkVwbmVsWnpVVEUzUkhnNFJHTjJWekI2VTNCamRUbFhTbGxFV21salJtc3JTQzluTkVOWE9EZFdaVXh1VFRScVprUXhOVVpIYW1WV2EyUlpNSFl5YW10WWJVaFdiVlZNU25jMlYwcEdiMlEwZW5STFppdElXRTV4VEhWRVZWUnJXWGhUYWtSNVpHOXlPRnBwWlUxRlprMXZPRWMxYm1oTWNqUkNZVEpsT0VKclFYSnRiVlV6VVhJeVVqQlBlR3RDZVdZMFVHNUVOVTlvYTBvd1FtTXJiRkJSUlhscmNGTjZNVWQzU0c1Tk5FaHVURVpoZURGTWNuUllNWGhMT1doSlExZHpSVTVGYkZNM2NHSmtkMDR6Yms1SGRuQXlkMjVYY1ZKNE5uTjVka29yTms5cVRXUnNkbEV3VFhScWVrcE1VRmR1U2tSeFkzWTNZekUxTDAwM2JETjVLMHRWTjBoeWEwdFZVbFV2Y1dsTVFtSklhakoyYjNOVlFXWndabVpRY1U5U1VEQTVSazR6VFdwelJFVjNaRVpGYjA5b1FYWTVhMWR4UlU1WlFVUXlVRmxQYXpNclRXaFVNMlIwZDAweE16QTlJaXdpYldGaklqb2laV1UwT1RKaE16QmhPRGRsTUdOak1qQmxNMkpsTTJOak5HRTNZV1JrTTJFM1pHSTJaRFJtWmpZMlptVTJOemhoTVRaaFpUTmtNRGxrWmpVME5qZzRPQ0lzSW5SaFp5STZJaUo5', 1797458112),
('zQXiFfCPv1cUwDR7NMIDYZQznzp5bAaXO3vAMJiH', 3, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Code/1.151.0 Chrome/150.0.7871.250 Electron/43.8.13 Safari/537.36', 'ZXlKcGRpSTZJbE5HU0RsVE9Fd3haVVUwTlhWM0wycFhWbVJPVG5jOVBTSXNJblpoYkhWbElqb2lPV3BQYm0xUFJ6QlJNbmhyYkUxeE0zRmhjVmh5VVc5dFZHVkdhVFYxZUV0UlIwNDVZbWR0SzFnMWVHNWpXV1prYnpCNVVtSldNVWw0TjBwUlpGVjJWMmRPVkZCQ2MyMVBTVUV3UldwRUwzVjRXbGhJY25oRVNFRndSbmRtZFc5eUwyMWhRbE5ZVW13NVYwUkxhbUY2TlhGMlF6WTNSbmxWTlVwQ2NXZDRRbGh6UWxCVGJYcEVkM1ZCVVRSaFMyTmFhbFJEYkhSc1RrWXlVMWRaWVhKbFJVUkVMMGgwZHl0d1J6aFRhVlV5TkZKSk5XaFVZbms1V2pKUlZXRTFZM2h3VkVwc2JqWjROVzlaTDNsQmVqZFhVblpIVlRaU1MyZHdWWE00YUVOdlpWRk1aMnRHUWtKRWJDOXRkRkp2TXpGSVZIaHVZbEZRU0hZeGFYZzRhVTlHVDAxcllWTlBSblkxUkRWblZHUm5OWGg0VGprd2EwUXlTRW8yWmxOWk1YSnlObVI1UzBRek1YVk9Oamg2V0Radk1VNWtRakZNTURjNFMydFJaRE5ZUkVweFNtcEdSbmhpWkdWcU9HTTNkVmRzTHpKSlIzTm1halZKYUVkaVRsZ3laRkp2Ym0xMkwwMTZWMWhTWjNZM01IWXhXbVJPUTNCUllqRlVUVmN5U0ROdk5rcHFiRzVTTDFCMWFIUTJPSEZJYTBWQlltaFNXbGQxTmxWaFVUUnlOV3hNVml0aldGTmhXbEJPT0ZwT1owOVNNR0ZrYzFoQ05GTkpNMFpHUlZOSWFXbHVlU3RwU0hSM1ZWZEZjbTAwV0hKemMyeGxiM2czVUVzeE4xZGtPVzB5UkdoemJESjJiRkkwTlc4ellrSlRjbEpMZUc1dFNWRlphR3BTWmtJdldtUmhlR3hxVUc5aGNXSXJWMnRuTTNKNmNIbDNTMnRXUzA4NEwyeHlWbVJXYUVSU1VVWndhMjVGTnpSbVRrbENlbUkySzFkU1NFb3JaRTFrUjJGMVIzWTNRbkZ4ZUZOYVRWaFpZa1ZvYzA1a2FWTk5VRlJNYkhwUlpqSnROMVZZU0VOVU5XbFZORVl4WVZoVWJtc3lWbkl4Wm5saVRYb3lXbkZZV21rMVNGWlpSbXAwZGtKdFEwUjRabTlOWW5Sa1pFTk1kU3Q0TlRkalNIZHNSM0JoVkdOelJYZEpaVXBuVVRkQllsQm5kR0pZTkZvelJXOHZaR2hGVURKTkwzYzVMMlVpTENKdFlXTWlPaUl3TlRrMU1UYzJaVGswTlRjeFpqRmxNVFE0TURRNU56Qm1aREl4Tm1JMFlUVXpabVEwT1RjeVpESXdZbUU1WVRreE9UZzJOV1l6WlRZMk16UTBZMk01SWl3aWRHRm5Jam9pSW4wPQ==', 1797457433);

-- --------------------------------------------------------

--
-- Struktur dari tabel `system_settings`
--

CREATE TABLE `system_settings` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `key` varchar(100) NOT NULL,
  `value` text DEFAULT NULL,
  `type` varchar(30) NOT NULL DEFAULT 'string',
  `description` varchar(255) DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Struktur dari tabel `transactions`
--

CREATE TABLE `transactions` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `transaction_code` varchar(32) NOT NULL,
  `type` enum('pemasukan','pengeluaran') NOT NULL,
  `category_id` bigint(20) UNSIGNED NOT NULL,
  `amount` decimal(15,2) NOT NULL,
  `transaction_date` date NOT NULL,
  `description` text NOT NULL,
  `proof_path` varchar(255) DEFAULT NULL,
  `proof_original_name` varchar(255) DEFAULT NULL,
  `proof_mime_type` varchar(100) DEFAULT NULL,
  `is_proof_public` tinyint(1) NOT NULL DEFAULT 0,
  `is_published` tinyint(1) NOT NULL DEFAULT 1,
  `status` enum('pending','approved','rejected') NOT NULL DEFAULT 'pending',
  `created_by` bigint(20) UNSIGNED NOT NULL,
  `approved_by` bigint(20) UNSIGNED DEFAULT NULL,
  `approved_at` timestamp NULL DEFAULT NULL,
  `rejection_reason` text DEFAULT NULL,
  `deleted_by` bigint(20) UNSIGNED DEFAULT NULL,
  `deletion_reason` text DEFAULT NULL,
  `deleted_at` timestamp NULL DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Struktur dari tabel `transaction_corrections`
--

CREATE TABLE `transaction_corrections` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `transaction_id` bigint(20) UNSIGNED NOT NULL,
  `requested_by` bigint(20) UNSIGNED NOT NULL,
  `reviewed_by` bigint(20) UNSIGNED DEFAULT NULL,
  `old_values` longtext CHARACTER SET utf8mb4 COLLATE utf8mb4_bin NOT NULL CHECK (json_valid(`old_values`)),
  `new_values` longtext CHARACTER SET utf8mb4 COLLATE utf8mb4_bin NOT NULL CHECK (json_valid(`new_values`)),
  `reason` text NOT NULL,
  `status` enum('pending','approved','rejected') NOT NULL DEFAULT 'pending',
  `review_notes` text DEFAULT NULL,
  `reviewed_at` timestamp NULL DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Struktur dari tabel `users`
--

CREATE TABLE `users` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `name` varchar(255) NOT NULL,
  `email` varchar(255) NOT NULL,
  `email_verified_at` timestamp NULL DEFAULT NULL,
  `password` varchar(255) NOT NULL,
  `role` enum('jamaah','bendahara','administrator') NOT NULL DEFAULT 'jamaah',
  `phone` varchar(30) DEFAULT NULL,
  `is_active` tinyint(1) NOT NULL DEFAULT 1,
  `remember_token` varchar(100) DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  `active_session_id` varchar(64) DEFAULT NULL,
  `last_login_at` timestamp NULL DEFAULT NULL,
  `last_login_ip` varchar(45) DEFAULT NULL,
  `password_changed_at` timestamp NULL DEFAULT NULL,
  `two_factor_secret` text DEFAULT NULL,
  `two_factor_recovery_codes` text DEFAULT NULL,
  `two_factor_confirmed_at` timestamp NULL DEFAULT NULL,
  `two_factor_last_used_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data untuk tabel `users`
--

INSERT INTO `users` (`id`, `name`, `email`, `email_verified_at`, `password`, `role`, `phone`, `is_active`, `remember_token`, `created_at`, `updated_at`, `active_session_id`, `last_login_at`, `last_login_ip`, `password_changed_at`, `two_factor_secret`, `two_factor_recovery_codes`, `two_factor_confirmed_at`, `two_factor_last_used_at`) VALUES
(1, 'Ahmad Fauzi (Jamaah)', 'jamaah@gmail.com', '2026-12-09 05:42:15', '$2y$12$mHPxjx.Nkxttkgs.SPFP2OoAhStXNalhxu/xKi9hIeW.r9fiuS.Vq', 'jamaah', '081234567890', 1, NULL, '2026-12-09 05:41:40', '2026-12-16 20:54:40', NULL, '2026-12-16 20:54:11', '127.0.0.1', NULL, NULL, NULL, NULL, NULL),
(2, 'H. Sulaiman (Bendahara)', 'bendahara@ekasmasjid.test', '2026-12-09 05:42:16', '$2y$12$TvwIafQRuRbqRKYI/yKLl.rG4pkYLDksp9sP82VKS8JXQlvN/wHui', 'bendahara', '081298765432', 1, NULL, '2026-12-09 05:41:40', '2026-12-16 20:52:01', NULL, '2026-12-16 20:51:30', '127.0.0.1', NULL, NULL, NULL, NULL, NULL),
(3, 'Ust. Fikri (Administrator)', 'admin@ekasmasjid.test', '2026-12-09 05:42:16', '$2y$12$XUj.L/LRoT9/GVce1zH5y.Xxcr/RwYUOOOMr/pZKQWiatsVa/qJjW', 'administrator', '081122334455', 1, NULL, '2026-12-09 05:41:40', '2026-12-16 21:03:51', 'GQKBqGst0SigVBjrvK9DiSpyWynD4kU6BjoUSFEA', '2026-12-16 20:56:17', '127.0.0.1', NULL, 'eyJpdiI6Im1CRWRwa1Z4Qkp5OTFmSUd0bnAxMmc9PSIsInZhbHVlIjoiSXZMZlNPb2FNK2h0M2dhZVFaa1YyWHMxS3JpZTlleDM4bUgwYS92MTRlSUQrNVZrcTdGL1JwY0JCMEJmUmVDTyIsIm1hYyI6ImIxNzQ4MzUyN2I3MjIyMWM3MjZkMDlmN2JiMWE2NDA2NTVlMjNkY2M2MTU3MDc3NjFjN2E3ODZmYjI5ZWM3OTQiLCJ0YWciOiIifQ==', 'eyJpdiI6IlR4MzVZYVZNVzV2SXZGbEtrRFRxNEE9PSIsInZhbHVlIjoieGxxcThrRmFhR001RG1mME5mcU5ldUtBdE93TlFpZFBvRzdjSDdwR213S1A1WVI4WWx1QXRVSE9INFpBdjU5cUI5dE9odFU0Wm5OWnpWdldsekhPYW1iOEhyQXdPWHpKdzAvN1Fiak40VUtvS0Q1TXMzYlh6S1lPZktZY2tkQWRoMm5wWjhpdFoxUmRsckozdDFWNUl5V2xnUHJyZU9QWkJZNWlzR2ZvbHVNN0M0cjdlNzF6eXIvQ0RUVytNY1Z1IiwibWFjIjoiYmZkZjdiNDkwY2MwMzg2YTdlZjU1YjYzYWI5Mjk4MjYzM2NlZGZhZWU0ZDlhZjg3ZWUxMDdmOGFmYWZkNzY0MiIsInRhZyI6IiJ9', '2026-12-09 19:25:04', '2026-12-13 04:45:41');

--
-- Indexes for dumped tables
--

--
-- Indeks untuk tabel `admin_email_otps`
--
ALTER TABLE `admin_email_otps`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `admin_email_otps_user_id_unique` (`user_id`);

--
-- Indeks untuk tabel `audit_logs`
--
ALTER TABLE `audit_logs`
  ADD PRIMARY KEY (`id`),
  ADD KEY `audit_logs_activity_index` (`activity`),
  ADD KEY `audit_logs_object_type_object_id_index` (`object_type`,`object_id`),
  ADD KEY `audit_logs_user_id_index` (`user_id`),
  ADD KEY `audit_logs_created_at_index` (`created_at`),
  ADD KEY `audit_logs_event_index` (`event`),
  ADD KEY `audit_logs_severity_index` (`severity`),
  ADD KEY `audit_logs_request_id_index` (`request_id`),
  ADD KEY `audit_logs_hash_index` (`hash`);

--
-- Indeks untuk tabel `cache`
--
ALTER TABLE `cache`
  ADD PRIMARY KEY (`key`);

--
-- Indeks untuk tabel `cache_locks`
--
ALTER TABLE `cache_locks`
  ADD PRIMARY KEY (`key`);

--
-- Indeks untuk tabel `categories`
--
ALTER TABLE `categories`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `categories_name_type_unique` (`name`,`type`),
  ADD KEY `categories_created_by_foreign` (`created_by`),
  ADD KEY `categories_type_is_active_index` (`type`,`is_active`);

--
-- Indeks untuk tabel `failed_jobs`
--
ALTER TABLE `failed_jobs`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `failed_jobs_uuid_unique` (`uuid`);

--
-- Indeks untuk tabel `jobs`
--
ALTER TABLE `jobs`
  ADD PRIMARY KEY (`id`),
  ADD KEY `jobs_queue_index` (`queue`);

--
-- Indeks untuk tabel `job_batches`
--
ALTER TABLE `job_batches`
  ADD PRIMARY KEY (`id`);

--
-- Indeks untuk tabel `migrations`
--
ALTER TABLE `migrations`
  ADD PRIMARY KEY (`id`);

--
-- Indeks untuk tabel `password_reset_tokens`
--
ALTER TABLE `password_reset_tokens`
  ADD PRIMARY KEY (`email`);

--
-- Indeks untuk tabel `sessions`
--
ALTER TABLE `sessions`
  ADD PRIMARY KEY (`id`),
  ADD KEY `sessions_user_id_index` (`user_id`),
  ADD KEY `sessions_last_activity_index` (`last_activity`);

--
-- Indeks untuk tabel `system_settings`
--
ALTER TABLE `system_settings`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `system_settings_key_unique` (`key`);

--
-- Indeks untuk tabel `transactions`
--
ALTER TABLE `transactions`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `transactions_transaction_code_unique` (`transaction_code`),
  ADD KEY `transactions_category_id_foreign` (`category_id`),
  ADD KEY `transactions_approved_by_foreign` (`approved_by`),
  ADD KEY `transactions_deleted_by_foreign` (`deleted_by`),
  ADD KEY `transactions_status_deleted_at_index` (`status`,`deleted_at`),
  ADD KEY `transactions_type_status_index` (`type`,`status`),
  ADD KEY `transactions_transaction_date_index` (`transaction_date`),
  ADD KEY `transactions_created_by_index` (`created_by`),
  ADD KEY `transactions_is_published_index` (`is_published`);

--
-- Indeks untuk tabel `transaction_corrections`
--
ALTER TABLE `transaction_corrections`
  ADD PRIMARY KEY (`id`),
  ADD KEY `transaction_corrections_reviewed_by_foreign` (`reviewed_by`),
  ADD KEY `transaction_corrections_transaction_id_status_index` (`transaction_id`,`status`),
  ADD KEY `transaction_corrections_status_index` (`status`),
  ADD KEY `transaction_corrections_requested_by_index` (`requested_by`);

--
-- Indeks untuk tabel `users`
--
ALTER TABLE `users`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `users_email_unique` (`email`),
  ADD KEY `users_role_index` (`role`),
  ADD KEY `users_is_active_index` (`is_active`),
  ADD KEY `users_active_session_id_index` (`active_session_id`);

--
-- AUTO_INCREMENT untuk tabel yang dibuang
--

--
-- AUTO_INCREMENT untuk tabel `admin_email_otps`
--
ALTER TABLE `admin_email_otps`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=3;

--
-- AUTO_INCREMENT untuk tabel `audit_logs`
--
ALTER TABLE `audit_logs`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=62;

--
-- AUTO_INCREMENT untuk tabel `categories`
--
ALTER TABLE `categories`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT untuk tabel `failed_jobs`
--
ALTER TABLE `failed_jobs`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT untuk tabel `jobs`
--
ALTER TABLE `jobs`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT untuk tabel `migrations`
--
ALTER TABLE `migrations`
  MODIFY `id` int(10) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=12;

--
-- AUTO_INCREMENT untuk tabel `system_settings`
--
ALTER TABLE `system_settings`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT untuk tabel `transactions`
--
ALTER TABLE `transactions`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT untuk tabel `transaction_corrections`
--
ALTER TABLE `transaction_corrections`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT untuk tabel `users`
--
ALTER TABLE `users`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=4;

--
-- Ketidakleluasaan untuk tabel pelimpahan (Dumped Tables)
--

--
-- Ketidakleluasaan untuk tabel `admin_email_otps`
--
ALTER TABLE `admin_email_otps`
  ADD CONSTRAINT `admin_email_otps_user_id_foreign` FOREIGN KEY (`user_id`) REFERENCES `users` (`id`) ON DELETE CASCADE;

--
-- Ketidakleluasaan untuk tabel `audit_logs`
--
ALTER TABLE `audit_logs`
  ADD CONSTRAINT `audit_logs_user_id_foreign` FOREIGN KEY (`user_id`) REFERENCES `users` (`id`) ON DELETE SET NULL;

--
-- Ketidakleluasaan untuk tabel `categories`
--
ALTER TABLE `categories`
  ADD CONSTRAINT `categories_created_by_foreign` FOREIGN KEY (`created_by`) REFERENCES `users` (`id`) ON DELETE SET NULL;

--
-- Ketidakleluasaan untuk tabel `transactions`
--
ALTER TABLE `transactions`
  ADD CONSTRAINT `transactions_approved_by_foreign` FOREIGN KEY (`approved_by`) REFERENCES `users` (`id`) ON DELETE SET NULL,
  ADD CONSTRAINT `transactions_category_id_foreign` FOREIGN KEY (`category_id`) REFERENCES `categories` (`id`),
  ADD CONSTRAINT `transactions_created_by_foreign` FOREIGN KEY (`created_by`) REFERENCES `users` (`id`),
  ADD CONSTRAINT `transactions_deleted_by_foreign` FOREIGN KEY (`deleted_by`) REFERENCES `users` (`id`) ON DELETE SET NULL;

--
-- Ketidakleluasaan untuk tabel `transaction_corrections`
--
ALTER TABLE `transaction_corrections`
  ADD CONSTRAINT `transaction_corrections_requested_by_foreign` FOREIGN KEY (`requested_by`) REFERENCES `users` (`id`),
  ADD CONSTRAINT `transaction_corrections_reviewed_by_foreign` FOREIGN KEY (`reviewed_by`) REFERENCES `users` (`id`) ON DELETE SET NULL,
  ADD CONSTRAINT `transaction_corrections_transaction_id_foreign` FOREIGN KEY (`transaction_id`) REFERENCES `transactions` (`id`) ON DELETE CASCADE;
COMMIT;

/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
