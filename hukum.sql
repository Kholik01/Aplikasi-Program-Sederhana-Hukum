-- phpMyAdmin SQL Dump
-- version 5.2.1
-- https://www.phpmyadmin.net/
--
-- Host: 127.0.0.1
-- Generation Time: Nov 13, 2025 at 09:23 AM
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
-- Database: `hukum`
--

-- --------------------------------------------------------

--
-- Table structure for table `cv`
--

CREATE TABLE `cv` (
  `kd_cv` varchar(10) NOT NULL,
  `nm_cv` varchar(100) NOT NULL,
  `almt_cv` varchar(200) DEFAULT NULL,
  `tgl_berdiri` date DEFAULT NULL,
  `jenis_usaha` varchar(100) DEFAULT NULL,
  `modal` decimal(15,2) DEFAULT NULL,
  `kd_pemilik` varchar(10) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- --------------------------------------------------------

--
-- Table structure for table `loginadmin`
--

CREATE TABLE `loginadmin` (
  `nik` varchar(20) NOT NULL,
  `pass` varchar(100) NOT NULL,
  `nama_petugas` varchar(100) NOT NULL,
  `user_name` varchar(50) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- --------------------------------------------------------

--
-- Table structure for table `notaris`
--

CREATE TABLE `notaris` (
  `kd_notaris` varchar(10) NOT NULL,
  `nm_notaris` varchar(100) NOT NULL,
  `jk` enum('L','P') NOT NULL,
  `almt_notaris` varchar(200) DEFAULT NULL,
  `no_tlp` varchar(20) DEFAULT NULL,
  `nik` varchar(20) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- --------------------------------------------------------

--
-- Table structure for table `pemilik`
--

CREATE TABLE `pemilik` (
  `kd_pemilik` varchar(10) NOT NULL,
  `nm_pemilik` varchar(100) NOT NULL,
  `jk` enum('L','P') NOT NULL,
  `almt_pemilik` varchar(200) DEFAULT NULL,
  `no_tlp` varchar(20) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- --------------------------------------------------------

--
-- Table structure for table `prosesregister`
--

CREATE TABLE `prosesregister` (
  `no_register` varchar(10) NOT NULL,
  `tgl_register` date NOT NULL,
  `berkas_pendirian` varchar(100) DEFAULT NULL,
  `keterangan` text DEFAULT NULL,
  `status` varchar(50) DEFAULT NULL,
  `kd_cv` varchar(10) DEFAULT NULL,
  `kd_pemilik` varchar(10) DEFAULT NULL,
  `nik` varchar(20) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Indexes for dumped tables
--

--
-- Indexes for table `cv`
--
ALTER TABLE `cv`
  ADD PRIMARY KEY (`kd_cv`),
  ADD KEY `kd_pemilik` (`kd_pemilik`);

--
-- Indexes for table `loginadmin`
--
ALTER TABLE `loginadmin`
  ADD PRIMARY KEY (`nik`);

--
-- Indexes for table `notaris`
--
ALTER TABLE `notaris`
  ADD PRIMARY KEY (`kd_notaris`),
  ADD KEY `fk_notaris_admin` (`nik`);

--
-- Indexes for table `pemilik`
--
ALTER TABLE `pemilik`
  ADD PRIMARY KEY (`kd_pemilik`);

--
-- Indexes for table `prosesregister`
--
ALTER TABLE `prosesregister`
  ADD PRIMARY KEY (`no_register`),
  ADD KEY `kd_cv` (`kd_cv`),
  ADD KEY `kd_pemilik` (`kd_pemilik`),
  ADD KEY `nik` (`nik`);

--
-- Constraints for dumped tables
--

--
-- Constraints for table `cv`
--
ALTER TABLE `cv`
  ADD CONSTRAINT `cv_ibfk_1` FOREIGN KEY (`kd_pemilik`) REFERENCES `pemilik` (`kd_pemilik`) ON DELETE SET NULL ON UPDATE CASCADE;

--
-- Constraints for table `notaris`
--
ALTER TABLE `notaris`
  ADD CONSTRAINT `fk_notaris_admin` FOREIGN KEY (`nik`) REFERENCES `loginadmin` (`nik`) ON DELETE SET NULL ON UPDATE CASCADE;

--
-- Constraints for table `prosesregister`
--
ALTER TABLE `prosesregister`
  ADD CONSTRAINT `prosesregister_ibfk_1` FOREIGN KEY (`kd_cv`) REFERENCES `cv` (`kd_cv`) ON DELETE SET NULL ON UPDATE CASCADE,
  ADD CONSTRAINT `prosesregister_ibfk_2` FOREIGN KEY (`kd_pemilik`) REFERENCES `pemilik` (`kd_pemilik`) ON DELETE SET NULL ON UPDATE CASCADE,
  ADD CONSTRAINT `prosesregister_ibfk_3` FOREIGN KEY (`nik`) REFERENCES `loginadmin` (`nik`) ON DELETE SET NULL ON UPDATE CASCADE;
COMMIT;

/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
