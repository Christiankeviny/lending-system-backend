-- phpMyAdmin SQL Dump
-- version 5.2.1
-- https://www.phpmyadmin.net/
--
-- Host: 127.0.0.1
-- Generation Time: Jun 13, 2026 at 06:54 AM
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
-- Database: `sistem_peminjaman_db`
--

DELIMITER $$
--
-- Procedures
--
CREATE DEFINER=`root`@`localhost` PROCEDURE `CleanupExpiredRequests` ()   BEGIN
    UPDATE transaksi 
    SET status_peminjaman = 'dikembalikan',
        notes_checkin = 'Otomatis ditolak: Tidak datang dalam waktu 15 menit',
        waktu_pengembalian_sebenarnya = NOW()
    WHERE status_peminjaman = 'pending' 
      AND waktu_pengembalian_dijanjikan <= NOW();
      
    SELECT ROW_COUNT() as rejected_count;
END$$

DELIMITER ;

-- --------------------------------------------------------

--
-- Table structure for table `admin_users`
--

CREATE TABLE `admin_users` (
  `admin_id` int(11) NOT NULL,
  `username` varchar(100) NOT NULL,
  `password_hash` varchar(255) NOT NULL,
  `nama_lengkap` varchar(255) DEFAULT NULL,
  `role` varchar(50) DEFAULT 'admin',
  `created_at` timestamp NOT NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `admin_users`
--

INSERT INTO `admin_users` (`admin_id`, `username`, `password_hash`, `nama_lengkap`, `role`, `created_at`) VALUES
(1, 'admin', '$2b$10$AIwKa3UeP9Ki5sKi4pQ4t.pwggYWl47k48LgscPYqAyG4IVsTsTiu', 'Administrator', 'admin', '2025-07-14 10:21:56'),
(2, 'admin2', '$2b$10$AIwKa3UeP9Ki5sKi4pQ4t.pwggYWl47k48LgscPYqAyG4IVsTsTiu', 'Admin Lab Komputer', 'admin', '2025-07-14 10:21:56'),
(3, 'admin3', '$2b$10$AIwKa3UeP9Ki5sKi4pQ4t.pwggYWl47k48LgscPYqAyG4IVsTsTiu', 'Admin Lab Elektronika', 'admin', '2025-07-14 10:21:56');

-- --------------------------------------------------------

--
-- Table structure for table `dosen`
--

CREATE TABLE `dosen` (
  `nip` varchar(50) NOT NULL,
  `nama_dosen` varchar(255) NOT NULL,
  `prodi` varchar(100) DEFAULT NULL,
  `created_at` timestamp NOT NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `dosen`
--

INSERT INTO `dosen` (`nip`, `nama_dosen`, `prodi`, `created_at`) VALUES
('197001011234567890', 'Dr. Ahmad Santoso, S.T., M.T.', 'TL22A', '2025-07-14 09:30:00'),
('197502151234567891', 'Prof. Dr. Siti Nurhaliza, S.T., M.Eng.', 'TL22B', '2025-07-14 09:30:00'),
('197612031234567896', 'Prof. Dr. Agus Setiawan, S.T., Ph.D.', 'TL23C', '2025-07-14 09:30:00'),
('197711171234567900', 'Prof. Dr. Gunawan Santoso, S.T., Ph.D.', 'TL24C', '2025-07-14 09:30:00'),
('197808121234567894', 'Dr. Hendro Wicaksono, S.T., M.Sc.', 'TL23A', '2025-07-14 09:30:00'),
('197903251234567898', 'Dr. Eko Prasetyo, S.T., M.Eng.', 'TL24A', '2025-07-14 09:30:00'),
('198003201234567892', 'Dr. Budi Prasetyo, S.T., M.T.', 'TL22C', '2025-07-14 09:30:00'),
('198105051234567893', 'Dra. Maya Sari, M.T.', 'TL22D', '2025-07-14 09:30:00'),
('198206061234567899', 'Dra. Fitri Handayani, M.T.', 'TL24B', '2025-07-14 09:30:00'),
('198210221234567895', 'Ir. Rina Kartika, M.T.', 'TL23B', '2025-07-14 09:30:00'),
('198312281234567901', 'Dr. Hani Susanti, S.T., M.T.', 'TL24D', '2025-07-14 09:30:00'),
('198401141234567897', 'Dr. Dewi Lestari, S.T., M.T.', 'TL23D', '2025-07-14 09:30:00'),
('198507091234567902', 'Ir. Indra Wijaya, M.T.', 'TL22A', '2025-07-14 09:30:00'),
('198609201234567893', 'Dr. Joko Santoso, S.T., M.Sc.', 'TL22B', '2025-07-14 09:30:00'),
('198711011234567904', 'Dra. Kartini Sari, M.T.', 'TL22C', '2025-07-14 09:30:00'),
('198812121234567905', 'Dr. Lestari Budiman, S.T., M.Eng.', 'TL22D', '2025-07-14 09:30:00'),
('198913231234567906', 'Ir. Muhammad Rahman, M.T.', 'TL23A', '2025-07-14 09:30:00'),
('199015041234567907', 'Dr. Nina Kurnia, S.T., M.Sc.', 'TL23B', '2025-07-14 09:30:00'),
('199116151234567908', 'Dra. Olivia Putri, M.T.', 'TL23C', '2025-07-14 09:30:00'),
('199217261234567909', 'Dr. Putra Mahendra, S.T., M.Eng.', 'TL23D', '2025-07-14 09:30:00'),
('Dosen123', 'Dosen BM 2A', 'BM2A', '2025-10-14 09:08:28');

-- --------------------------------------------------------

--
-- Table structure for table `inventory`
--

CREATE TABLE `inventory` (
  `id_barang` int(11) NOT NULL,
  `barcode` varchar(255) NOT NULL,
  `tipe_nama_barang` varchar(100) NOT NULL,
  `brand` varchar(100) DEFAULT NULL,
  `model` varchar(100) DEFAULT NULL,
  `serial_number` varchar(100) DEFAULT NULL,
  `deskripsi` text DEFAULT NULL,
  `status` enum('tersedia','dipinjam','diperbaiki','rusak','hilang') NOT NULL DEFAULT 'tersedia',
  `tanggal_pembelian` date DEFAULT NULL,
  `letak_barang` varchar(255) DEFAULT NULL,
  `foto` longblob DEFAULT NULL,
  `created_at` timestamp NOT NULL DEFAULT current_timestamp(),
  `updated_at` timestamp NOT NULL DEFAULT current_timestamp() ON UPDATE current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `inventory`
--

INSERT INTO `inventory` (`id_barang`, `barcode`, `tipe_nama_barang`, `brand`, `model`, `serial_number`, `deskripsi`, `status`, `tanggal_pembelian`, `letak_barang`, `foto`, `created_at`, `updated_at`) VALUES
(1, 'LAPTOP001', 'Laptop', 'ASUS', 'VivoBook X441', 'SN-LAP-001', 'Laptop standar untuk praktikum', 'tersedia', '2023-01-15', 'Lab Komputer 1', NULL, '2025-07-14 10:05:00', '2026-06-12 16:40:12'),
(2, 'LAPTOP002', 'Laptop', 'Lenovo', 'ThinkPad E14', 'SN-LAP-002', 'Laptop untuk tugas berat', 'dipinjam', '2023-01-15', 'Lab Komputer 1', NULL, '2025-07-14 10:05:00', '2025-09-20 10:30:00'),
(3, 'LAPTOP003', 'Laptop', 'Dell', 'Inspiron 15 3000', 'SN-LAP-003', 'Laptop dengan layar besar', 'tersedia', '2023-02-20', 'Lab Komputer 2', NULL, '2025-07-14 10:05:00', '2026-06-12 19:05:52'),
(4, 'PROJ001', 'Projector', 'Epson', 'EB-X41', 'SN-PROJ-001', 'Proyektor standar ruang kelas', 'dipinjam', '2022-11-10', 'Lab Multimedia', NULL, '2025-07-14 10:05:00', '2025-09-20 15:30:00'),
(5, 'PROJ002', 'Projector', 'BenQ', 'MS524', 'SN-PROJ-002', 'Proyektor portabel', 'tersedia', '2022-11-10', 'Lab Multimedia', NULL, '2025-07-14 10:05:00', '2026-06-12 19:06:36'),
(6, 'PROJ003', 'Projector', 'ViewSonic', 'PA503W', 'SN-PROJ-003', 'Proyektor dengan brightness tinggi', 'tersedia', '2023-03-05', 'Ruang Aula', NULL, '2025-07-14 10:05:00', '2025-07-14 10:05:00'),
(7, 'CAM001', 'Camera', 'Canon', 'EOS 1300D', 'SN-CAM-001', 'Kamera DSLR untuk pemula', 'dipinjam', '2022-09-01', 'Studio Foto', NULL, '2025-07-14 10:05:00', '2025-10-18 15:31:49'),
(8, 'CAM002', 'Camera', 'Nikon', 'D3500', 'SN-CAM-002', 'Kamera DSLR ringan', 'dipinjam', '2022-09-01', 'Studio Foto', NULL, '2025-07-14 10:05:00', '2025-10-18 14:37:15'),
(9, 'CAM003', 'Camera', 'Sony', 'Alpha A6000', 'SN-CAM-003', 'Kamera mirrorless', 'dipinjam', '2023-05-12', 'Studio Foto', NULL, '2025-07-14 10:05:00', '2025-10-16 15:43:57'),
(10, 'MIC001', 'Microphone', 'Audio-Technica', 'ATR2100x', 'SN-MIC-001', 'Mikrofon USB/XLR', 'dipinjam', '2022-08-20', 'Studio Audio', NULL, '2025-07-14 10:05:00', '2025-09-27 15:50:54'),
(11, 'MIC002', 'Microphone', 'Shure', 'SM58', 'SN-MIC-002', 'Mikrofon vokal legendaris', 'dipinjam', '2022-08-20', 'Studio Audio', NULL, '2025-07-14 10:05:00', '2025-10-18 14:13:29'),
(12, 'MIC003', 'Microphone', 'Rode', 'PodMic', 'SN-MIC-003', 'Mikrofon broadcast', 'dipinjam', '2023-04-18', 'Studio Audio', NULL, '2025-07-14 10:05:00', '2025-10-10 13:54:02'),
(13, 'SPEAK001', 'Speaker', 'JBL', 'Flip 5', 'SN-SPEAK-001', 'Speaker Bluetooth portabel', 'dipinjam', '2022-10-05', 'Lab Audio', NULL, '2025-07-14 10:05:00', '2025-10-10 14:38:25'),
(14, 'SPEAK002', 'Speaker', 'Sony', 'SRS-XB43', 'SN-SPEAK-002', 'Speaker dengan bass kuat', 'dipinjam', '2022-10-05', 'Lab Audio', NULL, '2025-07-14 10:05:00', '2025-10-18 14:09:00'),
(15, 'SPEAK003', 'Speaker', 'Bose', 'SoundLink Mini', 'SN-SPEAK-003', 'Speaker dengan suara jernih', 'dipinjam', '2023-06-22', 'Lab Audio', NULL, '2025-07-14 10:05:00', '2025-09-25 20:09:55'),
(16, 'TAB001', 'Tablet', 'Samsung', 'Galaxy Tab A7', 'SN-TAB-001', 'Tablet Android 10 inch', 'tersedia', '2022-12-01', 'Lab Mobile', NULL, '2025-07-14 10:05:00', '2025-07-14 10:05:00'),
(17, 'TAB002', 'Tablet', 'iPad', 'Air 4th Gen', 'SN-TAB-002', 'Tablet Apple', 'dipinjam', '2022-12-01', 'Lab Mobile', NULL, '2025-07-14 10:05:00', '2025-10-10 14:08:37'),
(18, 'TAB003', 'Tablet', 'Lenovo', 'Tab M10', 'SN-TAB-003', 'Tablet keluarga', 'tersedia', '2023-07-30', 'Lab Mobile', NULL, '2025-07-14 10:05:00', '2025-07-14 10:05:00'),
(19, 'DRONE001', 'Drone', 'DJI', 'Mini 2', 'SN-DRONE-001', 'Drone untuk pemula', 'dipinjam', '2023-02-14', 'Lab Robotika', NULL, '2025-07-14 10:05:00', '2025-10-18 13:53:37'),
(20, 'DRONE002', 'Drone', 'DJI', 'Air 2S', 'SN-DRONE-002', 'Drone dengan sensor 1 inch', 'dipinjam', '2023-08-11', 'Lab Robotika', NULL, '2025-07-14 10:05:00', '2025-10-17 09:41:09'),
(21, 'MULTIM001', 'Multimeter', 'Fluke', '87V', 'SN-MULTIM-001', 'Multimeter industri', 'dipinjam', '2022-07-01', 'Lab Elektronika', NULL, '2025-07-14 10:05:00', '2025-10-17 05:45:55'),
(22, 'MULTIM002', 'Multimeter', 'Keysight', '34461A', 'SN-MULTIM-002', 'Multimeter presisi', 'dipinjam', '2022-07-01', 'Lab Elektronika', NULL, '2025-07-14 10:05:00', '2025-09-27 16:14:40'),
(23, 'MULTIM003', 'Multimeter', 'Rigol', 'DM3068', 'SN-MULTIM-003', 'Multimeter digital', 'tersedia', '2023-09-05', 'Lab Elektronika', NULL, '2025-07-14 10:05:00', '2026-06-12 19:00:39'),
(24, 'OSC001', 'Oscilloscope', 'Tektronix', 'TBS1052B', 'SN-OSC-001', 'Osiloskop digital', 'tersedia', '2022-06-15', 'Lab Elektronika', NULL, '2025-07-14 10:05:00', '2026-06-12 19:00:34'),
(25, 'OSC002', 'Oscilloscope', 'Rigol', 'DS1054Z', 'SN-OSC-002', 'Osiloskop 4 channel', 'dipinjam', '2022-06-15', 'Lab Elektronika', NULL, '2025-07-14 10:05:00', '2025-10-18 14:18:58'),
(26, 'PSU001', 'Power Supply', 'Keysight', 'E3631A', 'SN-PSU-001', 'Power supply DC', 'tersedia', '2022-07-20', 'Lab Elektronika', NULL, '2025-07-14 10:05:00', '2026-06-12 19:00:29'),
(27, 'PSU002', 'Power Supply', 'Rigol', 'DP832', 'SN-PSU-002', 'Power supply programmable', 'tersedia', '2023-10-10', 'Lab Elektronika', NULL, '2025-07-14 10:05:00', '2026-06-12 19:06:44'),
(28, 'GENSET001', 'Generator Set', 'Honda', 'EU22i', 'SN-GENSET-001', 'Genset portabel', 'dipinjam', '2022-05-30', 'Workshop', NULL, '2025-07-14 10:05:00', '2025-10-18 13:59:33'),
(29, 'DRILL001', 'Drill', 'Makita', 'DDF484', 'SN-DRILL-001', 'Bor listrik', 'dipinjam', '2022-05-30', 'Workshop', NULL, '2025-07-14 10:05:00', '2025-10-10 13:50:06'),
(30, 'SOLDER001', 'Soldering Station', 'Weller', 'WE1010', 'SN-SOLDER-001', 'Stasiun solder', 'tersedia', '2022-07-01', 'Lab Elektronika', NULL, '2025-07-14 10:05:00', '2025-07-14 10:05:00'),
(34, 'BARCODE-002', 'Camera', 'Sony', 'V8 Ultra', 'SN-SPEAK-004', 'camera baru nih', 'dipinjam', '2025-09-26', 'Audio Visual', NULL, '2025-09-26 15:29:25', '2025-10-18 15:36:51'),
(35, '8993137741330123', 'barang testes', 'brand tes', 'model tes', 'serial number tes', 'deskripsi tes', 'hilang', '2025-10-15', 'laboratorium tes', NULL, '2025-10-13 10:14:51', '2026-06-12 15:12:34'),
(36, 'TEST123123123', 'Test Item', 'Test Brand', 'Test Model', 'serial number tes 2', 'deskripsi tes 2', 'diperbaiki', '2025-10-15', 'letak barang tes', NULL, '2025-10-13 12:02:41', '2026-06-12 15:02:46'),
(37, '780123', 'Updated Item Name Test', 'asus', 'snapdragon', 'asus100', 'handphone baru', 'rusak', '2025-10-14', 'lab 1', NULL, '2025-10-14 14:41:08', '2026-06-12 15:02:07'),
(38, 'hpx123', 'handphone xiaomi', 'xiaomi', 'poco', 'hpxpc123', 'hp xiaomi baru', 'rusak', '2025-10-14', 'Lab Komputer 3', NULL, '2025-10-14 14:49:52', '2026-06-12 15:02:29'),
(39, 'TEST12334', 'Test Item3', 'Test Brand3', 'Test Model3', 'serial number tes 3', '123testes', 'diperbaiki', '2025-10-14', 'Lab Komputer 3', NULL, '2025-10-14 15:02:47', '2026-06-12 15:02:40');

-- --------------------------------------------------------

--
-- Table structure for table `jadwal`
--

CREATE TABLE `jadwal` (
  `id_jadwal` int(11) NOT NULL,
  `id_kelas` int(11) NOT NULL,
  `nip` varchar(50) NOT NULL,
  `nama_prodi` varchar(20) NOT NULL,
  `id_ruangan` int(11) NOT NULL,
  `hari_dalam_seminggu` enum('Senin','Selasa','Rabu','Kamis','Jumat','Sabtu','Minggu') NOT NULL,
  `waktu_mulai` time NOT NULL,
  `waktu_berakhir` time NOT NULL,
  `semester` varchar(50) DEFAULT NULL,
  `tahun_angkatan` varchar(9) DEFAULT NULL,
  `notes` text DEFAULT NULL,
  `created_at` timestamp NOT NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `jadwal`
--

INSERT INTO `jadwal` (`id_jadwal`, `id_kelas`, `nip`, `nama_prodi`, `id_ruangan`, `hari_dalam_seminggu`, `waktu_mulai`, `waktu_berakhir`, `semester`, `tahun_angkatan`, `notes`, `created_at`) VALUES
(2, 2, '197502151234567891', 'TL22B', 2, 'Senin', '10:45:00', '12:15:00', 'Ganjil 2024/2025', '2022/2023', 'Teori Sistem Tenaga Listrik', '2025-07-14 09:40:00'),
(3, 3, '198003201234567892', 'TL22C', 3, 'Senin', '13:00:00', '15:30:00', 'Ganjil 2024/2025', '2022/2023', 'Praktikum Mesin Listrik', '2025-07-14 09:40:00'),
(4, 4, '198105051234567893', 'TL22D', 4, 'Senin', '15:45:00', '17:15:00', 'Ganjil 2024/2025', '2022/2023', 'Teori Kendali Industri', '2025-07-14 09:40:00'),
(5, 5, '197808121234567894', 'TL23A', 5, 'Selasa', '08:00:00', '10:30:00', 'Ganjil 2024/2025', '2023/2024', 'Praktikum Elektronika Daya', '2025-07-14 09:40:00'),
(6, 6, '198210221234567895', 'TL23B', 6, 'Selasa', '10:45:00', '12:15:00', 'Ganjil 2024/2025', '2023/2024', 'Teori Sistem Embedded', '2025-07-14 09:40:00'),
(7, 7, '197612031234567896', 'TL23C', 7, 'Selasa', '13:00:00', '15:30:00', 'Ganjil 2024/2025', '2023/2024', 'Praktikum Robotika', '2025-07-14 09:40:00'),
(8, 8, '198401141234567897', 'TL23D', 8, 'Selasa', '15:45:00', '17:15:00', 'Ganjil 2024/2025', '2023/2024', 'Teori Sistem Kontrol', '2025-07-14 09:40:00'),
(9, 9, '197903251234567898', 'TL24A', 9, 'Rabu', '08:00:00', '10:30:00', 'Ganjil 2024/2025', '2024/2025', 'Praktikum Mikrokontroler', '2025-07-14 09:40:00'),
(10, 10, '198206061234567899', 'TL24B', 10, 'Rabu', '10:45:00', '12:15:00', 'Ganjil 2024/2025', '2024/2025', 'Teori Telekomunikasi', '2025-07-14 09:40:00'),
(11, 11, '197711171234567900', 'TL24C', 11, 'Rabu', '13:00:00', '14:30:00', 'Ganjil 2024/2025', '2024/2025', 'Praktikum Teknik Antena', '2025-07-14 09:40:00'),
(12, 12, '198312281234567901', 'TL24D', 12, 'Rabu', '14:45:00', '17:15:00', 'Ganjil 2024/2025', '2024/2025', 'Teori Sistem Digital', '2025-07-14 09:40:00'),
(14, 14, '198609201234567893', 'TL22B', 14, 'Kamis', '10:45:00', '12:15:00', 'Ganjil 2024/2025', '2022/2023', 'Teori Tenaga Terbarukan', '2025-07-14 09:40:00'),
(15, 15, '198711011234567904', 'TL22C', 15, 'Kamis', '13:00:00', '14:30:00', 'Ganjil 2024/2025', '2022/2023', 'Praktikum Teknik Proteksi', '2025-07-14 09:40:00'),
(16, 16, '198812121234567905', 'TL22D', 16, 'Kamis', '14:45:00', '17:15:00', 'Ganjil 2024/2025', '2022/2023', 'Teori Sistem SCADA', '2025-07-14 09:40:00'),
(17, 17, '198913231234567906', 'TL23A', 17, 'Jumat', '08:00:00', '10:30:00', 'Ganjil 2024/2025', '2023/2024', 'Praktikum Teknik PLC', '2025-07-14 09:40:00'),
(18, 18, '199015041234567907', 'TL23B', 18, 'Jumat', '10:45:00', '12:15:00', 'Ganjil 2024/2025', '2023/2024', 'Teori Sistem Otomasi', '2025-07-14 09:40:00'),
(19, 19, '199116151234567908', 'TL23C', 19, 'Jumat', '13:00:00', '15:30:00', 'Ganjil 2024/2025', '2023/2024', 'Praktikum Instrumentasi', '2025-07-14 09:40:00'),
(20, 20, '199217261234567909', 'TL23D', 20, 'Jumat', '15:45:00', '17:15:00', 'Ganjil 2024/2025', '2023/2024', 'Teori Komunikasi Data', '2025-07-14 09:40:00'),
(47, 16, '198003201234567892', 'BM2A', 12, 'Senin', '08:00:00', '10:30:00', 'Genap 2024/2025', '2022/2023', 'Jadwal Broadband Multimedia 2A - Sistem SCADA', '2025-10-14 12:08:44'),
(48, 20, 'Dosen123', 'BM2A', 9, 'Senin', '10:45:00', '12:15:00', 'Genap 2024/2025', '2022/2023', 'Jadwal Broadband Multimedia 2A - Sistem Komunikasi Data', '2025-10-14 12:08:44'),
(49, 4, '198312281234567901', 'BM2B', 3, 'Selasa', '08:00:00', '10:30:00', 'Genap 2024/2025', '2022/2023', 'Jadwal Broadband Multimedia 2B - Kendali Industri', '2025-10-14 12:08:44'),
(50, 11, 'Dosen123', 'BM2B', 13, 'Selasa', '10:45:00', '12:15:00', 'Genap 2024/2025', '2022/2023', 'Jadwal Broadband Multimedia 2B - Teknik Antena', '2025-10-14 12:08:44'),
(51, 9, '197711171234567900', 'BM2B', 1, 'Rabu', '08:00:00', '10:30:00', 'Genap 2024/2025', '2022/2023', 'Jadwal Broadband Multimedia 2B - Pemrograman Mikrokontroler', '2025-10-14 12:08:44'),
(52, 10, '197502151234567891', 'BM4A', 1, 'Rabu', '10:45:00', '12:15:00', 'Genap 2024/2025', '2024/2025', 'Jadwal Broadband Multimedia 4A - Sistem Telekomunikasi', '2025-10-14 12:08:44'),
(53, 1, '198206061234567899', 'BM4A', 1, 'Kamis', '08:00:00', '10:30:00', 'Genap 2024/2025', '2024/2025', 'Jadwal Broadband Multimedia 4A - Elektronika Dasar', '2025-10-14 12:08:44'),
(54, 2, '198913231234567906', 'BM4B', 1, 'Kamis', '10:45:00', '12:15:00', 'Genap 2024/2025', '2024/2025', 'Jadwal Broadband Multimedia 4B - Sistem Tenaga Listrik', '2025-10-14 12:08:44'),
(55, 4, '198312281234567901', 'BM4B', 1, 'Jumat', '08:00:00', '10:30:00', 'Genap 2024/2025', '2024/2025', 'Jadwal Broadband Multimedia 4B - Kendali Industri', '2025-10-14 12:08:44'),
(56, 11, '197502151234567891', 'BM6A', 6, 'Jumat', '10:45:00', '12:15:00', 'Genap 2024/2025', '2022/2023', 'Jadwal Broadband Multimedia 6A - Teknik Antena', '2025-10-14 12:08:44'),
(57, 10, '197711171234567900', 'BM6A', 1, 'Senin', '08:00:00', '10:30:00', 'Genap 2024/2025', '2022/2023', 'Jadwal Broadband Multimedia 6A - Sistem Telekomunikasi', '2025-10-14 12:08:44'),
(58, 16, '198401141234567897', 'BM6B', 9, 'Senin', '10:45:00', '12:15:00', 'Genap 2024/2025', '2022/2023', 'Jadwal Broadband Multimedia 6B - Sistem SCADA', '2025-10-14 12:08:44'),
(59, 6, '197502151234567891', 'BM6B', 16, 'Selasa', '08:00:00', '10:30:00', 'Genap 2024/2025', '2022/2023', 'Jadwal Broadband Multimedia 6B - Sistem Embedded', '2025-10-14 12:08:44'),
(60, 17, '199217261234567909', 'BM8A', 1, 'Selasa', '10:45:00', '12:15:00', 'Genap 2024/2025', '2020/2021', 'Jadwal Broadband Multimedia 8A - Teknik PLC', '2025-10-14 12:08:44'),
(61, 3, '199015041234567907', 'BM8A', 9, 'Rabu', '08:00:00', '10:30:00', 'Genap 2024/2025', '2020/2021', 'Jadwal Broadband Multimedia 8A - Mesin Listrik', '2025-10-14 12:08:44'),
(62, 6, '198003201234567892', 'BM8B', 9, 'Rabu', '10:45:00', '12:15:00', 'Genap 2024/2025', '2020/2021', 'Jadwal Broadband Multimedia 8B - Sistem Embedded', '2025-10-14 12:08:44'),
(63, 3, '198812121234567905', 'BM8B', 5, 'Kamis', '08:00:00', '10:30:00', 'Genap 2024/2025', '2020/2021', 'Jadwal Broadband Multimedia 8B - Mesin Listrik', '2025-10-14 12:08:44'),
(64, 1, '197001011234567890', 'TL22A', 1, 'Senin', '08:00:00', '10:30:00', 'Ganjil 2024/2025', '2022/2023', 'Praktikum Elektronika Dasar', '2025-10-15 11:07:57'),
(65, 2, '197502151234567891', 'TL22A', 2, 'Selasa', '10:45:00', '12:15:00', 'Ganjil 2024/2025', '2022/2023', 'Teori Sistem Tenaga Listrik', '2025-10-15 11:07:57'),
(66, 3, '198003201234567892', 'TL22A', 3, 'Rabu', '13:00:00', '15:30:00', 'Ganjil 2024/2025', '2022/2023', 'Praktikum Mesin Listrik', '2025-10-15 11:07:57'),
(67, 4, '198105051234567893', 'TL22A', 4, 'Kamis', '15:45:00', '17:15:00', 'Ganjil 2024/2025', '2022/2023', 'Teori Kendali Industri', '2025-10-15 11:07:57'),
(68, 5, '197808121234567894', 'TOLI1A', 5, 'Senin', '08:00:00', '10:30:00', 'Ganjil 2024/2025', '2021/2022', 'Praktikum Elektronika Daya', '2025-10-15 11:07:57'),
(74, 7, '197612031234567896', 'TL22B', 7, 'Rabu', '13:00:00', '15:30:00', 'Ganjil 2024/2025', '2022/2023', 'Praktikum Robotika', '2025-10-15 11:08:18'),
(75, 8, '198401141234567897', 'TL22B', 8, 'Kamis', '15:45:00', '17:15:00', 'Ganjil 2024/2025', '2022/2023', 'Teori Sistem Kontrol', '2025-10-15 11:08:18'),
(78, 9, '198507091234567902', 'TL22C', 9, 'Senin', '08:00:00', '10:30:00', 'Ganjil 2024/2025', '2022/2023', 'Praktikum Mikrokontroler', '2025-10-15 11:08:18'),
(79, 10, '198609201234567893', 'TL22C', 10, 'Selasa', '10:45:00', '12:15:00', 'Ganjil 2024/2025', '2022/2023', 'Teori Telekomunikasi', '2025-10-15 11:08:18'),
(80, 11, '198711011234567904', 'TL22C', 11, 'Rabu', '13:00:00', '14:30:00', 'Ganjil 2024/2025', '2022/2023', 'Praktikum Teknik Antena', '2025-10-15 11:08:18'),
(81, 12, '198812121234567905', 'TL22C', 12, 'Kamis', '14:45:00', '17:15:00', 'Ganjil 2024/2025', '2022/2023', 'Teori Sistem Digital', '2025-10-15 11:08:18'),
(82, 13, '198913231234567906', 'TL22D', 13, 'Senin', '08:00:00', '10:30:00', 'Ganjil 2024/2025', '2022/2023', 'Praktikum Mikroprosesor', '2025-10-15 11:08:18'),
(83, 14, '199015041234567907', 'TL22D', 14, 'Selasa', '10:45:00', '12:15:00', 'Ganjil 2024/2025', '2022/2023', 'Teori Tenaga Terbarukan', '2025-10-15 11:08:18'),
(84, 15, '199116151234567908', 'TL22D', 15, 'Rabu', '13:00:00', '14:30:00', 'Ganjil 2024/2025', '2022/2023', 'Praktikum Teknik Proteksi', '2025-10-15 11:08:18'),
(86, 17, '197903251234567898', 'TL23A', 17, 'Senin', '08:00:00', '10:30:00', 'Ganjil 2024/2025', '2023/2024', 'Praktikum Teknik PLC', '2025-10-15 11:08:18'),
(87, 18, '198206061234567899', 'TL23A', 18, 'Selasa', '10:45:00', '12:15:00', 'Ganjil 2024/2025', '2023/2024', 'Teori Sistem Otomasi', '2025-10-15 11:08:18'),
(88, 19, '199116151234567908', 'TL23A', 19, 'Rabu', '13:00:00', '15:30:00', 'Ganjil 2024/2025', '2023/2024', 'Praktikum Instrumentasi', '2025-10-15 11:08:18'),
(89, 20, '199217261234567909', 'TL23A', 20, 'Kamis', '15:45:00', '17:15:00', 'Ganjil 2024/2025', '2023/2024', 'Teori Komunikasi Data', '2025-10-15 11:08:18'),
(102, 16, '199217261234567909', 'TL24A', 16, 'Kamis', '14:45:00', '17:15:00', 'Ganjil 2024/2025', '2024/2025', 'Teori Sistem SCADA', '2025-10-15 11:08:18'),
(115, 1, '197001011234567890', 'TL22A', 13, 'Sabtu', '08:00:00', '17:30:00', 'Ganjil 2024/2025', '2022/2023', 'Testing Sabtu', '2026-06-12 17:18:46'),
(116, 1, '197001011234567890', 'TL22A', 13, 'Minggu', '08:00:00', '17:30:00', 'Ganjil 2024/2025', '2022/2023', 'Testing Minggu', '2026-06-12 17:18:46');

-- --------------------------------------------------------

--
-- Table structure for table `kelas`
--

CREATE TABLE `kelas` (
  `id_kelas` int(11) NOT NULL,
  `kode_kelas` varchar(20) DEFAULT NULL,
  `nama_kelas` varchar(100) NOT NULL,
  `sks` tinyint(3) UNSIGNED DEFAULT NULL,
  `created_at` timestamp NOT NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `kelas`
--

INSERT INTO `kelas` (`id_kelas`, `kode_kelas`, `nama_kelas`, `sks`, `created_at`) VALUES
(1, 'ELK001', 'Elektronika Dasar', 3, '2025-07-14 09:35:00'),
(2, 'ELK002', 'Sistem Tenaga Listrik', 3, '2025-07-14 09:35:00'),
(3, 'ELK003', 'Mesin Listrik', 3, '2025-07-14 09:35:00'),
(4, 'ELK004', 'Kendali Industri', 3, '2025-07-14 09:35:00'),
(5, 'ELK005', 'Elektronika Daya', 3, '2025-07-14 09:35:00'),
(6, 'ELK006', 'Sistem Embedded', 3, '2025-07-14 09:35:00'),
(7, 'ELK007', 'Robotika', 3, '2025-07-14 09:35:00'),
(8, 'ELK008', 'Sistem Kontrol', 3, '2025-07-14 09:35:00'),
(9, 'ELK009', 'Pemrograman Mikrokontroler', 3, '2025-07-14 09:35:00'),
(10, 'ELK010', 'Sistem Telekomunikasi', 3, '2025-07-14 09:35:00'),
(11, 'ELK011', 'Teknik Antena', 2, '2025-07-14 09:35:00'),
(12, 'ELK012', 'Sistem Digital', 3, '2025-07-14 09:35:00'),
(13, 'ELK013', 'Mikroprosesor', 3, '2025-07-14 09:35:00'),
(14, 'ELK014', 'Sistem Tenaga Terbarukan', 3, '2025-07-14 09:35:00'),
(15, 'ELK015', 'Teknik Proteksi', 2, '2025-07-14 09:35:00'),
(16, 'ELK016', 'Sistem SCADA', 3, '2025-07-14 09:35:00'),
(17, 'ELK017', 'Teknik PLC', 3, '2025-07-14 09:35:00'),
(18, 'ELK018', 'Sistem Otomasi', 3, '2025-07-14 09:35:00'),
(19, 'ELK019', 'Teknik Instrumentasi', 3, '2025-07-14 09:35:00'),
(20, 'ELK020', 'Sistem Komunikasi Data', 3, '2025-07-14 09:35:00');

-- --------------------------------------------------------

--
-- Table structure for table `mahasiswa`
--

CREATE TABLE `mahasiswa` (
  `nim` varchar(50) NOT NULL,
  `nama_mahasiswa` varchar(255) NOT NULL,
  `nama_prodi` varchar(50) DEFAULT NULL,
  `mahasiswa_aktif` tinyint(1) DEFAULT 1,
  `foto` longblob DEFAULT NULL,
  `created_at` timestamp NOT NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `mahasiswa`
--

INSERT INTO `mahasiswa` (`nim`, `nama_mahasiswa`, `nama_prodi`, `mahasiswa_aktif`, `foto`, `created_at`) VALUES
('2003421025', 'Mohammad Aprizal', 'BM8B', 1, NULL, '2025-10-14 15:49:46'),
('2003421032', 'Christian Kevin Yohanes', 'BM8B', 1, NULL, '2025-10-14 15:49:46'),
('2103311024', 'Muhammad Alfarisi', 'TL22C', 1, NULL, '2025-07-14 09:36:06'),
('2103311061', 'NUUR ACHMAD IHSAN MUKTI', 'TL23B', 1, NULL, '2025-07-14 09:36:06'),
('2103311087', 'Shabrina Hashilah', 'TL24A', 1, NULL, '2025-07-14 09:36:06'),
('2103411025', 'FACHRI AKBAR ILHAM', 'TOLI5A', 1, NULL, '2025-10-14 15:49:47'),
('2103421001', 'Desi Fitriana', 'BM8B', 1, NULL, '2025-10-14 15:49:46'),
('2103421002', 'Muhammad Hansyah Utama', 'BM8A', 1, NULL, '2025-10-14 15:49:46'),
('2103421003', 'Ahmad Rifai', 'BM8B', 1, NULL, '2025-10-14 15:49:46'),
('2103421004', 'Nabila Safinatun Najah', 'BM8B', 1, NULL, '2025-10-14 15:49:46'),
('2103421005', 'Wangsa Reisyah Fatahillah', 'BM8B', 1, NULL, '2025-10-14 15:49:46'),
('2103421006', 'Indah Febriyana Syahab', 'BM8B', 1, NULL, '2025-10-14 15:49:46'),
('2103421007', 'Ilham Satria Lubis', 'BM8B', 1, NULL, '2025-10-14 15:49:46'),
('2103421008', 'Emil Salim', 'BM8B', 1, NULL, '2025-10-14 15:49:46'),
('2103421009', 'Andafa Eka Octariano', 'BM8B', 1, NULL, '2025-10-14 15:49:46'),
('2103421010', 'Setyo Bimantoro', 'BM8A', 1, NULL, '2025-10-14 15:49:46'),
('2103421011', 'Sari Nurharlita Azzahra', 'BM8B', 1, NULL, '2025-10-14 15:49:46'),
('2103421012', 'Hani Salsabilah', 'BM8A', 1, NULL, '2025-10-14 15:49:46'),
('2103421014', 'Mirnawati', 'BM8B', 1, NULL, '2025-10-14 15:49:46'),
('2103421015', 'Novi Cahya Kamila', 'BM8B', 1, NULL, '2025-10-14 15:49:46'),
('2103421016', 'Fachma Oktafiani', 'BM8A', 1, NULL, '2025-10-14 15:49:46'),
('2103421017', 'Dina Fadiyah Putri', 'BM8A', 1, NULL, '2025-10-14 15:49:46'),
('2103421018', 'Muhammad Rizky Ramadhan', 'BM8B', 1, NULL, '2025-10-14 15:49:46'),
('2103421019', 'Navy Nabilla Klavert', 'BM8A', 1, NULL, '2025-10-14 15:49:46'),
('2103421020', 'Asrul Hafidz Rizqolima', 'BM8B', 1, NULL, '2025-10-14 15:49:46'),
('2103421021', 'Audrey Adriyanti', 'BM8A', 1, NULL, '2025-10-14 15:49:46'),
('2103421022', 'Nabilla Farassaskya Zanna', 'BM8A', 1, NULL, '2025-10-14 15:49:46'),
('2103421023', 'Raditya Almanda', 'BM8A', 1, NULL, '2025-10-14 15:49:46'),
('2103421024', 'Alviana Sirajudin', 'BM8A', 1, NULL, '2025-10-14 15:49:46'),
('2103421025', 'Salsabila Agatha', 'BM8A', 1, NULL, '2025-10-14 15:49:46'),
('2103421026', 'Fidela Puri Wedyanti', 'BM8B', 1, NULL, '2025-10-14 15:49:46'),
('2103421027', 'Fa\'Iz Nizaar Alpudli', 'BM8B', 1, NULL, '2025-10-14 15:49:46'),
('2103421028', 'Adinda Mutiara Putri', 'BM8A', 1, NULL, '2025-10-14 15:49:46'),
('2103421029', 'Imola Anggraini', 'BM8A', 1, NULL, '2025-10-14 15:49:46'),
('2103421030', 'Priyo Bentar Fawwaz', 'BM8A', 1, NULL, '2025-10-14 15:49:46'),
('2103421032', 'Jef Andreas', 'BM8A', 1, NULL, '2025-10-14 15:49:46'),
('2103421033', 'Annisa Octaviani Purwaningtyas', 'BM8A', 1, NULL, '2025-10-14 15:49:46'),
('2103421034', 'Mas Fathurrahman Aulia', 'BM8A', 1, NULL, '2025-10-14 15:49:46'),
('2103421035', 'Bima Yudha Raharja', 'BM8A', 1, NULL, '2025-10-14 15:49:46'),
('2103421036', 'Jiilaan Rofi Arkaan', 'BM8B', 1, NULL, '2025-10-14 15:49:46'),
('2103421037', 'Nanda Alifia Khaironnisa', 'BM8B', 1, NULL, '2025-10-14 15:49:46'),
('2103421038', 'Fatiya Hanun Fadhila', 'BM8A', 1, NULL, '2025-10-14 15:49:46'),
('2103421039', 'Maheswara Bagasputra', 'BM8B', 1, NULL, '2025-10-14 15:49:46'),
('2103421040', 'Azzahra Putri Kurniawan', 'BM8B', 1, NULL, '2025-10-14 15:49:46'),
('2103421041', 'Nurul Ilmi', 'BM8B', 1, NULL, '2025-10-14 15:49:46'),
('2103421042', 'Rafi Ridwan Sutanto', 'BM8B', 1, NULL, '2025-10-14 15:49:46'),
('2103421044', 'Fariz Lazuardi', 'BM8A', 1, NULL, '2025-10-14 15:49:46'),
('2103421045', 'Junawan Ahmad Fatoni', 'BM8A', 1, NULL, '2025-10-14 15:49:46'),
('2103421046', 'Fathi Nashwa Sabila', 'BM8B', 1, NULL, '2025-10-14 15:49:46'),
('2103421047', 'Muhammad Zaki Raya', 'BM8A', 1, NULL, '2025-10-14 15:49:46'),
('2103421048', 'Aditya Putra Ramadhan', 'BM8B', 1, NULL, '2025-10-14 15:49:46'),
('21212121', 'testing update', 'TL22C', 0, NULL, '2025-09-26 15:14:15'),
('2203311001', 'Nursandi', 'TL22A', 1, NULL, '2025-10-15 10:46:43'),
('2203311002', 'Iman Kurniawan', 'TL22C', 1, NULL, '2025-07-14 09:36:06'),
('2203311003', 'Williem Rezzy Matindas S', 'TL22A', 1, NULL, '2025-10-15 10:46:43'),
('2203311004', 'Dani Nugraha', 'TL22B', 1, NULL, '2025-07-14 09:36:06'),
('2203311005', 'Putri Salsabilah', 'TL22C', 1, NULL, '2025-07-14 09:36:06'),
('2203311006', 'Rio Hendriansyah', 'TL22C', 1, NULL, '2025-07-14 09:36:06'),
('2203311007', 'Nanda Billah', 'TL22D', 1, NULL, '2025-07-14 09:36:06'),
('2203311008', 'Berty Murtea Agustina', 'TL22B', 1, NULL, '2025-07-14 09:36:06'),
('2203311010', 'Rahmatu Soleha', 'TL22A', 1, NULL, '2025-10-15 10:46:43'),
('2203311011', 'Safrizal Alfarizy', 'TL22D', 1, NULL, '2025-07-14 09:36:06'),
('2203311012', 'Hilham Anugrah Munggaran', 'TL22B', 1, NULL, '2025-07-14 09:36:06'),
('2203311013', 'Faisal Rafa Al Faqih', 'TL22A', 1, NULL, '2025-10-15 10:46:43'),
('2203311014', 'Fariz Fadhel Muhamad', 'TL22C', 1, NULL, '2025-07-14 09:36:06'),
('2203311015', 'Achmad Alif Arifin', 'TL22A', 1, NULL, '2025-10-15 10:46:43'),
('2203311016', 'Putra Satria Praptin Alam Raya', 'TL22B', 1, NULL, '2025-07-14 09:36:06'),
('2203311017', 'Fatih Ridho', 'TL22D', 1, NULL, '2025-07-14 09:36:06'),
('2203311018', 'Ayu Nur Aisyah', 'TL22A', 1, NULL, '2025-10-15 10:46:43'),
('2203311019', 'Diva Dinnul Akbar', 'TL22B', 1, NULL, '2025-07-14 09:36:06'),
('2203311020', 'Riski Trianda', 'TL22B', 1, NULL, '2025-07-14 09:36:06'),
('2203311021', 'Rahmat Ardiansyah', 'TL22A', 1, NULL, '2025-10-15 10:46:43'),
('2203311022', 'Muhammad Zhafran Hamid', 'TL22C', 1, NULL, '2025-07-14 09:36:06'),
('2203311023', 'Dwi Faisal Fahri', 'TL22D', 1, NULL, '2025-07-14 09:36:06'),
('2203311025', 'Salma Azahra Khoirunnisa', 'TL22D', 1, NULL, '2025-07-14 09:36:06'),
('2203311026', 'Johan Chandro Simanulang', 'TL22A', 1, NULL, '2025-10-15 10:46:43'),
('2203311027', 'Septian Dwi Nugroho', 'TL22D', 1, NULL, '2025-07-14 09:36:06'),
('2203311028', 'Rijal Ramli', 'TL22B', 1, NULL, '2025-07-14 09:36:06'),
('2203311029', 'Dhiky Efendy', 'TL22D', 1, NULL, '2025-07-14 09:36:06'),
('2203311030', 'Arkan Zaki', 'TL22D', 1, NULL, '2025-07-14 09:36:06'),
('2203311031', 'Mukhlis Abdullah', 'TL22C', 1, NULL, '2025-07-14 09:36:06'),
('2203311032', 'Sita Diva Yani', 'TL22B', 1, NULL, '2025-07-14 09:36:06'),
('2203311033', 'Muhammad Aklika Dzikri Yacub', 'TL22D', 1, NULL, '2025-07-14 09:36:06'),
('2203311034', 'Difa Hibrizi Winasis', 'TL22A', 1, NULL, '2025-10-15 10:46:43'),
('2203311035', 'Noval Dwi Saputra', 'TL22D', 1, NULL, '2025-07-14 09:36:06'),
('2203311036', 'Bimantara Budi Arifin', 'TL22C', 1, NULL, '2025-07-14 09:36:06'),
('2203311037', 'Daffa Aryatama', 'TL22D', 1, NULL, '2025-07-14 09:36:06'),
('2203311038', 'Juan Dimas Jaya Wardhana', 'TL22B', 1, NULL, '2025-07-14 09:36:06'),
('2203311039', 'Ni Kadek Bhinda Susilawati', 'TL22B', 1, NULL, '2025-07-14 09:36:06'),
('2203311040', 'Abdurrahman Ramadhani', 'TL22A', 1, NULL, '2025-10-15 10:46:43'),
('2203311041', 'Fajar Aryo Nandes', 'TL22B', 1, NULL, '2025-07-14 09:36:06'),
('2203311042', 'Dhanika Dzikriansyah', 'TL22C', 1, NULL, '2025-07-14 09:36:06'),
('2203311043', 'Rifqi Ihsan', 'TL22D', 1, NULL, '2025-07-14 09:36:06'),
('2203311044', 'Surya Tri Aditya', 'TL22D', 1, NULL, '2025-07-14 09:36:06'),
('2203311045', 'Ridwan Rizqulloh', 'TL22C', 1, NULL, '2025-07-14 09:36:06'),
('2203311046', 'Alvino Rizkysyah Erlangga', 'TL22D', 1, NULL, '2025-07-14 09:36:06'),
('2203311047', 'Ghulam Zaky Dzulqarnain', 'TL22C', 1, NULL, '2025-07-14 09:36:06'),
('2203311048', 'Haykal Rizqi Putra Hermawan', 'TL22A', 1, NULL, '2025-10-15 10:46:43'),
('2203311049', 'Rafli Saiful Ramdan', 'TL22D', 1, NULL, '2025-07-14 09:36:06'),
('2203311050', 'Adnan Afriadi', 'TL22B', 1, NULL, '2025-07-14 09:36:06'),
('2203311051', 'Rido Ramosta Gultom', 'TL22B', 1, NULL, '2025-07-14 09:36:06'),
('2203311052', 'Mustakim', 'TL22D', 1, NULL, '2025-07-14 09:36:06'),
('2203311053', 'Mohammad Jumfiqrhi', 'TL22B', 1, NULL, '2025-07-14 09:36:06'),
('2203311054', 'Salwapymka Labibah', 'TL22C', 1, NULL, '2025-07-14 09:36:06'),
('2203311055', 'Triyo Herry Pamungkas', 'TL22A', 1, NULL, '2025-10-15 10:46:43'),
('2203311056', 'Adithya Novel Dwitama', 'TL22C', 1, NULL, '2025-07-14 09:36:06'),
('2203311057', 'Mochammad Firza Fadilla', 'TL22A', 1, NULL, '2025-10-15 10:46:43'),
('2203311058', 'Juliansyah Prasetya Nurwafii', 'TL22C', 1, NULL, '2025-07-14 09:36:06'),
('2203311059', 'Athalah Azis Ismail', 'TL22C', 1, NULL, '2025-07-14 09:36:06'),
('2203311060', 'Muhammad Fajri Al Banna', 'TL22A', 1, NULL, '2025-10-15 10:46:43'),
('2203311061', 'Ardhi Sulistyo', 'TL22D', 1, NULL, '2025-07-14 09:36:06'),
('2203311063', 'Intan Aulia Chamila', 'TL22D', 1, NULL, '2025-07-14 09:36:06'),
('2203311064', 'Bagus Junda Winata', 'TL22A', 1, NULL, '2025-10-15 10:46:43'),
('2203311065', 'Muhammad Rafli Alwahiddin', 'TL22C', 1, NULL, '2025-07-14 09:36:06'),
('2203311066', 'Radithya Syair Alvaro', 'TL22B', 1, NULL, '2025-07-14 09:36:06'),
('2203311067', 'Arya Pramudita Ramadhan', 'TL22C', 1, NULL, '2025-07-14 09:36:06'),
('2203311068', 'MUHAMMAD NAFISUL ANWAR', 'TL23C', 1, NULL, '2025-07-14 09:36:06'),
('2203311069', 'Amelia Delila', 'TL22D', 1, NULL, '2025-07-14 09:36:06'),
('2203311070', 'Achmad Amru', 'TL22A', 1, NULL, '2025-10-15 10:46:43'),
('2203311071', 'Muh Ikrar Sakti Indriawan Yahya', 'TL22C', 1, NULL, '2025-07-14 09:36:06'),
('2203311072', 'Dafa Mahardika', 'TL22C', 1, NULL, '2025-07-14 09:36:06'),
('2203311073', 'Muhammad Arsy Noer Syafiiq', 'TL22A', 1, NULL, '2025-10-15 10:46:43'),
('2203311074', 'Radyta Guruh Abyazka', 'TL22C', 1, NULL, '2025-07-14 09:36:06'),
('2203311075', 'Muhammad Fachril Alfarizy W', 'TL22C', 1, NULL, '2025-07-14 09:36:06'),
('2203311076', 'Muhammad Faisal Muharim', 'TL22A', 1, NULL, '2025-10-15 10:46:43'),
('2203311078', 'Adi Rahmanto', 'TL22B', 1, NULL, '2025-07-14 09:36:06'),
('2203311080', 'Aldi Dwi Permana', 'TL22C', 1, NULL, '2025-07-14 09:36:06'),
('2203311081', 'Fauzan Firdhaus', 'TL22A', 1, NULL, '2025-10-15 10:46:43'),
('2203311082', 'Muhammad Ervanth Isadarrell', 'TL22B', 1, NULL, '2025-07-14 09:36:06'),
('2203311083', 'Habil Fajriman', 'TL22D', 1, NULL, '2025-07-14 09:36:06'),
('2203311084', 'Arya Zidan', 'TL22B', 1, NULL, '2025-07-14 09:36:06'),
('2203311085', 'Aditya Fadhilah', 'TL22A', 1, NULL, '2025-10-15 10:46:43'),
('2203311086', 'Muhammad Fadhil Zarfan', 'TL22D', 1, NULL, '2025-07-14 09:36:06'),
('2203311087', 'Lam Ganda Putra Tumanggor', 'TL22D', 1, NULL, '2025-07-14 09:36:06'),
('2203311088', 'Alda Ridha Siti Aisyah', 'TL22C', 1, NULL, '2025-07-14 09:36:06'),
('2203311089', 'Ahmad Syahrul Romdani', 'TL22B', 1, NULL, '2025-07-14 09:36:06'),
('2203311091', 'Muhammad Khandias', 'TL22B', 1, NULL, '2025-07-14 09:36:06'),
('2203311092', 'Raden Muhammad Fauzan Irvan', 'TL22A', 1, NULL, '2025-10-15 10:46:43'),
('2203311093', 'Darul Farah Huzaimi', 'TL22A', 1, NULL, '2025-10-15 10:46:43'),
('2203311094', 'Nasywa Afrina Damayanti', 'TL22A', 1, NULL, '2025-10-15 10:46:43'),
('2203411001', 'BAGAS AIRLAMBANG', 'TOLI5A', 1, NULL, '2025-10-14 15:49:47'),
('2203411002', 'DEDY AKBAR', 'TOLI5B', 1, NULL, '2025-10-14 15:49:47'),
('2203411003', 'AZHARI DARMAWAN', 'TOLI5A', 1, NULL, '2025-10-14 15:49:47'),
('2203411004', 'MAHIKA BAGAS FIRLIANSYAH', 'TOLI5B', 1, NULL, '2025-10-14 15:49:47'),
('2203411005', 'DEA AYU ANANDA', 'TOLI5B', 1, NULL, '2025-10-14 15:49:47'),
('2203411006', 'SATRIO ARYA PERMADI', 'TOLI5B', 1, NULL, '2025-10-14 15:49:47'),
('2203411007', 'INDAH VELIA ANJANI', 'TOLI5B', 1, NULL, '2025-10-14 15:49:47'),
('2203411008', 'FERY ANDRIAWAN', 'TOLI5B', 1, NULL, '2025-10-14 15:49:47'),
('2203411009', 'HUSNIL ABADI', 'TOLI5A', 1, NULL, '2025-10-14 15:49:47'),
('2203411010', 'RAKHA ADRIAN PRABASWARA', 'TOLI5B', 1, NULL, '2025-10-14 15:49:47'),
('2203411011', 'ALZYAR ATMAJI', 'TOLI5B', 1, NULL, '2025-10-14 15:49:47'),
('2203411012', 'RIZKI PRASETYO WIBOWO', 'TOLI5B', 1, NULL, '2025-10-14 15:49:47'),
('2203411013', 'SAKRAL PUTRA LERIANSAH', 'TOLI5B', 1, NULL, '2025-10-14 15:49:47'),
('2203411014', 'AFIF ZULKARNAIN', 'TOLI5A', 1, NULL, '2025-10-14 15:49:47'),
('2203411015', 'ALIF NAYAKA MAHARDIKA', 'TOLI5B', 1, NULL, '2025-10-14 15:49:47'),
('2203411016', 'FAISAL KURNIA HABIBI', 'TOLI5A', 1, NULL, '2025-10-14 15:49:47'),
('2203411017', 'SATRIYO WIBOWO', 'TOLI5A', 1, NULL, '2025-10-14 15:49:47'),
('2203411018', 'GEOSARI AULIA', 'TOLI5B', 1, NULL, '2025-10-14 15:49:47'),
('2203411019', 'MUHAMMAD ZULFA RIZKI MUTAWADI', 'TOLI5B', 1, NULL, '2025-10-14 15:49:47'),
('2203411020', 'MOHAMMAD ILHAM BRILIAN JUNIAWAN', 'TOLI5B', 1, NULL, '2025-10-14 15:49:47'),
('2203411021', 'MAHESA WIJAYA', 'TOLI5A', 1, NULL, '2025-10-14 15:49:47'),
('2203411022', 'MUHAMAD AMMAR EHWANUDIN', 'TOLI5B', 1, NULL, '2025-10-14 15:49:47'),
('2203411023', 'DRIVA PUTRA BIMASAKTI', 'TOLI5B', 1, NULL, '2025-10-14 15:49:47'),
('2203411024', 'HAIKAL SANTRIANO', 'TOLI5B', 1, NULL, '2025-10-14 15:49:47'),
('2203411025', 'RAFA AKMAL MALIK DZURRYADDIRA', 'TOLI5B', 1, NULL, '2025-10-14 15:49:47'),
('2203411026', 'MUHAMAD FARHAN', 'TOLI5A', 1, NULL, '2025-10-14 15:49:47'),
('2203411028', 'HAFIZ NURCAHYO', 'TOLI5A', 1, NULL, '2025-10-14 15:49:47'),
('2203411029', 'KHOIRUL IKHWAN', 'TOLI5A', 1, NULL, '2025-10-14 15:49:47'),
('2203411030', 'RIZKI ARDIANSYAH PURNAMA', 'TOLI5A', 1, NULL, '2025-10-14 15:49:47'),
('2203411031', 'ARFANDI WIRATAMA', 'TOLI5B', 1, NULL, '2025-10-14 15:49:47'),
('2203411032', 'MUHAMMAD BAGAS SAPUTRA', 'TOLI5A', 1, NULL, '2025-10-14 15:49:47'),
('2203411033', 'NICO PAMUNGKAS', 'TOLI5B', 1, NULL, '2025-10-14 15:49:47'),
('2203411034', 'AHMAD ROBI FATAHILAH', 'TOLI5B', 1, NULL, '2025-10-14 15:49:47'),
('2203411036', 'MUAMAR HUSNI', 'TOLI5A', 1, NULL, '2025-10-14 15:49:47'),
('2203411038', 'FADLI SYAKIL AKSAH', 'TOLI5A', 1, NULL, '2025-10-14 15:49:47'),
('2203411039', 'IKROM JANUAR PUTRA IRAWAN', 'TOLI5A', 1, NULL, '2025-10-14 15:49:47'),
('2203411040', 'DAFFA REIZEL FIRDAUS', 'TOLI5A', 1, NULL, '2025-10-14 15:49:47'),
('2203411041', 'ROLANDO ADI PUTRA PARDEDE', 'TOLI5A', 1, NULL, '2025-10-14 15:49:47'),
('2203411042', 'RAMA PRAMESIA PUTRA', 'TOLI5A', 1, NULL, '2025-10-14 15:49:47'),
('2203411043', 'MUHAMMAD ZINATUL HAYAT', 'TOLI5B', 1, NULL, '2025-10-14 15:49:47'),
('2203411044', 'NURMALIDA AZZAHRA', 'TOLI5B', 1, NULL, '2025-10-14 15:49:47'),
('2203411045', 'TIO SATRIA NISKALLA', 'TOLI5A', 1, NULL, '2025-10-14 15:49:47'),
('2203411046', 'SEPTIAN JODIE PATRIATAMA', 'TOLI5A', 1, NULL, '2025-10-14 15:49:47'),
('2203411047', 'MUHAMMAD RAFI FARIZAN', 'TOLI5A', 1, NULL, '2025-10-14 15:49:47'),
('2203421001', 'Ai Syifa Maharani', 'BM6A', 1, NULL, '2025-10-14 15:49:46'),
('2203421002', 'Cesya Meidiana', 'BM6A', 1, NULL, '2025-10-14 15:49:46'),
('2203421003', 'Aisyah Afiyanti', 'BM6B', 1, NULL, '2025-10-14 15:49:46'),
('2203421004', 'Nayla Fayyaza Azzahra', 'BM6B', 1, NULL, '2025-10-14 15:49:46'),
('2203421005', 'Gabriel Silitonga', 'BM6A', 1, NULL, '2025-10-14 15:49:46'),
('2203421007', 'Favian Suta Pambudi', 'BM6B', 1, NULL, '2025-10-14 15:49:46'),
('2203421009', 'Kamaluddin Ahmad', 'BM6A', 1, NULL, '2025-10-14 15:49:46'),
('2203421010', 'Muhammad Adhitya', 'BM6A', 1, NULL, '2025-10-14 15:49:46'),
('2203421011', 'Luhut Joshua Bernardo Situmorang', 'BM6A', 1, NULL, '2025-10-14 15:49:46'),
('2203421012', 'Ananda Wizza Kayla', 'BM6A', 1, NULL, '2025-10-14 15:49:46'),
('2203421013', 'Muhammad Zidan Dias Mayar', 'BM6A', 1, NULL, '2025-10-14 15:49:46'),
('2203421014', 'Rafa Banafsaj Maulana', 'BM6B', 1, NULL, '2025-10-14 15:49:46'),
('2203421015', 'Stefany Karista', 'BM6B', 1, NULL, '2025-10-14 15:49:46'),
('2203421016', 'Purbo Dwi Junianto', 'BM6B', 1, NULL, '2025-10-14 15:49:46'),
('2203421017', 'Bardan Muharam', 'BM6A', 1, NULL, '2025-10-14 15:49:46'),
('2203421018', 'Gavin Nibras Antono', 'BM6B', 1, NULL, '2025-10-14 15:49:46'),
('2203421019', 'Muhamad Reza Febrian', 'BM6B', 1, NULL, '2025-10-14 15:49:46'),
('2203421020', 'Tessa Monica', 'BM6B', 1, NULL, '2025-10-14 15:49:46'),
('2203421021', 'Wilvan Nugraha Kurniawan', 'BM6B', 1, NULL, '2025-10-14 15:49:46'),
('2203421022', 'Angellia Malika Putri Setiawan', 'BM6B', 1, NULL, '2025-10-14 15:49:46'),
('2203421023', 'Thalia Angel Ibrahim', 'BM6B', 1, NULL, '2025-10-14 15:49:46'),
('2203421024', 'M. Abdi Firdaus', 'BM6A', 1, NULL, '2025-10-14 15:49:46'),
('2203421025', 'Salma Afifah', 'BM6A', 1, NULL, '2025-10-14 15:49:46'),
('2203421026', 'Muhammad Roby Meidiansyah', 'BM6B', 1, NULL, '2025-10-14 15:49:46'),
('2203421027', 'Reza Pratama Putra', 'BM6B', 1, NULL, '2025-10-14 15:49:46'),
('2203421028', 'Shania Arifah', 'BM6B', 1, NULL, '2025-10-14 15:49:46'),
('2203421029', 'Fathan Hanan Rizky Arrayan', 'BM6A', 1, NULL, '2025-10-14 15:49:46'),
('2203421030', 'Zaki Abdussalam Al Fajary', 'BM6B', 1, NULL, '2025-10-14 15:49:46'),
('2203421031', 'Adrian Eka Ramadhani', 'BM6A', 1, NULL, '2025-10-14 15:49:46'),
('2203421032', 'Nicko Aviyuda', 'BM6A', 1, NULL, '2025-10-14 15:49:46'),
('2203421033', 'Rakesh Sharma Pramujio', 'BM6A', 1, NULL, '2025-10-14 15:49:46'),
('2203421034', 'Bemi Raihan Rawadi', 'BM6B', 1, NULL, '2025-10-14 15:49:46'),
('2203421035', 'Muhammad Kaizen Tamary Ajwa', 'BM6A', 1, NULL, '2025-10-14 15:49:46'),
('2203421036', 'Eka Safitri', 'BM6A', 1, NULL, '2025-10-14 15:49:46'),
('2203421037', 'Fadli Ahmad Fauzi', 'BM6A', 1, NULL, '2025-10-14 15:49:46'),
('2203421039', 'Poundra Karna Kuncoro', 'BM6A', 1, NULL, '2025-10-14 15:49:46'),
('2203421040', 'Ibraheem Arya Hayyi Hakani', 'BM6A', 1, NULL, '2025-10-14 15:49:46'),
('2203421041', 'Akmal Faiz Athallah', 'BM6B', 1, NULL, '2025-10-14 15:49:46'),
('2203421042', 'Khaila Oktavianingsih', 'BM6B', 1, NULL, '2025-10-14 15:49:46'),
('2203421044', 'Joshua Rafael Benardo Sihombing', 'BM6A', 1, NULL, '2025-10-14 15:49:46'),
('2203421045', 'Daffa Dzufadhli', 'BM6B', 1, NULL, '2025-10-14 15:49:46'),
('2303311001', 'Rani Nofita', 'TL23B', 1, NULL, '2025-07-14 09:36:06'),
('2303311002', 'Moehammad Akbar Hambali', 'TL23A', 1, NULL, '2025-07-14 09:36:06'),
('2303311003', 'Lidero Binsar Siburian', 'TL23C', 1, NULL, '2025-07-14 09:36:06'),
('2303311004', 'Ahmad Fatoni', 'TL23B', 1, NULL, '2025-07-14 09:36:06'),
('2303311005', 'Deni', 'TL23B', 1, NULL, '2025-07-14 09:36:06'),
('2303311006', 'Ananda Lula Trusena', 'TL23A', 1, NULL, '2025-07-14 09:36:06'),
('2303311007', 'Nayla Assyarifah Safrudin', 'TL23A', 1, NULL, '2025-07-14 09:36:06'),
('2303311008', 'Bagas Dellis Pratama', 'TL23A', 1, NULL, '2025-07-14 09:36:06'),
('2303311009', 'Muhammad  Abid Maulana', 'TL23B', 1, NULL, '2025-07-14 09:36:06'),
('2303311010', 'Ranisha Fitria Akbar', 'TL23A', 1, NULL, '2025-07-14 09:36:06'),
('2303311011', 'Fikri Rafif Amin', 'TL23A', 1, NULL, '2025-07-14 09:36:06'),
('2303311012', 'Hafiizh Prabowo', 'TL23D', 1, NULL, '2025-07-14 09:36:06'),
('2303311013', 'Rifky Rahmandani', 'TL23B', 1, NULL, '2025-07-14 09:36:06'),
('2303311014', 'Danny Wahyu Salsabila', 'TL23C', 1, NULL, '2025-07-14 09:36:06'),
('2303311015', 'Muhammad Haekal Alfarizi', 'TL23B', 1, NULL, '2025-07-14 09:36:06'),
('2303311016', 'Muhammad Sidiq', 'TL23D', 1, NULL, '2025-07-14 09:36:06'),
('2303311017', 'Muhammad Rizky Abdillah', 'TL23D', 1, NULL, '2025-07-14 09:36:06'),
('2303311018', 'Yosua Rangga Delperado Pasaribu', 'TL23D', 1, NULL, '2025-07-14 09:36:06'),
('2303311019', 'Muhammad Hylmi Syahri', 'TL23C', 1, NULL, '2025-07-14 09:36:06'),
('2303311020', 'Neiza Tania Putri', 'TL23A', 1, NULL, '2025-07-14 09:36:06'),
('2303311021', 'Feryal Setiawan', 'TL23A', 1, NULL, '2025-07-14 09:36:06'),
('2303311022', 'Muhamad Rizky Satria', 'TL23B', 1, NULL, '2025-07-14 09:36:06'),
('2303311023', 'Ahmad Ashari', 'TL23B', 1, NULL, '2025-07-14 09:36:06'),
('2303311024', 'Nurul Yuliana Pramudita', 'TL23D', 1, NULL, '2025-07-14 09:36:06'),
('2303311025', 'Muhammad Khoirul Khadafi', 'TL23C', 1, NULL, '2025-07-14 09:36:06'),
('2303311026', 'Winarta Munte', 'TL23C', 1, NULL, '2025-07-14 09:36:06'),
('2303311027', 'Andre Safriansyah Maulana', 'TL23D', 1, NULL, '2025-07-14 09:36:06'),
('2303311028', 'Muhammad Fikri Salimuddin', 'TL23B', 1, NULL, '2025-07-14 09:36:06'),
('2303311029', 'Mochamad Syawal Riyadi', 'TL23A', 1, NULL, '2025-07-14 09:36:06'),
('2303311030', 'Rizki Ferdiawan Tistanto', 'TL23C', 1, NULL, '2025-07-14 09:36:06'),
('2303311031', 'Kaisar Ashari', 'TL23C', 1, NULL, '2025-07-14 09:36:06'),
('2303311032', 'Sendy Chandra Hartanto', 'TL23A', 1, NULL, '2025-07-14 09:36:06'),
('2303311033', 'Tristan Arlen Darien Sinaulan', 'TL23C', 1, NULL, '2025-07-14 09:36:06'),
('2303311034', 'Muhammad Farhan', 'TL23B', 1, NULL, '2025-07-14 09:36:06'),
('2303311036', 'Zaid Naufal Mirza Pramustia', 'TL23B', 1, NULL, '2025-07-14 09:36:06'),
('2303311037', 'Roqwan Fatin Muyassar', 'TL23D', 1, NULL, '2025-07-14 09:36:06'),
('2303311038', 'Muhammad Haikal Azzaki', 'TL23D', 1, NULL, '2025-07-14 09:36:06'),
('2303311039', 'Abel Sofian Sitorus', 'TL23A', 1, NULL, '2025-07-14 09:36:06'),
('2303311040', 'Taqi Bagus Angkasa', 'TL23B', 1, NULL, '2025-07-14 09:36:06'),
('2303311041', 'Muhammad Rifaldi', 'TL23C', 1, NULL, '2025-07-14 09:36:06'),
('2303311042', 'Rizha Umamah', 'TL23B', 1, NULL, '2025-07-14 09:36:06'),
('2303311043', 'Muhammad Ibnu Rafi', 'TL23C', 1, NULL, '2025-07-14 09:36:06'),
('2303311044', 'Arudha Tri Pramudhana', 'TL23D', 1, NULL, '2025-07-14 09:36:06'),
('2303311045', 'Hammad Abdurrohim', 'TL23B', 1, NULL, '2025-07-14 09:36:06'),
('2303311046', 'Tegar Dwi Priatno', 'TL23D', 1, NULL, '2025-07-14 09:36:06'),
('2303311047', 'Abdillah Afif Ibnu Chusen', 'TL23A', 1, NULL, '2025-07-14 09:36:06'),
('2303311048', 'Muhammad Reza Pahlevi', 'TL23C', 1, NULL, '2025-07-14 09:36:06'),
('2303311049', 'Gandara Ekaputra', 'TL23A', 1, NULL, '2025-07-14 09:36:06'),
('2303311050', 'Dimas Maulana', 'TL23B', 1, NULL, '2025-07-14 09:36:06'),
('2303311051', 'Satria Rakha Praditha ', 'TL23D', 1, NULL, '2025-07-14 09:36:06'),
('2303311052', 'Darel Ramadhan Kharumi', 'TL23C', 1, NULL, '2025-07-14 09:36:06'),
('2303311053', 'Deffan Fairuz Nasywaan', 'TL23B', 1, NULL, '2025-07-14 09:36:06'),
('2303311054', 'Firman Qabilah Al-Mujahid', 'TL23D', 1, NULL, '2025-07-14 09:36:06'),
('2303311055', 'Rifki Purnomo Aji', 'TL23A', 1, NULL, '2025-07-14 09:36:06'),
('2303311056', 'Ricky Johannes Tampubolon', 'TL23D', 1, NULL, '2025-07-14 09:36:06'),
('2303311057', 'Iqbal Sepbrian', 'TL23B', 1, NULL, '2025-07-14 09:36:06'),
('2303311058', 'Adi Nugroho', 'TL23B', 1, NULL, '2025-07-14 09:36:06'),
('2303311059', 'Aryatama Fathoni', 'TL23D', 1, NULL, '2025-07-14 09:36:06'),
('2303311061', 'Rikky Esa Putra', 'TL23A', 1, NULL, '2025-07-14 09:36:06'),
('2303311062', 'Faiz Aufa Akbar', 'TL23C', 1, NULL, '2025-07-14 09:36:06'),
('2303311063', 'Ali Bransyah Riawan', 'TL23C', 1, NULL, '2025-07-14 09:36:06'),
('2303311064', 'Annisa Mutiara Sani', 'TL23D', 1, NULL, '2025-07-14 09:36:06'),
('2303311065', 'Akhdan Hilmi Hadjar', 'TL23C', 1, NULL, '2025-07-14 09:36:06'),
('2303311066', 'Niqo Gilar Dino', 'TL23A', 1, NULL, '2025-07-14 09:36:06'),
('2303311067', 'Alvien Savero Arianto', 'TL23C', 1, NULL, '2025-07-14 09:36:06'),
('2303311068', 'Azzahra Ramadhani', 'TL23C', 1, NULL, '2025-07-14 09:36:06'),
('2303311069', 'Rafif Rabbani Zahran', 'TL23D', 1, NULL, '2025-07-14 09:36:06'),
('2303311070', 'Alfian Fahreza', 'TL23C', 1, NULL, '2025-07-14 09:36:06'),
('2303311071', 'Tegar Prima Wahid', 'TL23B', 1, NULL, '2025-07-14 09:36:06'),
('2303311072', 'Bagas Rafi Khairan Ahmad', 'TL23B', 1, NULL, '2025-07-14 09:36:06'),
('2303311073', 'Ade Sulton Muarif', 'TL23A', 1, NULL, '2025-07-14 09:36:06'),
('2303311074', 'Rifqi Fauzan', 'TL23C', 1, NULL, '2025-07-14 09:36:06'),
('2303311075', 'Labiba Lintang Larae', 'TL23D', 1, NULL, '2025-07-14 09:36:06'),
('2303311076', 'Muhamad Maulana Dzaky Daud', 'TL23B', 1, NULL, '2025-07-14 09:36:06'),
('2303311077', 'Fuad Danang Murtadho', 'TL23D', 1, NULL, '2025-07-14 09:36:06'),
('2303311080', 'Muhamad Daffa Aimar', 'TL23A', 1, NULL, '2025-07-14 09:36:06'),
('2303311082', 'Azril Fawwaz Budiarto', 'TL23D', 1, NULL, '2025-07-14 09:36:06'),
('2303311083', 'Rizka Amalia', 'TL23C', 1, NULL, '2025-07-14 09:36:06'),
('2303311084', 'Daffa Diaz Ihsan Muzakki', 'TL23A', 1, NULL, '2025-07-14 09:36:06'),
('2303311085', 'Muhamad Hafiz Ramadhan', 'TL23A', 1, NULL, '2025-07-14 09:36:06'),
('2303311086', 'Rayhan Ramadhan', 'TL23D', 1, NULL, '2025-07-14 09:36:06'),
('2303311087', 'Hikmal Jamal Hoanji', 'TL23B', 1, NULL, '2025-07-14 09:36:06'),
('2303311088', 'Tarayilla Setia Zahra', 'TL23B', 1, NULL, '2025-07-14 09:36:06'),
('2303311089', 'Willi Paulus Gabehot', 'TL23A', 1, NULL, '2025-07-14 09:36:06'),
('2303311090', 'Fatihul Rizqy', 'TL23C', 1, NULL, '2025-07-14 09:36:06'),
('2303311091', 'Bintang Dharma Ramadhan', 'TL23C', 1, NULL, '2025-07-14 09:36:06'),
('2303311092', 'Esfan Cristover Hutabarat ', 'TL23D', 1, NULL, '2025-07-14 09:36:06'),
('2303311093', 'Mohammad Zaki Anwar', 'TL23A', 1, NULL, '2025-07-14 09:36:06'),
('2303311094', 'Raden Muhammad Fadel Rasyad I.', 'TL23A', 1, NULL, '2025-07-14 09:36:06'),
('2303411001', 'MUHAMAD DAFFA AFRIZAL', 'TOLI3A', 1, NULL, '2025-10-14 15:49:47'),
('2303411002', 'HEYSA ABI PERMANA', 'TOLI3B', 1, NULL, '2025-10-14 15:49:47'),
('2303411003', 'BUDI SAMRUDIN', 'TOLI3B', 1, NULL, '2025-10-14 15:49:47'),
('2303411004', 'DWI RUSTAN AJI', 'TOLI3B', 1, NULL, '2025-10-14 15:49:47'),
('2303411005', 'LONA MARYAM', 'TOLI3A', 1, NULL, '2025-10-14 15:49:47'),
('2303411006', 'LUTHFY TRI NUGROHO', 'TOLI3B', 1, NULL, '2025-10-14 15:49:47'),
('2303411007', 'ARJUNA MUHAMMAD UTOMO', 'TOLI3B', 1, NULL, '2025-10-14 15:49:47'),
('2303411008', 'ANGGA AULIA RAHMAN', 'TOLI3B', 1, NULL, '2025-10-14 15:49:47'),
('2303411009', 'SATRIA MAULANA', 'TOLI3A', 1, NULL, '2025-10-14 15:49:47'),
('2303411010', 'FAHREL SHAHRUL RAMADHAN', 'TOLI3A', 1, NULL, '2025-10-14 15:49:47'),
('2303411011', 'M WILDAN MUKHOLADUN SAUJANA', 'TOLI3B', 1, NULL, '2025-10-14 15:49:47'),
('2303411012', 'GYA GHASSANI RIFTAZANI', 'TOLI3B', 1, NULL, '2025-10-14 15:49:47'),
('2303411013', 'NILAM CAHYA', 'TOLI3B', 1, NULL, '2025-10-14 15:49:47'),
('2303411014', 'RISKY ADI SETYO PUTRA', 'TOLI3A', 1, NULL, '2025-10-14 15:49:47'),
('2303411015', 'TITUS WAHYU NUGROHO', 'TOLI3A', 1, NULL, '2025-10-14 15:49:47'),
('2303411016', 'MOCH RAMADANI RIFKY SUSANTO', 'TOLI3B', 1, NULL, '2025-10-14 15:49:47'),
('2303411017', 'KENZIE WISTARA NARARYA', 'TOLI3A', 1, NULL, '2025-10-14 15:49:47'),
('2303411018', 'FADHIL ZIKRA DELSA', 'TOLI3A', 1, NULL, '2025-10-14 15:49:47'),
('2303411019', 'FRANSISCA ANGELINA LISTIANAWATI PITNA', 'TOLI3A', 1, NULL, '2025-10-14 15:49:47'),
('2303411020', 'SYAHREZA RIFAT SALSAN', 'TOLI3A', 1, NULL, '2025-10-14 15:49:47'),
('2303411021', 'RANGGA PRAYOGA', 'TOLI3B', 1, NULL, '2025-10-14 15:49:47'),
('2303411022', 'NUR ALI', 'TOLI3B', 1, NULL, '2025-10-14 15:49:47'),
('2303411023', 'DEVIN RAHMATA YUSLI', 'TOLI3A', 1, NULL, '2025-10-14 15:49:47'),
('2303411024', 'AHMAD FIKRI', 'TOLI3A', 1, NULL, '2025-10-14 15:49:47'),
('2303411025', 'FAHMI HIDAYAT', 'TOLI3B', 1, NULL, '2025-10-14 15:49:47'),
('2303411026', 'ANGGARA DEWANTO', 'TOLI3A', 1, NULL, '2025-10-14 15:49:47'),
('2303411027', 'GENTA PERDANA TIMUR', 'TOLI3B', 1, NULL, '2025-10-14 15:49:47'),
('2303411028', 'MUHAMMAD KHAIDIR FIRMANSYAH', 'TOLI3B', 1, NULL, '2025-10-14 15:49:47'),
('2303411029', 'QAZARIKA AZMI', 'TOLI3A', 1, NULL, '2025-10-14 15:49:47'),
('2303411031', 'AHMAD THALIBARANI', 'TOLI3B', 1, NULL, '2025-10-14 15:49:47'),
('2303411032', 'SENDY PERMANA', 'TOLI3B', 1, NULL, '2025-10-14 15:49:47'),
('2303411033', 'MUHAMMAD RAFI ANWARRAHMAN', 'TOLI3A', 1, NULL, '2025-10-14 15:49:47'),
('2303411035', 'AKMAL FARRAS HAFIIZH', 'TOLI3B', 1, NULL, '2025-10-14 15:49:47'),
('2303411036', 'HAIDAR ADYA ZACKY', 'TOLI3B', 1, NULL, '2025-10-14 15:49:47'),
('2303411037', 'RAHADYAN PANDU WIRYAWAN', 'TOLI3A', 1, NULL, '2025-10-14 15:49:47'),
('2303411038', 'HENDRYANSYAH MUCHTAR', 'TOLI3A', 1, NULL, '2025-10-14 15:49:47'),
('2303411039', 'BAGAS APTA AURIC FIRJATULLAH', 'TOLI3B', 1, NULL, '2025-10-14 15:49:47'),
('2303411040', 'RIFDA IZZATUL ISLAM', 'TOLI3B', 1, NULL, '2025-10-14 15:49:47'),
('2303411041', 'RAFIF WIM ERVIN RAMADHAN', 'TOLI3B', 1, NULL, '2025-10-14 15:49:47'),
('2303411042', 'HADI SIROJIL MUNIR', 'TOLI3A', 1, NULL, '2025-10-14 15:49:47'),
('2303411043', 'JONATAN ROMULUS MARTIUS', 'TOLI3B', 1, NULL, '2025-10-14 15:49:47'),
('2303411044', 'MUHAMMAD UMAR RIDHWANILLAH AKBAR', 'TOLI3A', 1, NULL, '2025-10-14 15:49:47'),
('2303411045', 'RIDHWAN RILLABA DIRADJA', 'TOLI3B', 1, NULL, '2025-10-14 15:49:47'),
('2303411046', 'BAGUS TRI CAHYO', 'TOLI3A', 1, NULL, '2025-10-14 15:49:47'),
('2303411047', 'WILLY NURHIDAYAT', 'TOLI3A', 1, NULL, '2025-10-14 15:49:47'),
('2303411048', 'MAHESA PYRIEL', 'TOLI3A', 1, NULL, '2025-10-14 15:49:47'),
('2303421001', 'Berta Nauli', 'BM4A', 1, NULL, '2025-10-14 15:49:46'),
('2303421002', 'Sandy Muhammad Rifqi', 'BM4B', 1, NULL, '2025-10-14 15:49:46'),
('2303421003', 'Rahmat Hidayatulloh', 'BM4B', 1, NULL, '2025-10-14 15:49:46'),
('2303421004', 'Muhamad Nur Alif', 'BM4A', 1, NULL, '2025-10-14 15:49:46'),
('2303421005', 'Maulana Dzulqairil Cahya', 'BM4A', 1, NULL, '2025-10-14 15:49:46'),
('2303421006', 'Putri Yuliana Aryati', 'BM4A', 1, NULL, '2025-10-14 15:49:46'),
('2303421007', 'Alifia Jauza Karimah', 'BM4A', 1, NULL, '2025-10-14 15:49:46'),
('2303421008', 'Aisya Alima Nafiah', 'BM4A', 1, NULL, '2025-10-14 15:49:46'),
('2303421009', 'Ilham Wibowo', 'BM4A', 1, NULL, '2025-10-14 15:49:46'),
('2303421010', 'Arthur Damara Gultom', 'BM4A', 1, NULL, '2025-10-14 15:49:46'),
('2303421011', 'Aurelia Rusmayuhana', 'BM4A', 1, NULL, '2025-10-14 15:49:46'),
('2303421012', 'Rafael Averoez Khan', 'BM4A', 1, NULL, '2025-10-14 15:49:46'),
('2303421013', 'Calista Shafa Hana', 'BM4A', 1, NULL, '2025-10-14 15:49:46'),
('2303421014', 'Azalia Carissa Khansa', 'BM4A', 1, NULL, '2025-10-14 15:49:46'),
('2303421015', 'Rafif Balapradhana', 'BM4A', 1, NULL, '2025-10-14 15:49:46'),
('2303421016', 'Shatya Gian Harana Suranto', 'BM4A', 1, NULL, '2025-10-14 15:49:46'),
('2303421017', 'Naufal Aqilah Mahira', 'BM4A', 1, NULL, '2025-10-14 15:49:46'),
('2303421018', 'Dwi Rama Satya Wikana', 'BM4A', 1, NULL, '2025-10-14 15:49:46'),
('2303421020', 'Riski Isnawati', 'BM4A', 1, NULL, '2025-10-14 15:49:46'),
('2303421021', 'Muhammad Taqi Mufid', 'BM4A', 1, NULL, '2025-10-14 15:49:46'),
('2303421022', 'Alfa Rins Efrata', 'BM4A', 1, NULL, '2025-10-14 15:49:46'),
('2303421023', 'Astia Nia Ananda', 'BM4A', 1, NULL, '2025-10-14 15:49:46'),
('2303421025', 'Ananda Afif Fauzan', 'BM4B', 1, NULL, '2025-10-14 15:49:46'),
('2303421026', 'Arya Setiawan', 'BM4B', 1, NULL, '2025-10-14 15:49:46'),
('2303421027', 'Muhammad Febryadi', 'BM4B', 1, NULL, '2025-10-14 15:49:46'),
('2303421028', 'Nazwa Ayla Azzura', 'BM4A', 1, NULL, '2025-10-14 15:49:46'),
('2303421029', 'Abdiel Zikri Ar Rijal', 'BM4B', 1, NULL, '2025-10-14 15:49:46'),
('2303421030', 'Lintang Fajar Kinanti', 'BM4B', 1, NULL, '2025-10-14 15:49:46'),
('2303421031', 'Syarah Nizma Soraya', 'BM4B', 1, NULL, '2025-10-14 15:49:46'),
('2303421032', 'Jeannetta Nifilinia Zebua', 'BM4B', 1, NULL, '2025-10-14 15:49:46'),
('2303421033', 'Alfiyano Rahmansyah', 'BM4B', 1, NULL, '2025-10-14 15:49:46'),
('2303421034', 'Nisrina Hana Khalidah Nursetyo', 'BM4B', 1, NULL, '2025-10-14 15:49:46'),
('2303421035', 'Diaz Muhammad Fahrezi Harsa', 'BM4B', 1, NULL, '2025-10-14 15:49:46'),
('2303421036', 'Ilham Ardana Al Khalifa', 'BM4B', 1, NULL, '2025-10-14 15:49:46'),
('2303421037', 'Kantata Ali Febriardi', 'BM4B', 1, NULL, '2025-10-14 15:49:46'),
('2303421038', 'Lintang Dyahayuningsih', 'BM4B', 1, NULL, '2025-10-14 15:49:46'),
('2303421039', 'Anasella Rusita Resmi', 'BM4B', 1, NULL, '2025-10-14 15:49:46'),
('2303421040', 'Alga Anastin Ningrum', 'BM4B', 1, NULL, '2025-10-14 15:49:46'),
('2303421041', 'Arnold Holyridho Runtuwene', 'BM4B', 1, NULL, '2025-10-14 15:49:46'),
('2303421042', 'Vivaldi Alfino Setio', 'BM4B', 1, NULL, '2025-10-14 15:49:46'),
('2303421044', 'Soltan Hanifa', 'BM4B', 1, NULL, '2025-10-14 15:49:46'),
('2303421045', 'Rachmad Goemulya', 'BM4B', 1, NULL, '2025-10-14 15:49:46'),
('2303421046', 'Firas Adityawarman', 'BM4B', 1, NULL, '2025-10-14 15:49:46'),
('2303421047', 'Muhammad Rafi Widitama', 'BM4B', 1, NULL, '2025-10-14 15:49:46'),
('2303421048', 'Muhammad Rafly Ariseno', 'BM4A', 1, NULL, '2025-10-14 15:49:46'),
('2403311001', 'Muhamad Sahrul', 'TL24A', 1, NULL, '2025-07-14 09:36:06'),
('2403311002', 'Rahmat Hidayat', 'TL24C', 1, NULL, '2025-07-14 09:36:06'),
('2403311003', 'Azril Maulana', 'TL24D', 1, NULL, '2025-07-14 09:36:06'),
('2403311004', 'Sadam Winastiyan', 'TL24C', 1, NULL, '2025-07-14 09:36:06'),
('2403311005', 'Handi Farizki', 'TL24C', 1, NULL, '2025-07-14 09:36:06'),
('2403311006', 'Winda Oktaviana', 'TL24A', 1, NULL, '2025-07-14 09:36:06'),
('2403311007', 'M. Zaki Fahrozi', 'TL24B', 1, NULL, '2025-07-14 09:36:06'),
('2403311008', 'Samuel Albert Gurning', 'TL24D', 1, NULL, '2025-07-14 09:36:06'),
('2403311009', 'Herzaki Mercelino Sidiq', 'TL24B', 1, NULL, '2025-07-14 09:36:06'),
('2403311010', 'Egi Gusti Triananda', 'TL24B', 1, NULL, '2025-07-14 09:36:06'),
('2403311011', 'Marwah Nur Desriani', 'TL24B', 1, NULL, '2025-07-14 09:36:06'),
('2403311012', 'Aviq Habiburohman', 'TL24B', 1, NULL, '2025-07-14 09:36:06'),
('2403311013', 'Andini Maulia Palegal', 'TL24B', 1, NULL, '2025-07-14 09:36:06'),
('2403311014', 'Muhammad Kholiluddin', 'TL24C', 1, NULL, '2025-07-14 09:36:06'),
('2403311015', 'Muhamad Akbar Triadi', 'TL24A', 1, NULL, '2025-07-14 09:36:06'),
('2403311016', 'Muchammad Rio Hafiansyah', 'TL24D', 1, NULL, '2025-07-14 09:36:06'),
('2403311017', 'Kaka Surya Ramadhan', 'TL24C', 1, NULL, '2025-07-14 09:36:06'),
('2403311018', 'Muhammd Zidan Akbar', 'TL24A', 1, NULL, '2025-07-14 09:36:06'),
('2403311019', 'Bayu Putra Setiadi', 'TL24A', 1, NULL, '2025-07-14 09:36:06'),
('2403311020', 'Muhammad Ardi Arianto', 'TL24D', 1, NULL, '2025-07-14 09:36:06'),
('2403311021', 'Aril Ramadani Ardianto', 'TL24C', 1, NULL, '2025-07-14 09:36:06'),
('2403311022', 'Fiko Dwi Marsianto', 'TL24C', 1, NULL, '2025-07-14 09:36:06'),
('2403311023', 'Ardhiansyah', 'TL24B', 1, NULL, '2025-07-14 09:36:06'),
('2403311024', 'Andika Ramadan', 'TL24D', 1, NULL, '2025-07-14 09:36:06'),
('2403311025', 'Rinaldo Cardoso', 'TL24A', 1, NULL, '2025-07-14 09:36:06'),
('2403311026', 'Syahrul Aulia Ibrahim', 'TL24D', 1, NULL, '2025-07-14 09:36:06'),
('2403311027', 'Ahmad Syarifudin Abdul Gani', 'TL24B', 1, NULL, '2025-07-14 09:36:06'),
('2403311028', 'Steven Arellio', 'TL24A', 1, NULL, '2025-07-14 09:36:06'),
('2403311029', 'Muhamad Dimas Suseno', 'TL24C', 1, NULL, '2025-07-14 09:36:06'),
('2403311030', 'Fadhilah Khayru Umar', 'TL24A', 1, NULL, '2025-07-14 09:36:06'),
('2403311031', 'Zahra Zakiyya', 'TL24C', 1, NULL, '2025-07-14 09:36:06'),
('2403311032', 'Ahrian Hardiyanto Pawitra', 'TL24A', 1, NULL, '2025-07-14 09:36:06'),
('2403311033', 'Agung Prasetya Nugroho', 'TL24D', 1, NULL, '2025-07-14 09:36:06'),
('2403311034', 'Areel Rizki Apriliano', 'TL24A', 1, NULL, '2025-07-14 09:36:06'),
('2403311035', 'Sultan Arafi Syah Baginda', 'TL24B', 1, NULL, '2025-07-14 09:36:06'),
('2403311036', 'Yusuf Didan', 'TL24C', 1, NULL, '2025-07-14 09:36:06'),
('2403311037', 'Muhammad Zaedan Rezky Athallah', 'TL24B', 1, NULL, '2025-07-14 09:36:06'),
('2403311038', 'Annisa Widia Ningrum', 'TL24C', 1, NULL, '2025-07-14 09:36:06'),
('2403311039', 'Muhammad Ridho Saputro', 'TL24B', 1, NULL, '2025-07-14 09:36:06'),
('2403311040', 'Raka Ramadhani Imansyah', 'TL24D', 1, NULL, '2025-07-14 09:36:06'),
('2403311041', 'Afrahul Fadhilah', 'TL24D', 1, NULL, '2025-07-14 09:36:06'),
('2403311042', 'Lingga Mandala Putra', 'TL24A', 1, NULL, '2025-07-14 09:36:06'),
('2403311043', 'Muhammad Noviandi Shiddiq', 'TL24C', 1, NULL, '2025-07-14 09:36:06'),
('2403311044', 'Ramadhika Oktavian', 'TL24B', 1, NULL, '2025-07-14 09:36:06'),
('2403311045', 'Lutfiah Nur Komala Sari', 'TL24D', 1, NULL, '2025-07-14 09:36:06'),
('2403311046', 'Amirah Rahma Barlinda', 'TL24A', 1, NULL, '2025-07-14 09:36:06'),
('2403311047', 'Alif Affan Namora Siregar', 'TL24B', 1, NULL, '2025-07-14 09:36:06'),
('2403311048', 'Muhammad Andi Farhan', 'TL24C', 1, NULL, '2025-07-14 09:36:06'),
('2403311049', 'Haikal Akbar Wirayuda', 'TL24D', 1, NULL, '2025-07-14 09:36:06'),
('2403311050', 'Achmad Rizal Alfiqri', 'TL24A', 1, NULL, '2025-07-14 09:36:06'),
('2403311051', 'Krisna Pamungkas', 'TL24D', 1, NULL, '2025-07-14 09:36:06'),
('2403311052', 'Noval Basman Syakir', 'TL24C', 1, NULL, '2025-07-14 09:36:06'),
('2403311053', 'Muhamad Ihsan Nurhakim Imam P', 'TL24B', 1, NULL, '2025-07-14 09:36:06'),
('2403311054', 'Virgie Kinan Ibrahimovic', 'TL24A', 1, NULL, '2025-07-14 09:36:06'),
('2403311055', 'Hanan Mulya', 'TL24A', 1, NULL, '2025-07-14 09:36:06'),
('2403311056', 'Berliana Dwi Maharani Kusnadi', 'TL24D', 1, NULL, '2025-07-14 09:36:06'),
('2403311057', 'Muhammad Erza Pasha', 'TL24A', 1, NULL, '2025-07-14 09:36:06'),
('2403311058', 'Adrian Matthew Situmorang', 'TL24C', 1, NULL, '2025-07-14 09:36:06'),
('2403311059', 'Shafanira Callesta Ayusta', 'TL24C', 1, NULL, '2025-07-14 09:36:06'),
('2403311060', 'Elan Andaurie Rizqullah', 'TL24D', 1, NULL, '2025-07-14 09:36:06'),
('2403311061', 'Irfan Ilham', 'TL24A', 1, NULL, '2025-07-14 09:36:06'),
('2403311062', 'Muhammad Fakhri Putra Nasution', 'TL24A', 1, NULL, '2025-07-14 09:36:06'),
('2403311063', 'Muhamad Rafi Effendi', 'TL24D', 1, NULL, '2025-07-14 09:36:06'),
('2403311064', 'Maharani', 'TL24A', 1, NULL, '2025-07-14 09:36:06'),
('2403311065', 'Muhammad Zaidan', 'TL24D', 1, NULL, '2025-07-14 09:36:06'),
('2403311066', 'Muhamad Iqbal Iqhwani', 'TL24C', 1, NULL, '2025-07-14 09:36:06'),
('2403311067', 'Alef Pierre Menahem', 'TL24C', 1, NULL, '2025-07-14 09:36:06'),
('2403311068', 'Adi Sasmita', 'TL24B', 1, NULL, '2025-07-14 09:36:06'),
('2403311069', 'Julian Stevanus Ambarita', 'TL24B', 1, NULL, '2025-07-14 09:36:06'),
('2403311071', 'Arya Yodha Bimanggara', 'TL24D', 1, NULL, '2025-07-14 09:36:06'),
('2403311072', 'Muhammad Daffa Dhiya Hermaya', 'TL24B', 1, NULL, '2025-07-14 09:36:06'),
('2403311073', 'Rakha Arya Putra', 'TL24A', 1, NULL, '2025-07-14 09:36:06'),
('2403311074', 'Abdulah Azam', 'TL24A', 1, NULL, '2025-07-14 09:36:06'),
('2403311075', 'Muhammad Akmal Abrar', 'TL24B', 1, NULL, '2025-07-14 09:36:06'),
('2403311076', 'Dhafi Rasya Muhammad', 'TL24C', 1, NULL, '2025-07-14 09:36:06'),
('2403311077', 'Benediktus Dwi Andhika', 'TL24C', 1, NULL, '2025-07-14 09:36:06'),
('2403311078', 'Naufal Ammar', 'TL24A', 1, NULL, '2025-07-14 09:36:06'),
('2403311079', 'Michael Arbiantoni Rokhim', 'TL24C', 1, NULL, '2025-07-14 09:36:06'),
('2403311080', 'Muhammad Rafly Hamza', 'TL24D', 1, NULL, '2025-07-14 09:36:06'),
('2403311081', 'Muhammad Rizki Maulana', 'TL24D', 1, NULL, '2025-07-14 09:36:06'),
('2403311083', 'Andhika Nugroho Alfaridzi', 'TL24C', 1, NULL, '2025-07-14 09:36:06'),
('2403311084', 'Pandu Patriadapa', 'TL24B', 1, NULL, '2025-07-14 09:36:06'),
('2403311085', 'Shofwan Hadyan Devano', 'TL24D', 1, NULL, '2025-07-14 09:36:06'),
('2403311086', 'Wafi Azmi Ibrahim', 'TL24B', 1, NULL, '2025-07-14 09:36:06'),
('2403311087', 'Naufal Syauki Al Ghifari', 'TL24B', 1, NULL, '2025-07-14 09:36:06'),
('2403311088', 'Davin Ali', 'TL24A', 1, NULL, '2025-07-14 09:36:06'),
('2403311089', 'Irfan Hakim', 'TL24D', 1, NULL, '2025-07-14 09:36:06'),
('2403311090', 'Robby Syaoki Martida', 'TL24C', 1, NULL, '2025-07-14 09:36:06'),
('2403311091', 'Muhammad Rizky Fatiha', 'TL24A', 1, NULL, '2025-07-14 09:36:06'),
('2403311092', 'Habibi Kz', 'TL24B', 1, NULL, '2025-07-14 09:36:06'),
('2403311093', 'Rizky Hendriyawan', 'TL24B', 1, NULL, '2025-07-14 09:36:06'),
('2403311094', 'Muhamad Farhan Milansyah', 'TL24D', 1, NULL, '2025-07-14 09:36:06'),
('2403411001', 'ABDUL ROHMAN KAMIL', 'TOLI1A', 1, NULL, '2025-10-15 10:46:23'),
('2403411002', 'ABDUL KHOLIQ', 'TOLI1B', 1, NULL, '2025-10-14 15:49:47'),
('2403411003', 'MUHAMMAD FARREL FRITZY', 'TOLI1A', 1, NULL, '2025-10-15 10:46:23'),
('2403411004', 'MUHAMAD IJLAL', 'TOLI1B', 1, NULL, '2025-10-14 15:49:47'),
('2403411005', 'BELA DWI JAYANTI', 'TOLI1A', 1, NULL, '2025-10-15 10:46:23'),
('2403411006', 'MASANDA DWI AISYAH', 'TOLI1A', 1, NULL, '2025-10-15 10:46:23'),
('2403411007', 'MAHDI ARYA SAHPUTRA', 'TOLI1A', 1, NULL, '2025-10-15 10:46:23'),
('2403411008', 'MUHAMMAD ILHAM FADILAH', 'TOLI1A', 1, NULL, '2025-10-15 10:46:23'),
('2403411009', 'FIRHAN MAULANA SOPIAN', 'TOLI1A', 1, NULL, '2025-10-15 10:46:23'),
('2403411010', 'ADAM ZULBAHRY', 'TOLI1B', 1, NULL, '2025-10-14 15:49:47'),
('2403411011', 'KAUTSAR NAYIF TAUFIQURRAHMAN', 'TOLI1B', 1, NULL, '2025-10-14 15:49:47'),
('2403411012', 'RIZKY ALIEF FADILLAH', 'TOLI1A', 1, NULL, '2025-10-15 10:46:23'),
('2403411013', 'CAHYA RIZKY RAMADHANI', 'TOLI1A', 1, NULL, '2025-10-15 10:46:23'),
('2403411014', 'SITI SARAH ZAHIRAH RIZKANSYAH', 'TOLI1B', 1, NULL, '2025-10-14 15:49:47'),
('2403411015', 'PANJI ADHIKARA', 'TOLI1A', 1, NULL, '2025-10-15 10:46:23'),
('2403411016', 'FITRAH CAHYO SYACHPUTRA', 'TOLI1B', 1, NULL, '2025-10-14 15:49:47'),
('2403411017', 'MUHAMMAD FAIQ AL MUFLIH', 'TOLI1A', 1, NULL, '2025-10-15 10:46:23'),
('2403411018', 'PUTRI TIARA CANTIKA', 'TOLI1B', 1, NULL, '2025-10-14 15:49:47'),
('2403411019', 'MUHAMMAD RIZKY SYA\'BANI', 'TOLI1B', 1, NULL, '2025-10-14 15:49:47'),
('2403411020', 'Aisyah Anggraini Putri', 'TOLI1A', 1, NULL, '2025-10-15 10:46:23'),
('2403411021', 'Azrey Fadhelhuda', 'TOLI1B', 1, NULL, '2025-10-14 15:49:47'),
('2403411022', 'MARCELLINO SITOMPUL', 'TOLI1B', 1, NULL, '2025-10-14 15:49:47'),
('2403411023', 'TRI ARDI WIBOWO', 'TOLI1B', 1, NULL, '2025-10-14 15:49:47'),
('2403411024', 'CHANDRA NOVAREANSYAH', 'TOLI1B', 1, NULL, '2025-10-14 15:49:47'),
('2403411025', 'ILLBE JIHADIN WILEN', 'TOLI1A', 1, NULL, '2025-10-15 10:46:23'),
('2403411026', 'RAFFA AMMAR MEINDRA', 'TOLI1B', 1, NULL, '2025-10-14 15:49:47'),
('2403411027', 'GHATHAFAN WIDAD AKBAR', 'TOLI1A', 1, NULL, '2025-10-15 10:46:23'),
('2403411028', 'DANI PRASETIYO', 'TOLI1A', 1, NULL, '2025-10-15 10:46:23'),
('2403411029', 'MIRZA ISWANDRIAN KAUTSAR', 'TOLI1B', 1, NULL, '2025-10-14 15:49:47'),
('2403411030', 'MUHAMMAD ARI MAHESA', 'TOLI1A', 1, NULL, '2025-10-15 10:46:23'),
('2403411031', 'DIKA RIZKI ISNANTO', 'TOLI1A', 1, NULL, '2025-10-15 10:46:23'),
('2403411032', 'SULTAN ARIQ AQIL HIKMATIAR', 'TOLI1A', 1, NULL, '2025-10-15 10:46:23'),
('2403411033', 'HATIF NAWFAL IDHAM', 'TOLI1B', 1, NULL, '2025-10-14 15:49:47'),
('2403411034', 'BAYU SATRIO ABDILLAH', 'TOLI1B', 1, NULL, '2025-10-14 15:49:47'),
('2403411035', 'MOCH. RIFCHI ANUGRAH', 'TOLI1A', 1, NULL, '2025-10-15 10:46:23'),
('2403411036', 'ALI RALI JANI', 'TOLI1B', 1, NULL, '2025-10-14 15:49:47'),
('2403411037', 'DZIKRI DWI FIRMANSYAH', 'TOLI1B', 1, NULL, '2025-10-14 15:49:47'),
('2403411038', 'MUHAMMAD AZZAM AL FATIH', 'TOLI1B', 1, NULL, '2025-10-14 15:49:47'),
('2403411039', 'RAFAEL PARNINGOTAN SITORUS', 'TOLI1A', 1, NULL, '2025-10-15 10:46:23'),
('2403411040', 'MUHAMMAD FAIRUS AZFAR ARISANDI', 'TOLI1B', 1, NULL, '2025-10-14 15:49:47'),
('2403411041', 'DARA RESENDRIA ANDANI', 'TOLI1B', 1, NULL, '2025-10-14 15:49:47'),
('2403411042', 'AHMAD BUSTHOMI', 'TOLI1A', 1, NULL, '2025-10-15 10:46:23'),
('2403411043', 'A.NAUVAL FAUZAN', 'TOLI1A', 1, NULL, '2025-10-15 10:46:23'),
('2403411044', 'MUHAMMAD IKHWAN GILANG SAPUTRA', 'TOLI1B', 1, NULL, '2025-10-14 15:49:47'),
('2403421001', 'Ernawati', 'BM2B', 1, NULL, '2025-10-14 12:12:30'),
('2403421002', 'Salwa Azhar Nursyifa', 'BM2A', 1, NULL, '2025-10-15 16:07:43'),
('2403421003', 'Muhammad Rafly Fadilla', 'BM2B', 1, NULL, '2025-10-14 12:12:30'),
('2403421004', 'Ahmad Afif Prasetiyo', 'BM2A', 1, NULL, '2025-10-15 16:07:43'),
('2403421005', 'Novia Anggini Handayani', 'BM2B', 1, NULL, '2025-10-14 12:12:30'),
('2403421006', 'Mochamad Remano Darusatwiko', 'BM2A', 1, NULL, '2025-10-15 16:07:43'),
('2403421007', 'Muhamad Ariq', 'BM2A', 1, NULL, '2025-10-15 16:07:43'),
('2403421008', 'Novianty Fatma', 'BM2B', 1, NULL, '2025-10-14 12:12:30'),
('2403421009', 'Flemon Tigor Tri Sinaga', 'BM2B', 1, NULL, '2025-10-14 12:12:30'),
('2403421010', 'Indira Putri Ayu Awaliah', 'BM2B', 1, NULL, '2025-10-14 12:12:30'),
('2403421011', 'Muhammad Syarahil Kadafi', 'BM2B', 1, NULL, '2025-10-14 12:12:30'),
('2403421012', 'Muhammad Rakha Pratama', 'BM2B', 1, NULL, '2025-10-14 12:12:30'),
('2403421013', 'Mutiya Laila Fitri', 'BM2A', 1, NULL, '2025-10-15 16:07:43'),
('2403421014', 'Dika Ariel Ramadhan', 'BM2A', 1, NULL, '2025-10-15 16:07:43'),
('2403421015', 'Elisa Rajaguk Guk', 'BM2B', 1, NULL, '2025-10-14 12:12:30'),
('2403421016', 'Dimas Rizky Saputra', 'BM2B', 1, NULL, '2025-10-14 12:12:30'),
('2403421017', 'Desta Fachruddin', 'BM2A', 1, NULL, '2025-10-15 16:07:43'),
('2403421018', 'Musthafa Husein Lubis', 'BM2B', 1, NULL, '2025-10-14 12:12:30'),
('2403421019', 'Muhamad Fadilah', 'BM2A', 1, NULL, '2025-10-15 16:07:43'),
('2403421020', 'Ratu Jelita', 'BM2A', 1, NULL, '2025-10-15 16:07:43'),
('2403421021', 'Risma Khairiyah', 'BM2B', 1, NULL, '2025-10-14 12:12:30'),
('2403421022', 'Riviera Rafa Andara', 'BM2A', 1, NULL, '2025-10-15 16:07:43'),
('2403421023', 'Rezqia Vanessa Putri', 'BM2A', 1, NULL, '2025-10-15 16:07:43'),
('2403421024', 'Riani Rahmadhani', 'BM2A', 1, NULL, '2025-10-15 16:07:43'),
('2403421025', 'Arino Muharromly Febriyansah', 'BM2B', 1, NULL, '2025-10-14 12:12:30'),
('2403421026', 'Muhammad Nawfal Rafi Nayyara', 'BM2A', 1, NULL, '2025-10-15 16:07:43'),
('2403421027', 'Khoirunnisa Fitria Azzahra', 'BM2A', 1, NULL, '2025-10-15 16:07:43'),
('2403421028', 'Ahmad Rahid Billah', 'BM2B', 1, NULL, '2025-10-14 12:12:30'),
('2403421029', 'Shafa Nada Azzahra', 'BM2B', 1, NULL, '2025-10-14 12:12:30'),
('2403421030', 'Samuel Benedich Silalahi', 'BM2B', 1, NULL, '2025-10-14 12:12:30'),
('2403421031', 'Jonathan Christopher S. Depari', 'BM2A', 1, NULL, '2025-10-15 16:07:43'),
('2403421032', 'Muhammad Rasyid Alif Hidayat', 'BM2B', 1, NULL, '2025-10-14 12:12:30'),
('2403421033', 'Muhammad Novansya', 'BM2A', 1, NULL, '2025-10-15 16:07:43'),
('2403421034', 'Muhammad Hisyam Dzakhwan', 'BM2A', 1, NULL, '2025-10-15 16:07:43'),
('2403421035', 'Rizka Maulidya Nurrahmah', 'BM2B', 1, NULL, '2025-10-14 12:12:30'),
('2403421036', 'Achmad Fathin Rafiansyah', 'BM2B', 1, NULL, '2025-10-14 12:12:30'),
('2403421037', 'Adlin Naufal Hakim', 'BM2A', 1, NULL, '2025-10-15 16:07:43'),
('2403421038', 'Rizky Achmad Thayyar', 'BM2A', 1, NULL, '2025-10-15 16:07:43'),
('2403421039', 'Arya Wahyu Mahardika', 'BM2B', 1, NULL, '2025-10-14 12:12:30'),
('2403421040', 'Shafira Alya Putri', 'BM2B', 1, NULL, '2025-10-14 12:12:30'),
('2403421041', 'Raka Rihhadatulaisy Nawawi', 'BM2A', 1, NULL, '2025-10-15 16:07:43'),
('2403421042', 'Muhammad Zuhair', 'BM2B', 1, NULL, '2025-10-14 12:12:30'),
('2403421043', 'Jeniffer Tirza Ampugo', 'BM2A', 1, NULL, '2025-10-15 16:07:43'),
('2403421044', 'Shaka Dewa Adhikatama', 'BM2B', 1, NULL, '2025-10-14 12:12:30'),
('2403421045', 'Nova Dwi Riyanti', 'BM2A', 1, NULL, '2025-10-15 16:07:43'),
('2403421046', 'Astuti', 'BM2A', 1, NULL, '2025-10-15 16:07:43');

-- --------------------------------------------------------

--
-- Table structure for table `prodi`
--

CREATE TABLE `prodi` (
  `nama_prodi` varchar(20) NOT NULL,
  `kepanjangan_prodi` varchar(100) NOT NULL,
  `tahun_angkatan` varchar(9) DEFAULT NULL,
  `created_at` timestamp NOT NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `prodi`
--

INSERT INTO `prodi` (`nama_prodi`, `kepanjangan_prodi`, `tahun_angkatan`, `created_at`) VALUES
('BM2A', 'BM2A', '2024/2025', '2025-10-14 11:59:27'),
('BM2B', 'Broadband Multimedia 2B', '2022/2023', '2025-10-14 12:08:44'),
('BM4A', 'Broadband Multimedia 4A', '2024/2025', '2025-10-14 12:08:44'),
('BM4B', 'Broadband Multimedia 4B', '2024/2025', '2025-10-14 12:08:44'),
('BM6A', 'Broadband Multimedia 6A', '2022/2023', '2025-10-14 12:08:44'),
('BM6B', 'Broadband Multimedia 6B', '2022/2023', '2025-10-14 12:08:44'),
('BM8A', 'Broadband Multimedia 8A', '2020/2021', '2025-10-14 12:08:44'),
('BM8B', 'Broadband Multimedia 8B', '2020/2021', '2025-10-14 12:08:44'),
('TL22A', 'TL22A', '2022/2023', '2025-10-15 10:46:43'),
('TL22B', 'Teknik Listrik 22B', '2022/2023', '2025-09-25 14:41:13'),
('TL22C', 'Teknik Listrik 22C', '2022/2023', '2025-09-25 14:41:13'),
('TL22D', 'Teknik Listrik 22D', '2022/2023', '2025-09-25 14:41:13'),
('TL23A', 'Teknik Listrik 23A', '2023/2024', '2025-09-25 14:41:13'),
('TL23B', 'Teknik Listrik 23B', '2023/2024', '2025-09-25 14:41:13'),
('TL23C', 'Teknik Listrik 23C', '2023/2024', '2025-09-25 14:41:13'),
('TL23D', 'Teknik Listrik 23D', '2023/2024', '2025-09-25 14:41:13'),
('TL24A', 'Teknik Listrik 24A', '2024/2025', '2025-09-25 14:41:13'),
('TL24B', 'Teknik Listrik 24B', '2024/2025', '2025-09-25 14:41:13'),
('TL24C', 'Teknik Listrik 24C', '2024/2025', '2025-09-25 14:41:13'),
('TL24D', 'Teknik Listrik 24D', '2024/2025', '2025-09-25 14:41:13'),
('TOLI1A', 'TOLI1A', '2024/2025', '2025-10-15 10:46:23'),
('TOLI1B', 'TOLI1B', '2024/2025', '2025-10-14 15:49:47'),
('TOLI3A', 'TOLI3A', '2023/2024', '2025-10-14 15:49:47'),
('TOLI3B', 'TOLI3B', '2023/2024', '2025-10-14 15:49:47'),
('TOLI5A', 'TOLI5A', '2022/2023', '2025-10-14 15:49:47'),
('TOLI5B', 'TOLI5B', '2022/2023', '2025-10-14 15:49:47');

-- --------------------------------------------------------

--
-- Table structure for table `ruangan`
--

CREATE TABLE `ruangan` (
  `id_ruangan` int(11) NOT NULL,
  `nomor_ruangan` varchar(20) NOT NULL,
  `gedung` varchar(50) DEFAULT NULL,
  `created_at` timestamp NOT NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `ruangan`
--

INSERT INTO `ruangan` (`id_ruangan`, `nomor_ruangan`, `gedung`, `created_at`) VALUES
(1, 'Lab Komputer 1', 'Gedung A', '2025-07-14 10:08:00'),
(2, 'Lab Komputer 2', 'Gedung A', '2025-07-14 10:08:00'),
(3, 'Lab Multimedia', 'Gedung B', '2025-07-14 10:08:00'),
(4, 'Studio Foto', 'Gedung B', '2025-07-14 10:08:00'),
(5, 'Studio Audio', 'Gedung B', '2025-07-14 10:08:00'),
(6, 'Lab Audio', 'Gedung B', '2025-07-14 10:08:00'),
(7, 'Lab Mobile', 'Gedung A', '2025-07-14 10:08:00'),
(8, 'Lab Robotika', 'Gedung C', '2025-07-14 10:08:00'),
(9, 'Lab Elektronika', 'Gedung C', '2025-07-14 10:08:00'),
(10, 'Workshop', 'Gedung C', '2025-07-14 10:08:00'),
(11, 'Ruang Aula', 'Gedung A', '2025-07-14 10:08:00'),
(12, 'Ruang Meeting', 'Gedung B', '2025-07-14 10:08:00'),
(13, 'Lab Fisika', 'Gedung D', '2025-07-14 10:08:00'),
(14, 'Lab Kimia', 'Gedung D', '2025-07-14 10:08:00'),
(15, 'Lab Biologi', 'Gedung D', '2025-07-14 10:08:00'),
(16, 'Perpustakaan', 'Gedung D', '2025-07-14 10:08:00'),
(17, 'Ruang Seminar', 'Gedung D', '2025-07-14 10:08:00'),
(18, 'Lab Teknik Sipil', 'Gedung E', '2025-07-14 10:08:00'),
(19, 'Lab Mesin', 'Gedung E', '2025-07-14 10:08:00'),
(20, 'Workshop Teknik', 'Gedung E', '2025-07-14 10:08:00'),
(21, 'Ruang Kuliah 1', 'Gedung E', '2025-07-14 10:08:00'),
(22, 'Ruang Kuliah 2', 'Gedung E', '2025-07-14 10:08:00');

-- --------------------------------------------------------

--
-- Table structure for table `transaksi`
--

CREATE TABLE `transaksi` (
  `peminjaman_id` int(11) NOT NULL,
  `id_barang` int(11) DEFAULT NULL,
  `nim` varchar(50) DEFAULT NULL,
  `nip` varchar(50) DEFAULT NULL,
  `jadwal_id` int(11) DEFAULT NULL,
  `admin_id_checkout` int(11) DEFAULT NULL,
  `waktu_checkout` datetime NOT NULL DEFAULT current_timestamp(),
  `waktu_pengembalian_dijanjikan` datetime NOT NULL,
  `countdown_expiry` datetime DEFAULT NULL,
  `waktu_pengembalian_sebenarnya` datetime DEFAULT NULL,
  `admin_id_checkin` int(11) DEFAULT NULL,
  `status_peminjaman` enum('pending','accepted','dipinjam','dikembalikan','terlambat','hilang','rusak_saat_pengembalian') NOT NULL,
  `notes_checkout` text DEFAULT NULL,
  `notes_checkin` text DEFAULT NULL,
  `created_at` timestamp NOT NULL DEFAULT current_timestamp(),
  `updated_at` timestamp NOT NULL DEFAULT current_timestamp() ON UPDATE current_timestamp(),
  `nama_prodi` varchar(50) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `transaksi`
--

INSERT INTO `transaksi` (`peminjaman_id`, `id_barang`, `nim`, `nip`, `jadwal_id`, `admin_id_checkout`, `waktu_checkout`, `waktu_pengembalian_dijanjikan`, `countdown_expiry`, `waktu_pengembalian_sebenarnya`, `admin_id_checkin`, `status_peminjaman`, `notes_checkout`, `notes_checkin`, `created_at`, `updated_at`, `nama_prodi`) VALUES
(1, NULL, '2103311024', NULL, NULL, NULL, '2025-09-26 02:22:46', '2025-09-25 19:37:46', NULL, '2025-09-26 02:25:33', NULL, 'dikembalikan', '{\"lecturer_nip\":\"198003201234567892\",\"lecturer_name\":\"Dr. Budi Prasetyo, S.T., M.T.\",\"class_id\":5,\"class_name\":\"Elektronika Daya\",\"expiry_time\":\"2025-09-25T19:37:46.585Z\",\"request_type\":\"borrow_request\"}', 'Otomatis ditolak: Tidak datang dalam waktu 15 menit', '2025-09-25 19:22:46', '2025-09-25 19:25:33', 'TL22B'),
(2, NULL, '2103311024', NULL, 6, NULL, '2025-09-26 02:40:10', '2025-09-18 19:40:00', NULL, '2025-09-26 02:43:23', NULL, 'dikembalikan', '{\"lecturer_nip\":\"198003201234567892\",\"lecturer_name\":\"Dr. Budi Prasetyo, S.T., M.T.\",\"class_id\":1,\"class_name\":\"Elektronika Dasar\",\"return_time\":\"2025-09-18T19:40:00.000Z\",\"request_type\":\"borrow_request\"}', 'Otomatis ditolak: Tidak datang dalam waktu 15 menit', '2025-09-25 19:40:10', '2025-09-25 19:43:23', 'TL22A'),
(3, NULL, '2103311024', NULL, 7, NULL, '2025-09-26 02:41:23', '2025-09-25 19:41:00', NULL, '2025-09-26 02:43:23', NULL, 'dikembalikan', '{\"lecturer_nip\":\"197808121234567894\",\"lecturer_name\":\"Dr. Hendro Wicaksono, S.T., M.Sc.\",\"class_id\":1,\"class_name\":\"Elektronika Dasar\",\"return_time\":\"2025-09-25T19:41:00.000Z\",\"request_type\":\"borrow_request\"}', 'Otomatis ditolak: Tidak datang dalam waktu 15 menit', '2025-09-25 19:41:23', '2025-09-25 19:43:23', 'TL22A'),
(4, NULL, '2103311024', NULL, 3, NULL, '2025-09-26 02:47:55', '2025-09-25 19:47:00', NULL, '2025-09-26 02:48:23', NULL, 'dikembalikan', '{\"lecturer_nip\":\"198312281234567901\",\"lecturer_name\":\"Dr. Hani Susanti, S.T., M.T.\",\"class_id\":4,\"class_name\":\"Kendali Industri\",\"return_time\":\"2025-09-25T19:47:00.000Z\",\"request_type\":\"borrow_request\"}', 'Otomatis ditolak: Tidak datang dalam waktu 15 menit', '2025-09-25 19:47:55', '2025-09-25 19:48:23', 'TL22C'),
(5, 19, '2103311061', NULL, 3, NULL, '2025-09-26 03:02:45', '2025-09-25 19:56:00', NULL, '2025-09-26 03:05:13', NULL, 'dikembalikan', '{\"lecturer_nip\":\"199015041234567907\",\"lecturer_name\":\"Dr. Nina Kurnia, S.T., M.Sc.\",\"class_id\":13,\"class_name\":\"Mikroprosesor\",\"return_time\":\"2025-09-25T19:56:00.000Z\",\"request_type\":\"borrow_request\"}', 'Otomatis ditolak: Tidak datang dalam waktu 15 menit', '2025-09-25 20:02:45', '2025-09-25 20:05:13', 'TL23C'),
(6, 17, '2103311087', NULL, 2, NULL, '2025-09-26 03:03:34', '2025-09-26 20:03:00', NULL, '2025-09-26 03:05:34', 1, 'dikembalikan', '{\"lecturer_nip\":\"198913231234567906\",\"lecturer_name\":\"Ir. Muhammad Rahman, M.T.\",\"class_id\":11,\"class_name\":\"Teknik Antena\",\"return_time\":\"2025-09-26T20:03:00.000Z\",\"request_type\":\"borrow_request\"}', 'Ditolak oleh admin: gembel', '2025-09-25 20:03:34', '2025-09-25 20:05:34', 'TL24C'),
(7, 28, '2103311087', NULL, 16, NULL, '2025-09-26 03:05:38', '2025-09-25 20:04:00', NULL, '2025-09-26 03:14:42', NULL, 'dikembalikan', '{\"lecturer_nip\":\"199116151234567908\",\"lecturer_name\":\"Dra. Olivia Putri, M.T.\",\"class_id\":8,\"class_name\":\"Sistem Kontrol\",\"return_time\":\"2025-09-25T20:04:00.000Z\",\"request_type\":\"borrow_request\"}', 'Otomatis ditolak: Tidak datang dalam waktu 15 menit', '2025-09-25 20:05:38', '2025-09-25 20:14:42', 'TL24A'),
(8, 15, '2103311061', NULL, 4, 1, '2025-09-26 03:09:55', '2025-09-26 20:09:55', NULL, NULL, NULL, 'terlambat', '{\"lecturer_nip\":\"199015041234567907\",\"lecturer_name\":\"Dr. Nina Kurnia, S.T., M.Sc.\",\"class_id\":8,\"class_name\":\"Sistem Kontrol\",\"return_time\":\"2025-09-26T20:06:00.000Z\",\"request_type\":\"borrow_request\",\"completed_at\":\"2025-09-25T20:09:55.806Z\",\"approved_by_admin\":1}', ' | Status otomatis: Belum dikembalikan (terlambat)', '2025-09-25 20:07:01', '2025-09-26 19:39:37', 'TL23B'),
(10, 10, '2103311087', NULL, 9, 1, '2025-09-27 22:50:54', '2025-09-28 15:50:54', NULL, NULL, NULL, 'terlambat', '{\"lecturer_nip\":\"197903251234567898\",\"lecturer_name\":\"Dr. Eko Prasetyo, S.T., M.Eng.\",\"class_name\":\"Pemrograman Mikrokontroler\",\"class_id\":9,\"countdown_expiry\":\"2025-09-27T16:04:27.973Z\",\"actual_return_date\":\"2025-09-28T15:48:00.000Z\",\"request_type\":\"borrow_request\",\"validation_passed\":true,\"accepted_at\":\"2025-09-27T15:49:38.253Z\",\"accepted_by_admin\":1,\"student_arrived_at\":\"2025-09-27T15:49:38.253Z\",\"status\":\"ready_for_barcode_scan\",\"completed_at\":\"2025-09-27T15:50:54.988Z\",\"approved_by_admin\":1,\"barcode_scanned_at\":\"2025-09-27T15:50:54.988Z\"}', ' | Status otomatis: Belum dikembalikan (terlambat)', '2025-09-27 15:49:27', '2025-09-29 06:50:56', 'TL24A'),
(11, 22, '2103311087', NULL, 9, 1, '2025-09-27 23:14:40', '2025-09-28 16:14:40', NULL, NULL, NULL, 'terlambat', '{\"lecturer_nip\":\"197903251234567898\",\"lecturer_name\":\"Dr. Eko Prasetyo, S.T., M.Eng.\",\"class_name\":\"Pemrograman Mikrokontroler\",\"class_id\":9,\"countdown_expiry\":\"2025-09-27T16:28:58.733Z\",\"actual_return_date\":\"2025-09-28T16:13:00.000Z\",\"request_type\":\"borrow_request\",\"validation_passed\":true,\"accepted_at\":\"2025-09-27T16:14:04.677Z\",\"accepted_by_admin\":1,\"student_arrived_at\":\"2025-09-27T16:14:04.677Z\",\"status\":\"ready_for_barcode_scan\",\"completed_at\":\"2025-09-27T16:14:40.160Z\",\"approved_by_admin\":1,\"barcode_scanned_at\":\"2025-09-27T16:14:40.160Z\"}', ' | Status otomatis: Belum dikembalikan (terlambat)', '2025-09-27 16:13:58', '2025-09-29 06:50:56', 'TL24A'),
(15, 29, '2203311007', NULL, 4, 1, '2025-10-10 20:50:06', '2025-10-11 13:50:06', NULL, NULL, NULL, 'terlambat', '{\"lecturer_nip\":\"198105051234567893\",\"lecturer_name\":\"Dra. Maya Sari, M.T.\",\"class_name\":\"Kendali Industri\",\"countdown_expiry\":\"2025-10-10T14:04:30.979Z\",\"actual_return_date\":\"2025-10-11T13:47:00.000Z\",\"request_type\":\"borrow_request\",\"validation_passed\":true,\"accepted_at\":\"2025-10-10T13:49:36.314Z\",\"accepted_by_admin\":1,\"student_arrived_at\":\"2025-10-10T13:49:36.314Z\",\"status\":\"ready_for_barcode_scan\",\"completed_at\":\"2025-10-10T13:50:06.823Z\",\"approved_by_admin\":1,\"barcode_scanned_at\":\"2025-10-10T13:50:06.823Z\"}', ' | Status otomatis: Belum dikembalikan (terlambat)', '2025-10-10 13:49:30', '2025-10-13 12:10:27', 'TL22D'),
(16, 12, '2203311007', NULL, 4, 1, '2025-10-10 20:54:02', '2025-10-11 13:54:02', NULL, NULL, NULL, 'terlambat', '{\"lecturer_nip\":\"198105051234567893\",\"lecturer_name\":\"Dra. Maya Sari, M.T.\",\"class_name\":\"Kendali Industri\",\"countdown_expiry\":\"2025-10-10T14:08:35.587Z\",\"actual_return_date\":\"2025-10-11T13:53:00.000Z\",\"request_type\":\"borrow_request\",\"validation_passed\":true,\"accepted_at\":\"2025-10-10T13:53:42.090Z\",\"accepted_by_admin\":1,\"student_arrived_at\":\"2025-10-10T13:53:42.090Z\",\"status\":\"ready_for_barcode_scan\",\"completed_at\":\"2025-10-10T13:54:02.781Z\",\"approved_by_admin\":1,\"barcode_scanned_at\":\"2025-10-10T13:54:02.781Z\"}', ' | Status otomatis: Belum dikembalikan (terlambat)', '2025-10-10 13:53:35', '2025-10-13 12:10:27', 'TL22D'),
(17, 17, '2203311007', NULL, 4, 1, '2025-10-10 21:08:37', '2025-10-11 14:08:37', NULL, NULL, NULL, 'terlambat', '{\"lecturer_nip\":\"198105051234567893\",\"lecturer_name\":\"Dra. Maya Sari, M.T.\",\"class_name\":\"Kendali Industri\",\"countdown_expiry\":\"2025-10-10T14:23:10.214Z\",\"actual_return_date\":\"2025-10-11T14:08:00.000Z\",\"request_type\":\"borrow_request\",\"validation_passed\":true,\"accepted_at\":\"2025-10-10T14:08:14.814Z\",\"accepted_by_admin\":1,\"student_arrived_at\":\"2025-10-10T14:08:14.814Z\",\"status\":\"ready_for_barcode_scan\",\"completed_at\":\"2025-10-10T14:08:37.411Z\",\"approved_by_admin\":1,\"barcode_scanned_at\":\"2025-10-10T14:08:37.411Z\"}', ' | Status otomatis: Belum dikembalikan (terlambat)', '2025-10-10 14:08:10', '2025-10-13 12:10:27', 'TL22D'),
(18, 13, '2203311007', NULL, 4, 1, '2025-10-10 21:38:25', '2025-10-11 14:38:25', NULL, NULL, NULL, 'terlambat', '{\"lecturer_nip\":\"198105051234567893\",\"lecturer_name\":\"Dra. Maya Sari, M.T.\",\"class_name\":\"Kendali Industri\",\"countdown_expiry\":\"2025-10-10T14:52:50.381Z\",\"actual_return_date\":\"2025-10-11T14:37:00.000Z\",\"request_type\":\"borrow_request\",\"validation_passed\":true,\"accepted_at\":\"2025-10-10T14:37:54.485Z\",\"accepted_by_admin\":1,\"student_arrived_at\":\"2025-10-10T14:37:54.485Z\",\"status\":\"ready_for_barcode_scan\",\"completed_at\":\"2025-10-10T14:38:25.070Z\",\"approved_by_admin\":1,\"barcode_scanned_at\":\"2025-10-10T14:38:25.070Z\"}', ' | Status otomatis: Belum dikembalikan (terlambat)', '2025-10-10 14:37:50', '2025-10-13 12:10:27', 'TL22D'),
(19, 34, '2203311007', NULL, 4, 1, '2025-10-10 21:46:12', '2025-10-11 14:46:12', NULL, NULL, NULL, 'terlambat', '{\"lecturer_nip\":\"198105051234567893\",\"lecturer_name\":\"Dra. Maya Sari, M.T.\",\"class_name\":\"Kendali Industri\",\"countdown_expiry\":\"2025-10-10T15:00:37.500Z\",\"actual_return_date\":\"2025-10-11T14:45:00.000Z\",\"request_type\":\"borrow_request\",\"validation_passed\":true,\"accepted_at\":\"2025-10-10T14:45:42.849Z\",\"accepted_by_admin\":1,\"student_arrived_at\":\"2025-10-10T14:45:42.849Z\",\"status\":\"ready_for_barcode_scan\",\"completed_at\":\"2025-10-10T14:46:12.179Z\",\"approved_by_admin\":1,\"barcode_scanned_at\":\"2025-10-10T14:46:12.179Z\"}', ' | Status otomatis: Belum dikembalikan (terlambat)', '2025-10-10 14:45:37', '2025-10-13 12:10:27', 'TL22D'),
(44, 35, '2003421032', NULL, 62, 1, '2025-10-18 22:28:29', '2025-10-19 15:28:29', NULL, NULL, NULL, 'terlambat', '{\"borrower_type\":\"student\",\"lecturer_nip\":\"198003201234567892\",\"lecturer_name\":\"Dr. Budi Prasetyo, S.T., M.T.\",\"original_nim\":\"2003421032\",\"original_name\":\"Christian Kevin Yohanes\",\"class_name\":\"Sistem Embedded\",\"class_id\":6,\"countdown_expiry\":\"2025-10-18T15:43:03.556Z\",\"actual_return_date\":\"2025-10-19T15:26:00.000Z\",\"request_type\":\"borrow_request\",\"validation_passed\":true,\"accepted_at\":\"2025-10-18T15:28:16.493Z\",\"accepted_by_admin\":1,\"student_arrived_at\":\"2025-10-18T15:28:16.493Z\",\"status\":\"ready_for_barcode_scan\",\"completed_at\":\"2025-10-18T15:28:29.192Z\",\"approved_by_admin\":1,\"barcode_scanned_at\":\"2025-10-18T15:28:29.192Z\"}', ' | Status otomatis: Belum dikembalikan (terlambat)', '2025-10-18 15:28:03', '2026-06-11 12:07:39', 'BM8B'),
(45, 7, NULL, '197001011234567890', 64, 1, '2025-10-18 22:31:49', '2025-10-19 15:31:49', NULL, NULL, NULL, 'dipinjam', '{\"borrower_type\":\"lecturer\",\"lecturer_nip\":\"197001011234567890\",\"lecturer_name\":\"Dr. Ahmad Santoso, S.T., M.T.\",\"original_nim\":\"197001011234567890\",\"original_name\":\"Dr. Ahmad Santoso, S.T., M.T.\",\"class_name\":\"Elektronika Dasar\",\"class_id\":1,\"countdown_expiry\":\"2025-10-18T15:44:52.244Z\",\"actual_return_date\":\"2025-10-19T15:29:00.000Z\",\"request_type\":\"borrow_request\",\"validation_passed\":true,\"accepted_at\":\"2025-10-18T15:30:01.222Z\",\"accepted_by_admin\":1,\"student_arrived_at\":\"2025-10-18T15:30:01.222Z\",\"status\":\"ready_for_barcode_scan\",\"completed_at\":\"2025-10-18T15:31:49.904Z\",\"approved_by_admin\":1,\"barcode_scanned_at\":\"2025-10-18T15:31:49.904Z\"}', NULL, '2025-10-18 15:29:52', '2025-10-18 15:31:49', 'TL22A'),
(46, 34, '2003421032', NULL, 62, 1, '2025-10-18 22:36:51', '2025-10-19 15:36:51', NULL, NULL, NULL, 'terlambat', '{\"borrower_type\":\"student\",\"lecturer_nip\":\"198003201234567892\",\"lecturer_name\":\"Dr. Budi Prasetyo, S.T., M.T.\",\"original_nim\":\"2003421032\",\"original_name\":\"Christian Kevin Yohanes\",\"class_name\":\"Sistem Embedded\",\"class_id\":6,\"countdown_expiry\":\"2025-10-18T15:51:29.754Z\",\"actual_return_date\":\"2025-10-19T15:36:00.000Z\",\"request_type\":\"borrow_request\",\"validation_passed\":true,\"accepted_at\":\"2025-10-18T15:36:42.029Z\",\"accepted_by_admin\":1,\"student_arrived_at\":\"2025-10-18T15:36:42.029Z\",\"status\":\"ready_for_barcode_scan\",\"completed_at\":\"2025-10-18T15:36:51.361Z\",\"approved_by_admin\":1,\"barcode_scanned_at\":\"2025-10-18T15:36:51.361Z\"}', ' | Status otomatis: Belum dikembalikan (terlambat)', '2025-10-18 15:36:29', '2026-06-11 12:07:39', 'BM8B'),
(47, 38, NULL, '197001011234567890', 64, 1, '2025-10-18 22:38:00', '2025-10-19 15:38:00', NULL, NULL, NULL, 'dipinjam', '{\"borrower_type\":\"lecturer\",\"lecturer_nip\":\"197001011234567890\",\"lecturer_name\":\"Dr. Ahmad Santoso, S.T., M.T.\",\"original_nim\":\"197001011234567890\",\"original_name\":\"Dr. Ahmad Santoso, S.T., M.T.\",\"class_name\":\"Elektronika Dasar\",\"class_id\":1,\"countdown_expiry\":\"2025-10-18T15:52:42.696Z\",\"actual_return_date\":\"2025-10-19T15:37:00.000Z\",\"request_type\":\"borrow_request\",\"validation_passed\":true,\"accepted_at\":\"2025-10-18T15:37:48.289Z\",\"accepted_by_admin\":1,\"student_arrived_at\":\"2025-10-18T15:37:48.289Z\",\"status\":\"ready_for_barcode_scan\",\"completed_at\":\"2025-10-18T15:38:00.887Z\",\"approved_by_admin\":1,\"barcode_scanned_at\":\"2025-10-18T15:38:00.887Z\"}', NULL, '2025-10-18 15:37:42', '2025-10-18 15:38:00', 'TL22A'),
(48, 1, '2303311047', NULL, 17, NULL, '2026-06-12 22:52:19', '2026-06-12 23:52:00', '2026-06-12 16:07:19', '2026-06-12 22:55:42', NULL, 'dikembalikan', '{\"borrower_type\":\"student\",\"lecturer_nip\":\"198913231234567906\",\"lecturer_name\":\"Ir. Muhammad Rahman, M.T.\",\"original_nim\":\"2303311047\",\"original_name\":\"Abdillah Afif Ibnu Chusen\",\"class_name\":\"Teknik PLC\",\"class_id\":17,\"countdown_expiry\":\"2026-06-12T16:07:19.765Z\",\"actual_return_date\":\"2026-06-12T23:52:00.000Z\",\"request_type\":\"borrow_request\",\"validation_passed\":true}', 'Otomatis ditolak: Tidak datang dalam waktu 15 menit', '2026-06-12 15:52:19', '2026-06-12 15:55:42', 'TL23A'),
(49, 1, '2303311008', NULL, 17, NULL, '2026-06-12 22:52:45', '2026-06-12 23:52:00', '2026-06-12 16:07:45', '2026-06-12 22:55:42', NULL, 'dikembalikan', '{\"borrower_type\":\"student\",\"lecturer_nip\":\"198913231234567906\",\"lecturer_name\":\"Ir. Muhammad Rahman, M.T.\",\"original_nim\":\"2303311008\",\"original_name\":\"Bagas Dellis Pratama\",\"class_name\":\"Teknik PLC\",\"class_id\":17,\"countdown_expiry\":\"2026-06-12T16:07:45.433Z\",\"actual_return_date\":\"2026-06-12T23:52:00.000Z\",\"request_type\":\"borrow_request\",\"validation_passed\":true}', 'Otomatis ditolak: Tidak datang dalam waktu 15 menit', '2026-06-12 15:52:45', '2026-06-12 15:55:42', 'TL23A'),
(50, 1, '2303311008', NULL, 17, 1, '2026-06-12 23:12:46', '2026-06-13 16:12:46', '2026-06-12 16:27:11', '2026-06-12 23:40:12', 1, 'dikembalikan', '{\"borrower_type\":\"student\",\"lecturer_nip\":\"198913231234567906\",\"lecturer_name\":\"Ir. Muhammad Rahman, M.T.\",\"original_nim\":\"2303311008\",\"original_name\":\"Bagas Dellis Pratama\",\"class_name\":\"Teknik PLC\",\"class_id\":17,\"countdown_expiry\":\"2026-06-12T16:27:11.183Z\",\"actual_return_date\":\"2026-06-12T23:52:00.000Z\",\"request_type\":\"borrow_request\",\"validation_passed\":true,\"accepted_at\":\"2026-06-12T16:12:38.679Z\",\"accepted_by_admin\":1,\"student_arrived_at\":\"2026-06-12T16:12:38.679Z\",\"status\":\"ready_for_barcode_scan\",\"completed_at\":\"2026-06-12T16:12:46.450Z\",\"approved_by_admin\":1,\"barcode_scanned_at\":\"2026-06-12T16:12:46.450Z\"}', 'Returned via barcode scan', '2026-06-12 16:12:11', '2026-06-12 16:40:12', 'TL23A'),
(51, 23, '2303311008', NULL, 17, 1, '2026-06-12 23:13:12', '2026-06-13 16:13:12', '2026-06-12 16:27:11', '2026-06-12 23:41:24', 1, 'dikembalikan', '{\"borrower_type\":\"student\",\"lecturer_nip\":\"198913231234567906\",\"lecturer_name\":\"Ir. Muhammad Rahman, M.T.\",\"original_nim\":\"2303311008\",\"original_name\":\"Bagas Dellis Pratama\",\"class_name\":\"Teknik PLC\",\"class_id\":17,\"countdown_expiry\":\"2026-06-12T16:27:11.183Z\",\"actual_return_date\":\"2026-06-12T23:52:00.000Z\",\"request_type\":\"borrow_request\",\"validation_passed\":true,\"accepted_at\":\"2026-06-12T16:13:04.761Z\",\"accepted_by_admin\":1,\"student_arrived_at\":\"2026-06-12T16:13:04.761Z\",\"status\":\"ready_for_barcode_scan\",\"completed_at\":\"2026-06-12T16:13:12.737Z\",\"approved_by_admin\":1,\"barcode_scanned_at\":\"2026-06-12T16:13:12.737Z\"}', 'Returned via barcode scan', '2026-06-12 16:12:11', '2026-06-12 16:41:24', 'TL23A'),
(52, 24, '2303311008', NULL, 17, 1, '2026-06-12 23:13:00', '2026-06-13 16:13:00', '2026-06-12 16:27:11', '2026-06-12 23:42:01', 1, 'dikembalikan', '{\"borrower_type\":\"student\",\"lecturer_nip\":\"198913231234567906\",\"lecturer_name\":\"Ir. Muhammad Rahman, M.T.\",\"original_nim\":\"2303311008\",\"original_name\":\"Bagas Dellis Pratama\",\"class_name\":\"Teknik PLC\",\"class_id\":17,\"countdown_expiry\":\"2026-06-12T16:27:11.183Z\",\"actual_return_date\":\"2026-06-12T23:52:00.000Z\",\"request_type\":\"borrow_request\",\"validation_passed\":true,\"accepted_at\":\"2026-06-12T16:12:51.632Z\",\"accepted_by_admin\":1,\"student_arrived_at\":\"2026-06-12T16:12:51.632Z\",\"status\":\"ready_for_barcode_scan\",\"completed_at\":\"2026-06-12T16:13:00.594Z\",\"approved_by_admin\":1,\"barcode_scanned_at\":\"2026-06-12T16:13:00.594Z\"}', 'Returned via barcode scan', '2026-06-12 16:12:11', '2026-06-12 16:42:01', 'TL23A'),
(53, 30, '2303311006', NULL, 17, NULL, '2026-06-12 23:15:54', '2026-06-12 23:59:00', '2026-06-12 16:30:54', '2026-06-12 23:16:17', 1, 'dikembalikan', '{\"borrower_type\":\"student\",\"lecturer_nip\":\"198913231234567906\",\"lecturer_name\":\"Ir. Muhammad Rahman, M.T.\",\"original_nim\":\"2303311006\",\"original_name\":\"Ananda Lula Trusena\",\"class_name\":\"Teknik PLC\",\"class_id\":17,\"countdown_expiry\":\"2026-06-12T16:30:54.498Z\",\"actual_return_date\":\"2026-06-12T23:59:00.000Z\",\"request_type\":\"borrow_request\",\"validation_passed\":true}', 'Ditolak oleh admin: reject', '2026-06-12 16:15:54', '2026-06-12 16:16:17', 'TL23A'),
(54, 23, '2203311040', NULL, 115, NULL, '2026-06-13 00:27:18', '2026-06-13 11:25:00', '2026-06-12 17:42:18', '2026-06-13 00:32:39', 1, 'dikembalikan', '{\"borrower_type\":\"student\",\"lecturer_nip\":\"197001011234567890\",\"lecturer_name\":\"Dr. Ahmad Santoso, S.T., M.T.\",\"original_nim\":\"2203311040\",\"original_name\":\"Abdurrahman Ramadhani\",\"class_name\":\"Elektronika Dasar\",\"class_id\":1,\"countdown_expiry\":\"2026-06-12T17:42:18.297Z\",\"actual_return_date\":\"2026-06-13T11:25:00.000Z\",\"request_type\":\"borrow_request\",\"validation_passed\":true}', 'Ditolak oleh admin: udah kepake', '2026-06-12 17:27:18', '2026-06-12 17:32:39', 'TL22A'),
(55, 24, '2203311040', NULL, 115, NULL, '2026-06-13 00:27:18', '2026-06-13 11:25:00', '2026-06-12 17:42:18', '2026-06-13 00:32:36', 1, 'dikembalikan', '{\"borrower_type\":\"student\",\"lecturer_nip\":\"197001011234567890\",\"lecturer_name\":\"Dr. Ahmad Santoso, S.T., M.T.\",\"original_nim\":\"2203311040\",\"original_name\":\"Abdurrahman Ramadhani\",\"class_name\":\"Elektronika Dasar\",\"class_id\":1,\"countdown_expiry\":\"2026-06-12T17:42:18.297Z\",\"actual_return_date\":\"2026-06-13T11:25:00.000Z\",\"request_type\":\"borrow_request\",\"validation_passed\":true}', 'Ditolak oleh admin: udah kepake', '2026-06-12 17:27:18', '2026-06-12 17:32:36', 'TL22A'),
(56, 5, '2203311040', NULL, 115, 1, '2026-06-13 00:32:15', '2026-06-13 17:32:15', '2026-06-12 17:42:18', '2026-06-13 00:33:18', 1, 'dikembalikan', '{\"borrower_type\":\"student\",\"lecturer_nip\":\"197001011234567890\",\"lecturer_name\":\"Dr. Ahmad Santoso, S.T., M.T.\",\"original_nim\":\"2203311040\",\"original_name\":\"Abdurrahman Ramadhani\",\"class_name\":\"Elektronika Dasar\",\"class_id\":1,\"countdown_expiry\":\"2026-06-12T17:42:18.297Z\",\"actual_return_date\":\"2026-06-13T11:25:00.000Z\",\"request_type\":\"borrow_request\",\"validation_passed\":true,\"accepted_at\":\"2026-06-12T17:32:10.800Z\",\"accepted_by_admin\":1,\"student_arrived_at\":\"2026-06-12T17:32:10.800Z\",\"status\":\"ready_for_barcode_scan\",\"completed_at\":\"2026-06-12T17:32:15.168Z\",\"approved_by_admin\":1,\"barcode_scanned_at\":\"2026-06-12T17:32:15.168Z\"}', 'Returned via barcode scan', '2026-06-12 17:27:18', '2026-06-12 17:33:18', 'TL22A'),
(57, 24, '2203311040', NULL, 115, 1, '2026-06-13 00:35:24', '2026-06-13 17:35:24', '2026-06-12 17:50:11', '2026-06-13 00:35:51', 1, 'dikembalikan', '{\"borrower_type\":\"student\",\"lecturer_nip\":\"197001011234567890\",\"lecturer_name\":\"Dr. Ahmad Santoso, S.T., M.T.\",\"original_nim\":\"2203311040\",\"original_name\":\"Abdurrahman Ramadhani\",\"class_name\":\"Elektronika Dasar\",\"class_id\":1,\"countdown_expiry\":\"2026-06-12T17:50:11.855Z\",\"actual_return_date\":\"2026-06-13T15:34:00.000Z\",\"request_type\":\"borrow_request\",\"validation_passed\":true,\"accepted_at\":\"2026-06-12T17:35:20.535Z\",\"accepted_by_admin\":1,\"student_arrived_at\":\"2026-06-12T17:35:20.535Z\",\"status\":\"ready_for_barcode_scan\",\"completed_at\":\"2026-06-12T17:35:24.916Z\",\"approved_by_admin\":1,\"barcode_scanned_at\":\"2026-06-12T17:35:24.916Z\"}', 'Returned via barcode scan', '2026-06-12 17:35:11', '2026-06-12 17:35:51', 'TL22A'),
(58, 24, '2203311040', NULL, 115, 1, '2026-06-13 00:37:55', '2026-06-13 17:37:55', '2026-06-12 17:52:10', '2026-06-13 00:38:50', 1, 'dikembalikan', '{\"borrower_type\":\"student\",\"lecturer_nip\":\"197001011234567890\",\"lecturer_name\":\"Dr. Ahmad Santoso, S.T., M.T.\",\"original_nim\":\"2203311040\",\"original_name\":\"Abdurrahman Ramadhani\",\"class_name\":\"Elektronika Dasar\",\"class_id\":1,\"countdown_expiry\":\"2026-06-12T17:52:10.179Z\",\"actual_return_date\":\"2026-06-13T16:37:00.000Z\",\"request_type\":\"borrow_request\",\"validation_passed\":true,\"accepted_at\":\"2026-06-12T17:37:33.126Z\",\"accepted_by_admin\":1,\"student_arrived_at\":\"2026-06-12T17:37:33.126Z\",\"status\":\"ready_for_barcode_scan\",\"completed_at\":\"2026-06-12T17:37:55.971Z\",\"approved_by_admin\":1,\"barcode_scanned_at\":\"2026-06-12T17:37:55.971Z\"}', 'Returned via barcode scan', '2026-06-12 17:37:10', '2026-06-12 17:38:50', 'TL22A'),
(59, 23, '2203311040', NULL, 115, NULL, '2026-06-13 00:40:13', '2026-06-13 16:40:00', '2026-06-12 17:55:13', '2026-06-13 00:40:49', 1, 'dikembalikan', '{\"borrower_type\":\"student\",\"lecturer_nip\":\"197001011234567890\",\"lecturer_name\":\"Dr. Ahmad Santoso, S.T., M.T.\",\"original_nim\":\"2203311040\",\"original_name\":\"Abdurrahman Ramadhani\",\"class_name\":\"Elektronika Dasar\",\"class_id\":1,\"countdown_expiry\":\"2026-06-12T17:55:13.779Z\",\"actual_return_date\":\"2026-06-13T16:40:00.000Z\",\"request_type\":\"borrow_request\",\"validation_passed\":true}', 'Ditolak oleh admin: direject', '2026-06-12 17:40:13', '2026-06-12 17:40:49', 'TL22A'),
(60, 24, '2203311040', NULL, 115, NULL, '2026-06-13 00:40:13', '2026-06-13 16:40:00', '2026-06-12 17:55:13', '2026-06-13 00:40:55', 1, 'dikembalikan', '{\"borrower_type\":\"student\",\"lecturer_nip\":\"197001011234567890\",\"lecturer_name\":\"Dr. Ahmad Santoso, S.T., M.T.\",\"original_nim\":\"2203311040\",\"original_name\":\"Abdurrahman Ramadhani\",\"class_name\":\"Elektronika Dasar\",\"class_id\":1,\"countdown_expiry\":\"2026-06-12T17:55:13.779Z\",\"actual_return_date\":\"2026-06-13T16:40:00.000Z\",\"request_type\":\"borrow_request\",\"validation_passed\":true}', 'Ditolak oleh admin: direject', '2026-06-12 17:40:13', '2026-06-12 17:40:55', 'TL22A'),
(61, 5, '2203311040', NULL, 115, NULL, '2026-06-13 00:40:13', '2026-06-13 16:40:00', '2026-06-12 17:55:13', '2026-06-13 00:40:41', 1, 'dikembalikan', '{\"borrower_type\":\"student\",\"lecturer_nip\":\"197001011234567890\",\"lecturer_name\":\"Dr. Ahmad Santoso, S.T., M.T.\",\"original_nim\":\"2203311040\",\"original_name\":\"Abdurrahman Ramadhani\",\"class_name\":\"Elektronika Dasar\",\"class_id\":1,\"countdown_expiry\":\"2026-06-12T17:55:13.779Z\",\"actual_return_date\":\"2026-06-13T16:40:00.000Z\",\"request_type\":\"borrow_request\",\"validation_passed\":true}', 'Ditolak oleh admin: direject', '2026-06-12 17:40:13', '2026-06-12 17:40:41', 'TL22A'),
(62, 23, '2203311040', NULL, 115, 1, '2026-06-13 00:49:30', '2026-06-13 17:49:30', '2026-06-12 18:03:06', '2026-06-13 00:50:03', 1, 'dikembalikan', '{\"borrower_type\":\"student\",\"lecturer_nip\":\"197001011234567890\",\"lecturer_name\":\"Dr. Ahmad Santoso, S.T., M.T.\",\"original_nim\":\"2203311040\",\"original_name\":\"Abdurrahman Ramadhani\",\"class_name\":\"Elektronika Dasar\",\"class_id\":1,\"countdown_expiry\":\"2026-06-12T18:03:06.183Z\",\"actual_return_date\":\"2026-06-13T15:47:00.000Z\",\"request_type\":\"borrow_request\",\"validation_passed\":true,\"accepted_at\":\"2026-06-12T17:48:37.712Z\",\"accepted_by_admin\":1,\"student_arrived_at\":\"2026-06-12T17:48:37.712Z\",\"status\":\"ready_for_barcode_scan\",\"completed_at\":\"2026-06-12T17:49:30.399Z\",\"approved_by_admin\":1,\"barcode_scanned_at\":\"2026-06-12T17:49:30.399Z\"}', 'Returned via barcode scan', '2026-06-12 17:48:06', '2026-06-12 17:50:03', 'TL22A'),
(63, 24, '2203311040', NULL, 115, NULL, '2026-06-13 00:48:06', '2026-06-13 15:47:00', '2026-06-12 18:03:06', '2026-06-13 00:48:36', 1, 'dikembalikan', '{\"borrower_type\":\"student\",\"lecturer_nip\":\"197001011234567890\",\"lecturer_name\":\"Dr. Ahmad Santoso, S.T., M.T.\",\"original_nim\":\"2203311040\",\"original_name\":\"Abdurrahman Ramadhani\",\"class_name\":\"Elektronika Dasar\",\"class_id\":1,\"countdown_expiry\":\"2026-06-12T18:03:06.183Z\",\"actual_return_date\":\"2026-06-13T15:47:00.000Z\",\"request_type\":\"borrow_request\",\"validation_passed\":true}', 'Ditolak oleh admin: ster', '2026-06-12 17:48:06', '2026-06-12 17:48:36', 'TL22A'),
(64, 5, '2203311040', NULL, 115, NULL, '2026-06-13 00:48:06', '2026-06-13 15:47:00', '2026-06-12 18:03:06', '2026-06-13 00:48:31', 1, 'dikembalikan', '{\"borrower_type\":\"student\",\"lecturer_nip\":\"197001011234567890\",\"lecturer_name\":\"Dr. Ahmad Santoso, S.T., M.T.\",\"original_nim\":\"2203311040\",\"original_name\":\"Abdurrahman Ramadhani\",\"class_name\":\"Elektronika Dasar\",\"class_id\":1,\"countdown_expiry\":\"2026-06-12T18:03:06.183Z\",\"actual_return_date\":\"2026-06-13T15:47:00.000Z\",\"request_type\":\"borrow_request\",\"validation_passed\":true}', 'Ditolak oleh admin: ster', '2026-06-12 17:48:06', '2026-06-12 17:48:31', 'TL22A'),
(65, 24, '2203311040', NULL, 115, 1, '2026-06-13 00:58:05', '2026-06-13 17:58:05', '2026-06-12 18:10:54', '2026-06-13 00:59:00', 1, 'dikembalikan', '{\"borrower_type\":\"student\",\"lecturer_nip\":\"197001011234567890\",\"lecturer_name\":\"Dr. Ahmad Santoso, S.T., M.T.\",\"original_nim\":\"2203311040\",\"original_name\":\"Abdurrahman Ramadhani\",\"class_name\":\"Elektronika Dasar\",\"class_id\":1,\"countdown_expiry\":\"2026-06-12T18:10:54.802Z\",\"actual_return_date\":\"2026-06-13T15:55:00.000Z\",\"request_type\":\"borrow_request\",\"validation_passed\":true,\"accepted_at\":\"2026-06-12T17:58:01.582Z\",\"accepted_by_admin\":1,\"student_arrived_at\":\"2026-06-12T17:58:01.582Z\",\"status\":\"ready_for_barcode_scan\",\"completed_at\":\"2026-06-12T17:58:05.359Z\",\"approved_by_admin\":1,\"barcode_scanned_at\":\"2026-06-12T17:58:05.359Z\"}', 'Returned via barcode scan', '2026-06-12 17:55:54', '2026-06-12 17:59:00', 'TL22A'),
(66, 27, '2203311040', NULL, 115, 1, '2026-06-13 00:57:19', '2026-06-13 17:57:19', '2026-06-12 18:10:54', '2026-06-13 00:58:55', 1, 'dikembalikan', '{\"borrower_type\":\"student\",\"lecturer_nip\":\"197001011234567890\",\"lecturer_name\":\"Dr. Ahmad Santoso, S.T., M.T.\",\"original_nim\":\"2203311040\",\"original_name\":\"Abdurrahman Ramadhani\",\"class_name\":\"Elektronika Dasar\",\"class_id\":1,\"countdown_expiry\":\"2026-06-12T18:10:54.802Z\",\"actual_return_date\":\"2026-06-13T15:55:00.000Z\",\"request_type\":\"borrow_request\",\"validation_passed\":true,\"accepted_at\":\"2026-06-12T17:56:57.046Z\",\"accepted_by_admin\":1,\"student_arrived_at\":\"2026-06-12T17:56:57.046Z\",\"status\":\"ready_for_barcode_scan\",\"completed_at\":\"2026-06-12T17:57:19.932Z\",\"approved_by_admin\":1,\"barcode_scanned_at\":\"2026-06-12T17:57:19.932Z\"}', 'Returned via barcode scan', '2026-06-12 17:55:54', '2026-06-12 17:58:55', 'TL22A'),
(67, 5, '2203311040', NULL, 115, 1, '2026-06-13 00:56:49', '2026-06-13 17:56:49', '2026-06-12 18:10:54', '2026-06-13 00:58:43', 1, 'dikembalikan', '{\"borrower_type\":\"student\",\"lecturer_nip\":\"197001011234567890\",\"lecturer_name\":\"Dr. Ahmad Santoso, S.T., M.T.\",\"original_nim\":\"2203311040\",\"original_name\":\"Abdurrahman Ramadhani\",\"class_name\":\"Elektronika Dasar\",\"class_id\":1,\"countdown_expiry\":\"2026-06-12T18:10:54.802Z\",\"actual_return_date\":\"2026-06-13T15:55:00.000Z\",\"request_type\":\"borrow_request\",\"validation_passed\":true,\"accepted_at\":\"2026-06-12T17:56:44.007Z\",\"accepted_by_admin\":1,\"student_arrived_at\":\"2026-06-12T17:56:44.007Z\",\"status\":\"ready_for_barcode_scan\",\"completed_at\":\"2026-06-12T17:56:49.796Z\",\"approved_by_admin\":1,\"barcode_scanned_at\":\"2026-06-12T17:56:49.796Z\"}', 'Returned via barcode scan', '2026-06-12 17:55:54', '2026-06-12 17:58:43', 'TL22A'),
(68, 24, '2203311040', NULL, 115, NULL, '2026-06-13 01:28:19', '2026-06-13 16:28:00', '2026-06-12 18:43:19', '2026-06-13 01:28:32', 1, 'dikembalikan', '{\"borrower_type\":\"student\",\"lecturer_nip\":\"197001011234567890\",\"lecturer_name\":\"Dr. Ahmad Santoso, S.T., M.T.\",\"original_nim\":\"2203311040\",\"original_name\":\"Abdurrahman Ramadhani\",\"class_name\":\"Elektronika Dasar\",\"class_id\":1,\"countdown_expiry\":\"2026-06-12T18:43:19.859Z\",\"actual_return_date\":\"2026-06-13T16:28:00.000Z\",\"request_type\":\"borrow_request\",\"validation_passed\":true}', 'Ditolak oleh admin: reject', '2026-06-12 18:28:19', '2026-06-12 18:28:32', 'TL22A'),
(69, 5, '2203311040', NULL, 115, NULL, '2026-06-13 01:28:19', '2026-06-13 16:28:00', '2026-06-12 18:43:19', '2026-06-13 01:28:32', 1, 'dikembalikan', '{\"borrower_type\":\"student\",\"lecturer_nip\":\"197001011234567890\",\"lecturer_name\":\"Dr. Ahmad Santoso, S.T., M.T.\",\"original_nim\":\"2203311040\",\"original_name\":\"Abdurrahman Ramadhani\",\"class_name\":\"Elektronika Dasar\",\"class_id\":1,\"countdown_expiry\":\"2026-06-12T18:43:19.859Z\",\"actual_return_date\":\"2026-06-13T16:28:00.000Z\",\"request_type\":\"borrow_request\",\"validation_passed\":true}', 'Ditolak oleh admin: reject', '2026-06-12 18:28:19', '2026-06-12 18:28:32', 'TL22A'),
(70, 23, '2203311040', NULL, 115, NULL, '2026-06-13 01:28:19', '2026-06-13 16:28:00', '2026-06-12 18:43:19', '2026-06-13 01:28:32', 1, 'dikembalikan', '{\"borrower_type\":\"student\",\"lecturer_nip\":\"197001011234567890\",\"lecturer_name\":\"Dr. Ahmad Santoso, S.T., M.T.\",\"original_nim\":\"2203311040\",\"original_name\":\"Abdurrahman Ramadhani\",\"class_name\":\"Elektronika Dasar\",\"class_id\":1,\"countdown_expiry\":\"2026-06-12T18:43:19.859Z\",\"actual_return_date\":\"2026-06-13T16:28:00.000Z\",\"request_type\":\"borrow_request\",\"validation_passed\":true}', 'Ditolak oleh admin: reject', '2026-06-12 18:28:19', '2026-06-12 18:28:32', 'TL22A'),
(71, 26, '2203311040', NULL, 115, 1, '2026-06-13 01:30:14', '2026-06-13 15:30:00', '2026-06-12 18:45:14', '2026-06-13 01:30:47', 1, 'dikembalikan', '{\"borrower_type\":\"student\",\"lecturer_nip\":\"197001011234567890\",\"lecturer_name\":\"Dr. Ahmad Santoso, S.T., M.T.\",\"original_nim\":\"2203311040\",\"original_name\":\"Abdurrahman Ramadhani\",\"class_name\":\"Elektronika Dasar\",\"class_id\":1,\"countdown_expiry\":\"2026-06-12T18:45:14.552Z\",\"actual_return_date\":\"2026-06-13T15:30:00.000Z\",\"request_type\":\"borrow_request\",\"validation_passed\":true,\"accepted_at\":\"2026-06-12T18:30:21.937Z\",\"accepted_by_admin\":1,\"student_arrived_at\":\"2026-06-12T18:30:21.937Z\",\"status\":\"ready_for_barcode_scan\"}', 'Ditolak oleh admin: rejset', '2026-06-12 18:30:14', '2026-06-12 18:30:47', 'TL22A'),
(72, 23, '2203311040', NULL, 115, NULL, '2026-06-13 01:30:14', '2026-06-13 15:30:00', '2026-06-12 18:45:14', '2026-06-13 01:30:47', 1, 'dikembalikan', '{\"borrower_type\":\"student\",\"lecturer_nip\":\"197001011234567890\",\"lecturer_name\":\"Dr. Ahmad Santoso, S.T., M.T.\",\"original_nim\":\"2203311040\",\"original_name\":\"Abdurrahman Ramadhani\",\"class_name\":\"Elektronika Dasar\",\"class_id\":1,\"countdown_expiry\":\"2026-06-12T18:45:14.552Z\",\"actual_return_date\":\"2026-06-13T15:30:00.000Z\",\"request_type\":\"borrow_request\",\"validation_passed\":true}', 'Ditolak oleh admin: rejset', '2026-06-12 18:30:14', '2026-06-12 18:30:47', 'TL22A'),
(73, 5, '2203311040', NULL, 115, NULL, '2026-06-13 01:30:14', '2026-06-13 15:30:00', '2026-06-12 18:45:14', '2026-06-13 01:30:47', 1, 'dikembalikan', '{\"borrower_type\":\"student\",\"lecturer_nip\":\"197001011234567890\",\"lecturer_name\":\"Dr. Ahmad Santoso, S.T., M.T.\",\"original_nim\":\"2203311040\",\"original_name\":\"Abdurrahman Ramadhani\",\"class_name\":\"Elektronika Dasar\",\"class_id\":1,\"countdown_expiry\":\"2026-06-12T18:45:14.552Z\",\"actual_return_date\":\"2026-06-13T15:30:00.000Z\",\"request_type\":\"borrow_request\",\"validation_passed\":true}', 'Ditolak oleh admin: rejset', '2026-06-12 18:30:14', '2026-06-12 18:30:47', 'TL22A'),
(74, 26, '2203311040', NULL, 115, 1, '2026-06-13 01:38:35', '2026-06-13 18:38:35', '2026-06-12 18:52:55', '2026-06-13 01:39:45', 1, 'dikembalikan', '{\"borrower_type\":\"student\",\"lecturer_nip\":\"197001011234567890\",\"lecturer_name\":\"Dr. Ahmad Santoso, S.T., M.T.\",\"original_nim\":\"2203311040\",\"original_name\":\"Abdurrahman Ramadhani\",\"class_name\":\"Elektronika Dasar\",\"class_id\":1,\"countdown_expiry\":\"2026-06-12T18:52:55.880Z\",\"actual_return_date\":\"2026-06-13T15:37:00.000Z\",\"request_type\":\"borrow_request\",\"validation_passed\":true,\"accepted_at\":\"2026-06-12T18:38:24.931Z\",\"accepted_by_admin\":1,\"student_arrived_at\":\"2026-06-12T18:38:24.931Z\",\"status\":\"ready_for_barcode_scan\",\"completed_at\":\"2026-06-12T18:38:35.053Z\",\"approved_by_admin\":1,\"barcode_scanned_at\":\"2026-06-12T18:38:35.053Z\"}', 'Returned via barcode scan', '2026-06-12 18:37:55', '2026-06-12 18:39:45', 'TL22A'),
(75, 23, '2203311040', NULL, 115, 1, '2026-06-13 01:38:54', '2026-06-13 18:38:54', '2026-06-12 18:52:55', '2026-06-13 01:39:50', 1, 'dikembalikan', '{\"borrower_type\":\"student\",\"lecturer_nip\":\"197001011234567890\",\"lecturer_name\":\"Dr. Ahmad Santoso, S.T., M.T.\",\"original_nim\":\"2203311040\",\"original_name\":\"Abdurrahman Ramadhani\",\"class_name\":\"Elektronika Dasar\",\"class_id\":1,\"countdown_expiry\":\"2026-06-12T18:52:55.880Z\",\"actual_return_date\":\"2026-06-13T15:37:00.000Z\",\"request_type\":\"borrow_request\",\"validation_passed\":true,\"accepted_at\":\"2026-06-12T18:38:22.207Z\",\"accepted_by_admin\":1,\"student_arrived_at\":\"2026-06-12T18:38:22.207Z\",\"status\":\"ready_for_barcode_scan\",\"completed_at\":\"2026-06-12T18:38:54.339Z\",\"approved_by_admin\":1,\"barcode_scanned_at\":\"2026-06-12T18:38:54.339Z\"}', 'Returned via barcode scan', '2026-06-12 18:37:55', '2026-06-12 18:39:50', 'TL22A'),
(76, 5, '2203311040', NULL, 115, 1, '2026-06-13 01:38:15', '2026-06-13 18:38:15', '2026-06-12 18:52:55', '2026-06-13 01:39:37', 1, 'dikembalikan', '{\"borrower_type\":\"student\",\"lecturer_nip\":\"197001011234567890\",\"lecturer_name\":\"Dr. Ahmad Santoso, S.T., M.T.\",\"original_nim\":\"2203311040\",\"original_name\":\"Abdurrahman Ramadhani\",\"class_name\":\"Elektronika Dasar\",\"class_id\":1,\"countdown_expiry\":\"2026-06-12T18:52:55.880Z\",\"actual_return_date\":\"2026-06-13T15:37:00.000Z\",\"request_type\":\"borrow_request\",\"validation_passed\":true,\"accepted_at\":\"2026-06-12T18:38:06.939Z\",\"accepted_by_admin\":1,\"student_arrived_at\":\"2026-06-12T18:38:06.939Z\",\"status\":\"ready_for_barcode_scan\",\"completed_at\":\"2026-06-12T18:38:15.601Z\",\"approved_by_admin\":1,\"barcode_scanned_at\":\"2026-06-12T18:38:15.601Z\"}', 'Returned via barcode scan', '2026-06-12 18:37:55', '2026-06-12 18:39:37', 'TL22A'),
(77, 24, '2203311040', NULL, 115, 1, '2026-06-13 01:41:33', '2026-06-13 18:41:33', '2026-06-12 18:55:47', '2026-06-13 01:51:00', 1, 'dikembalikan', '{\"borrower_type\":\"student\",\"lecturer_nip\":\"197001011234567890\",\"lecturer_name\":\"Dr. Ahmad Santoso, S.T., M.T.\",\"original_nim\":\"2203311040\",\"original_name\":\"Abdurrahman Ramadhani\",\"class_name\":\"Elektronika Dasar\",\"class_id\":1,\"countdown_expiry\":\"2026-06-12T18:55:47.247Z\",\"actual_return_date\":\"2026-06-13T16:40:00.000Z\",\"request_type\":\"borrow_request\",\"validation_passed\":true,\"accepted_at\":\"2026-06-12T18:41:28.959Z\",\"accepted_by_admin\":1,\"student_arrived_at\":\"2026-06-12T18:41:28.959Z\",\"status\":\"ready_for_barcode_scan\",\"completed_at\":\"2026-06-12T18:41:33.087Z\",\"approved_by_admin\":1,\"barcode_scanned_at\":\"2026-06-12T18:41:33.088Z\"}', 'Returned via barcode scan', '2026-06-12 18:40:47', '2026-06-12 18:51:00', 'TL22A'),
(78, 26, '2203311040', NULL, 115, 1, '2026-06-13 01:41:24', '2026-06-13 18:41:24', '2026-06-12 18:55:47', '2026-06-13 01:50:55', 1, 'dikembalikan', '{\"borrower_type\":\"student\",\"lecturer_nip\":\"197001011234567890\",\"lecturer_name\":\"Dr. Ahmad Santoso, S.T., M.T.\",\"original_nim\":\"2203311040\",\"original_name\":\"Abdurrahman Ramadhani\",\"class_name\":\"Elektronika Dasar\",\"class_id\":1,\"countdown_expiry\":\"2026-06-12T18:55:47.247Z\",\"actual_return_date\":\"2026-06-13T16:40:00.000Z\",\"request_type\":\"borrow_request\",\"validation_passed\":true,\"accepted_at\":\"2026-06-12T18:41:13.815Z\",\"accepted_by_admin\":1,\"student_arrived_at\":\"2026-06-12T18:41:13.815Z\",\"status\":\"ready_for_barcode_scan\",\"completed_at\":\"2026-06-12T18:41:24.138Z\",\"approved_by_admin\":1,\"barcode_scanned_at\":\"2026-06-12T18:41:24.138Z\"}', 'Returned via barcode scan', '2026-06-12 18:40:47', '2026-06-12 18:50:55', 'TL22A'),
(79, 23, '2203311040', NULL, 115, 1, '2026-06-13 01:40:59', '2026-06-13 18:40:59', '2026-06-12 18:55:47', '2026-06-13 01:50:44', 1, 'dikembalikan', '{\"borrower_type\":\"student\",\"lecturer_nip\":\"197001011234567890\",\"lecturer_name\":\"Dr. Ahmad Santoso, S.T., M.T.\",\"original_nim\":\"2203311040\",\"original_name\":\"Abdurrahman Ramadhani\",\"class_name\":\"Elektronika Dasar\",\"class_id\":1,\"countdown_expiry\":\"2026-06-12T18:55:47.247Z\",\"actual_return_date\":\"2026-06-13T16:40:00.000Z\",\"request_type\":\"borrow_request\",\"validation_passed\":true,\"accepted_at\":\"2026-06-12T18:40:55.138Z\",\"accepted_by_admin\":1,\"student_arrived_at\":\"2026-06-12T18:40:55.138Z\",\"status\":\"ready_for_barcode_scan\",\"completed_at\":\"2026-06-12T18:40:59.687Z\",\"approved_by_admin\":1,\"barcode_scanned_at\":\"2026-06-12T18:40:59.687Z\"}', 'Returned via barcode scan', '2026-06-12 18:40:47', '2026-06-12 18:50:44', 'TL22A'),
(80, 23, '2203311040', NULL, 115, 1, '2026-06-13 01:52:30', '2026-06-13 18:52:30', '2026-06-12 19:06:41', '2026-06-13 02:00:39', 1, 'dikembalikan', '{\"borrower_type\":\"student\",\"lecturer_nip\":\"197001011234567890\",\"lecturer_name\":\"Dr. Ahmad Santoso, S.T., M.T.\",\"original_nim\":\"2203311040\",\"original_name\":\"Abdurrahman Ramadhani\",\"class_name\":\"Elektronika Dasar\",\"class_id\":1,\"countdown_expiry\":\"2026-06-12T19:06:41.471Z\",\"actual_return_date\":\"2026-06-13T16:51:00.000Z\",\"request_type\":\"borrow_request\",\"validation_passed\":true,\"accepted_at\":\"2026-06-12T18:52:26.671Z\",\"accepted_by_admin\":1,\"student_arrived_at\":\"2026-06-12T18:52:26.671Z\",\"status\":\"ready_for_barcode_scan\",\"completed_at\":\"2026-06-12T18:52:30.278Z\",\"approved_by_admin\":1,\"barcode_scanned_at\":\"2026-06-12T18:52:30.278Z\"}', 'Returned via barcode scan', '2026-06-12 18:51:41', '2026-06-12 19:00:39', 'TL22A'),
(81, 24, '2203311040', NULL, 115, 1, '2026-06-13 01:52:20', '2026-06-13 18:52:20', '2026-06-12 19:06:41', '2026-06-13 02:00:34', 1, 'dikembalikan', '{\"borrower_type\":\"student\",\"lecturer_nip\":\"197001011234567890\",\"lecturer_name\":\"Dr. Ahmad Santoso, S.T., M.T.\",\"original_nim\":\"2203311040\",\"original_name\":\"Abdurrahman Ramadhani\",\"class_name\":\"Elektronika Dasar\",\"class_id\":1,\"countdown_expiry\":\"2026-06-12T19:06:41.471Z\",\"actual_return_date\":\"2026-06-13T16:51:00.000Z\",\"request_type\":\"borrow_request\",\"validation_passed\":true,\"accepted_at\":\"2026-06-12T18:52:10.750Z\",\"accepted_by_admin\":1,\"student_arrived_at\":\"2026-06-12T18:52:10.750Z\",\"status\":\"ready_for_barcode_scan\",\"completed_at\":\"2026-06-12T18:52:20.384Z\",\"approved_by_admin\":1,\"barcode_scanned_at\":\"2026-06-12T18:52:20.384Z\"}', 'Returned via barcode scan', '2026-06-12 18:51:41', '2026-06-12 19:00:34', 'TL22A'),
(82, 26, '2203311040', NULL, 115, 1, '2026-06-13 01:52:05', '2026-06-13 18:52:05', '2026-06-12 19:06:41', '2026-06-13 02:00:29', 1, 'dikembalikan', '{\"borrower_type\":\"student\",\"lecturer_nip\":\"197001011234567890\",\"lecturer_name\":\"Dr. Ahmad Santoso, S.T., M.T.\",\"original_nim\":\"2203311040\",\"original_name\":\"Abdurrahman Ramadhani\",\"class_name\":\"Elektronika Dasar\",\"class_id\":1,\"countdown_expiry\":\"2026-06-12T19:06:41.471Z\",\"actual_return_date\":\"2026-06-13T16:51:00.000Z\",\"request_type\":\"borrow_request\",\"validation_passed\":true,\"accepted_at\":\"2026-06-12T18:51:53.798Z\",\"accepted_by_admin\":1,\"student_arrived_at\":\"2026-06-12T18:51:53.798Z\",\"status\":\"ready_for_barcode_scan\",\"completed_at\":\"2026-06-12T18:52:05.263Z\",\"approved_by_admin\":1,\"barcode_scanned_at\":\"2026-06-12T18:52:05.263Z\"}', 'Returned via barcode scan', '2026-06-12 18:51:41', '2026-06-12 19:00:29', 'TL22A'),
(83, 24, '2203311040', NULL, 115, NULL, '2026-06-13 02:01:33', '2026-06-13 13:01:00', '2026-06-12 19:16:33', '2026-06-13 02:02:38', 1, 'dikembalikan', '{\"borrower_type\":\"student\",\"lecturer_nip\":\"197001011234567890\",\"lecturer_name\":\"Dr. Ahmad Santoso, S.T., M.T.\",\"original_nim\":\"2203311040\",\"original_name\":\"Abdurrahman Ramadhani\",\"class_name\":\"Elektronika Dasar\",\"class_id\":1,\"countdown_expiry\":\"2026-06-12T19:16:33.056Z\",\"actual_return_date\":\"2026-06-13T13:01:00.000Z\",\"request_type\":\"borrow_request\",\"validation_passed\":true}', 'Ditolak oleh admin: rejected', '2026-06-12 19:01:33', '2026-06-12 19:02:38', 'TL22A'),
(84, 23, '2203311040', NULL, 115, NULL, '2026-06-13 02:01:33', '2026-06-13 13:01:00', '2026-06-12 19:16:33', '2026-06-13 02:02:38', 1, 'dikembalikan', '{\"borrower_type\":\"student\",\"lecturer_nip\":\"197001011234567890\",\"lecturer_name\":\"Dr. Ahmad Santoso, S.T., M.T.\",\"original_nim\":\"2203311040\",\"original_name\":\"Abdurrahman Ramadhani\",\"class_name\":\"Elektronika Dasar\",\"class_id\":1,\"countdown_expiry\":\"2026-06-12T19:16:33.056Z\",\"actual_return_date\":\"2026-06-13T13:01:00.000Z\",\"request_type\":\"borrow_request\",\"validation_passed\":true}', 'Ditolak oleh admin: rejected', '2026-06-12 19:01:33', '2026-06-12 19:02:38', 'TL22A'),
(85, 5, '2203311040', NULL, 115, 1, '2026-06-13 02:01:51', '2026-06-13 19:01:51', '2026-06-12 19:16:33', '2026-06-13 02:03:03', 1, 'dikembalikan', '{\"borrower_type\":\"student\",\"lecturer_nip\":\"197001011234567890\",\"lecturer_name\":\"Dr. Ahmad Santoso, S.T., M.T.\",\"original_nim\":\"2203311040\",\"original_name\":\"Abdurrahman Ramadhani\",\"class_name\":\"Elektronika Dasar\",\"class_id\":1,\"countdown_expiry\":\"2026-06-12T19:16:33.056Z\",\"actual_return_date\":\"2026-06-13T13:01:00.000Z\",\"request_type\":\"borrow_request\",\"validation_passed\":true,\"accepted_at\":\"2026-06-12T19:01:40.221Z\",\"accepted_by_admin\":1,\"student_arrived_at\":\"2026-06-12T19:01:40.221Z\",\"status\":\"ready_for_barcode_scan\",\"completed_at\":\"2026-06-12T19:01:51.010Z\",\"approved_by_admin\":1,\"barcode_scanned_at\":\"2026-06-12T19:01:51.010Z\"}', 'Returned via barcode scan', '2026-06-12 19:01:33', '2026-06-12 19:03:03', 'TL22A'),
(86, 27, '2203311040', NULL, 115, 1, '2026-06-13 02:05:45', '2026-06-13 19:05:45', '2026-06-12 19:20:10', '2026-06-13 02:06:44', 1, 'dikembalikan', '{\"borrower_type\":\"student\",\"lecturer_nip\":\"197001011234567890\",\"lecturer_name\":\"Dr. Ahmad Santoso, S.T., M.T.\",\"original_nim\":\"2203311040\",\"original_name\":\"Abdurrahman Ramadhani\",\"class_name\":\"Elektronika Dasar\",\"class_id\":1,\"countdown_expiry\":\"2026-06-12T19:20:10.861Z\",\"actual_return_date\":\"2026-06-13T16:05:00.000Z\",\"request_type\":\"borrow_request\",\"validation_passed\":true,\"accepted_at\":\"2026-06-12T19:05:36.733Z\",\"accepted_by_admin\":1,\"student_arrived_at\":\"2026-06-12T19:05:36.733Z\",\"status\":\"ready_for_barcode_scan\",\"completed_at\":\"2026-06-12T19:05:45.679Z\",\"approved_by_admin\":1,\"barcode_scanned_at\":\"2026-06-12T19:05:45.679Z\"}', 'Returned via barcode scan', '2026-06-12 19:05:10', '2026-06-12 19:06:44', 'TL22A'),
(87, 5, '2203311040', NULL, 115, 1, '2026-06-13 02:05:36', '2026-06-13 19:05:36', '2026-06-12 19:20:10', '2026-06-13 02:06:36', 1, 'dikembalikan', '{\"borrower_type\":\"student\",\"lecturer_nip\":\"197001011234567890\",\"lecturer_name\":\"Dr. Ahmad Santoso, S.T., M.T.\",\"original_nim\":\"2203311040\",\"original_name\":\"Abdurrahman Ramadhani\",\"class_name\":\"Elektronika Dasar\",\"class_id\":1,\"countdown_expiry\":\"2026-06-12T19:20:10.861Z\",\"actual_return_date\":\"2026-06-13T16:05:00.000Z\",\"request_type\":\"borrow_request\",\"validation_passed\":true,\"accepted_at\":\"2026-06-12T19:05:27.422Z\",\"accepted_by_admin\":1,\"student_arrived_at\":\"2026-06-12T19:05:27.422Z\",\"status\":\"ready_for_barcode_scan\",\"completed_at\":\"2026-06-12T19:05:36.104Z\",\"approved_by_admin\":1,\"barcode_scanned_at\":\"2026-06-12T19:05:36.104Z\"}', 'Returned via barcode scan', '2026-06-12 19:05:10', '2026-06-12 19:06:36', 'TL22A'),
(88, 3, '2203311040', NULL, 115, 1, '2026-06-13 02:05:22', '2026-06-13 19:05:22', '2026-06-12 19:20:10', '2026-06-13 02:05:52', 1, 'dikembalikan', '{\"borrower_type\":\"student\",\"lecturer_nip\":\"197001011234567890\",\"lecturer_name\":\"Dr. Ahmad Santoso, S.T., M.T.\",\"original_nim\":\"2203311040\",\"original_name\":\"Abdurrahman Ramadhani\",\"class_name\":\"Elektronika Dasar\",\"class_id\":1,\"countdown_expiry\":\"2026-06-12T19:20:10.861Z\",\"actual_return_date\":\"2026-06-13T16:05:00.000Z\",\"request_type\":\"borrow_request\",\"validation_passed\":true,\"accepted_at\":\"2026-06-12T19:05:14.867Z\",\"accepted_by_admin\":1,\"student_arrived_at\":\"2026-06-12T19:05:14.867Z\",\"status\":\"ready_for_barcode_scan\",\"completed_at\":\"2026-06-12T19:05:22.784Z\",\"approved_by_admin\":1,\"barcode_scanned_at\":\"2026-06-12T19:05:22.784Z\"}', 'Returned via barcode scan', '2026-06-12 19:05:10', '2026-06-12 19:05:52', 'TL22A');

-- --------------------------------------------------------

--
-- Stand-in structure for view `v_pending_requests`
-- (See below for the actual view)
--
CREATE TABLE `v_pending_requests` (
`peminjaman_id` int(11)
,`nim` varchar(50)
,`nama_mahasiswa` varchar(255)
,`nama_prodi` varchar(20)
,`expires_at` datetime
,`notes_checkout` text
,`created_at` timestamp
,`seconds_remaining` bigint(21)
,`urgency_level` varchar(7)
);

-- --------------------------------------------------------

--
-- Structure for view `v_pending_requests`
--
DROP TABLE IF EXISTS `v_pending_requests`;

CREATE ALGORITHM=UNDEFINED DEFINER=`root`@`localhost` SQL SECURITY DEFINER VIEW `v_pending_requests`  AS SELECT `t`.`peminjaman_id` AS `peminjaman_id`, `t`.`nim` AS `nim`, `m`.`nama_mahasiswa` AS `nama_mahasiswa`, `p`.`nama_prodi` AS `nama_prodi`, `t`.`waktu_pengembalian_dijanjikan` AS `expires_at`, `t`.`notes_checkout` AS `notes_checkout`, `t`.`created_at` AS `created_at`, timestampdiff(SECOND,current_timestamp(),`t`.`waktu_pengembalian_dijanjikan`) AS `seconds_remaining`, CASE WHEN `t`.`waktu_pengembalian_dijanjikan` <= current_timestamp() THEN 'expired' WHEN timestampdiff(MINUTE,current_timestamp(),`t`.`waktu_pengembalian_dijanjikan`) <= 5 THEN 'urgent' ELSE 'normal' END AS `urgency_level` FROM ((`transaksi` `t` join `mahasiswa` `m` on(`t`.`nim` = `m`.`nim`)) join `prodi` `p` on(`m`.`nama_prodi` = `p`.`nama_prodi`)) WHERE `t`.`status_peminjaman` = 'pending' ;

--
-- Indexes for dumped tables
--

--
-- Indexes for table `admin_users`
--
ALTER TABLE `admin_users`
  ADD PRIMARY KEY (`admin_id`),
  ADD UNIQUE KEY `username` (`username`);

--
-- Indexes for table `dosen`
--
ALTER TABLE `dosen`
  ADD PRIMARY KEY (`nip`);

--
-- Indexes for table `inventory`
--
ALTER TABLE `inventory`
  ADD PRIMARY KEY (`id_barang`),
  ADD UNIQUE KEY `barcode` (`barcode`),
  ADD KEY `idx_inventory_barcode` (`barcode`),
  ADD KEY `idx_inventory_status` (`status`);

--
-- Indexes for table `jadwal`
--
ALTER TABLE `jadwal`
  ADD PRIMARY KEY (`id_jadwal`),
  ADD UNIQUE KEY `uc_schedule_slot` (`nip`,`id_ruangan`,`hari_dalam_seminggu`,`waktu_mulai`),
  ADD UNIQUE KEY `uc_class_schedule_slot` (`nama_prodi`,`hari_dalam_seminggu`,`waktu_mulai`),
  ADD KEY `id_kelas` (`id_kelas`),
  ADD KEY `ruangan_id` (`id_ruangan`);

--
-- Indexes for table `kelas`
--
ALTER TABLE `kelas`
  ADD PRIMARY KEY (`id_kelas`),
  ADD UNIQUE KEY `kode_kelas` (`kode_kelas`);

--
-- Indexes for table `mahasiswa`
--
ALTER TABLE `mahasiswa`
  ADD PRIMARY KEY (`nim`),
  ADD KEY `nama_prodi` (`nama_prodi`);

--
-- Indexes for table `prodi`
--
ALTER TABLE `prodi`
  ADD PRIMARY KEY (`nama_prodi`);

--
-- Indexes for table `ruangan`
--
ALTER TABLE `ruangan`
  ADD PRIMARY KEY (`id_ruangan`),
  ADD UNIQUE KEY `nomor_ruangan` (`nomor_ruangan`);

--
-- Indexes for table `transaksi`
--
ALTER TABLE `transaksi`
  ADD PRIMARY KEY (`peminjaman_id`),
  ADD KEY `id_barang` (`id_barang`),
  ADD KEY `nim` (`nim`),
  ADD KEY `jadwal_id` (`jadwal_id`),
  ADD KEY `admin_id_checkout` (`admin_id_checkout`),
  ADD KEY `admin_id_checkin` (`admin_id_checkin`),
  ADD KEY `idx_transaksi_status_expiry` (`status_peminjaman`,`waktu_pengembalian_dijanjikan`),
  ADD KEY `idx_transaksi_nim_status` (`nim`,`status_peminjaman`),
  ADD KEY `idx_transaksi_nip` (`nip`);

--
-- AUTO_INCREMENT for dumped tables
--

--
-- AUTO_INCREMENT for table `admin_users`
--
ALTER TABLE `admin_users`
  MODIFY `admin_id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=4;

--
-- AUTO_INCREMENT for table `inventory`
--
ALTER TABLE `inventory`
  MODIFY `id_barang` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=41;

--
-- AUTO_INCREMENT for table `jadwal`
--
ALTER TABLE `jadwal`
  MODIFY `id_jadwal` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=117;

--
-- AUTO_INCREMENT for table `kelas`
--
ALTER TABLE `kelas`
  MODIFY `id_kelas` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=21;

--
-- AUTO_INCREMENT for table `ruangan`
--
ALTER TABLE `ruangan`
  MODIFY `id_ruangan` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=23;

--
-- AUTO_INCREMENT for table `transaksi`
--
ALTER TABLE `transaksi`
  MODIFY `peminjaman_id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=89;

--
-- Constraints for dumped tables
--

--
-- Constraints for table `jadwal`
--
ALTER TABLE `jadwal`
  ADD CONSTRAINT `jadwal_ibfk_1` FOREIGN KEY (`id_kelas`) REFERENCES `kelas` (`id_kelas`) ON DELETE CASCADE ON UPDATE CASCADE,
  ADD CONSTRAINT `jadwal_ibfk_2` FOREIGN KEY (`nip`) REFERENCES `dosen` (`nip`) ON DELETE CASCADE ON UPDATE CASCADE,
  ADD CONSTRAINT `jadwal_ibfk_4` FOREIGN KEY (`id_ruangan`) REFERENCES `ruangan` (`id_ruangan`) ON DELETE CASCADE ON UPDATE CASCADE;

--
-- Constraints for table `mahasiswa`
--
ALTER TABLE `mahasiswa`
  ADD CONSTRAINT `mahasiswa_ibfk_1` FOREIGN KEY (`nama_prodi`) REFERENCES `prodi` (`nama_prodi`) ON DELETE CASCADE ON UPDATE CASCADE;

--
-- Constraints for table `transaksi`
--
ALTER TABLE `transaksi`
  ADD CONSTRAINT `transaksi_ibfk_1` FOREIGN KEY (`id_barang`) REFERENCES `inventory` (`id_barang`) ON DELETE CASCADE ON UPDATE CASCADE,
  ADD CONSTRAINT `transaksi_ibfk_2` FOREIGN KEY (`nim`) REFERENCES `mahasiswa` (`nim`) ON DELETE SET NULL ON UPDATE CASCADE,
  ADD CONSTRAINT `transaksi_ibfk_3` FOREIGN KEY (`jadwal_id`) REFERENCES `jadwal` (`id_jadwal`) ON DELETE SET NULL ON UPDATE CASCADE,
  ADD CONSTRAINT `transaksi_ibfk_4` FOREIGN KEY (`admin_id_checkout`) REFERENCES `admin_users` (`admin_id`) ON DELETE SET NULL ON UPDATE CASCADE,
  ADD CONSTRAINT `transaksi_ibfk_5` FOREIGN KEY (`admin_id_checkin`) REFERENCES `admin_users` (`admin_id`) ON DELETE SET NULL ON UPDATE CASCADE,
  ADD CONSTRAINT `transaksi_ibfk_6` FOREIGN KEY (`nip`) REFERENCES `dosen` (`nip`) ON UPDATE CASCADE;
COMMIT;

/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
