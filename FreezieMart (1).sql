-- phpMyAdmin SQL Dump
-- version 5.2.3
-- https://www.phpmyadmin.net/
--
-- Host: localhost
-- Generation Time: Dec 23, 2026 at 06:45 AM
-- Server version: 13.1.2-MariaDB
-- PHP Version: 8.6.0

SET SQL_MODE = "NO_AUTO_VALUE_ON_ZERO";
START TRANSACTION;
SET time_zone = "+00:00";


/*!40101 SET @OLD_CHARACTER_SET_CLIENT=@@CHARACTER_SET_CLIENT */;
/*!40101 SET @OLD_CHARACTER_SET_RESULTS=@@CHARACTER_SET_RESULTS */;
/*!40101 SET @OLD_COLLATION_CONNECTION=@@COLLATION_CONNECTION */;
/*!40101 SET NAMES utf8mb4 */;

--
-- Database: `FreezieMart`
--
CREATE DATABASE IF NOT EXISTS `FreezieMart` DEFAULT CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci;
USE `FreezieMart`;

-- --------------------------------------------------------

--
-- Table structure for table `Admin`
--

DROP TABLE IF EXISTS `Admin`;
CREATE TABLE IF NOT EXISTS `Admin` (
  `ID_Admin` varchar(5) NOT NULL,
  `Nama_Admin` varchar(100) DEFAULT NULL,
  `Username_Admin` varchar(50) DEFAULT NULL,
  `Password_Admin` varchar(255) DEFAULT NULL,
  `Email_Admin` varchar(120) DEFAULT NULL,
  `No_Telp_Admin` varchar(20) DEFAULT NULL,
  `Role_Admin` varchar(50) DEFAULT NULL,
  PRIMARY KEY (`ID_Admin`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `Admin`
--

INSERT INTO `Admin` (`ID_Admin`, `Nama_Admin`, `Username_Admin`, `Password_Admin`, `Email_Admin`, `No_Telp_Admin`, `Role_Admin`) VALUES
('A01', 'Rizky Pratama', 'rizky.admin', '$2y$12$8rYv9iFQhJ038fbIHm3caOxXp7KzNDI18cuRcADBq8GLy9ZmzgEum', 'rizky.pratama@freeziemart.id', '081234500001', 'Super Admin'),
('A02', 'Siti Nurhaliza', 'siti.admin', '$2y$12$8rYv9iFQhJ038fbIHm3caOxXp7KzNDI18cuRcADBq8GLy9ZmzgEum', 'siti.nurhaliza@freeziemart.id', '081234500002', 'Admin Operasional'),
('A03', 'Andi Kurniawan', 'andi.admin', '$2y$12$8rYv9iFQhJ038fbIHm3caOxXp7KzNDI18cuRcADBq8GLy9ZmzgEum', 'andi.kurniawan@freeziemart.id', '081234500003', 'Admin Keuangan');

-- --------------------------------------------------------

--
-- Table structure for table `Detail_Pembelian`
--

DROP TABLE IF EXISTS `Detail_Pembelian`;
CREATE TABLE IF NOT EXISTS `Detail_Pembelian` (
  `No_Pembelian` varchar(8) NOT NULL,
  `Kode_Produk` varchar(6) NOT NULL,
  `Qty_Beli` int(11) DEFAULT NULL,
  `Harga_Beli` decimal(12,2) DEFAULT NULL,
  `Subtotal_Item` decimal(14,2) DEFAULT NULL,
  `ID_Gudang_Tujuan` varchar(5) DEFAULT NULL,
  PRIMARY KEY (`No_Pembelian`,`Kode_Produk`),
  KEY `fk_detail_pembelian_kode_produk` (`Kode_Produk`),
  KEY `fk_detail_pembelian_id_gudang_tujuan` (`ID_Gudang_Tujuan`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `Detail_Pembelian`
--

INSERT INTO `Detail_Pembelian` (`No_Pembelian`, `Kode_Produk`, `Qty_Beli`, `Harga_Beli`, `Subtotal_Item`, `ID_Gudang_Tujuan`) VALUES
('PBL001', 'PR018', 30, 34000.00, 1020000.00, 'G02'),
('PBL001', 'PR019', 12, 37000.00, 444000.00, 'G01'),
('PBL001', 'PR021', 24, 38000.00, 912000.00, 'G01'),
('PBL002', 'PR023', 36, 22000.00, 792000.00, 'G01'),
('PBL002', 'PR025', 24, 29000.00, 696000.00, 'G01'),
('PBL003', 'PR036', 24, 45000.00, 1080000.00, 'G02'),
('PBL003', 'PR038', 24, 35000.00, 840000.00, 'G01'),
('PBL003', 'PR040', 24, 40000.00, 960000.00, 'G01'),
('PBL003', 'PR042', 24, 58000.00, 1392000.00, 'G01'),
('PBL004', 'PR001', 24, 28000.00, 672000.00, 'G02'),
('PBL004', 'PR002', 24, 26000.00, 624000.00, 'G01'),
('PBL004', 'PR003', 36, 15000.00, 540000.00, 'G01'),
('PBL004', 'PR008', 30, 25000.00, 750000.00, 'G01'),
('PBL005', 'PR031', 24, 31000.00, 744000.00, 'G01'),
('PBL005', 'PR034', 30, 28000.00, 840000.00, 'G01'),
('PBL006', 'PR045', 24, 16000.00, 384000.00, 'G02'),
('PBL006', 'PR048', 12, 24000.00, 288000.00, 'G01'),
('PBL007', 'PR029', 30, 33000.00, 990000.00, 'G01'),
('PBL007', 'PR030', 18, 30000.00, 540000.00, 'G01'),
('PBL007', 'PR033', 12, 36000.00, 432000.00, 'G01'),
('PBL007', 'PR034', 36, 28000.00, 1008000.00, 'G02'),
('PBL008', 'PR037', 30, 39000.00, 1170000.00, 'G01'),
('PBL008', 'PR039', 24, 38000.00, 912000.00, 'G01'),
('PBL008', 'PR041', 12, 31000.00, 372000.00, 'G01'),
('PBL008', 'PR042', 18, 58000.00, 1044000.00, 'G01'),
('PBL009', 'PR003', 24, 15000.00, 360000.00, 'G01'),
('PBL009', 'PR004', 24, 24000.00, 576000.00, 'G01'),
('PBL010', 'PR009', 18, 48000.00, 864000.00, 'G03'),
('PBL010', 'PR011', 36, 38000.00, 1368000.00, 'G01'),
('PBL010', 'PR014', 36, 55000.00, 1980000.00, 'G01'),
('PBL010', 'PR015', 24, 62000.00, 1488000.00, 'G03'),
('PBL011', 'PR031', 24, 31000.00, 744000.00, 'G01'),
('PBL011', 'PR033', 18, 36000.00, 648000.00, 'G01'),
('PBL011', 'PR034', 30, 28000.00, 840000.00, 'G02'),
('PBL012', 'PR036', 12, 45000.00, 540000.00, 'G01'),
('PBL012', 'PR038', 12, 35000.00, 420000.00, 'G01'),
('PBL012', 'PR039', 30, 38000.00, 1140000.00, 'G02'),
('PBL013', 'PR044', 30, 22000.00, 660000.00, 'G01'),
('PBL013', 'PR047', 36, 29000.00, 1044000.00, 'G01'),
('PBL014', 'PR029', 24, 33000.00, 792000.00, 'G01'),
('PBL014', 'PR033', 18, 36000.00, 648000.00, 'G02'),
('PBL014', 'PR034', 24, 28000.00, 672000.00, 'G01'),
('PBL015', 'PR001', 30, 28000.00, 840000.00, 'G01'),
('PBL015', 'PR002', 30, 26000.00, 780000.00, 'G01'),
('PBL015', 'PR003', 36, 15000.00, 540000.00, 'G01'),
('PBL015', 'PR004', 24, 24000.00, 576000.00, 'G01'),
('PBL016', 'PR023', 24, 22000.00, 528000.00, 'G01'),
('PBL016', 'PR027', 18, 36000.00, 648000.00, 'G01'),
('PBL016', 'PR028', 24, 20000.00, 480000.00, 'G01'),
('PBL017', 'PR029', 30, 33000.00, 990000.00, 'G01'),
('PBL017', 'PR030', 24, 30000.00, 720000.00, 'G01'),
('PBL017', 'PR032', 30, 34000.00, 1020000.00, 'G01'),
('PBL017', 'PR034', 12, 28000.00, 336000.00, 'G01'),
('PBL017', 'PR035', 24, 32000.00, 768000.00, 'G01'),
('PBL018', 'PR011', 18, 38000.00, 684000.00, 'G03'),
('PBL018', 'PR012', 24, 52000.00, 1248000.00, 'G03'),
('PBL019', 'PR030', 24, 30000.00, 720000.00, 'G01'),
('PBL019', 'PR031', 24, 31000.00, 744000.00, 'G02'),
('PBL019', 'PR032', 18, 34000.00, 612000.00, 'G02'),
('PBL019', 'PR033', 30, 36000.00, 1080000.00, 'G01'),
('PBL019', 'PR035', 18, 32000.00, 576000.00, 'G01'),
('PBL020', 'PR019', 24, 37000.00, 888000.00, 'G01'),
('PBL020', 'PR022', 30, 33000.00, 990000.00, 'G01'),
('PBL021', 'PR025', 30, 29000.00, 870000.00, 'G01'),
('PBL021', 'PR028', 24, 20000.00, 480000.00, 'G01'),
('PBL022', 'PR010', 12, 42000.00, 504000.00, 'G03'),
('PBL022', 'PR011', 24, 38000.00, 912000.00, 'G03'),
('PBL022', 'PR012', 36, 52000.00, 1872000.00, 'G03'),
('PBL022', 'PR014', 24, 55000.00, 1320000.00, 'G03'),
('PBL022', 'PR015', 36, 62000.00, 2232000.00, 'G03'),
('PBL023', 'PR017', 24, 36000.00, 864000.00, 'G01'),
('PBL023', 'PR018', 36, 34000.00, 1224000.00, 'G02'),
('PBL024', 'PR001', 12, 28000.00, 336000.00, 'G01'),
('PBL024', 'PR002', 18, 26000.00, 468000.00, 'G02'),
('PBL024', 'PR003', 18, 15000.00, 270000.00, 'G01'),
('PBL024', 'PR008', 18, 25000.00, 450000.00, 'G02'),
('PBL025', 'PR023', 24, 22000.00, 528000.00, 'G01'),
('PBL025', 'PR025', 18, 29000.00, 522000.00, 'G02'),
('PBL025', 'PR028', 30, 20000.00, 600000.00, 'G02'),
('PBL026', 'PR017', 24, 36000.00, 864000.00, 'G01'),
('PBL026', 'PR018', 24, 34000.00, 816000.00, 'G01'),
('PBL026', 'PR019', 36, 37000.00, 1332000.00, 'G01'),
('PBL026', 'PR020', 12, 21000.00, 252000.00, 'G01'),
('PBL026', 'PR022', 24, 33000.00, 792000.00, 'G01'),
('PBL027', 'PR036', 30, 45000.00, 1350000.00, 'G02'),
('PBL027', 'PR037', 24, 39000.00, 936000.00, 'G01'),
('PBL027', 'PR038', 24, 35000.00, 840000.00, 'G01'),
('PBL027', 'PR040', 30, 40000.00, 1200000.00, 'G01'),
('PBL027', 'PR042', 30, 58000.00, 1740000.00, 'G01'),
('PBL028', 'PR023', 30, 22000.00, 660000.00, 'G02'),
('PBL028', 'PR024', 18, 31000.00, 558000.00, 'G01'),
('PBL028', 'PR026', 36, 18000.00, 648000.00, 'G01'),
('PBL028', 'PR027', 24, 36000.00, 864000.00, 'G02'),
('PBL028', 'PR028', 18, 20000.00, 360000.00, 'G01'),
('PBL029', 'PR018', 36, 34000.00, 1224000.00, 'G01'),
('PBL029', 'PR021', 36, 38000.00, 1368000.00, 'G01'),
('PBL029', 'PR022', 36, 33000.00, 1188000.00, 'G02'),
('PBL030', 'PR001', 24, 28000.00, 672000.00, 'G01'),
('PBL030', 'PR002', 36, 26000.00, 936000.00, 'G01'),
('PBL030', 'PR003', 24, 15000.00, 360000.00, 'G02'),
('PBL030', 'PR004', 18, 24000.00, 432000.00, 'G01'),
('PBL031', 'PR026', 18, 18000.00, 324000.00, 'G02'),
('PBL031', 'PR028', 18, 20000.00, 360000.00, 'G02'),
('PBL032', 'PR009', 18, 48000.00, 864000.00, 'G03'),
('PBL032', 'PR011', 12, 38000.00, 456000.00, 'G03'),
('PBL032', 'PR014', 18, 55000.00, 990000.00, 'G03'),
('PBL032', 'PR015', 24, 62000.00, 1488000.00, 'G03'),
('PBL033', 'PR001', 18, 28000.00, 504000.00, 'G02'),
('PBL033', 'PR002', 12, 26000.00, 312000.00, 'G02'),
('PBL033', 'PR003', 12, 15000.00, 180000.00, 'G02'),
('PBL033', 'PR004', 36, 24000.00, 864000.00, 'G02'),
('PBL033', 'PR008', 30, 25000.00, 750000.00, 'G01'),
('PBL034', 'PR001', 30, 28000.00, 840000.00, 'G01'),
('PBL034', 'PR002', 24, 26000.00, 624000.00, 'G02'),
('PBL034', 'PR003', 24, 15000.00, 360000.00, 'G02'),
('PBL034', 'PR004', 24, 24000.00, 576000.00, 'G01'),
('PBL034', 'PR008', 24, 25000.00, 600000.00, 'G02'),
('PBL035', 'PR001', 24, 28000.00, 672000.00, 'G01'),
('PBL035', 'PR003', 36, 15000.00, 540000.00, 'G01'),
('PBL035', 'PR004', 36, 24000.00, 864000.00, 'G01'),
('PBL035', 'PR008', 24, 25000.00, 600000.00, 'G02'),
('PBL036', 'PR009', 24, 48000.00, 1152000.00, 'G03'),
('PBL036', 'PR014', 24, 55000.00, 1320000.00, 'G03'),
('PBL037', 'PR009', 24, 48000.00, 1152000.00, 'G03'),
('PBL037', 'PR010', 12, 42000.00, 504000.00, 'G03'),
('PBL037', 'PR014', 12, 55000.00, 660000.00, 'G03'),
('PBL037', 'PR015', 12, 62000.00, 744000.00, 'G03'),
('PBL038', 'PR001', 12, 28000.00, 336000.00, 'G01'),
('PBL038', 'PR002', 24, 26000.00, 624000.00, 'G01'),
('PBL038', 'PR003', 24, 15000.00, 360000.00, 'G01'),
('PBL038', 'PR004', 24, 24000.00, 576000.00, 'G01'),
('PBL038', 'PR008', 18, 25000.00, 450000.00, 'G01'),
('PBL039', 'PR009', 30, 48000.00, 1440000.00, 'G03'),
('PBL039', 'PR012', 18, 52000.00, 936000.00, 'G03'),
('PBL039', 'PR015', 24, 62000.00, 1488000.00, 'G01'),
('PBL040', 'PR005', 30, 18000.00, 540000.00, 'G01'),
('PBL040', 'PR007', 18, 16000.00, 288000.00, 'G01'),
('PBL040', 'PR016', 24, 44000.00, 1056000.00, 'G01'),
('PBL041', 'PR018', 12, 34000.00, 408000.00, 'G01'),
('PBL041', 'PR022', 18, 33000.00, 594000.00, 'G01'),
('PBL042', 'PR001', 12, 28000.00, 336000.00, 'G01'),
('PBL042', 'PR002', 24, 26000.00, 624000.00, 'G01'),
('PBL043', 'PR036', 12, 45000.00, 540000.00, 'G01'),
('PBL043', 'PR037', 24, 39000.00, 936000.00, 'G01'),
('PBL043', 'PR038', 12, 35000.00, 420000.00, 'G01'),
('PBL043', 'PR041', 36, 31000.00, 1116000.00, 'G02'),
('PBL043', 'PR042', 36, 58000.00, 2088000.00, 'G01'),
('PBL044', 'PR005', 30, 18000.00, 540000.00, 'G01'),
('PBL044', 'PR006', 18, 27000.00, 486000.00, 'G01'),
('PBL044', 'PR013', 24, 28000.00, 672000.00, 'G03'),
('PBL044', 'PR016', 12, 44000.00, 528000.00, 'G03'),
('PBL045', 'PR001', 30, 28000.00, 840000.00, 'G02'),
('PBL045', 'PR003', 24, 15000.00, 360000.00, 'G01'),
('PBL045', 'PR004', 24, 24000.00, 576000.00, 'G01'),
('PBL045', 'PR008', 18, 25000.00, 450000.00, 'G02');

-- --------------------------------------------------------

--
-- Table structure for table `Detail_Transaksi`
--

DROP TABLE IF EXISTS `Detail_Transaksi`;
CREATE TABLE IF NOT EXISTS `Detail_Transaksi` (
  `No_Transaksi` varchar(8) NOT NULL,
  `Kode_Produk` varchar(6) NOT NULL,
  `Qty` int(11) DEFAULT NULL,
  `Harga_Satuan` decimal(12,2) DEFAULT NULL,
  `Subtotal_Item` decimal(14,2) DEFAULT NULL,
  PRIMARY KEY (`No_Transaksi`,`Kode_Produk`),
  KEY `fk_detail_transaksi_kode_produk` (`Kode_Produk`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `Detail_Transaksi`
--

INSERT INTO `Detail_Transaksi` (`No_Transaksi`, `Kode_Produk`, `Qty`, `Harga_Satuan`, `Subtotal_Item`) VALUES
('T2F295', 'PR009', 1, 58000.00, 58000.00),
('T2F295', 'PR012', 1, 62500.00, 62500.00),
('T6B316', 'PR012', 1, 62500.00, 62500.00),
('T6B316', 'PR014', 1, 66000.00, 66000.00),
('T9CA52', 'PR040', 1, 48000.00, 48000.00),
('TRX001', 'PR012', 1, 62500.00, 62500.00),
('TRX001', 'PR020', 2, 26500.00, 53000.00),
('TRX001', 'PR037', 1, 47500.00, 47500.00),
('TRX001', 'PR039', 4, 46000.00, 184000.00),
('TRX001', 'PR044', 3, 27500.00, 82500.00),
('TRX002', 'PR006', 3, 33500.00, 100500.00),
('TRX002', 'PR023', 4, 27500.00, 110000.00),
('TRX002', 'PR033', 4, 44000.00, 176000.00),
('TRX003', 'PR037', 2, 47500.00, 95000.00),
('TRX003', 'PR039', 2, 46000.00, 92000.00),
('TRX003', 'PR046', 2, 32000.00, 64000.00),
('TRX004', 'PR002', 3, 32000.00, 96000.00),
('TRX004', 'PR017', 2, 43500.00, 87000.00),
('TRX005', 'PR025', 3, 35500.00, 106500.00),
('TRX005', 'PR038', 1, 42500.00, 42500.00),
('TRX005', 'PR047', 2, 36000.00, 72000.00),
('TRX005', 'PR048', 1, 30000.00, 30000.00),
('TRX006', 'PR012', 1, 62500.00, 62500.00),
('TRX006', 'PR022', 1, 40500.00, 40500.00),
('TRX006', 'PR032', 1, 42000.00, 42000.00),
('TRX006', 'PR039', 2, 46000.00, 92000.00),
('TRX007', 'PR014', 4, 66000.00, 264000.00),
('TRX007', 'PR030', 1, 37500.00, 37500.00),
('TRX008', 'PR011', 1, 46000.00, 46000.00),
('TRX008', 'PR013', 1, 35000.00, 35000.00),
('TRX008', 'PR024', 1, 38000.00, 38000.00),
('TRX008', 'PR028', 3, 25000.00, 75000.00),
('TRX008', 'PR033', 1, 44000.00, 44000.00),
('TRX009', 'PR009', 4, 58000.00, 232000.00),
('TRX009', 'PR042', 1, 69000.00, 69000.00),
('TRX010', 'PR001', 2, 34000.00, 68000.00),
('TRX011', 'PR002', 2, 32000.00, 64000.00),
('TRX011', 'PR006', 1, 33500.00, 33500.00),
('TRX011', 'PR028', 2, 25000.00, 50000.00),
('TRX011', 'PR030', 1, 37500.00, 37500.00),
('TRX011', 'PR044', 2, 27500.00, 55000.00),
('TRX012', 'PR031', 1, 38500.00, 38500.00),
('TRX012', 'PR042', 2, 69000.00, 138000.00),
('TRX013', 'PR001', 1, 34000.00, 34000.00),
('TRX013', 'PR024', 2, 38000.00, 76000.00),
('TRX013', 'PR037', 3, 47500.00, 142500.00),
('TRX013', 'PR043', 1, 50000.00, 50000.00),
('TRX014', 'PR020', 3, 26500.00, 79500.00),
('TRX014', 'PR034', 2, 34500.00, 69000.00),
('TRX015', 'PR019', 3, 44500.00, 133500.00),
('TRX015', 'PR035', 2, 39500.00, 79000.00),
('TRX015', 'PR040', 1, 48000.00, 48000.00),
('TRX016', 'PR015', 2, 74000.00, 148000.00),
('TRX016', 'PR030', 1, 37500.00, 37500.00),
('TRX016', 'PR045', 3, 20000.00, 60000.00),
('TRX017', 'PR035', 1, 39500.00, 39500.00),
('TRX017', 'PR040', 2, 48000.00, 96000.00),
('TRX018', 'PR022', 1, 40500.00, 40500.00),
('TRX018', 'PR027', 3, 44000.00, 132000.00),
('TRX018', 'PR035', 2, 39500.00, 79000.00),
('TRX018', 'PR044', 1, 27500.00, 27500.00),
('TRX018', 'PR048', 4, 30000.00, 120000.00),
('TRX019', 'PR007', 2, 20500.00, 41000.00),
('TRX019', 'PR027', 2, 44000.00, 88000.00),
('TRX019', 'PR041', 1, 38000.00, 38000.00),
('TRX020', 'PR025', 1, 35500.00, 35500.00),
('TRX021', 'PR028', 3, 25000.00, 75000.00),
('TRX021', 'PR043', 1, 50000.00, 50000.00),
('TRX022', 'PR016', 2, 53500.00, 107000.00),
('TRX022', 'PR024', 2, 38000.00, 76000.00),
('TRX022', 'PR036', 4, 54000.00, 216000.00),
('TRX022', 'PR038', 1, 42500.00, 42500.00),
('TRX023', 'PR011', 2, 46000.00, 92000.00),
('TRX023', 'PR037', 2, 47500.00, 95000.00),
('TRX024', 'PR030', 3, 37500.00, 112500.00),
('TRX025', 'PR001', 1, 34000.00, 34000.00),
('TRX025', 'PR018', 1, 41000.00, 41000.00),
('TRX025', 'PR026', 2, 22500.00, 45000.00),
('TRX026', 'PR009', 1, 58000.00, 58000.00),
('TRX026', 'PR020', 4, 26500.00, 106000.00),
('TRX027', 'PR020', 2, 26500.00, 53000.00),
('TRX027', 'PR027', 2, 44000.00, 88000.00),
('TRX027', 'PR030', 4, 37500.00, 150000.00),
('TRX027', 'PR040', 1, 48000.00, 48000.00),
('TRX028', 'PR027', 2, 44000.00, 88000.00),
('TRX028', 'PR040', 2, 48000.00, 96000.00),
('TRX029', 'PR021', 2, 46000.00, 92000.00),
('TRX029', 'PR022', 1, 40500.00, 40500.00),
('TRX029', 'PR039', 4, 46000.00, 184000.00),
('TRX029', 'PR045', 4, 20000.00, 80000.00),
('TRX029', 'PR047', 2, 36000.00, 72000.00),
('TRX030', 'PR007', 2, 20500.00, 41000.00),
('TRX030', 'PR015', 1, 74000.00, 74000.00),
('TRX030', 'PR021', 2, 46000.00, 92000.00),
('TRX031', 'PR004', 2, 29500.00, 59000.00),
('TRX031', 'PR007', 3, 20500.00, 61500.00),
('TRX031', 'PR029', 1, 40000.00, 40000.00),
('TRX031', 'PR038', 1, 42500.00, 42500.00),
('TRX032', 'PR007', 1, 20500.00, 20500.00),
('TRX033', 'PR019', 1, 44500.00, 44500.00),
('TRX033', 'PR045', 1, 20000.00, 20000.00),
('TRX034', 'PR003', 3, 19000.00, 57000.00),
('TRX034', 'PR039', 2, 46000.00, 92000.00),
('TRX035', 'PR005', 4, 23000.00, 92000.00),
('TRX035', 'PR017', 3, 43500.00, 130500.00),
('TRX036', 'PR029', 3, 40000.00, 120000.00),
('TRX036', 'PR038', 2, 42500.00, 85000.00),
('TRX036', 'PR047', 1, 36000.00, 36000.00),
('TRX037', 'PR017', 1, 43500.00, 43500.00),
('TRX037', 'PR020', 4, 26500.00, 106000.00),
('TRX037', 'PR028', 2, 25000.00, 50000.00),
('TRX037', 'PR039', 1, 46000.00, 46000.00),
('TRX038', 'PR023', 3, 27500.00, 82500.00),
('TRX038', 'PR033', 2, 44000.00, 88000.00),
('TRX038', 'PR040', 2, 48000.00, 96000.00),
('TRX039', 'PR013', 3, 35000.00, 105000.00),
('TRX039', 'PR022', 3, 40500.00, 121500.00),
('TRX039', 'PR024', 2, 38000.00, 76000.00),
('TRX040', 'PR042', 2, 69000.00, 138000.00),
('TRX041', 'PR028', 2, 25000.00, 50000.00),
('TRX041', 'PR036', 1, 54000.00, 54000.00),
('TRX042', 'PR025', 2, 35500.00, 71000.00),
('TRX042', 'PR035', 2, 39500.00, 79000.00),
('TRX042', 'PR045', 2, 20000.00, 40000.00),
('TRX043', 'PR002', 4, 32000.00, 128000.00),
('TRX043', 'PR004', 1, 29500.00, 29500.00),
('TRX043', 'PR005', 4, 23000.00, 92000.00),
('TRX044', 'PR002', 4, 32000.00, 128000.00),
('TRX044', 'PR028', 1, 25000.00, 25000.00),
('TRX044', 'PR030', 4, 37500.00, 150000.00),
('TRX045', 'PR024', 2, 38000.00, 76000.00),
('TRX046', 'PR027', 1, 44000.00, 44000.00),
('TRX047', 'PR013', 4, 35000.00, 140000.00),
('TRX048', 'PR009', 3, 58000.00, 174000.00),
('TRX048', 'PR016', 2, 53500.00, 107000.00),
('TRX048', 'PR034', 2, 34500.00, 69000.00),
('TRX049', 'PR004', 1, 29500.00, 29500.00),
('TRX049', 'PR013', 2, 35000.00, 70000.00),
('TRX049', 'PR029', 2, 40000.00, 80000.00),
('TRX050', 'PR003', 1, 19000.00, 19000.00),
('TRX050', 'PR030', 3, 37500.00, 112500.00),
('TRX051', 'PR023', 2, 27500.00, 55000.00),
('TRX052', 'PR040', 2, 48000.00, 96000.00),
('TRX053', 'PR017', 2, 43500.00, 87000.00),
('TRX053', 'PR020', 1, 26500.00, 26500.00),
('TRX053', 'PR025', 1, 35500.00, 35500.00),
('TRX053', 'PR028', 4, 25000.00, 100000.00),
('TRX054', 'PR010', 1, 51000.00, 51000.00),
('TRX054', 'PR018', 1, 41000.00, 41000.00),
('TRX054', 'PR020', 4, 26500.00, 106000.00),
('TRX054', 'PR026', 1, 22500.00, 22500.00),
('TRX054', 'PR030', 2, 37500.00, 75000.00),
('TRX055', 'PR019', 2, 44500.00, 89000.00),
('TRX055', 'PR045', 4, 20000.00, 80000.00),
('TRX056', 'PR005', 2, 23000.00, 46000.00),
('TRX056', 'PR022', 3, 40500.00, 121500.00),
('TRX056', 'PR030', 2, 37500.00, 75000.00),
('TRX056', 'PR045', 3, 20000.00, 60000.00),
('TRX057', 'PR041', 2, 38000.00, 76000.00),
('TRX058', 'PR017', 3, 43500.00, 130500.00),
('TRX058', 'PR021', 2, 46000.00, 92000.00),
('TRX058', 'PR028', 1, 25000.00, 25000.00),
('TRX058', 'PR040', 4, 48000.00, 192000.00),
('TRX059', 'PR011', 4, 46000.00, 184000.00),
('TRX059', 'PR033', 1, 44000.00, 44000.00),
('TRX059', 'PR039', 2, 46000.00, 92000.00),
('TRX060', 'PR001', 2, 34000.00, 68000.00),
('TRX060', 'PR035', 1, 39500.00, 39500.00);

-- --------------------------------------------------------

--
-- Table structure for table `Gudang`
--

DROP TABLE IF EXISTS `Gudang`;
CREATE TABLE IF NOT EXISTS `Gudang` (
  `ID_Gudang` varchar(5) NOT NULL,
  `Nama_Gudang` varchar(80) DEFAULT NULL,
  `Alamat_Gudang` varchar(255) DEFAULT NULL,
  `Kapasitas_Gudang_Kg` decimal(10,2) DEFAULT NULL,
  PRIMARY KEY (`ID_Gudang`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `Gudang`
--

INSERT INTO `Gudang` (`ID_Gudang`, `Nama_Gudang`, `Alamat_Gudang`, `Kapasitas_Gudang_Kg`) VALUES
('G01', 'Gudang Utama', 'Jl. Antapani Lama No. 12, Bandung', 1500.00),
('G02', 'Gudang Cadangan', 'Jl. Cibiru Wetan No. 7, Bandung', 800.00),
('G03', 'Gudang Seafood', 'Jl. Cijagra No. 30, Bandung', 600.00);

-- --------------------------------------------------------

--
-- Table structure for table `Jabatan`
--

DROP TABLE IF EXISTS `Jabatan`;
CREATE TABLE IF NOT EXISTS `Jabatan` (
  `ID_Jabatan` varchar(5) NOT NULL,
  `Jabatan` varchar(50) DEFAULT NULL,
  `Hak_Akses` varchar(100) DEFAULT NULL,
  PRIMARY KEY (`ID_Jabatan`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `Jabatan`
--

INSERT INTO `Jabatan` (`ID_Jabatan`, `Jabatan`, `Hak_Akses`) VALUES
('J01', 'Kasir', 'Kasir'),
('J02', 'Staf Gudang', 'Persediaan'),
('J03', 'Staf Pengadaan', 'Pembelian & Produk');

-- --------------------------------------------------------

--
-- Table structure for table `Kategori_Produk`
--

DROP TABLE IF EXISTS `Kategori_Produk`;
CREATE TABLE IF NOT EXISTS `Kategori_Produk` (
  `ID_Kategori` varchar(5) NOT NULL,
  `Nama_Kategori` varchar(80) DEFAULT NULL,
  `Deskripsi_Kategori` text DEFAULT NULL,
  PRIMARY KEY (`ID_Kategori`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `Kategori_Produk`
--

INSERT INTO `Kategori_Produk` (`ID_Kategori`, `Nama_Kategori`, `Deskripsi_Kategori`) VALUES
('K01', 'Suki', 'Produk pelengkap suki/hot pot seperti fish roll, tahu bakso, dan crab stick'),
('K02', 'Seafood', 'Hasil laut beku seperti udang, cumi, dan fillet ikan'),
('K03', 'Nugget', 'Olahan ayam berbalut tepung siap goreng'),
('K04', 'Sosis', 'Sosis siap olah berbahan ayam dan sapi'),
('K05', 'Dimsum & Bakso', 'Dimsum, siomay, dan bakso beku'),
('K06', 'Ayam & Daging Olahan', 'Potongan ayam dan daging olahan beku siap masak'),
('K07', 'Frozen Snack', 'Camilan beku siap goreng atau panggang');

-- --------------------------------------------------------

--
-- Table structure for table `Log_Aktivitas`
--

DROP TABLE IF EXISTS `Log_Aktivitas`;
CREATE TABLE IF NOT EXISTS `Log_Aktivitas` (
  `ID_Log` bigint(20) NOT NULL AUTO_INCREMENT,
  `Jenis_Pengguna` varchar(10) NOT NULL,
  `ID_Pengguna` varchar(5) NOT NULL,
  `Aktivitas` varchar(100) NOT NULL,
  `Detail_Aktivitas` text DEFAULT NULL,
  `Waktu_Aktivitas` datetime NOT NULL DEFAULT current_timestamp(),
  PRIMARY KEY (`ID_Log`),
  KEY `idx_log_waktu` (`Waktu_Aktivitas`),
  KEY `idx_log_user` (`Jenis_Pengguna`,`ID_Pengguna`)
) ENGINE=InnoDB AUTO_INCREMENT=29 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `Log_Aktivitas`
--

INSERT INTO `Log_Aktivitas` (`ID_Log`, `Jenis_Pengguna`, `ID_Pengguna`, `Aktivitas`, `Detail_Aktivitas`, `Waktu_Aktivitas`) VALUES
(1, 'PEGAWAI', 'A01', 'LOGIN', 'Login berhasil', '2026-12-23 10:06:13'),
(2, 'PEGAWAI', 'A01', 'LOGOUT', 'Pengguna keluar', '2026-12-23 10:06:29'),
(3, 'PEGAWAI', 'P01', 'LOGIN', 'Login berhasil', '2026-12-23 10:09:47'),
(4, 'PEGAWAI', 'P01', 'LOGOUT', 'Pengguna keluar', '2026-12-23 10:54:07'),
(5, 'PEGAWAI', 'A01', 'LOGIN', 'Login berhasil', '2026-12-23 10:54:24'),
(6, 'PEGAWAI', 'A01', 'LOGOUT', 'Pengguna keluar', '2026-12-23 11:06:10'),
(7, 'ADMIN', 'A01', 'LOGIN', 'Login berhasil sebagai Super Admin', '2026-12-23 11:06:17'),
(8, 'ADMIN', 'A01', 'LOGOUT', 'Pengguna keluar', '2026-12-23 11:07:09'),
(9, 'PEGAWAI', 'P01', 'LOGIN', 'Login berhasil sebagai Kasir', '2026-12-23 11:07:24'),
(10, 'PEGAWAI', 'P01', 'LOGOUT', 'Pengguna keluar', '2026-12-23 11:20:38'),
(11, 'ADMIN', 'A01', 'LOGIN', 'Login berhasil sebagai Super Admin', '2026-12-23 11:20:41'),
(12, 'ADMIN', 'A01', 'LOGOUT', 'Pengguna keluar', '2026-12-23 11:22:01'),
(13, 'PEGAWAI', 'P01', 'LOGIN', 'Login berhasil sebagai Kasir', '2026-12-23 11:22:04'),
(14, 'PEGAWAI', 'P01', 'LOGOUT', 'Pengguna keluar', '2026-12-23 12:04:16'),
(15, 'ADMIN', 'A01', 'LOGIN', 'Login berhasil sebagai Super Admin', '2026-12-23 12:04:20'),
(16, 'ADMIN', 'A01', 'LOGOUT', 'Pengguna keluar', '2026-12-23 12:05:39'),
(17, 'PEGAWAI', 'P01', 'LOGIN', 'Login berhasil sebagai Kasir', '2026-12-23 12:05:41'),
(18, 'PEGAWAI', 'P01', 'TRANSAKSI_POS', 'Transaksi T2F295; total Rp 120.500', '2026-12-23 12:29:47'),
(19, 'PEGAWAI', 'P01', 'TRANSAKSI_POS', 'Transaksi T6B316; total Rp 128.500', '2026-12-23 12:30:18'),
(20, 'PEGAWAI', 'P01', 'LOGOUT', 'Pengguna keluar', '2026-12-23 12:30:31'),
(21, 'ADMIN', 'A01', 'LOGIN', 'Login berhasil sebagai Super Admin', '2026-12-23 12:30:35'),
(22, 'ADMIN', 'A01', 'LOGOUT', 'Pengguna keluar', '2026-12-23 13:06:29'),
(23, 'PEGAWAI', 'P01', 'LOGIN', 'Login berhasil sebagai Kasir', '2026-12-23 13:06:41'),
(24, 'PEGAWAI', 'P01', 'LOGOUT', 'Pengguna keluar', '2026-12-23 13:06:58'),
(25, 'ADMIN', 'A01', 'LOGIN', 'Login berhasil sebagai Super Admin', '2026-12-23 13:07:02'),
(26, 'ADMIN', 'A01', 'LOGOUT', 'Pengguna keluar', '2026-12-23 13:07:10'),
(27, 'PEGAWAI', 'P01', 'LOGIN', 'Login berhasil sebagai Kasir', '2026-12-23 13:07:13'),
(28, 'PEGAWAI', 'P01', 'TRANSAKSI_POS', 'Transaksi T9CA52; total Rp 48.000', '2026-12-23 13:10:36');

-- --------------------------------------------------------

--
-- Table structure for table `Lokasi_Pajang`
--

DROP TABLE IF EXISTS `Lokasi_Pajang`;
CREATE TABLE IF NOT EXISTS `Lokasi_Pajang` (
  `ID_Lokasi_Pajang` varchar(5) NOT NULL,
  `Nama_Lokasi_Pajang` varchar(80) DEFAULT NULL,
  `Keterangan_Lokasi` varchar(255) DEFAULT NULL,
  `Kapasitas_Pajang_Item` int(11) DEFAULT NULL,
  PRIMARY KEY (`ID_Lokasi_Pajang`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `Lokasi_Pajang`
--

INSERT INTO `Lokasi_Pajang` (`ID_Lokasi_Pajang`, `Nama_Lokasi_Pajang`, `Keterangan_Lokasi`, `Kapasitas_Pajang_Item`) VALUES
('LP01', 'Freezer Display A', 'Freezer kaca berdiri - area Suki', 60),
('LP02', 'Freezer Display B', 'Freezer kaca berdiri - area Seafood', 50),
('LP03', 'Freezer Display C', 'Chest freezer - area Nugget', 70),
('LP04', 'Freezer Display D', 'Chest freezer - area Sosis', 60),
('LP05', 'Freezer Display E', 'Freezer kaca berdiri - area Dimsum & Bakso', 55),
('LP06', 'Freezer Display F', 'Chest freezer - area Ayam & Daging Olahan', 65),
('LP07', 'Freezer Display G', 'Freezer kaca berdiri - area Frozen Snack', 50),
('LP08', 'Rak Promo Kasir', 'Freezer kecil dekat kasir - produk promo', 30);

-- --------------------------------------------------------

--
-- Table structure for table `Pegawai`
--

DROP TABLE IF EXISTS `Pegawai`;
CREATE TABLE IF NOT EXISTS `Pegawai` (
  `ID_Pegawai` varchar(5) NOT NULL,
  `Nama_Pegawai` varchar(100) DEFAULT NULL,
  `Username_Pegawai` varchar(50) DEFAULT NULL,
  `Password_Pegawai` varchar(255) DEFAULT NULL,
  `No_Telp_Pegawai` varchar(20) DEFAULT NULL,
  `Alamat_Pegawai` varchar(255) DEFAULT NULL,
  `Tgl_Masuk` date DEFAULT NULL,
  `Shift_Kerja` varchar(50) DEFAULT NULL,
  `ID_Jabatan` varchar(5) DEFAULT NULL,
  `ID_Admin` varchar(5) DEFAULT NULL,
  PRIMARY KEY (`ID_Pegawai`),
  KEY `fk_pegawai_id_jabatan` (`ID_Jabatan`),
  KEY `fk_pegawai_id_admin` (`ID_Admin`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `Pegawai`
--

INSERT INTO `Pegawai` (`ID_Pegawai`, `Nama_Pegawai`, `Username_Pegawai`, `Password_Pegawai`, `No_Telp_Pegawai`, `Alamat_Pegawai`, `Tgl_Masuk`, `Shift_Kerja`, `ID_Jabatan`, `ID_Admin`) VALUES
('P01', 'Dewi Lestari', 'dewi.kasir', '$2y$12$o4HyPUrN8/9JT1EwFB7Myuye4YVsa49CjluNvtx9f91l2uhRWqHdK', '082111200001', 'Jl. Antapani Tengah No. 21, Bandung', '2024-03-04', 'Pagi (08:00-15:00)', 'J01', 'A01'),
('P02', 'Budi Santoso', 'budi.kasir', '$2y$12$o4HyPUrN8/9JT1EwFB7Myuye4YVsa49CjluNvtx9f91l2uhRWqHdK', '082111200002', 'Jl. Cisaranten Kulon No. 9, Bandung', '2024-03-04', 'Sore (15:00-21:00)', 'J01', 'A01'),
('P03', 'Agus Setiawan', 'agus.gudang', '$2y$12$o4HyPUrN8/9JT1EwFB7Myuye4YVsa49CjluNvtx9f91l2uhRWqHdK', '082111200003', 'Jl. Cibiru Hilir No. 15, Bandung', '2024-06-17', 'Pagi (08:00-15:00)', 'J02', 'A02'),
('P04', 'Rina Marlina', 'rina.kasir', '$2y$12$o4HyPUrN8/9JT1EwFB7Myuye4YVsa49CjluNvtx9f91l2uhRWqHdK', '082111200004', 'Jl. Ujungberung Indah No. 3, Bandung', '2025-01-13', 'Pagi (08:00-15:00)', 'J01', 'A02'),
('P05', 'Fajar Nugraha', 'fajar.stok', '$2y$12$o4HyPUrN8/9JT1EwFB7Myuye4YVsa49CjluNvtx9f91l2uhRWqHdK', '082111200005', 'Jl. Buah Batu No. 118, Bandung', '2024-08-05', 'Pagi (08:00-15:00)', 'J03', 'A01'),
('P06', 'Tiara Anggun', 'tiara.kasir', '$2y$12$o4HyPUrN8/9JT1EwFB7Myuye4YVsa49CjluNvtx9f91l2uhRWqHdK', '082111200006', 'Jl. Kiaracondong No. 142, Bandung', '2025-05-19', 'Sore (15:00-21:00)', 'J01', 'A03'),
('P07', 'Joko Susilo', 'joko.gudang', '$2y$12$o4HyPUrN8/9JT1EwFB7Myuye4YVsa49CjluNvtx9f91l2uhRWqHdK', '082111200007', 'Jl. Cijawura Hilir No. 27, Bandung', '2025-02-03', 'Sore (15:00-21:00)', 'J02', 'A03'),
('P08', 'Nadia Putri', 'nadia.stok', '$2y$12$o4HyPUrN8/9JT1EwFB7Myuye4YVsa49CjluNvtx9f91l2uhRWqHdK', '082111200008', 'Jl. Margahayu Raya No. 70, Bandung', '2025-09-08', 'Pagi (08:00-15:00)', 'J03', 'A02');

-- --------------------------------------------------------

--
-- Table structure for table `Pelanggan`
--

DROP TABLE IF EXISTS `Pelanggan`;
CREATE TABLE IF NOT EXISTS `Pelanggan` (
  `ID_Pelanggan` varchar(5) NOT NULL,
  `Nama_Pelanggan` varchar(100) DEFAULT NULL,
  `No_Telp_Pelanggan` varchar(20) DEFAULT NULL,
  `Alamat_Pelanggan` varchar(255) DEFAULT NULL,
  PRIMARY KEY (`ID_Pelanggan`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `Pelanggan`
--

INSERT INTO `Pelanggan` (`ID_Pelanggan`, `Nama_Pelanggan`, `No_Telp_Pelanggan`, `Alamat_Pelanggan`) VALUES
('C00', 'Pelanggan Umum', '-', '-'),
('C01', 'Ahmad Fauzi', '081310001101', 'Jl. Dago Asri No. 5, Bandung'),
('C02', 'Nur Aisyah', '081310001102', 'Jl. Antapani Lama No. 40, Bandung'),
('C04', 'Yoga Pratama', '081310001104', 'Jl. Cibiru Wetan No. 31, Bandung'),
('C05', 'Maya Anggraini', '081310001105', 'Jl. Ujungberung No. 77, Bandung'),
('C07', 'Lina Marlina', '081310001107', 'Jl. Kiaracondong No. 64, Bandung'),
('C08', 'Rudi Hartono', '081310001108', 'Jl. Lembang Raya No. 12, Lembang'),
('C10', 'Eko Prasetyo', '081310001110', 'Jl. Sukajadi No. 90, Bandung'),
('C11', 'Tika Rahmawati', '081310001111', 'Jl. Margahayu Raya No. 55, Bandung'),
('C12', 'Bagus Setiawan', '081310001112', 'Jl. Setiabudi No. 101, Bandung'),
('C13', 'Nina Kartika', '081310001113', 'Jl. Pasteur No. 33, Bandung'),
('C14', 'Dedi Kurniadi', '081310001114', 'Jl. Cimindi No. 19, Cimahi'),
('C15', 'Wulan Sari', '081310001115', 'Jl. Mekar Wangi No. 28, Bandung'),
('C16', 'Fikri Ramadhan', '081310001116', 'Jl. Gede Bage No. 6, Bandung'),
('C17', 'Intan Permatasari', '081310001117', 'Jl. Ciumbuleuit No. 47, Bandung'),
('C18', 'Anton Sugiarto', '081310001118', 'Jl. Soekarno-Hatta No. 330, Bandung'),
('C19', 'Ratih Puspita', '081310001119', 'Jl. Ciwastra No. 61, Bandung'),
('C20', 'Teguh Wibowo', '081310001120', 'Jl. Kopo No. 214, Bandung');

-- --------------------------------------------------------

--
-- Table structure for table `Pemasok`
--

DROP TABLE IF EXISTS `Pemasok`;
CREATE TABLE IF NOT EXISTS `Pemasok` (
  `ID_Pemasok` varchar(5) NOT NULL,
  `Nama_Pemasok` varchar(120) DEFAULT NULL,
  `Kontak_Pemasok` varchar(100) DEFAULT NULL,
  `No_Telp_Pemasok` varchar(20) DEFAULT NULL,
  `Alamat_Pemasok` varchar(255) DEFAULT NULL,
  PRIMARY KEY (`ID_Pemasok`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `Pemasok`
--

INSERT INTO `Pemasok` (`ID_Pemasok`, `Nama_Pemasok`, `Kontak_Pemasok`, `No_Telp_Pemasok`, `Alamat_Pemasok`) VALUES
('S01', 'PT Samudra Beku Nusantara', 'Hendra Wijaya', '0227301101', 'Jl. Pelabuhan Raya No. 10, Bandung'),
('S02', 'CV Sentra Frozen Jaya', 'Ratna Sari', '0227301202', 'Jl. Soekarno-Hatta No. 215, Bandung'),
('S03', 'PT Nugget Sejahtera Abadi', 'Bambang Irawan', '0217301303', 'Jl. Industri Raya No. 45, Bekasi'),
('S04', 'UD Pangan Dingin Makmur', 'Yusuf Maulana', '0227301404', 'Jl. Raya Cimahi No. 88, Cimahi'),
('S05', 'PT Ayam Prima Boga', 'Dewi Anggraini', '0227301505', 'Jl. Raya Padalarang No. 120, Bandung Barat'),
('S06', 'CV Camilan Beku Lestari', 'Taufik Hidayat', '0227301606', 'Jl. Raya Rancaekek No. 54, Bandung'),
('S07', 'PT Laut Biru Sentosa', 'Maria Ulfa', '0217301707', 'Jl. Pluit Raya No. 17, Jakarta'),
('S08', 'UD Bakso Juara Priangan', 'Asep Sunandar', '0227301808', 'Jl. Cibaduyut Raya No. 76, Bandung');

-- --------------------------------------------------------

--
-- Table structure for table `Pembayaran`
--

DROP TABLE IF EXISTS `Pembayaran`;
CREATE TABLE IF NOT EXISTS `Pembayaran` (
  `ID_Pembayaran` varchar(8) NOT NULL,
  `Metode_Pembayaran` varchar(30) DEFAULT NULL,
  `Jumlah_Diterima` decimal(14,2) DEFAULT NULL,
  `Uang_Kembalian` decimal(14,2) DEFAULT NULL,
  `Status_Pembayaran` varchar(30) DEFAULT NULL,
  PRIMARY KEY (`ID_Pembayaran`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `Pembayaran`
--

INSERT INTO `Pembayaran` (`ID_Pembayaran`, `Metode_Pembayaran`, `Jumlah_Diterima`, `Uang_Kembalian`, `Status_Pembayaran`) VALUES
('P4B2B2', 'TRANSFER', 128500.00, 0.00, 'BERHASIL'),
('PAY001', 'Tunai', 430000.00, 500.00, 'Lunas'),
('PAY002', 'Debit', 367200.00, 0.00, 'Lunas'),
('PAY003', 'Debit', 238400.00, 0.00, 'Lunas'),
('PAY004', 'Tunai', 190000.00, 7000.00, 'Lunas'),
('PAY005', 'Debit', 238400.00, 0.00, 'Lunas'),
('PAY006', 'Tunai', 230000.00, 4800.00, 'Lunas'),
('PAY007', 'Tunai', 290000.00, 3600.00, 'Lunas'),
('PAY008', 'Tunai', 230000.00, 3900.00, 'Lunas'),
('PAY009', 'Tunai', 310000.00, 9000.00, 'Lunas'),
('PAY010', 'Debit', 68000.00, 0.00, 'Lunas'),
('PAY011', 'Tunai', 250000.00, 22000.00, 'Lunas'),
('PAY012', 'Tunai', 170000.00, 2300.00, 'Lunas'),
('PAY013', 'Tunai', 310000.00, 7500.00, 'Lunas'),
('PAY014', 'Tunai', 150000.00, 1500.00, 'Lunas'),
('PAY015', 'Tunai', 250000.00, 2500.00, 'Lunas'),
('PAY016', 'Debit', 233200.00, 0.00, 'Lunas'),
('PAY017', 'Debit', 135500.00, 0.00, 'Lunas'),
('PAY018', 'QRIS', 379000.00, 0.00, 'Lunas'),
('PAY019', 'Tunai', 200000.00, 41400.00, 'Lunas'),
('PAY020', 'Tunai', 40000.00, 4500.00, 'Lunas'),
('PAY021', 'Debit', 125000.00, 0.00, 'Lunas'),
('PAY022', 'Tunai', 420000.00, 600.00, 'Lunas'),
('PAY023', 'Tunai', 180000.00, 2400.00, 'Lunas'),
('PAY024', 'QRIS', 112500.00, 0.00, 'Lunas'),
('PAY025', 'Tunai', 120000.00, 0.00, 'Lunas'),
('PAY026', 'QRIS', 155800.00, 0.00, 'Lunas'),
('PAY027', 'Debit', 322000.00, 0.00, 'Lunas'),
('PAY028', 'Tunai', 180000.00, 5200.00, 'Lunas'),
('PAY029', 'Debit', 468500.00, 0.00, 'Lunas'),
('PAY030', 'QRIS', 196600.00, 0.00, 'Lunas'),
('PAY031', 'QRIS', 203000.00, 0.00, 'Lunas'),
('PAY032', 'Tunai', 30000.00, 9500.00, 'Lunas'),
('PAY033', 'Tunai', 70000.00, 5500.00, 'Lunas'),
('PAY034', 'QRIS', 149000.00, 0.00, 'Lunas'),
('PAY035', 'Debit', 222500.00, 0.00, 'Lunas'),
('PAY036', 'Tunai', 250000.00, 9000.00, 'Lunas'),
('PAY037', 'Debit', 245500.00, 0.00, 'Lunas'),
('PAY038', 'Debit', 253200.00, 0.00, 'Lunas'),
('PAY039', 'QRIS', 302500.00, 0.00, 'Lunas'),
('PAY040', 'Tunai', 150000.00, 12000.00, 'Lunas'),
('PAY041', 'Tunai', 110000.00, 6000.00, 'Lunas'),
('PAY042', 'Tunai', 190000.00, 9500.00, 'Lunas'),
('PAY043', 'Debit', 237000.00, 0.00, 'Lunas'),
('PAY044', 'Debit', 287800.00, 0.00, 'Lunas'),
('PAY045', 'Debit', 76000.00, 0.00, 'Lunas'),
('PAY046', 'QRIS', 44000.00, 0.00, 'Lunas'),
('PAY047', 'QRIS', 140000.00, 0.00, 'Lunas'),
('PAY048', 'Tunai', 350000.00, 0.00, 'Lunas'),
('PAY049', 'QRIS', 170500.00, 0.00, 'Lunas'),
('PAY050', 'Tunai', 150000.00, 18500.00, 'Lunas'),
('PAY051', 'Tunai', 60000.00, 5000.00, 'Lunas'),
('PAY052', 'Debit', 96000.00, 0.00, 'Lunas'),
('PAY053', 'Tunai', 250000.00, 1000.00, 'Lunas'),
('PAY054', 'Tunai', 290000.00, 9300.00, 'Lunas'),
('PAY055', 'Debit', 169000.00, 0.00, 'Lunas'),
('PAY056', 'Debit', 287400.00, 0.00, 'Lunas'),
('PAY057', 'QRIS', 76000.00, 0.00, 'Lunas'),
('PAY058', 'Tunai', 420000.00, 2500.00, 'Lunas'),
('PAY059', 'Tunai', 320000.00, 0.00, 'Lunas'),
('PAY060', 'QRIS', 107500.00, 0.00, 'Lunas'),
('PBF244', 'QRIS', 120500.00, 0.00, 'BERHASIL'),
('PFB383', 'TUNAI', 50000.00, 2000.00, 'BERHASIL');

-- --------------------------------------------------------

--
-- Table structure for table `Pembelian`
--

DROP TABLE IF EXISTS `Pembelian`;
CREATE TABLE IF NOT EXISTS `Pembelian` (
  `No_Pembelian` varchar(8) NOT NULL,
  `Tgl_Pembelian` date DEFAULT NULL,
  `Tgl_Diterima` date DEFAULT NULL,
  `Status_Penerimaan` varchar(30) DEFAULT NULL,
  `ID_Pemasok` varchar(5) DEFAULT NULL,
  `ID_Pegawai_Pencatat` varchar(5) DEFAULT NULL,
  `ID_Admin_Verifikator` varchar(5) DEFAULT NULL,
  `Total_Pembelian` decimal(14,2) DEFAULT NULL,
  PRIMARY KEY (`No_Pembelian`),
  KEY `fk_pembelian_id_pemasok` (`ID_Pemasok`),
  KEY `fk_pembelian_id_pegawai_pencatat` (`ID_Pegawai_Pencatat`),
  KEY `fk_pembelian_id_admin_verifikator` (`ID_Admin_Verifikator`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `Pembelian`
--

INSERT INTO `Pembelian` (`No_Pembelian`, `Tgl_Pembelian`, `Tgl_Diterima`, `Status_Penerimaan`, `ID_Pemasok`, `ID_Pegawai_Pencatat`, `ID_Admin_Verifikator`, `Total_Pembelian`) VALUES
('PBL001', '2026-10-05', '2026-10-07', 'Diterima', 'S03', 'P03', 'A03', 2376000.00),
('PBL002', '2026-10-07', '2026-10-09', 'Diterima', 'S04', 'P08', 'A03', 1488000.00),
('PBL003', '2026-10-08', '2026-10-09', 'Diterima', 'S05', 'P05', 'A01', 4272000.00),
('PBL004', '2026-10-15', '2026-10-16', 'Diterima', 'S02', 'P07', 'A02', 2586000.00),
('PBL005', '2026-10-16', '2026-10-18', 'Diterima', 'S08', 'P05', 'A03', 1584000.00),
('PBL006', '2026-10-17', '2026-10-19', 'Diterima', 'S06', 'P03', 'A03', 672000.00),
('PBL007', '2026-10-20', '2026-10-22', 'Diterima', 'S08', 'P05', 'A02', 2970000.00),
('PBL008', '2026-10-21', '2026-10-23', 'Diterima', 'S05', 'P03', 'A01', 3498000.00),
('PBL009', '2026-10-22', '2026-10-23', 'Diterima', 'S02', 'P08', 'A03', 936000.00),
('PBL010', '2026-10-25', '2026-10-26', 'Diterima', 'S01', 'P07', 'A03', 5700000.00),
('PBL011', '2026-10-27', '2026-10-29', 'Diterima', 'S08', 'P08', 'A01', 2232000.00),
('PBL012', '2026-10-27', '2026-10-29', 'Diterima', 'S05', 'P08', 'A03', 2100000.00),
('PBL013', '2026-10-28', '2026-10-30', 'Diterima', 'S06', 'P07', 'A03', 1704000.00),
('PBL014', '2026-10-28', '2026-10-29', 'Diterima', 'S08', 'P08', 'A02', 2112000.00),
('PBL015', '2026-10-28', '2026-10-29', 'Diterima', 'S02', 'P08', 'A02', 2736000.00),
('PBL016', '2026-11-01', '2026-11-02', 'Diterima', 'S04', 'P08', 'A01', 1656000.00),
('PBL017', '2026-11-01', '2026-11-03', 'Diterima', 'S08', 'P03', 'A01', 3834000.00),
('PBL018', '2026-11-03', '2026-11-05', 'Diterima', 'S01', 'P03', 'A02', 1932000.00),
('PBL019', '2026-11-07', '2026-11-08', 'Diterima', 'S08', 'P07', 'A02', 3732000.00),
('PBL020', '2026-11-08', '2026-11-09', 'Diterima', 'S03', 'P03', 'A01', 1878000.00),
('PBL021', '2026-11-09', '2026-11-11', 'Diterima', 'S04', 'P07', 'A02', 1350000.00),
('PBL022', '2026-11-10', '2026-11-12', 'Diterima', 'S01', 'P07', 'A02', 6840000.00),
('PBL023', '2026-11-13', '2026-11-14', 'Diterima', 'S03', 'P07', 'A03', 2088000.00),
('PBL024', '2026-11-15', '2026-11-16', 'Diterima', 'S02', 'P07', 'A03', 1524000.00),
('PBL025', '2026-11-16', '2026-11-18', 'Diterima', 'S04', 'P03', 'A02', 1650000.00),
('PBL026', '2026-11-18', '2026-11-20', 'Diterima', 'S03', 'P03', 'A01', 4056000.00),
('PBL027', '2026-11-23', '2026-11-24', 'Diterima', 'S05', 'P03', 'A03', 6066000.00),
('PBL028', '2026-11-23', '2026-11-25', 'Diterima', 'S04', 'P03', 'A03', 3090000.00),
('PBL029', '2026-11-26', '2026-11-28', 'Diterima', 'S03', 'P03', 'A01', 3780000.00),
('PBL030', '2026-11-27', '2026-11-28', 'Diterima', 'S02', 'P03', 'A01', 2400000.00),
('PBL031', '2026-11-27', '2026-11-28', 'Diterima', 'S04', 'P07', 'A01', 684000.00),
('PBL032', '2026-11-28', '2026-11-30', 'Diterima', 'S01', 'P08', 'A02', 3798000.00),
('PBL033', '2026-11-30', '2026-12-02', 'Diterima', 'S02', 'P08', 'A01', 2610000.00),
('PBL034', '2026-12-02', '2026-12-03', 'Diterima', 'S02', 'P08', 'A03', 3000000.00),
('PBL035', '2026-12-03', '2026-12-04', 'Diterima', 'S02', 'P03', 'A02', 2676000.00),
('PBL036', '2026-12-03', '2026-12-05', 'Diterima', 'S01', 'P07', 'A03', 2472000.00),
('PBL037', '2026-12-05', '2026-12-06', 'Diterima', 'S01', 'P03', 'A03', 3060000.00),
('PBL038', '2026-12-07', '2026-12-09', 'Diterima', 'S02', 'P07', 'A03', 2346000.00),
('PBL039', '2026-12-10', '2026-12-11', 'Diterima', 'S01', 'P03', 'A03', 3864000.00),
('PBL040', '2026-12-10', '2026-12-11', 'Diterima', 'S07', 'P05', 'A02', 1884000.00),
('PBL041', '2026-12-11', '2026-12-13', 'Diterima', 'S03', 'P05', 'A02', 1002000.00),
('PBL042', '2026-12-11', '2026-12-13', 'Diterima', 'S02', 'P05', 'A01', 960000.00),
('PBL043', '2026-12-11', '2026-12-12', 'Diterima', 'S05', 'P08', 'A02', 5100000.00),
('PBL044', '2026-12-12', '2026-12-13', 'Diterima', 'S07', 'P08', 'A03', 2226000.00),
('PBL045', '2026-12-13', '2026-12-14', 'Diterima', 'S02', 'P07', 'A03', 2226000.00);

-- --------------------------------------------------------

--
-- Table structure for table `Produk`
--

DROP TABLE IF EXISTS `Produk`;
CREATE TABLE IF NOT EXISTS `Produk` (
  `Kode_Produk` varchar(6) NOT NULL,
  `Nama_Produk` varchar(120) DEFAULT NULL,
  `ID_Kategori` varchar(5) DEFAULT NULL,
  `Merek` varchar(60) DEFAULT NULL,
  `Varian` varchar(80) DEFAULT NULL,
  `Ukuran` varchar(30) DEFAULT NULL,
  `Harga_Beli` decimal(12,2) DEFAULT NULL,
  `Harga_Jual` decimal(12,2) DEFAULT NULL,
  `Tgl_Kedaluwarsa` date DEFAULT NULL,
  PRIMARY KEY (`Kode_Produk`),
  KEY `fk_produk_id_kategori` (`ID_Kategori`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `Produk`
--

INSERT INTO `Produk` (`Kode_Produk`, `Nama_Produk`, `ID_Kategori`, `Merek`, `Varian`, `Ukuran`, `Harga_Beli`, `Harga_Jual`, `Tgl_Kedaluwarsa`) VALUES
('PR001', 'Fish Roll Suki', 'K01', 'Cedea', 'Original', '500 g', 28000.00, 34000.00, '2027-03-15'),
('PR002', 'Tahu Bakso Suki', 'K01', 'Fiesta', 'Original', '500 g', 26000.00, 32000.00, '2027-02-10'),
('PR003', 'Crab Stick Suki', 'K01', 'Fiesta', 'Original', '250 g', 15000.00, 19000.00, '2026-12-30'),
('PR004', 'Bakso Ikan Suki', 'K01', 'Champ', 'Ikan', '400 g', 24000.00, 29500.00, '2027-01-20'),
('PR005', 'Fish Tofu', 'K01', 'Cedea', 'Original', '300 g', 18000.00, 23000.00, '2027-04-02'),
('PR006', 'Lobster Ball Suki', 'K01', 'Belfoods', 'Original', '300 g', 27000.00, 33500.00, '2027-03-01'),
('PR007', 'Tempura Suki', 'K01', 'Fiesta', 'Original', '250 g', 16000.00, 20500.00, '2027-01-12'),
('PR008', 'Fish Dumpling Telur Puyuh', 'K01', 'Cedea', 'Telur', '300 g', 25000.00, 31000.00, '2027-02-20'),
('PR009', 'Udang Kupas Beku', 'K02', 'Bahari', 'Size 31-40', '500 g', 48000.00, 58000.00, '2027-04-05'),
('PR010', 'Cumi Potong Ring', 'K02', 'Bahari', 'Segar Beku', '500 g', 42000.00, 51000.00, '2027-02-25'),
('PR011', 'Fillet Dori', 'K02', 'Bahari', 'Tanpa Duri', '1 kg', 38000.00, 46000.00, '2027-05-12'),
('PR012', 'Udang Cangkang', 'K02', 'Bahari', 'Size 21-30', '500 g', 52000.00, 62500.00, '2027-03-30'),
('PR013', 'Kerang Hijau Kupas', 'K02', 'Samudra', 'Original', '500 g', 28000.00, 35000.00, '2026-12-28'),
('PR014', 'Tuna Steak', 'K02', 'Bahari', 'Potong', '500 g', 55000.00, 66000.00, '2027-05-20'),
('PR015', 'Salmon Fillet', 'K02', 'Bahari', 'Skin-on', '300 g', 62000.00, 74000.00, '2027-04-18'),
('PR016', 'Kakap Fillet', 'K02', 'Bahari', 'Original', '500 g', 44000.00, 53500.00, '2027-03-12'),
('PR017', 'Nugget Ayam Original', 'K03', 'Fiesta', 'Original', '500 g', 36000.00, 43500.00, '2027-06-30'),
('PR018', 'Nugget Ayam Crispy', 'K03', 'Belfoods', 'Crispy', '450 g', 34000.00, 41000.00, '2026-12-24'),
('PR019', 'Nugget Stick', 'K03', 'So Good', 'Stick', '500 g', 37000.00, 44500.00, '2027-03-08'),
('PR020', 'Nugget Dinosaurus', 'K03', 'Champ', 'Dino', '250 g', 21000.00, 26500.00, '2027-05-05'),
('PR021', 'Nugget Ayam Keju', 'K03', 'Fiesta', 'Keju', '450 g', 38000.00, 46000.00, '2027-04-25'),
('PR022', 'Chicken Nugget Pedas', 'K03', 'Belfoods', 'Pedas', '400 g', 33000.00, 40500.00, '2027-02-14'),
('PR023', 'Sosis Ayam', 'K04', 'Champ', 'Ayam', '375 g', 22000.00, 27500.00, '2027-02-18'),
('PR024', 'Sosis Sapi Bakar', 'K04', 'Kanzler', 'Sapi', '360 g', 31000.00, 38000.00, '2027-01-09'),
('PR025', 'Sosis Keju', 'K04', 'So Good', 'Keju', '400 g', 29000.00, 35500.00, '2026-12-27'),
('PR026', 'Sosis Mini', 'K04', 'Fiesta', 'Ayam', '250 g', 18000.00, 22500.00, '2027-03-19'),
('PR027', 'Sosis Bratwurst', 'K04', 'Kanzler', 'Original', '300 g', 36000.00, 44000.00, '2027-02-28'),
('PR028', 'Sosis Siap Makan Pedas', 'K04', 'Champ', 'Pedas', '8 pcs', 20000.00, 25000.00, '2027-01-30'),
('PR029', 'Dimsum Ayam', 'K05', 'Fiesta', 'Ayam', '500 g', 33000.00, 40000.00, '2027-03-22'),
('PR030', 'Bakso Sapi', 'K05', 'Okey', 'Sapi', '500 g', 30000.00, 37500.00, '2027-02-02'),
('PR031', 'Siomay Udang', 'K05', 'Belfoods', 'Udang', '400 g', 31000.00, 38500.00, '2027-01-15'),
('PR032', 'Bakso Urat', 'K05', 'Okey', 'Urat', '500 g', 34000.00, 42000.00, '2027-03-03'),
('PR033', 'Dimsum Udang', 'K05', 'Fiesta', 'Udang', '450 g', 36000.00, 44000.00, '2027-04-10'),
('PR034', 'Siomay Ayam', 'K05', 'Belfoods', 'Ayam', '400 g', 28000.00, 34500.00, '2026-12-31'),
('PR035', 'Bakso Keju', 'K05', 'Champ', 'Keju', '400 g', 32000.00, 39500.00, '2027-02-22'),
('PR036', 'Chicken Wings Beku', 'K06', 'Ayam Prima', 'Original', '1 kg', 45000.00, 54000.00, '2027-03-25'),
('PR037', 'Karaage Ayam', 'K06', 'Fiesta', 'Original', '500 g', 39000.00, 47500.00, '2027-02-27'),
('PR038', 'Chicken Katsu', 'K06', 'Belfoods', 'Original', '400 g', 35000.00, 42500.00, '2027-04-14'),
('PR039', 'Burger Patty Sapi', 'K06', 'Kanzler', 'Sapi', '360 g', 38000.00, 46000.00, '2027-05-02'),
('PR040', 'Ayam Fillet Potong', 'K06', 'Ayam Prima', 'Dada', '1 kg', 40000.00, 48000.00, '2027-01-24'),
('PR041', 'Chicken Popcorn', 'K06', 'Fiesta', 'Original', '400 g', 31000.00, 38000.00, '2027-03-17'),
('PR042', 'Daging Slice Sukiyaki', 'K06', 'Ayam Prima', 'Sapi', '500 g', 58000.00, 69000.00, '2027-02-08'),
('PR043', 'Kentang Goreng Shoestring', 'K07', 'Golden Fry', 'Original', '1 kg', 42000.00, 50000.00, '2027-05-30'),
('PR044', 'Spring Roll Sayur', 'K07', 'Fiesta', 'Sayur', '300 g', 22000.00, 27500.00, '2027-03-06'),
('PR045', 'Otak-otak Bakar', 'K07', 'Camilan Lestari', 'Ikan', '250 g', 16000.00, 20000.00, '2027-01-18'),
('PR046', 'Risoles Ragout', 'K07', 'Camilan Lestari', 'Ayam', '10 pcs', 26000.00, 32000.00, '2027-02-16'),
('PR047', 'Pizza Mini Frozen', 'K07', 'Golden Fry', 'Keju', '4 pcs', 29000.00, 36000.00, '2026-12-22'),
('PR048', 'Mochi Beku', 'K07', 'Camilan Lestari', 'Cokelat', '6 pcs', 24000.00, 30000.00, '2027-04-20');

-- --------------------------------------------------------

--
-- Table structure for table `Sesi_Pengguna`
--

DROP TABLE IF EXISTS `Sesi_Pengguna`;
CREATE TABLE IF NOT EXISTS `Sesi_Pengguna` (
  `ID_Sesi` bigint(20) NOT NULL AUTO_INCREMENT,
  `Jenis_Pengguna` enum('ADMIN','PEGAWAI') NOT NULL,
  `ID_Pengguna` varchar(5) NOT NULL,
  `Token_Hash` char(64) NOT NULL,
  `Dibuat_Pada` datetime NOT NULL DEFAULT current_timestamp(),
  `Berakhir_Pada` datetime NOT NULL,
  `Status_Sesi` enum('AKTIF','KADALUWARSA','DICABUT') NOT NULL DEFAULT 'AKTIF',
  PRIMARY KEY (`ID_Sesi`),
  KEY `idx_sesi_pengguna` (`Jenis_Pengguna`,`ID_Pengguna`,`Status_Sesi`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- --------------------------------------------------------

--
-- Table structure for table `Stok_Gudang`
--

DROP TABLE IF EXISTS `Stok_Gudang`;
CREATE TABLE IF NOT EXISTS `Stok_Gudang` (
  `Kode_Produk` varchar(6) NOT NULL,
  `ID_Gudang` varchar(5) NOT NULL,
  `Stok_di_Gudang` int(11) DEFAULT NULL,
  PRIMARY KEY (`Kode_Produk`,`ID_Gudang`),
  KEY `fk_stok_gudang_id_gudang` (`ID_Gudang`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `Stok_Gudang`
--

INSERT INTO `Stok_Gudang` (`Kode_Produk`, `ID_Gudang`, `Stok_di_Gudang`) VALUES
('PR001', 'G01', 15),
('PR001', 'G02', 14),
('PR002', 'G01', 40),
('PR003', 'G01', 30),
('PR004', 'G01', 30),
('PR005', 'G01', 15),
('PR005', 'G02', 7),
('PR006', 'G01', 33),
('PR006', 'G02', 12),
('PR007', 'G01', 23),
('PR008', 'G01', 35),
('PR008', 'G02', 14),
('PR009', 'G01', 9),
('PR009', 'G03', 24),
('PR010', 'G03', 21),
('PR011', 'G03', 27),
('PR012', 'G03', 29),
('PR013', 'G03', 18),
('PR014', 'G03', 25),
('PR015', 'G03', 14),
('PR016', 'G03', 13),
('PR017', 'G01', 27),
('PR018', 'G01', 26),
('PR019', 'G01', 24),
('PR020', 'G01', 32),
('PR021', 'G01', 24),
('PR022', 'G01', 12),
('PR022', 'G02', 15),
('PR023', 'G01', 27),
('PR023', 'G02', 9),
('PR024', 'G01', 26),
('PR025', 'G01', 29),
('PR026', 'G01', 22),
('PR027', 'G01', 34),
('PR028', 'G01', 17),
('PR029', 'G01', 32),
('PR029', 'G02', 13),
('PR030', 'G01', 16),
('PR031', 'G01', 30),
('PR032', 'G01', 18),
('PR032', 'G02', 15),
('PR033', 'G01', 20),
('PR034', 'G01', 33),
('PR035', 'G01', 16),
('PR036', 'G01', 31),
('PR037', 'G01', 25),
('PR038', 'G01', 30),
('PR038', 'G02', 12),
('PR039', 'G01', 28),
('PR040', 'G01', 24),
('PR041', 'G01', 32),
('PR041', 'G02', 6),
('PR042', 'G01', 22),
('PR043', 'G01', 15),
('PR044', 'G01', 37),
('PR044', 'G02', 15),
('PR045', 'G01', 31),
('PR045', 'G02', 15),
('PR046', 'G01', 14),
('PR047', 'G01', 13),
('PR048', 'G01', 36);

-- --------------------------------------------------------

--
-- Table structure for table `Stok_Pajang`
--

DROP TABLE IF EXISTS `Stok_Pajang`;
CREATE TABLE IF NOT EXISTS `Stok_Pajang` (
  `Kode_Produk` varchar(6) NOT NULL,
  `ID_Lokasi_Pajang` varchar(5) NOT NULL,
  `Stok_di_Pajang` int(11) DEFAULT NULL,
  PRIMARY KEY (`Kode_Produk`,`ID_Lokasi_Pajang`),
  KEY `fk_stok_pajang_id_lokasi_pajang` (`ID_Lokasi_Pajang`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `Stok_Pajang`
--

INSERT INTO `Stok_Pajang` (`Kode_Produk`, `ID_Lokasi_Pajang`, `Stok_di_Pajang`) VALUES
('PR001', 'LP01', 6),
('PR002', 'LP01', 13),
('PR003', 'LP01', 12),
('PR004', 'LP01', 5),
('PR005', 'LP01', 12),
('PR005', 'LP08', 5),
('PR006', 'LP01', 9),
('PR007', 'LP01', 13),
('PR008', 'LP01', 13),
('PR009', 'LP02', 4),
('PR010', 'LP02', 11),
('PR010', 'LP08', 6),
('PR011', 'LP02', 6),
('PR012', 'LP02', 9),
('PR013', 'LP02', 14),
('PR014', 'LP02', 4),
('PR015', 'LP02', 13),
('PR016', 'LP02', 11),
('PR017', 'LP03', 6),
('PR018', 'LP03', 13),
('PR019', 'LP03', 9),
('PR020', 'LP03', 12),
('PR021', 'LP03', 9),
('PR022', 'LP03', 12),
('PR023', 'LP04', 9),
('PR024', 'LP04', 12),
('PR025', 'LP04', 5),
('PR026', 'LP04', 6),
('PR027', 'LP04', 13),
('PR028', 'LP04', 12),
('PR029', 'LP05', 10),
('PR029', 'LP08', 5),
('PR030', 'LP05', 5),
('PR030', 'LP08', 5),
('PR031', 'LP05', 6),
('PR032', 'LP05', 5),
('PR033', 'LP05', 10),
('PR033', 'LP08', 4),
('PR034', 'LP05', 12),
('PR035', 'LP05', 12),
('PR036', 'LP06', 13),
('PR037', 'LP06', 7),
('PR038', 'LP06', 11),
('PR039', 'LP06', 11),
('PR039', 'LP08', 2),
('PR040', 'LP06', 4),
('PR041', 'LP06', 5),
('PR042', 'LP06', 12),
('PR043', 'LP07', 12),
('PR044', 'LP07', 13),
('PR045', 'LP07', 8),
('PR046', 'LP07', 5),
('PR046', 'LP08', 3),
('PR047', 'LP07', 5),
('PR048', 'LP07', 12);

-- --------------------------------------------------------

--
-- Table structure for table `Transaksi`
--

DROP TABLE IF EXISTS `Transaksi`;
CREATE TABLE IF NOT EXISTS `Transaksi` (
  `No_Transaksi` varchar(8) NOT NULL,
  `Tgl_Transaksi` date DEFAULT NULL,
  `Jam` time DEFAULT NULL,
  `ID_Pegawai` varchar(5) DEFAULT NULL,
  `ID_Pelanggan` varchar(5) DEFAULT NULL,
  `ID_Pembayaran` varchar(8) DEFAULT NULL,
  `Total_Belanja` decimal(14,2) DEFAULT NULL,
  `Diskon_Persen` decimal(5,2) DEFAULT NULL,
  `Diskon_Rp` decimal(14,2) DEFAULT NULL,
  `Total_Bayar` decimal(14,2) DEFAULT NULL,
  PRIMARY KEY (`No_Transaksi`),
  UNIQUE KEY `uq_transaksi_pembayaran` (`ID_Pembayaran`),
  KEY `fk_transaksi_id_pegawai` (`ID_Pegawai`),
  KEY `fk_transaksi_id_pelanggan` (`ID_Pelanggan`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `Transaksi`
--

INSERT INTO `Transaksi` (`No_Transaksi`, `Tgl_Transaksi`, `Jam`, `ID_Pegawai`, `ID_Pelanggan`, `ID_Pembayaran`, `Total_Belanja`, `Diskon_Persen`, `Diskon_Rp`, `Total_Bayar`) VALUES
('T2F295', '2026-12-23', '12:29:47', 'P01', NULL, 'PBF244', 120500.00, 0.00, 0.00, 120500.00),
('T6B316', '2026-12-23', '12:30:18', 'P01', NULL, 'P4B2B2', 128500.00, 0.00, 0.00, 128500.00),
('T9CA52', '2026-12-23', '13:10:36', 'P01', NULL, 'PFB383', 48000.00, 0.00, 0.00, 48000.00),
('TRX001', '2026-11-16', '09:07:00', 'P04', 'C00', 'PAY001', 429500.00, 0.00, 0.00, 429500.00),
('TRX002', '2026-11-18', '11:40:00', 'P04', 'C14', 'PAY002', 386500.00, 5.00, 19300.00, 367200.00),
('TRX003', '2026-11-18', '17:55:00', 'P02', 'C12', 'PAY003', 251000.00, 5.00, 12600.00, 238400.00),
('TRX004', '2026-11-18', '19:33:00', 'P06', 'C00', 'PAY004', 183000.00, 0.00, 0.00, 183000.00),
('TRX005', '2026-11-19', '08:58:00', 'P01', 'C18', 'PAY005', 251000.00, 5.00, 12600.00, 238400.00),
('TRX006', '2026-11-19', '14:52:00', 'P01', 'C20', 'PAY006', 237000.00, 5.00, 11800.00, 225200.00),
('TRX007', '2026-11-19', '16:27:00', 'P02', 'C13', 'PAY007', 301500.00, 5.00, 15100.00, 286400.00),
('TRX008', '2026-11-19', '16:31:00', 'P06', 'C08', 'PAY008', 238000.00, 5.00, 11900.00, 226100.00),
('TRX009', '2026-11-19', '19:30:00', 'P06', 'C00', 'PAY009', 301000.00, 0.00, 0.00, 301000.00),
('TRX010', '2026-11-20', '10:11:00', 'P04', 'C10', 'PAY010', 68000.00, 0.00, 0.00, 68000.00),
('TRX011', '2026-11-20', '15:58:00', 'P06', 'C17', 'PAY011', 240000.00, 5.00, 12000.00, 228000.00),
('TRX012', '2026-11-21', '19:16:00', 'P02', 'C05', 'PAY012', 176500.00, 5.00, 8800.00, 167700.00),
('TRX013', '2026-11-22', '08:23:00', 'P04', 'C00', 'PAY013', 302500.00, 0.00, 0.00, 302500.00),
('TRX014', '2026-11-22', '08:23:00', 'P04', 'C00', 'PAY014', 148500.00, 0.00, 0.00, 148500.00),
('TRX015', '2026-11-22', '10:30:00', 'P01', 'C13', 'PAY015', 260500.00, 5.00, 13000.00, 247500.00),
('TRX016', '2026-11-22', '15:19:00', 'P02', 'C19', 'PAY016', 245500.00, 5.00, 12300.00, 233200.00),
('TRX017', '2026-11-22', '16:11:00', 'P02', 'C15', 'PAY017', 135500.00, 0.00, 0.00, 135500.00),
('TRX018', '2026-11-22', '17:06:00', 'P06', 'C08', 'PAY018', 399000.00, 5.00, 20000.00, 379000.00),
('TRX019', '2026-11-22', '18:38:00', 'P06', 'C13', 'PAY019', 167000.00, 5.00, 8400.00, 158600.00),
('TRX020', '2026-11-23', '13:20:00', 'P01', 'C18', 'PAY020', 35500.00, 0.00, 0.00, 35500.00),
('TRX021', '2026-11-23', '17:02:00', 'P02', 'C02', 'PAY021', 125000.00, 0.00, 0.00, 125000.00),
('TRX022', '2026-11-23', '19:27:00', 'P06', 'C12', 'PAY022', 441500.00, 5.00, 22100.00, 419400.00),
('TRX023', '2026-11-23', '20:17:00', 'P02', 'C14', 'PAY023', 187000.00, 5.00, 9400.00, 177600.00),
('TRX024', '2026-11-24', '12:10:00', 'P04', 'C15', 'PAY024', 112500.00, 0.00, 0.00, 112500.00),
('TRX025', '2026-11-24', '12:48:00', 'P01', 'C17', 'PAY025', 120000.00, 0.00, 0.00, 120000.00),
('TRX026', '2026-11-24', '14:26:00', 'P01', 'C08', 'PAY026', 164000.00, 5.00, 8200.00, 155800.00),
('TRX027', '2026-11-24', '18:11:00', 'P02', 'C16', 'PAY027', 339000.00, 5.00, 17000.00, 322000.00),
('TRX028', '2026-11-24', '18:46:00', 'P06', 'C01', 'PAY028', 184000.00, 5.00, 9200.00, 174800.00),
('TRX029', '2026-11-25', '10:07:00', 'P01', 'C00', 'PAY029', 468500.00, 0.00, 0.00, 468500.00),
('TRX030', '2026-11-25', '11:40:00', 'P01', 'C07', 'PAY030', 207000.00, 5.00, 10400.00, 196600.00),
('TRX031', '2026-11-26', '08:01:00', 'P04', 'C00', 'PAY031', 203000.00, 0.00, 0.00, 203000.00),
('TRX032', '2026-11-29', '11:40:00', 'P01', 'C18', 'PAY032', 20500.00, 0.00, 0.00, 20500.00),
('TRX033', '2026-11-29', '20:29:00', 'P02', 'C00', 'PAY033', 64500.00, 0.00, 0.00, 64500.00),
('TRX034', '2026-11-30', '13:31:00', 'P01', 'C12', 'PAY034', 149000.00, 0.00, 0.00, 149000.00),
('TRX035', '2026-12-01', '15:03:00', 'P06', 'C00', 'PAY035', 222500.00, 0.00, 0.00, 222500.00),
('TRX036', '2026-12-02', '11:47:00', 'P04', 'C00', 'PAY036', 241000.00, 0.00, 0.00, 241000.00),
('TRX037', '2026-12-02', '15:22:00', 'P02', 'C00', 'PAY037', 245500.00, 0.00, 0.00, 245500.00),
('TRX038', '2026-12-03', '18:14:00', 'P06', 'C18', 'PAY038', 266500.00, 5.00, 13300.00, 253200.00),
('TRX039', '2026-12-04', '13:31:00', 'P04', 'C00', 'PAY039', 302500.00, 0.00, 0.00, 302500.00),
('TRX040', '2026-12-05', '16:55:00', 'P06', 'C05', 'PAY040', 138000.00, 0.00, 0.00, 138000.00),
('TRX041', '2026-12-05', '17:48:00', 'P06', 'C02', 'PAY041', 104000.00, 0.00, 0.00, 104000.00),
('TRX042', '2026-12-05', '19:25:00', 'P02', 'C12', 'PAY042', 190000.00, 5.00, 9500.00, 180500.00),
('TRX043', '2026-12-05', '19:44:00', 'P02', 'C16', 'PAY043', 249500.00, 5.00, 12500.00, 237000.00),
('TRX044', '2026-12-06', '14:25:00', 'P01', 'C13', 'PAY044', 303000.00, 5.00, 15200.00, 287800.00),
('TRX045', '2026-12-06', '18:38:00', 'P06', 'C14', 'PAY045', 76000.00, 0.00, 0.00, 76000.00),
('TRX046', '2026-12-07', '12:40:00', 'P01', 'C02', 'PAY046', 44000.00, 0.00, 0.00, 44000.00),
('TRX047', '2026-12-08', '20:54:00', 'P06', 'C10', 'PAY047', 140000.00, 0.00, 0.00, 140000.00),
('TRX048', '2026-12-09', '15:07:00', 'P06', 'C00', 'PAY048', 350000.00, 0.00, 0.00, 350000.00),
('TRX049', '2026-12-09', '17:26:00', 'P06', 'C10', 'PAY049', 179500.00, 5.00, 9000.00, 170500.00),
('TRX050', '2026-12-09', '17:50:00', 'P06', 'C00', 'PAY050', 131500.00, 0.00, 0.00, 131500.00),
('TRX051', '2026-12-10', '12:20:00', 'P04', 'C04', 'PAY051', 55000.00, 0.00, 0.00, 55000.00),
('TRX052', '2026-12-12', '09:33:00', 'P04', 'C01', 'PAY052', 96000.00, 0.00, 0.00, 96000.00),
('TRX053', '2026-12-13', '12:34:00', 'P01', 'C00', 'PAY053', 249000.00, 0.00, 0.00, 249000.00),
('TRX054', '2026-12-13', '13:17:00', 'P04', 'C13', 'PAY054', 295500.00, 5.00, 14800.00, 280700.00),
('TRX055', '2026-12-13', '16:06:00', 'P02', 'C00', 'PAY055', 169000.00, 0.00, 0.00, 169000.00),
('TRX056', '2026-12-14', '13:05:00', 'P01', 'C01', 'PAY056', 302500.00, 5.00, 15100.00, 287400.00),
('TRX057', '2026-12-14', '15:48:00', 'P06', 'C14', 'PAY057', 76000.00, 0.00, 0.00, 76000.00),
('TRX058', '2026-12-15', '11:56:00', 'P01', 'C11', 'PAY058', 439500.00, 5.00, 22000.00, 417500.00),
('TRX059', '2026-12-15', '13:29:00', 'P01', 'C00', 'PAY059', 320000.00, 0.00, 0.00, 320000.00),
('TRX060', '2026-12-15', '18:05:00', 'P02', 'C13', 'PAY060', 107500.00, 0.00, 0.00, 107500.00);

-- --------------------------------------------------------

--
-- Stand-in structure for view `v_analisis_keuntungan`
-- (See below for the actual view)
--
DROP VIEW IF EXISTS `v_analisis_keuntungan`;
CREATE TABLE IF NOT EXISTS `v_analisis_keuntungan` (
`No_Transaksi` varchar(8)
,`Tgl_Transaksi` date
,`Nilai_Penjualan` decimal(44,2)
,`Estimasi_HPP` decimal(44,2)
,`Laba_Kotor` decimal(45,2)
);

-- --------------------------------------------------------

--
-- Stand-in structure for view `v_analisis_pelanggan`
-- (See below for the actual view)
--
DROP VIEW IF EXISTS `v_analisis_pelanggan`;
CREATE TABLE IF NOT EXISTS `v_analisis_pelanggan` (
`ID_Pelanggan` varchar(5)
,`Nama_Pelanggan` varchar(100)
,`Frekuensi_Belanja` bigint(21)
,`Total_Belanja` decimal(36,2)
,`Transaksi_Terakhir` date
);

-- --------------------------------------------------------

--
-- Stand-in structure for view `v_bukti_transaksi`
-- (See below for the actual view)
--
DROP VIEW IF EXISTS `v_bukti_transaksi`;
CREATE TABLE IF NOT EXISTS `v_bukti_transaksi` (
`No_Transaksi` varchar(8)
,`Tgl_Transaksi` date
,`Jam` time
,`Nama_Pegawai` varchar(100)
,`Nama_Pelanggan` varchar(100)
,`Kode_Produk` varchar(6)
,`Nama_Produk` varchar(120)
,`Qty` int(11)
,`Harga_Satuan` decimal(12,2)
,`Subtotal_Item` decimal(14,2)
,`Total_Belanja` decimal(14,2)
,`Diskon_Rp` decimal(14,2)
,`Total_Bayar` decimal(14,2)
,`Metode_Pembayaran` varchar(30)
,`Jumlah_Diterima` decimal(14,2)
,`Uang_Kembalian` decimal(14,2)
,`Status_Pembayaran` varchar(30)
);

-- --------------------------------------------------------

--
-- Stand-in structure for view `v_katalog_produk`
-- (See below for the actual view)
--
DROP VIEW IF EXISTS `v_katalog_produk`;
CREATE TABLE IF NOT EXISTS `v_katalog_produk` (
`Kode_Produk` varchar(6)
,`Nama_Produk` varchar(120)
,`Nama_Kategori` varchar(80)
,`Merek` varchar(60)
,`Varian` varchar(80)
,`Ukuran` varchar(30)
,`Harga_Beli` decimal(12,2)
,`Harga_Jual` decimal(12,2)
,`Tgl_Kedaluwarsa` date
,`Stok_Gudang` decimal(32,0)
,`Stok_Pajang` decimal(32,0)
,`Total_Stok` decimal(33,0)
);

-- --------------------------------------------------------

--
-- Stand-in structure for view `v_kinerja_kasir`
-- (See below for the actual view)
--
DROP VIEW IF EXISTS `v_kinerja_kasir`;
CREATE TABLE IF NOT EXISTS `v_kinerja_kasir` (
`ID_Pegawai` varchar(5)
,`Nama_Pegawai` varchar(100)
,`Jumlah_Transaksi` bigint(21)
,`Total_Penjualan` decimal(36,2)
,`Peringkat` bigint(21)
);

-- --------------------------------------------------------

--
-- Stand-in structure for view `v_kinerja_pemasok`
-- (See below for the actual view)
--
DROP VIEW IF EXISTS `v_kinerja_pemasok`;
CREATE TABLE IF NOT EXISTS `v_kinerja_pemasok` (
`ID_Pemasok` varchar(5)
,`Nama_Pemasok` varchar(120)
,`Frekuensi_Pembelian` bigint(21)
,`Nilai_Pengadaan` decimal(36,2)
,`Pembelian_Terakhir` date
);

-- --------------------------------------------------------

--
-- Stand-in structure for view `v_laporan_pembelian`
-- (See below for the actual view)
--
DROP VIEW IF EXISTS `v_laporan_pembelian`;
CREATE TABLE IF NOT EXISTS `v_laporan_pembelian` (
`No_Pembelian` varchar(8)
,`Tgl_Pembelian` date
,`Tgl_Diterima` date
,`Status_Penerimaan` varchar(30)
,`Nama_Pemasok` varchar(120)
,`Nama_Pegawai` varchar(100)
,`Total_Pembelian` decimal(14,2)
,`Jenis_Produk` bigint(21)
,`Total_Unit` decimal(32,0)
);

-- --------------------------------------------------------

--
-- Stand-in structure for view `v_laporan_penjualan_harian`
-- (See below for the actual view)
--
DROP VIEW IF EXISTS `v_laporan_penjualan_harian`;
CREATE TABLE IF NOT EXISTS `v_laporan_penjualan_harian` (
`Tgl_Transaksi` date
,`Jumlah_Transaksi` bigint(21)
,`Omzet` decimal(36,2)
,`Rata_Rata_Transaksi` decimal(18,6)
);

-- --------------------------------------------------------

--
-- Stand-in structure for view `v_lokasi_persediaan`
-- (See below for the actual view)
--
DROP VIEW IF EXISTS `v_lokasi_persediaan`;
CREATE TABLE IF NOT EXISTS `v_lokasi_persediaan` (
`Kode_Produk` varchar(6)
,`Nama_Produk` varchar(120)
,`Jenis_Lokasi` varchar(6)
,`ID_Lokasi` varchar(5)
,`Nama_Lokasi` varchar(80)
,`Jumlah_Stok` int(11)
);

-- --------------------------------------------------------

--
-- Stand-in structure for view `v_monitor_kedaluwarsa`
-- (See below for the actual view)
--
DROP VIEW IF EXISTS `v_monitor_kedaluwarsa`;
CREATE TABLE IF NOT EXISTS `v_monitor_kedaluwarsa` (
`Kode_Produk` varchar(6)
,`Nama_Produk` varchar(120)
,`Tgl_Kedaluwarsa` date
,`Sisa_Hari` int(8)
,`Status_Kedaluwarsa` varchar(18)
);

-- --------------------------------------------------------

--
-- Stand-in structure for view `v_pengguna_hak_akses`
-- (See below for the actual view)
--
DROP VIEW IF EXISTS `v_pengguna_hak_akses`;
CREATE TABLE IF NOT EXISTS `v_pengguna_hak_akses` (
`Jenis_Pengguna` varchar(7)
,`ID_Pengguna` varchar(5)
,`Nama` varchar(100)
,`Peran` varchar(50)
,`Hak_Akses` varchar(100)
);

-- --------------------------------------------------------

--
-- Stand-in structure for view `v_peringatan_stok`
-- (See below for the actual view)
--
DROP VIEW IF EXISTS `v_peringatan_stok`;
CREATE TABLE IF NOT EXISTS `v_peringatan_stok` (
`Kode_Produk` varchar(6)
,`Nama_Produk` varchar(120)
,`Total_Stok` decimal(33,0)
,`Status_Stok` varchar(6)
);

-- --------------------------------------------------------

--
-- Stand-in structure for view `v_produk_terlaris`
-- (See below for the actual view)
--
DROP VIEW IF EXISTS `v_produk_terlaris`;
CREATE TABLE IF NOT EXISTS `v_produk_terlaris` (
`Kode_Produk` varchar(6)
,`Nama_Produk` varchar(120)
,`Total_Terjual` decimal(32,0)
,`Nilai_Penjualan` decimal(36,2)
,`Peringkat` bigint(21)
);

-- --------------------------------------------------------

--
-- Stand-in structure for view `v_ringkasan_pos`
-- (See below for the actual view)
--
DROP VIEW IF EXISTS `v_ringkasan_pos`;
CREATE TABLE IF NOT EXISTS `v_ringkasan_pos` (
`No_Transaksi` varchar(8)
,`Tgl_Transaksi` date
,`Jam` time
,`Nama_Pegawai` varchar(100)
,`Nama_Pelanggan` varchar(100)
,`Total_Belanja` decimal(14,2)
,`Diskon_Rp` decimal(14,2)
,`Total_Bayar` decimal(14,2)
,`Metode_Pembayaran` varchar(30)
,`Status_Pembayaran` varchar(30)
);

-- --------------------------------------------------------

--
-- Stand-in structure for view `v_riwayat_transaksi`
-- (See below for the actual view)
--
DROP VIEW IF EXISTS `v_riwayat_transaksi`;
CREATE TABLE IF NOT EXISTS `v_riwayat_transaksi` (
`No_Transaksi` varchar(8)
,`Tgl_Transaksi` date
,`Jam` time
,`Nama_Pegawai` varchar(100)
,`Nama_Pelanggan` varchar(100)
,`Total_Belanja` decimal(14,2)
,`Diskon_Rp` decimal(14,2)
,`Total_Bayar` decimal(14,2)
,`Metode_Pembayaran` varchar(30)
,`Status_Pembayaran` varchar(30)
);

-- --------------------------------------------------------

--
-- Structure for view `v_analisis_keuntungan`
--
DROP TABLE IF EXISTS `v_analisis_keuntungan`;

DROP VIEW IF EXISTS `v_analisis_keuntungan`;
CREATE OR REPLACE ALGORITHM=UNDEFINED DEFINER=`root`@`localhost` SQL SECURITY DEFINER VIEW `freeziemart`.`v_analisis_keuntungan`  AS SELECT `t`.`No_Transaksi` AS `No_Transaksi`, `t`.`Tgl_Transaksi` AS `Tgl_Transaksi`, sum(`dt`.`Qty` * `dt`.`Harga_Satuan`) AS `Nilai_Penjualan`, sum(`dt`.`Qty` * `p`.`Harga_Beli`) AS `Estimasi_HPP`, sum(`dt`.`Qty` * (`dt`.`Harga_Satuan` - `p`.`Harga_Beli`)) AS `Laba_Kotor` FROM ((`freeziemart`.`transaksi` `t` join `freeziemart`.`detail_transaksi` `dt` on(`dt`.`No_Transaksi` = `t`.`No_Transaksi`)) join `freeziemart`.`produk` `p` on(`p`.`Kode_Produk` = `dt`.`Kode_Produk`)) GROUP BY `t`.`No_Transaksi`, `t`.`Tgl_Transaksi` ;

-- --------------------------------------------------------

--
-- Structure for view `v_analisis_pelanggan`
--
DROP TABLE IF EXISTS `v_analisis_pelanggan`;

DROP VIEW IF EXISTS `v_analisis_pelanggan`;
CREATE OR REPLACE ALGORITHM=UNDEFINED DEFINER=`root`@`localhost` SQL SECURITY DEFINER VIEW `freeziemart`.`v_analisis_pelanggan`  AS SELECT `pl`.`ID_Pelanggan` AS `ID_Pelanggan`, `pl`.`Nama_Pelanggan` AS `Nama_Pelanggan`, count(`t`.`No_Transaksi`) AS `Frekuensi_Belanja`, coalesce(sum(`t`.`Total_Bayar`),0) AS `Total_Belanja`, max(`t`.`Tgl_Transaksi`) AS `Transaksi_Terakhir` FROM (`freeziemart`.`pelanggan` `pl` left join `freeziemart`.`transaksi` `t` on(`t`.`ID_Pelanggan` = `pl`.`ID_Pelanggan`)) GROUP BY `pl`.`ID_Pelanggan`, `pl`.`Nama_Pelanggan` ;

-- --------------------------------------------------------

--
-- Structure for view `v_bukti_transaksi`
--
DROP TABLE IF EXISTS `v_bukti_transaksi`;

DROP VIEW IF EXISTS `v_bukti_transaksi`;
CREATE OR REPLACE ALGORITHM=UNDEFINED DEFINER=`root`@`localhost` SQL SECURITY DEFINER VIEW `freeziemart`.`v_bukti_transaksi`  AS SELECT `t`.`No_Transaksi` AS `No_Transaksi`, `t`.`Tgl_Transaksi` AS `Tgl_Transaksi`, `t`.`Jam` AS `Jam`, `pg`.`Nama_Pegawai` AS `Nama_Pegawai`, `pl`.`Nama_Pelanggan` AS `Nama_Pelanggan`, `p`.`Kode_Produk` AS `Kode_Produk`, `p`.`Nama_Produk` AS `Nama_Produk`, `dt`.`Qty` AS `Qty`, `dt`.`Harga_Satuan` AS `Harga_Satuan`, `dt`.`Subtotal_Item` AS `Subtotal_Item`, `t`.`Total_Belanja` AS `Total_Belanja`, `t`.`Diskon_Rp` AS `Diskon_Rp`, `t`.`Total_Bayar` AS `Total_Bayar`, `py`.`Metode_Pembayaran` AS `Metode_Pembayaran`, `py`.`Jumlah_Diterima` AS `Jumlah_Diterima`, `py`.`Uang_Kembalian` AS `Uang_Kembalian`, `py`.`Status_Pembayaran` AS `Status_Pembayaran` FROM (((((`freeziemart`.`transaksi` `t` join `freeziemart`.`detail_transaksi` `dt` on(`dt`.`No_Transaksi` = `t`.`No_Transaksi`)) join `freeziemart`.`produk` `p` on(`p`.`Kode_Produk` = `dt`.`Kode_Produk`)) left join `freeziemart`.`pegawai` `pg` on(`pg`.`ID_Pegawai` = `t`.`ID_Pegawai`)) left join `freeziemart`.`pelanggan` `pl` on(`pl`.`ID_Pelanggan` = `t`.`ID_Pelanggan`)) left join `freeziemart`.`pembayaran` `py` on(`py`.`ID_Pembayaran` = `t`.`ID_Pembayaran`)) ;

-- --------------------------------------------------------

--
-- Structure for view `v_katalog_produk`
--
DROP TABLE IF EXISTS `v_katalog_produk`;

DROP VIEW IF EXISTS `v_katalog_produk`;
CREATE OR REPLACE ALGORITHM=UNDEFINED DEFINER=`root`@`localhost` SQL SECURITY DEFINER VIEW `freeziemart`.`v_katalog_produk`  AS SELECT `p`.`Kode_Produk` AS `Kode_Produk`, `p`.`Nama_Produk` AS `Nama_Produk`, `k`.`Nama_Kategori` AS `Nama_Kategori`, `p`.`Merek` AS `Merek`, `p`.`Varian` AS `Varian`, `p`.`Ukuran` AS `Ukuran`, `p`.`Harga_Beli` AS `Harga_Beli`, `p`.`Harga_Jual` AS `Harga_Jual`, `p`.`Tgl_Kedaluwarsa` AS `Tgl_Kedaluwarsa`, coalesce(`g`.`Total_Gudang`,0) AS `Stok_Gudang`, coalesce(`l`.`Total_Pajang`,0) AS `Stok_Pajang`, coalesce(`g`.`Total_Gudang`,0) + coalesce(`l`.`Total_Pajang`,0) AS `Total_Stok` FROM (((`freeziemart`.`produk` `p` left join `freeziemart`.`kategori_produk` `k` on(`k`.`ID_Kategori` = `p`.`ID_Kategori`)) left join (select `freeziemart`.`stok_gudang`.`Kode_Produk` AS `Kode_Produk`,sum(`freeziemart`.`stok_gudang`.`Stok_di_Gudang`) AS `Total_Gudang` from `freeziemart`.`stok_gudang` group by `freeziemart`.`stok_gudang`.`Kode_Produk`) `g` on(`g`.`Kode_Produk` = `p`.`Kode_Produk`)) left join (select `freeziemart`.`stok_pajang`.`Kode_Produk` AS `Kode_Produk`,sum(`freeziemart`.`stok_pajang`.`Stok_di_Pajang`) AS `Total_Pajang` from `freeziemart`.`stok_pajang` group by `freeziemart`.`stok_pajang`.`Kode_Produk`) `l` on(`l`.`Kode_Produk` = `p`.`Kode_Produk`)) ;

-- --------------------------------------------------------

--
-- Structure for view `v_kinerja_kasir`
--
DROP TABLE IF EXISTS `v_kinerja_kasir`;

DROP VIEW IF EXISTS `v_kinerja_kasir`;
CREATE OR REPLACE ALGORITHM=UNDEFINED DEFINER=`root`@`localhost` SQL SECURITY DEFINER VIEW `freeziemart`.`v_kinerja_kasir`  AS SELECT `pg`.`ID_Pegawai` AS `ID_Pegawai`, `pg`.`Nama_Pegawai` AS `Nama_Pegawai`, count(`t`.`No_Transaksi`) AS `Jumlah_Transaksi`, coalesce(sum(`t`.`Total_Bayar`),0) AS `Total_Penjualan`, dense_rank() over ( order by coalesce(sum(`t`.`Total_Bayar`),0) desc) AS `Peringkat` FROM (`freeziemart`.`pegawai` `pg` left join `freeziemart`.`transaksi` `t` on(`t`.`ID_Pegawai` = `pg`.`ID_Pegawai`)) GROUP BY `pg`.`ID_Pegawai`, `pg`.`Nama_Pegawai` ;

-- --------------------------------------------------------

--
-- Structure for view `v_kinerja_pemasok`
--
DROP TABLE IF EXISTS `v_kinerja_pemasok`;

DROP VIEW IF EXISTS `v_kinerja_pemasok`;
CREATE OR REPLACE ALGORITHM=UNDEFINED DEFINER=`root`@`localhost` SQL SECURITY DEFINER VIEW `freeziemart`.`v_kinerja_pemasok`  AS SELECT `s`.`ID_Pemasok` AS `ID_Pemasok`, `s`.`Nama_Pemasok` AS `Nama_Pemasok`, count(`b`.`No_Pembelian`) AS `Frekuensi_Pembelian`, coalesce(sum(`b`.`Total_Pembelian`),0) AS `Nilai_Pengadaan`, max(`b`.`Tgl_Pembelian`) AS `Pembelian_Terakhir` FROM (`freeziemart`.`pemasok` `s` left join `freeziemart`.`pembelian` `b` on(`b`.`ID_Pemasok` = `s`.`ID_Pemasok`)) GROUP BY `s`.`ID_Pemasok`, `s`.`Nama_Pemasok` ;

-- --------------------------------------------------------

--
-- Structure for view `v_laporan_pembelian`
--
DROP TABLE IF EXISTS `v_laporan_pembelian`;

DROP VIEW IF EXISTS `v_laporan_pembelian`;
CREATE OR REPLACE ALGORITHM=UNDEFINED DEFINER=`root`@`localhost` SQL SECURITY DEFINER VIEW `freeziemart`.`v_laporan_pembelian`  AS SELECT `b`.`No_Pembelian` AS `No_Pembelian`, `b`.`Tgl_Pembelian` AS `Tgl_Pembelian`, `b`.`Tgl_Diterima` AS `Tgl_Diterima`, `b`.`Status_Penerimaan` AS `Status_Penerimaan`, `s`.`Nama_Pemasok` AS `Nama_Pemasok`, `pg`.`Nama_Pegawai` AS `Nama_Pegawai`, `b`.`Total_Pembelian` AS `Total_Pembelian`, count(`d`.`Kode_Produk`) AS `Jenis_Produk`, sum(`d`.`Qty_Beli`) AS `Total_Unit` FROM (((`freeziemart`.`pembelian` `b` join `freeziemart`.`pemasok` `s` on(`s`.`ID_Pemasok` = `b`.`ID_Pemasok`)) left join `freeziemart`.`pegawai` `pg` on(`pg`.`ID_Pegawai` = `b`.`ID_Pegawai_Pencatat`)) left join `freeziemart`.`detail_pembelian` `d` on(`d`.`No_Pembelian` = `b`.`No_Pembelian`)) GROUP BY `b`.`No_Pembelian`, `b`.`Tgl_Pembelian`, `b`.`Tgl_Diterima`, `b`.`Status_Penerimaan`, `s`.`Nama_Pemasok`, `pg`.`Nama_Pegawai`, `b`.`Total_Pembelian` ;

-- --------------------------------------------------------

--
-- Structure for view `v_laporan_penjualan_harian`
--
DROP TABLE IF EXISTS `v_laporan_penjualan_harian`;

DROP VIEW IF EXISTS `v_laporan_penjualan_harian`;
CREATE OR REPLACE ALGORITHM=UNDEFINED DEFINER=`root`@`localhost` SQL SECURITY DEFINER VIEW `freeziemart`.`v_laporan_penjualan_harian`  AS SELECT `freeziemart`.`transaksi`.`Tgl_Transaksi` AS `Tgl_Transaksi`, count(0) AS `Jumlah_Transaksi`, sum(`freeziemart`.`transaksi`.`Total_Bayar`) AS `Omzet`, avg(`freeziemart`.`transaksi`.`Total_Bayar`) AS `Rata_Rata_Transaksi` FROM `freeziemart`.`transaksi` GROUP BY `freeziemart`.`transaksi`.`Tgl_Transaksi` ;

-- --------------------------------------------------------

--
-- Structure for view `v_lokasi_persediaan`
--
DROP TABLE IF EXISTS `v_lokasi_persediaan`;

DROP VIEW IF EXISTS `v_lokasi_persediaan`;
CREATE OR REPLACE ALGORITHM=UNDEFINED DEFINER=`root`@`localhost` SQL SECURITY DEFINER VIEW `freeziemart`.`v_lokasi_persediaan`  AS SELECT `p`.`Kode_Produk` AS `Kode_Produk`, `p`.`Nama_Produk` AS `Nama_Produk`, 'GUDANG' AS `Jenis_Lokasi`, `g`.`ID_Gudang` AS `ID_Lokasi`, `g`.`Nama_Gudang` AS `Nama_Lokasi`, `sg`.`Stok_di_Gudang` AS `Jumlah_Stok` FROM ((`freeziemart`.`stok_gudang` `sg` join `freeziemart`.`produk` `p` on(`p`.`Kode_Produk` = `sg`.`Kode_Produk`)) join `freeziemart`.`gudang` `g` on(`g`.`ID_Gudang` = `sg`.`ID_Gudang`))union all select `p`.`Kode_Produk` AS `Kode_Produk`,`p`.`Nama_Produk` AS `Nama_Produk`,'PAJANG' AS `PAJANG`,`lp`.`ID_Lokasi_Pajang` AS `ID_Lokasi_Pajang`,`lp`.`Nama_Lokasi_Pajang` AS `Nama_Lokasi_Pajang`,`sp`.`Stok_di_Pajang` AS `Stok_di_Pajang` from ((`freeziemart`.`stok_pajang` `sp` join `freeziemart`.`produk` `p` on(`p`.`Kode_Produk` = `sp`.`Kode_Produk`)) join `freeziemart`.`lokasi_pajang` `lp` on(`lp`.`ID_Lokasi_Pajang` = `sp`.`ID_Lokasi_Pajang`))  ;

-- --------------------------------------------------------

--
-- Structure for view `v_monitor_kedaluwarsa`
--
DROP TABLE IF EXISTS `v_monitor_kedaluwarsa`;

DROP VIEW IF EXISTS `v_monitor_kedaluwarsa`;
CREATE OR REPLACE ALGORITHM=UNDEFINED DEFINER=`root`@`localhost` SQL SECURITY DEFINER VIEW `freeziemart`.`v_monitor_kedaluwarsa`  AS SELECT `freeziemart`.`produk`.`Kode_Produk` AS `Kode_Produk`, `freeziemart`.`produk`.`Nama_Produk` AS `Nama_Produk`, `freeziemart`.`produk`.`Tgl_Kedaluwarsa` AS `Tgl_Kedaluwarsa`, to_days(`freeziemart`.`produk`.`Tgl_Kedaluwarsa`) - to_days(curdate()) AS `Sisa_Hari`, CASE WHEN `freeziemart`.`produk`.`Tgl_Kedaluwarsa` < curdate() THEN 'KEDALUWARSA' WHEN `freeziemart`.`produk`.`Tgl_Kedaluwarsa` <= curdate() + interval 30 day THEN 'SEGERA KEDALUWARSA' ELSE 'AMAN' END AS `Status_Kedaluwarsa` FROM `freeziemart`.`produk` WHERE `freeziemart`.`produk`.`Tgl_Kedaluwarsa` is not null ;

-- --------------------------------------------------------

--
-- Structure for view `v_pengguna_hak_akses`
--
DROP TABLE IF EXISTS `v_pengguna_hak_akses`;

DROP VIEW IF EXISTS `v_pengguna_hak_akses`;
CREATE OR REPLACE ALGORITHM=UNDEFINED DEFINER=`root`@`localhost` SQL SECURITY DEFINER VIEW `freeziemart`.`v_pengguna_hak_akses`  AS SELECT 'ADMIN' AS `Jenis_Pengguna`, `freeziemart`.`admin`.`ID_Admin` AS `ID_Pengguna`, `freeziemart`.`admin`.`Nama_Admin` AS `Nama`, `freeziemart`.`admin`.`Role_Admin` AS `Peran`, 'ADMIN' AS `Hak_Akses` FROM `freeziemart`.`admin`union all select 'PEGAWAI' AS `PEGAWAI`,`p`.`ID_Pegawai` AS `ID_Pegawai`,`p`.`Nama_Pegawai` AS `Nama_Pegawai`,`j`.`Jabatan` AS `Jabatan`,`j`.`Hak_Akses` AS `Hak_Akses` from (`freeziemart`.`pegawai` `p` left join `freeziemart`.`jabatan` `j` on(`j`.`ID_Jabatan` = `p`.`ID_Jabatan`))  ;

-- --------------------------------------------------------

--
-- Structure for view `v_peringatan_stok`
--
DROP TABLE IF EXISTS `v_peringatan_stok`;

DROP VIEW IF EXISTS `v_peringatan_stok`;
CREATE OR REPLACE ALGORITHM=UNDEFINED DEFINER=`root`@`localhost` SQL SECURITY DEFINER VIEW `freeziemart`.`v_peringatan_stok`  AS SELECT `v_katalog_produk`.`Kode_Produk` AS `Kode_Produk`, `v_katalog_produk`.`Nama_Produk` AS `Nama_Produk`, `v_katalog_produk`.`Total_Stok` AS `Total_Stok`, CASE WHEN `v_katalog_produk`.`Total_Stok` = 0 THEN 'HABIS' WHEN `v_katalog_produk`.`Total_Stok` <= 10 THEN 'RENDAH' ELSE 'CUKUP' END AS `Status_Stok` FROM `freeziemart`.`v_katalog_produk` WHERE `v_katalog_produk`.`Total_Stok` <= 10 ;

-- --------------------------------------------------------

--
-- Structure for view `v_produk_terlaris`
--
DROP TABLE IF EXISTS `v_produk_terlaris`;

DROP VIEW IF EXISTS `v_produk_terlaris`;
CREATE OR REPLACE ALGORITHM=UNDEFINED DEFINER=`root`@`localhost` SQL SECURITY DEFINER VIEW `freeziemart`.`v_produk_terlaris`  AS SELECT `p`.`Kode_Produk` AS `Kode_Produk`, `p`.`Nama_Produk` AS `Nama_Produk`, sum(`dt`.`Qty`) AS `Total_Terjual`, sum(`dt`.`Subtotal_Item`) AS `Nilai_Penjualan`, dense_rank() over ( order by sum(`dt`.`Qty`) desc) AS `Peringkat` FROM ((`freeziemart`.`detail_transaksi` `dt` join `freeziemart`.`transaksi` `t` on(`t`.`No_Transaksi` = `dt`.`No_Transaksi`)) join `freeziemart`.`produk` `p` on(`p`.`Kode_Produk` = `dt`.`Kode_Produk`)) GROUP BY `p`.`Kode_Produk`, `p`.`Nama_Produk` ;

-- --------------------------------------------------------

--
-- Structure for view `v_ringkasan_pos`
--
DROP TABLE IF EXISTS `v_ringkasan_pos`;

DROP VIEW IF EXISTS `v_ringkasan_pos`;
CREATE OR REPLACE ALGORITHM=UNDEFINED DEFINER=`root`@`localhost` SQL SECURITY DEFINER VIEW `freeziemart`.`v_ringkasan_pos`  AS SELECT `t`.`No_Transaksi` AS `No_Transaksi`, `t`.`Tgl_Transaksi` AS `Tgl_Transaksi`, `t`.`Jam` AS `Jam`, `pg`.`Nama_Pegawai` AS `Nama_Pegawai`, `pl`.`Nama_Pelanggan` AS `Nama_Pelanggan`, `t`.`Total_Belanja` AS `Total_Belanja`, `t`.`Diskon_Rp` AS `Diskon_Rp`, `t`.`Total_Bayar` AS `Total_Bayar`, `py`.`Metode_Pembayaran` AS `Metode_Pembayaran`, `py`.`Status_Pembayaran` AS `Status_Pembayaran` FROM (((`freeziemart`.`transaksi` `t` left join `freeziemart`.`pegawai` `pg` on(`pg`.`ID_Pegawai` = `t`.`ID_Pegawai`)) left join `freeziemart`.`pelanggan` `pl` on(`pl`.`ID_Pelanggan` = `t`.`ID_Pelanggan`)) left join `freeziemart`.`pembayaran` `py` on(`py`.`ID_Pembayaran` = `t`.`ID_Pembayaran`)) ;

-- --------------------------------------------------------

--
-- Structure for view `v_riwayat_transaksi`
--
DROP TABLE IF EXISTS `v_riwayat_transaksi`;

DROP VIEW IF EXISTS `v_riwayat_transaksi`;
CREATE OR REPLACE ALGORITHM=UNDEFINED DEFINER=`root`@`localhost` SQL SECURITY DEFINER VIEW `freeziemart`.`v_riwayat_transaksi`  AS SELECT `v_ringkasan_pos`.`No_Transaksi` AS `No_Transaksi`, `v_ringkasan_pos`.`Tgl_Transaksi` AS `Tgl_Transaksi`, `v_ringkasan_pos`.`Jam` AS `Jam`, `v_ringkasan_pos`.`Nama_Pegawai` AS `Nama_Pegawai`, `v_ringkasan_pos`.`Nama_Pelanggan` AS `Nama_Pelanggan`, `v_ringkasan_pos`.`Total_Belanja` AS `Total_Belanja`, `v_ringkasan_pos`.`Diskon_Rp` AS `Diskon_Rp`, `v_ringkasan_pos`.`Total_Bayar` AS `Total_Bayar`, `v_ringkasan_pos`.`Metode_Pembayaran` AS `Metode_Pembayaran`, `v_ringkasan_pos`.`Status_Pembayaran` AS `Status_Pembayaran` FROM `freeziemart`.`v_ringkasan_pos` ;

--
-- Constraints for dumped tables
--

--
-- Constraints for table `Detail_Pembelian`
--
ALTER TABLE `Detail_Pembelian`
  ADD CONSTRAINT `fk_detail_pembelian_id_gudang_tujuan` FOREIGN KEY (`ID_Gudang_Tujuan`) REFERENCES `Gudang` (`ID_Gudang`),
  ADD CONSTRAINT `fk_detail_pembelian_kode_produk` FOREIGN KEY (`Kode_Produk`) REFERENCES `Produk` (`Kode_Produk`),
  ADD CONSTRAINT `fk_detail_pembelian_no_pembelian` FOREIGN KEY (`No_Pembelian`) REFERENCES `Pembelian` (`No_Pembelian`);

--
-- Constraints for table `Detail_Transaksi`
--
ALTER TABLE `Detail_Transaksi`
  ADD CONSTRAINT `fk_detail_transaksi_kode_produk` FOREIGN KEY (`Kode_Produk`) REFERENCES `Produk` (`Kode_Produk`),
  ADD CONSTRAINT `fk_detail_transaksi_no_transaksi` FOREIGN KEY (`No_Transaksi`) REFERENCES `Transaksi` (`No_Transaksi`);

--
-- Constraints for table `Pegawai`
--
ALTER TABLE `Pegawai`
  ADD CONSTRAINT `fk_pegawai_id_admin` FOREIGN KEY (`ID_Admin`) REFERENCES `Admin` (`ID_Admin`),
  ADD CONSTRAINT `fk_pegawai_id_jabatan` FOREIGN KEY (`ID_Jabatan`) REFERENCES `Jabatan` (`ID_Jabatan`);

--
-- Constraints for table `Pembelian`
--
ALTER TABLE `Pembelian`
  ADD CONSTRAINT `fk_pembelian_id_admin_verifikator` FOREIGN KEY (`ID_Admin_Verifikator`) REFERENCES `Admin` (`ID_Admin`),
  ADD CONSTRAINT `fk_pembelian_id_pegawai_pencatat` FOREIGN KEY (`ID_Pegawai_Pencatat`) REFERENCES `Pegawai` (`ID_Pegawai`),
  ADD CONSTRAINT `fk_pembelian_id_pemasok` FOREIGN KEY (`ID_Pemasok`) REFERENCES `Pemasok` (`ID_Pemasok`);

--
-- Constraints for table `Produk`
--
ALTER TABLE `Produk`
  ADD CONSTRAINT `fk_produk_id_kategori` FOREIGN KEY (`ID_Kategori`) REFERENCES `Kategori_Produk` (`ID_Kategori`);

--
-- Constraints for table `Stok_Gudang`
--
ALTER TABLE `Stok_Gudang`
  ADD CONSTRAINT `fk_stok_gudang_id_gudang` FOREIGN KEY (`ID_Gudang`) REFERENCES `Gudang` (`ID_Gudang`),
  ADD CONSTRAINT `fk_stok_gudang_kode_produk` FOREIGN KEY (`Kode_Produk`) REFERENCES `Produk` (`Kode_Produk`);

--
-- Constraints for table `Stok_Pajang`
--
ALTER TABLE `Stok_Pajang`
  ADD CONSTRAINT `fk_stok_pajang_id_lokasi_pajang` FOREIGN KEY (`ID_Lokasi_Pajang`) REFERENCES `Lokasi_Pajang` (`ID_Lokasi_Pajang`),
  ADD CONSTRAINT `fk_stok_pajang_kode_produk` FOREIGN KEY (`Kode_Produk`) REFERENCES `Produk` (`Kode_Produk`);

--
-- Constraints for table `Transaksi`
--
ALTER TABLE `Transaksi`
  ADD CONSTRAINT `fk_transaksi_id_pegawai` FOREIGN KEY (`ID_Pegawai`) REFERENCES `Pegawai` (`ID_Pegawai`),
  ADD CONSTRAINT `fk_transaksi_id_pelanggan` FOREIGN KEY (`ID_Pelanggan`) REFERENCES `Pelanggan` (`ID_Pelanggan`),
  ADD CONSTRAINT `fk_transaksi_id_pembayaran` FOREIGN KEY (`ID_Pembayaran`) REFERENCES `Pembayaran` (`ID_Pembayaran`);
COMMIT;

/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
