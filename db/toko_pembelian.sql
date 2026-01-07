-- phpMyAdmin SQL Dump
-- version 5.2.1
-- https://www.phpmyadmin.net/
--
-- Host: 127.0.0.1
-- Generation Time: Jan 07, 2026 at 07:32 PM
-- Server version: 10.4.32-MariaDB
-- PHP Version: 8.0.30

SET SQL_MODE = "NO_AUTO_VALUE_ON_ZERO";
START TRANSACTION;
SET time_zone = "+00:00";


/*!40101 SET @OLD_CHARACTER_SET_CLIENT=@@CHARACTER_SET_CLIENT */;
/*!40101 SET @OLD_CHARACTER_SET_RESULTS=@@CHARACTER_SET_RESULTS */;
/*!40101 SET @OLD_COLLATION_CONNECTION=@@COLLATION_CONNECTION */;
/*!40101 SET NAMES utf8mb4 */;

--
-- Database: `toko_pembelian`
--

-- --------------------------------------------------------

--
-- Table structure for table `pembelian`
--

CREATE TABLE `pembelian` (
  `id` int(11) NOT NULL,
  `kode_pembelian` varchar(50) NOT NULL,
  `produk_id` int(11) NOT NULL,
  `jumlah` int(11) NOT NULL,
  `total_harga` decimal(10,2) NOT NULL,
  `tanggal_pembelian` datetime DEFAULT current_timestamp(),
  `status` enum('aktif','dibatalkan') DEFAULT 'aktif',
  `keterangan` text DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `pembelian`
--

INSERT INTO `pembelian` (`id`, `kode_pembelian`, `produk_id`, `jumlah`, `total_harga`, `tanggal_pembelian`, `status`, `keterangan`) VALUES
(1, 'PBL1767808288925', 2, 12, 9000000.00, '2026-01-08 00:51:28', 'dibatalkan', 'rusak'),
(2, 'PBL1767808412952', 4, 8, 20000000.00, '2026-01-08 00:53:32', 'dibatalkan', 'salah tipe'),
(3, 'PBL1767808822941', 1, 10, 99999999.99, '2026-01-08 01:00:22', 'dibatalkan', 'salah beli'),
(4, 'PBL1767810094733', 3, 2, 2400000.00, '2026-01-08 01:21:34', 'aktif', NULL),
(5, 'PBL1767810453401', 2, 1, 750000.00, '2026-01-08 01:27:33', 'aktif', NULL);

-- --------------------------------------------------------

--
-- Table structure for table `produk`
--

CREATE TABLE `produk` (
  `id` int(11) NOT NULL,
  `kode_produk` varchar(50) NOT NULL,
  `nama_produk` varchar(100) NOT NULL,
  `harga` decimal(10,2) NOT NULL,
  `kategori` varchar(50) DEFAULT NULL,
  `created_at` timestamp NOT NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `produk`
--

INSERT INTO `produk` (`id`, `kode_produk`, `nama_produk`, `harga`, `kategori`, `created_at`) VALUES
(1, 'PRD001', 'Laptop Asus ROG', 15000000.00, 'Elektronik', '2026-01-07 17:30:40'),
(2, 'PRD002', 'Mouse Logitech G502', 750000.00, 'Aksesoris', '2026-01-07 17:30:40'),
(3, 'PRD003', 'Keyboard Mechanical', 1200000.00, 'Aksesoris', '2026-01-07 17:30:40'),
(4, 'PRD004', 'Monitor LG 24 inch', 2500000.00, 'Elektronik', '2026-01-07 17:30:40'),
(5, 'PRD005', 'Headset Gaming', 850000.00, 'Aksesoris', '2026-01-07 17:30:40'),
(6, 'PRD006', 'Webcam HD 1080p', 650000.00, 'Elektronik', '2026-01-07 17:30:40'),
(7, 'PRD007', 'Speaker Bluetooth', 450000.00, 'Elektronik', '2026-01-07 17:30:40'),
(8, 'PRD008', 'Mousepad RGB', 250000.00, 'Aksesoris', '2026-01-07 17:30:40'),
(9, 'PRD009', 'USB Hub 7 Port', 350000.00, 'Aksesoris', '2026-01-07 17:30:40'),
(10, 'PRD010', 'SSD 1TB Samsung', 1800000.00, 'Storage', '2026-01-07 17:30:40');

-- --------------------------------------------------------

--
-- Table structure for table `stock`
--

CREATE TABLE `stock` (
  `id` int(11) NOT NULL,
  `produk_id` int(11) NOT NULL,
  `jumlah` int(11) NOT NULL DEFAULT 0,
  `updated_at` timestamp NOT NULL DEFAULT current_timestamp() ON UPDATE current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `stock`
--

INSERT INTO `stock` (`id`, `produk_id`, `jumlah`, `updated_at`) VALUES
(1, 1, 10, '2026-01-07 18:15:03'),
(2, 2, 24, '2026-01-07 18:27:54'),
(3, 3, 13, '2026-01-07 18:21:34'),
(4, 4, 8, '2026-01-07 18:15:51'),
(5, 5, 20, '2026-01-07 17:30:40'),
(6, 6, 12, '2026-01-07 17:30:40'),
(7, 7, 30, '2026-01-07 17:30:40'),
(8, 8, 50, '2026-01-07 17:30:40'),
(9, 9, 18, '2026-01-07 17:30:40'),
(10, 10, 15, '2026-01-07 17:30:40');

--
-- Indexes for dumped tables
--

--
-- Indexes for table `pembelian`
--
ALTER TABLE `pembelian`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `kode_pembelian` (`kode_pembelian`),
  ADD KEY `produk_id` (`produk_id`);

--
-- Indexes for table `produk`
--
ALTER TABLE `produk`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `kode_produk` (`kode_produk`);

--
-- Indexes for table `stock`
--
ALTER TABLE `stock`
  ADD PRIMARY KEY (`id`),
  ADD KEY `produk_id` (`produk_id`);

--
-- AUTO_INCREMENT for dumped tables
--

--
-- AUTO_INCREMENT for table `pembelian`
--
ALTER TABLE `pembelian`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=6;

--
-- AUTO_INCREMENT for table `produk`
--
ALTER TABLE `produk`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=11;

--
-- AUTO_INCREMENT for table `stock`
--
ALTER TABLE `stock`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=11;

--
-- Constraints for dumped tables
--

--
-- Constraints for table `pembelian`
--
ALTER TABLE `pembelian`
  ADD CONSTRAINT `pembelian_ibfk_1` FOREIGN KEY (`produk_id`) REFERENCES `produk` (`id`);

--
-- Constraints for table `stock`
--
ALTER TABLE `stock`
  ADD CONSTRAINT `stock_ibfk_1` FOREIGN KEY (`produk_id`) REFERENCES `produk` (`id`) ON DELETE CASCADE;
COMMIT;

/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
