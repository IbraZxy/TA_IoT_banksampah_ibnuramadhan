-- phpMyAdmin SQL Dump
-- version 5.2.1
-- https://www.phpmyadmin.net/
--
-- Host: 127.0.0.1
-- Generation Time: Feb 03, 2026 at 02:28 AM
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
-- Database: `tugas_akhir_ibnuramadhan`
--

-- --------------------------------------------------------

--
-- Table structure for table `jenis_sampah_ibnu`
--

CREATE TABLE `jenis_sampah_ibnu` (
  `id_jenis_ibnu` int(11) NOT NULL,
  `nama_jenis_ibnu` varchar(50) NOT NULL,
  `harga_perunit_ibnu` int(11) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- --------------------------------------------------------

--
-- Table structure for table `penarikan_ibnu`
--

CREATE TABLE `penarikan_ibnu` (
  `id_penarikan_ibnu` int(11) NOT NULL,
  `id_user_ibnu` varchar(10) NOT NULL,
  `jumlah_tarik_ibnu` int(11) NOT NULL,
  `tanggal_tarik_ibnu` datetime DEFAULT current_timestamp(),
  `status_ibnu` enum('pending','disetujui','ditolak') DEFAULT 'pending'
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- --------------------------------------------------------

--
-- Table structure for table `saldo_ibnu`
--

CREATE TABLE `saldo_ibnu` (
  `id_user_ibnu` varchar(10) NOT NULL,
  `saldo_ibnu` int(11) NOT NULL DEFAULT 0
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `saldo_ibnu`
--

INSERT INTO `saldo_ibnu` (`id_user_ibnu`, `saldo_ibnu`) VALUES
('N-002', 0);

-- --------------------------------------------------------

--
-- Table structure for table `transaksi_setor_ibnu`
--

CREATE TABLE `transaksi_setor_ibnu` (
  `id_transaksi_ibnu` int(11) NOT NULL,
  `id_user_ibnu` varchar(10) NOT NULL,
  `id_jenis_ibnu` int(11) NOT NULL,
  `jumlah_unit_ibnu` int(11) NOT NULL,
  `total_harga_ibnu` int(11) NOT NULL,
  `tanggal_setor_ibnu` datetime DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- --------------------------------------------------------

--
-- Table structure for table `user_ibnu`
--

CREATE TABLE `user_ibnu` (
  `id_user_ibnu` varchar(10) NOT NULL,
  `nama_ibnu` varchar(100) NOT NULL,
  `role_ibnu` enum('admin','nasabah') NOT NULL,
  `password_ibnu` varchar(255) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `user_ibnu`
--

INSERT INTO `user_ibnu` (`id_user_ibnu`, `nama_ibnu`, `role_ibnu`, `password_ibnu`) VALUES
('A-001', 'Ibra', 'admin', 'ibra31'),
('N-001', 'Ibnu Ramadhan', 'nasabah', 'ibnu1234'),
('N-002', 'Asep Cahya Mulyana', 'nasabah', 'asep123');

--
-- Indexes for dumped tables
--

--
-- Indexes for table `jenis_sampah_ibnu`
--
ALTER TABLE `jenis_sampah_ibnu`
  ADD PRIMARY KEY (`id_jenis_ibnu`);

--
-- Indexes for table `penarikan_ibnu`
--
ALTER TABLE `penarikan_ibnu`
  ADD PRIMARY KEY (`id_penarikan_ibnu`),
  ADD KEY `fk_tarik_user_ibnu` (`id_user_ibnu`);

--
-- Indexes for table `saldo_ibnu`
--
ALTER TABLE `saldo_ibnu`
  ADD PRIMARY KEY (`id_user_ibnu`);

--
-- Indexes for table `transaksi_setor_ibnu`
--
ALTER TABLE `transaksi_setor_ibnu`
  ADD PRIMARY KEY (`id_transaksi_ibnu`),
  ADD KEY `fk_setor_user_ibnu` (`id_user_ibnu`),
  ADD KEY `fk_setor_jenis_ibnu` (`id_jenis_ibnu`);

--
-- Indexes for table `user_ibnu`
--
ALTER TABLE `user_ibnu`
  ADD PRIMARY KEY (`id_user_ibnu`);

--
-- AUTO_INCREMENT for dumped tables
--

--
-- AUTO_INCREMENT for table `jenis_sampah_ibnu`
--
ALTER TABLE `jenis_sampah_ibnu`
  MODIFY `id_jenis_ibnu` int(11) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `penarikan_ibnu`
--
ALTER TABLE `penarikan_ibnu`
  MODIFY `id_penarikan_ibnu` int(11) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `transaksi_setor_ibnu`
--
ALTER TABLE `transaksi_setor_ibnu`
  MODIFY `id_transaksi_ibnu` int(11) NOT NULL AUTO_INCREMENT;

--
-- Constraints for dumped tables
--

--
-- Constraints for table `penarikan_ibnu`
--
ALTER TABLE `penarikan_ibnu`
  ADD CONSTRAINT `fk_tarik_user_ibnu` FOREIGN KEY (`id_user_ibnu`) REFERENCES `user_ibnu` (`id_user_ibnu`) ON DELETE CASCADE;

--
-- Constraints for table `saldo_ibnu`
--
ALTER TABLE `saldo_ibnu`
  ADD CONSTRAINT `fk_saldo_user_ibnu` FOREIGN KEY (`id_user_ibnu`) REFERENCES `user_ibnu` (`id_user_ibnu`) ON DELETE CASCADE;

--
-- Constraints for table `transaksi_setor_ibnu`
--
ALTER TABLE `transaksi_setor_ibnu`
  ADD CONSTRAINT `fk_setor_jenis_ibnu` FOREIGN KEY (`id_jenis_ibnu`) REFERENCES `jenis_sampah_ibnu` (`id_jenis_ibnu`),
  ADD CONSTRAINT `fk_setor_user_ibnu` FOREIGN KEY (`id_user_ibnu`) REFERENCES `user_ibnu` (`id_user_ibnu`) ON DELETE CASCADE;
COMMIT;

/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
