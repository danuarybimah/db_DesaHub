-- phpMyAdmin SQL Dump
-- version 5.2.1
-- https://www.phpmyadmin.net/
--
-- Host: 127.0.0.1
-- Generation Time: Nov 30, 2026 at 02:47 PM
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
-- Database: `desa_tebel_gedangan`
--

-- --------------------------------------------------------

--
-- Table structure for table `administrasi_kependudukans`
--

CREATE TABLE `administrasi_kependudukans` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `nomor_registrasi` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `kategori` enum('ktp','kartu_keluarga','akta_kelahiran','pindah_domisili') CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `nama_pemohon` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `nik` varchar(20) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `no_kk` varchar(20) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `no_hp` varchar(20) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `alamat` text CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `rt_rw` varchar(20) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `detail_data` longtext CHARACTER SET utf8mb4 COLLATE utf8mb4_bin DEFAULT NULL,
  `file_path` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `file_name` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `file_size` bigint(20) UNSIGNED DEFAULT NULL,
  `file_type` varchar(50) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `keterangan` text CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `status` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT 'Menunggu Verifikasi',
  `catatan_petugas` text CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `administrasi_kependudukans`
--

INSERT INTO `administrasi_kependudukans` (`id`, `nomor_registrasi`, `kategori`, `nama_pemohon`, `nik`, `no_kk`, `no_hp`, `alamat`, `rt_rw`, `detail_data`, `file_path`, `file_name`, `file_size`, `file_type`, `keterangan`, `status`, `catatan_petugas`, `created_at`, `updated_at`) VALUES
(1, 'KTP-20261007-9B1C', 'ktp', 'Budi Santoso', '3515081234560001', '3515081234560002', '081234567890', 'Jl. Kenanga No. 12, RT 02 / RW 01', 'RT 02 / RW 01', '{\"tempat_lahir\": \"Sidoarjo\", \"jenis_kelamin\": \"Laki-laki\", \"tanggal_lahir\": \"2009-05-14\", \"jenis_pengajuan\": \"KTP Baru (Pemula 17 Tahun)\"}', 'dokumen/kependudukan/sample_ktp.jpg', 'sample_ktp.jpg', 102400, 'image/jpeg', 'Pengajuan KTP pertama kali', 'Menunggu Verifikasi', NULL, '2026-10-06 21:32:43', '2026-10-06 21:32:43'),
(2, 'KTP-20261007-EE2B', 'ktp', 'Budi Santoso', '3515081234560001', '3515081234560002', '081234567890', 'Jl. Kenanga No. 12, RT 02 / RW 01', 'RT 02 / RW 01', '{\"tempat_lahir\": \"Sidoarjo\", \"jenis_kelamin\": \"Laki-laki\", \"tanggal_lahir\": \"2009-05-14\", \"jenis_pengajuan\": \"KTP Baru (Pemula 17 Tahun)\"}', 'dokumen/kependudukan/sample_ktp.jpg', 'sample_ktp.jpg', 102400, 'image/jpeg', 'Pengajuan KTP pertama kali', 'Menunggu Verifikasi', NULL, '2026-10-06 21:33:45', '2026-10-06 21:33:45'),
(3, 'KTP-20261007-1C5C', 'ktp', 'Budi Santoso', '3515081234560001', '3515081234560002', '081234567890', 'Jl. Kenanga No. 12, RT 02 / RW 01', 'RT 02 / RW 01', '{\"tempat_lahir\": \"Sidoarjo\", \"jenis_kelamin\": \"Laki-laki\", \"tanggal_lahir\": \"2009-05-14\", \"jenis_pengajuan\": \"KTP Baru (Pemula 17 Tahun)\"}', 'dokumen/kependudukan/sample_ktp.jpg', 'sample_ktp.jpg', 102400, 'image/jpeg', 'Pengajuan KTP pertama kali', 'Diproses', NULL, '2026-10-06 21:33:58', '2026-11-24 19:40:32');

-- --------------------------------------------------------

--
-- Table structure for table `agendas`
--

CREATE TABLE `agendas` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `judul` varchar(255) NOT NULL,
  `deskripsi` text DEFAULT NULL,
  `tanggal_mulai` date NOT NULL,
  `tanggal_selesai` date DEFAULT NULL,
  `waktu` varchar(255) DEFAULT NULL,
  `lokasi` varchar(255) DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `beritas`
--

CREATE TABLE `beritas` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `judul` varchar(255) NOT NULL,
  `konten` text NOT NULL,
  `gambar` varchar(255) DEFAULT NULL,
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
('laravel-cache-356a192b7913b04c54574d18c28d46e6395428ab', 'i:3;', 1795698686),
('laravel-cache-356a192b7913b04c54574d18c28d46e6395428ab:timer', 'i:1795698686;', 1795698686),
('laravel-cache-5c785c036466adea360111aa28563bfd556b5fba', 'i:1;', 1795850453),
('laravel-cache-5c785c036466adea360111aa28563bfd556b5fba:timer', 'i:1795850453;', 1795850453),
('laravel-cache-login:adasd@dsa|127.0.0.1', 'i:1;', 1795766028),
('laravel-cache-login:adasd@dsa|127.0.0.1:timer', 'i:1795766028;', 1795766028);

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
-- Table structure for table `direktoris`
--

CREATE TABLE `direktoris` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `nama` varchar(255) NOT NULL,
  `kategori` varchar(20) NOT NULL,
  `deskripsi` text DEFAULT NULL,
  `alamat` varchar(255) DEFAULT NULL,
  `jam_operasional` varchar(150) DEFAULT NULL,
  `kontak` varchar(100) DEFAULT NULL,
  `tautan_peta` varchar(500) DEFAULT NULL,
  `foto` varchar(255) DEFAULT NULL,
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
(4, '2026_10_07_041641_create_administrasi_kependudukans_table', 2),
(5, '2026_10_07_041649_create_perizinan_usahas_table', 2),
(6, '2026_10_07_041649_create_surat_keterangan_desas_table', 2),
(7, '2026_10_15_101349_create_beritas_table', 3),
(8, '2026_10_16_170940_create_perangkat_desas_table', 4),
(9, '2026_11_26_000001_create_agendas_table', 5),
(10, '2026_11_26_000002_create_direktoris_table', 5),
(11, '2026_11_26_000003_create_pengaduans_table', 5);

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
-- Table structure for table `pengaduans`
--

CREATE TABLE `pengaduans` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `kode` varchar(20) NOT NULL,
  `kategori` varchar(30) NOT NULL,
  `judul` varchar(150) NOT NULL,
  `isi` text NOT NULL,
  `lokasi` varchar(150) DEFAULT NULL,
  `status` varchar(20) NOT NULL DEFAULT 'Diterima',
  `tanggapan` text DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `perangkat_desas`
--

CREATE TABLE `perangkat_desas` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `nama` varchar(255) NOT NULL,
  `jabatan` varchar(255) NOT NULL,
  `foto` varchar(255) DEFAULT NULL,
  `urutan` int(11) NOT NULL DEFAULT 0,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `perangkat_desas`
--

INSERT INTO `perangkat_desas` (`id`, `nama`, `jabatan`, `foto`, `urutan`, `created_at`, `updated_at`) VALUES
(1, 'Budianto', 'Kepala desa', NULL, 1, '2026-10-18 06:41:30', '2026-10-18 06:41:30'),
(5, 'sui', 'Sekretaris Desa', NULL, 2, '2026-11-24 19:26:59', '2026-11-24 19:26:59'),
(6, 's', 'Kaur Tata Usaha dan Umum', NULL, 3, '2026-11-24 19:27:11', '2026-11-24 19:27:11'),
(7, 'ss', 'Kaur Tata Usaha dan Umum', NULL, 3, '2026-11-24 19:27:20', '2026-11-24 19:27:20'),
(8, 'sss', 'Kaur Tata Usaha dan Umum', NULL, 3, '2026-11-24 19:27:48', '2026-11-24 19:27:48');

-- --------------------------------------------------------

--
-- Table structure for table `perizinan_usahas`
--

CREATE TABLE `perizinan_usahas` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `nomor_registrasi` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `nama_pemilik` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `nik` varchar(20) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `no_hp` varchar(20) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `nama_usaha` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `jenis_usaha` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `alamat_usaha` text CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `rt_rw` varchar(20) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `lama_usaha` varchar(50) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `jumlah_karyawan` int(11) DEFAULT NULL,
  `keperluan` text CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `detail_data` longtext CHARACTER SET utf8mb4 COLLATE utf8mb4_bin DEFAULT NULL,
  `file_path` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `file_name` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `file_size` bigint(20) UNSIGNED DEFAULT NULL,
  `file_type` varchar(50) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `keterangan` text CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `status` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT 'Menunggu Verifikasi',
  `catatan_petugas` text CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `perizinan_usahas`
--

INSERT INTO `perizinan_usahas` (`id`, `nomor_registrasi`, `nama_pemilik`, `nik`, `no_hp`, `nama_usaha`, `jenis_usaha`, `alamat_usaha`, `rt_rw`, `lama_usaha`, `jumlah_karyawan`, `keperluan`, `detail_data`, `file_path`, `file_name`, `file_size`, `file_type`, `keterangan`, `status`, `catatan_petugas`, `created_at`, `updated_at`) VALUES
(1, 'SKU-20261007-1888', 'Ahmad Fauzi', '3515081234560004', '081333444555', 'Bandeng Presto Tebel Berkah', 'Kuliner & Makanan Minuman', 'Jl. Raya Tebel No. 45', 'RT 04 / RW 02', '3 Tahun', 4, 'Pengajuan KUR BRI untuk modal penambahan alat presto', NULL, 'dokumen/perizinan-usaha/sample_sku.pdf', 'sample_sku.pdf', 150000, 'application/pdf', 'Usaha telah beroperasi aktif setiap hari', 'Menunggu Verifikasi', NULL, '2026-10-06 21:32:43', '2026-10-06 21:32:43'),
(2, 'SKU-20261007-6E91', 'Ahmad Fauzi', '3515081234560004', '081333444555', 'Bandeng Presto Tebel Berkah', 'Kuliner & Makanan Minuman', 'Jl. Raya Tebel No. 45', 'RT 04 / RW 02', '3 Tahun', 4, 'Pengajuan KUR BRI untuk modal penambahan alat presto', NULL, 'dokumen/perizinan-usaha/sample_sku.pdf', 'sample_sku.pdf', 150000, 'application/pdf', 'Usaha telah beroperasi aktif setiap hari', 'Menunggu Verifikasi', NULL, '2026-10-06 21:33:45', '2026-10-06 21:33:45'),
(3, 'SKU-20261007-90F4', 'Ahmad Fauzi', '3515081234560004', '081333444555', 'Bandeng Presto Tebel Berkah', 'Kuliner & Makanan Minuman', 'Jl. Raya Tebel No. 45', 'RT 04 / RW 02', '3 Tahun', 4, 'Pengajuan KUR BRI untuk modal penambahan alat presto', NULL, 'dokumen/perizinan-usaha/sample_sku.pdf', 'sample_sku.pdf', 150000, 'application/pdf', 'Usaha telah beroperasi aktif setiap hari', 'Menunggu Verifikasi', NULL, '2026-10-06 21:33:58', '2026-10-06 21:33:58');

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

--
-- Dumping data for table `sessions`
--

INSERT INTO `sessions` (`id`, `user_id`, `ip_address`, `user_agent`, `payload`, `last_activity`) VALUES
('7OJlHAX8pqngk16XPI8FI6wrSbCggMuFXlHk6mWY', 1, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Code/1.148.0 Chrome/150.0.7871.250 Electron/43.8.10 Safari/537.36', 'YTo1OntzOjY6Il90b2tlbiI7czo0MDoiRG5XUHhaaDFvcVJ2YWVPUkpqWEVHMFkzVXhkUVZjMzluRXdSRHRTWSI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6MjE6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMCI7czo1OiJyb3V0ZSI7czo0OiJob21lIjt9czo2OiJfZmxhc2giO2E6Mjp7czozOiJvbGQiO2E6MDp7fXM6MzoibmV3IjthOjA6e319czo1MDoibG9naW5fd2ViXzU5YmEzNmFkZGMyYjJmOTQwMTU4MGYwMTRjN2Y1OGVhNGUzMDk4OWQiO2k6MTtzOjE3OiJwYXNzd29yZF9oYXNoX3dlYiI7czo2NDoiNjkzNWJjOTFhOTgyMWRmMWFjNzY0ODFiOGQ1YmUyNzA3YTc1ZDFlYWMyOWE4MzBhZjI5Yjg3ZTc4YzZlNjA5ZiI7fQ==', 1795765328),
('CrApUsvtoNqxOv6b5KMu4y4Pl31X98RA5LLXTW0I', NULL, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Code/1.148.0 Chrome/150.0.7871.250 Electron/43.8.10 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoibzNLSXIzaFhVNVpya3VtNlRBY0ZvNG8yeDNRNjJaZ0k0ck5hOVBZMiI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6MjE6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMCI7czo1OiJyb3V0ZSI7czo0OiJob21lIjt9czo2OiJfZmxhc2giO2E6Mjp7czozOiJvbGQiO2E6MDp7fXM6MzoibmV3IjthOjA6e319fQ==', 1795742961),
('EdN8hlPW3T686e61exdkusgTUIfzFyZpgVQEpbiB', 1, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/149.0.0.0 Safari/537.36', 'YTo1OntzOjY6Il90b2tlbiI7czo0MDoiUXNsMWJSOVE2eFRHRnhQNGpydERLckFneEtERnRmRjVBWmdsTzNnYyI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6MjE6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMCI7czo1OiJyb3V0ZSI7czo0OiJob21lIjt9czo2OiJfZmxhc2giO2E6Mjp7czozOiJvbGQiO2E6MDp7fXM6MzoibmV3IjthOjA6e319czo1MDoibG9naW5fd2ViXzU5YmEzNmFkZGMyYjJmOTQwMTU4MGYwMTRjN2Y1OGVhNGUzMDk4OWQiO2k6MTtzOjE3OiJwYXNzd29yZF9oYXNoX3dlYiI7czo2NDoiMTIxMDkyZGM5Nzc3MzQ1NzdhZjQ1NWM3MGNlZjZjNmZlMDJjNmI3OTZkYmVkMjk0OTMxMzZjYzRmMWIzYjc2NSI7fQ==', 1795850403),
('F5z8TEOyyOdrhcpqJdMDKZSLgCUJ16VYk1Ind7LV', NULL, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/149.0.0.0 Safari/537.36', 'YToyOntzOjY6Il90b2tlbiI7czo0MDoiZjN2c0tsbThXbmJXSURsTU8yY3BGck1rbGtLeDBFR1dWcEs3SjloOCI7czo2OiJfZmxhc2giO2E6Mjp7czozOiJvbGQiO2E6MDp7fXM6MzoibmV3IjthOjA6e319fQ==', 1795746904),
('H4dmnLzDs9DImJoMxRiiHjNCn7lB7T99Nhp55Wta', NULL, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Code/1.148.0 Chrome/150.0.7871.250 Electron/43.8.10 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiNUpUZU1qNkQ4TXllU0pnRXFXVEZ2YkNVbjJRVWU2RklDT2FuY3k2OSI7czo2OiJfZmxhc2giO2E6Mjp7czozOiJvbGQiO2E6MDp7fXM6MzoibmV3IjthOjA6e319czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6Mzk6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9zdGF0dXMtcGVybW9ob25hbiI7czo1OiJyb3V0ZSI7czoxNjoibGF5YW5hbi50cmFja2luZyI7fX0=', 1795765421),
('KAfEMtjX6RSJ5ODfpY2jOoof93JUHcFX7TD5fGp8', 1, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/149.0.0.0 Safari/537.36', 'YTo1OntzOjY6Il90b2tlbiI7czo0MDoiRHRiS0VXMllUUFBhUFdVWEtiSm5UUDdwQXRRVUxiWDlDc3RpYzY0ZSI7czo2OiJfZmxhc2giO2E6Mjp7czozOiJvbGQiO2E6MDp7fXM6MzoibmV3IjthOjA6e319czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6MjE6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMCI7czo1OiJyb3V0ZSI7czo0OiJob21lIjt9czo1MDoibG9naW5fd2ViXzU5YmEzNmFkZGMyYjJmOTQwMTU4MGYwMTRjN2Y1OGVhNGUzMDk4OWQiO2k6MTtzOjE3OiJwYXNzd29yZF9oYXNoX3dlYiI7czo2NDoiMTIxMDkyZGM5Nzc3MzQ1NzdhZjQ1NWM3MGNlZjZjNmZlMDJjNmI3OTZkYmVkMjk0OTMxMzZjYzRmMWIzYjc2NSI7fQ==', 1795770209);

-- --------------------------------------------------------

--
-- Table structure for table `surat_keterangan_desas`
--

CREATE TABLE `surat_keterangan_desas` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `nomor_registrasi` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `jenis_surat` enum('sktm','skck','surat_nikah') CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `nama_pemohon` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `nik` varchar(20) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `no_hp` varchar(20) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `alamat` text CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `rt_rw` varchar(20) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `keperluan` text CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `detail_data` longtext CHARACTER SET utf8mb4 COLLATE utf8mb4_bin DEFAULT NULL,
  `file_path` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `file_name` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `file_size` bigint(20) UNSIGNED DEFAULT NULL,
  `file_type` varchar(50) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `keterangan` text CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `status` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT 'Menunggu Verifikasi',
  `catatan_petugas` text CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `surat_keterangan_desas`
--

INSERT INTO `surat_keterangan_desas` (`id`, `nomor_registrasi`, `jenis_surat`, `nama_pemohon`, `nik`, `no_hp`, `alamat`, `rt_rw`, `keperluan`, `detail_data`, `file_path`, `file_name`, `file_size`, `file_type`, `keterangan`, `status`, `catatan_petugas`, `created_at`, `updated_at`) VALUES
(1, 'SKTM-20261007-F551', 'sktm', 'Siti Aminah', '3515081234560003', '081987654321', 'Jl. Mawar RT 01 / RW 03', 'RT 01 / RW 03', 'Permohonan Keringanan Biaya Kuliah (KIP-K)', '{\"pekerjaan\": \"Buruh Harian\", \"penghasilan_bulanan\": \"Di bawah Rp 1.000.000\"}', 'dokumen/surat-keterangan/sample_sktm.pdf', 'sample_sktm.pdf', 204800, 'application/pdf', 'Untuk anak pertama kuliah semester 1', 'Menunggu Verifikasi', NULL, '2026-10-06 21:32:43', '2026-10-06 21:32:43'),
(2, 'SKTM-20261007-52D1', 'sktm', 'Siti Aminah', '3515081234560003', '081987654321', 'Jl. Mawar RT 01 / RW 03', 'RT 01 / RW 03', 'Permohonan Keringanan Biaya Kuliah (KIP-K)', '{\"pekerjaan\": \"Buruh Harian\", \"penghasilan_bulanan\": \"Di bawah Rp 1.000.000\"}', 'dokumen/surat-keterangan/sample_sktm.pdf', 'sample_sktm.pdf', 204800, 'application/pdf', 'Untuk anak pertama kuliah semester 1', 'Menunggu Verifikasi', NULL, '2026-10-06 21:33:45', '2026-10-06 21:33:45'),
(3, 'SKTM-20261007-78BE', 'sktm', 'Siti Aminah', '3515081234560003', '081987654321', 'Jl. Mawar RT 01 / RW 03', 'RT 01 / RW 03', 'Permohonan Keringanan Biaya Kuliah (KIP-K)', '{\"pekerjaan\": \"Buruh Harian\", \"penghasilan_bulanan\": \"Di bawah Rp 1.000.000\"}', 'dokumen/surat-keterangan/sample_sktm.pdf', 'sample_sktm.pdf', 204800, 'application/pdf', 'Untuk anak pertama kuliah semester 1', 'Selesai', NULL, '2026-10-06 21:33:58', '2026-11-24 19:40:18');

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
(1, 'Admin Desa', 'admin@tebel.id', NULL, '$2y$12$zMXeaseFaLWZ2GYcZ1pUqe5q.oFYt5L/SZsMag13Wz5SLpkVThVCm', NULL, '2026-10-14 02:06:05', '2026-10-14 02:06:05');

--
-- Indexes for dumped tables
--

--
-- Indexes for table `administrasi_kependudukans`
--
ALTER TABLE `administrasi_kependudukans`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `administrasi_kependudukans_nomor_registrasi_unique` (`nomor_registrasi`);

--
-- Indexes for table `agendas`
--
ALTER TABLE `agendas`
  ADD PRIMARY KEY (`id`),
  ADD KEY `agendas_tanggal_mulai_index` (`tanggal_mulai`);

--
-- Indexes for table `beritas`
--
ALTER TABLE `beritas`
  ADD PRIMARY KEY (`id`);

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
-- Indexes for table `direktoris`
--
ALTER TABLE `direktoris`
  ADD PRIMARY KEY (`id`),
  ADD KEY `direktoris_kategori_index` (`kategori`);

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
-- Indexes for table `pengaduans`
--
ALTER TABLE `pengaduans`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `pengaduans_kode_unique` (`kode`),
  ADD KEY `pengaduans_status_index` (`status`);

--
-- Indexes for table `perangkat_desas`
--
ALTER TABLE `perangkat_desas`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `perizinan_usahas`
--
ALTER TABLE `perizinan_usahas`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `perizinan_usahas_nomor_registrasi_unique` (`nomor_registrasi`);

--
-- Indexes for table `sessions`
--
ALTER TABLE `sessions`
  ADD PRIMARY KEY (`id`),
  ADD KEY `sessions_user_id_index` (`user_id`),
  ADD KEY `sessions_last_activity_index` (`last_activity`);

--
-- Indexes for table `surat_keterangan_desas`
--
ALTER TABLE `surat_keterangan_desas`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `surat_keterangan_desas_nomor_registrasi_unique` (`nomor_registrasi`);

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
-- AUTO_INCREMENT for table `administrasi_kependudukans`
--
ALTER TABLE `administrasi_kependudukans`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=4;

--
-- AUTO_INCREMENT for table `agendas`
--
ALTER TABLE `agendas`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `beritas`
--
ALTER TABLE `beritas`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=4;

--
-- AUTO_INCREMENT for table `direktoris`
--
ALTER TABLE `direktoris`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT;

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
  MODIFY `id` int(10) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=12;

--
-- AUTO_INCREMENT for table `pengaduans`
--
ALTER TABLE `pengaduans`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `perangkat_desas`
--
ALTER TABLE `perangkat_desas`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=11;

--
-- AUTO_INCREMENT for table `perizinan_usahas`
--
ALTER TABLE `perizinan_usahas`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=4;

--
-- AUTO_INCREMENT for table `surat_keterangan_desas`
--
ALTER TABLE `surat_keterangan_desas`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=4;

--
-- AUTO_INCREMENT for table `users`
--
ALTER TABLE `users`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=2;
COMMIT;

/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
