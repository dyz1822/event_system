-- phpMyAdmin SQL Dump
-- version 5.2.1
-- https://www.phpmyadmin.net/
--
-- Host: 127.0.0.1:3306
-- Generation Time: Feb 24, 2026 at 11:27 AM
-- Server version: 9.6.0
-- PHP Version: 8.0.30

SET SQL_MODE = "NO_AUTO_VALUE_ON_ZERO";
START TRANSACTION;
SET time_zone = "+00:00";


/*!40101 SET @OLD_CHARACTER_SET_CLIENT=@@CHARACTER_SET_CLIENT */;
/*!40101 SET @OLD_CHARACTER_SET_RESULTS=@@CHARACTER_SET_RESULTS */;
/*!40101 SET @OLD_COLLATION_CONNECTION=@@COLLATION_CONNECTION */;
/*!40101 SET NAMES utf8mb4 */;

--
-- Database: `event_db`
--

-- --------------------------------------------------------

--
-- Table structure for table `guests`
--

CREATE TABLE `guests` (
  `id` int NOT NULL,
  `name` varchar(100) NOT NULL,
  `division` enum('Internal Audit & HSE','Management Traffic','Maintenance & Planning','Bisnis Support','Information Technology','General Affair','Mitra Kerja') NOT NULL,
  `outfit_theme` varchar(100) DEFAULT NULL,
  `is_winner` tinyint(1) DEFAULT '0',
  `created_at` timestamp NULL DEFAULT CURRENT_TIMESTAMP,
  `shift` enum('Shift 1','Shift 2','Shift 3','Non-Shift') NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `guests`
--

INSERT INTO `guests` (`id`, `name`, `division`, `outfit_theme`, `is_winner`, `created_at`, `shift`) VALUES
(1, 'Siti Sarah Rahmayani', 'Information Technology', 'Adat bali', 0, '2026-02-16 00:41:13', 'Non-Shift'),
(2, 'Azmi Saleh Udin', 'Mitra Kerja', 'Batik', 0, '2026-02-16 00:46:38', 'Non-Shift'),
(3, 'Priska Yanti Pakpahan', 'Bisnis Support', 'Baju Bodo-Sulawesi Selatan', 0, '2026-02-16 00:47:03', 'Non-Shift'),
(4, 'Asep', 'Mitra Kerja', 'betawi', 0, '2026-02-16 00:47:36', 'Shift 1'),
(5, 'Husein Hidayatulloh', 'Mitra Kerja', 'Adat Betawi ', 0, '2026-02-16 00:48:06', 'Shift 1'),
(6, 'Nuralam Khairullah', 'Mitra Kerja', 'betawi', 1, '2026-02-16 00:48:41', 'Shift 1'),
(7, 'Hedi', 'Management Traffic', 'Adat sunda', 0, '2026-02-16 00:49:38', 'Shift 3'),
(8, 'Tegar Firansyah Syarif', 'Mitra Kerja', 'betawi', 1, '2026-02-16 00:49:48', 'Shift 2'),
(9, 'Sadam Husen', 'Mitra Kerja', 'jawa', 1, '2026-02-16 00:49:58', 'Shift 1'),
(10, 'Jauharudin', 'Management Traffic', 'Adat banten', 1, '2026-02-16 00:50:21', 'Shift 2'),
(11, 'Ucix', 'Mitra Kerja', 'Adat Betawi', 1, '2026-02-16 00:52:51', 'Non-Shift'),
(12, 'Mila', 'Mitra Kerja', 'Baju adat Bodo(Bugis) ', 0, '2026-02-16 00:52:55', 'Non-Shift'),
(13, 'Basuni', 'Maintenance & Planning', 'Jawa', 1, '2026-02-16 00:54:16', 'Shift 1'),
(14, 'Jeffry Pranata', 'Maintenance & Planning', 'Jawa', 0, '2026-02-16 00:54:55', 'Non-Shift'),
(15, 'Mochamad Firman', 'Maintenance & Planning', 'Sunda', 0, '2026-02-16 00:55:11', 'Non-Shift'),
(16, 'Usamah', 'Maintenance & Planning', 'Adat Bali', 0, '2026-02-16 00:55:30', 'Non-Shift'),
(17, 'Ziad Syahrial', 'Maintenance & Planning', 'Adat Jawa ', 0, '2026-02-16 00:56:30', 'Non-Shift'),
(18, 'Arif Aprianza', 'Mitra Kerja', 'Adat betawi', 1, '2026-02-16 00:57:38', 'Shift 1'),
(19, 'Kurniawan', 'Mitra Kerja', 'Betawi', 0, '2026-02-16 00:57:56', 'Shift 1'),
(20, 'M Fauzan Safarulloh', 'Mitra Kerja', 'Batikkk', 1, '2026-02-16 00:58:19', 'Non-Shift'),
(21, 'Sandjo Munawarman', 'General Affair', 'Melayu', 0, '2026-02-16 00:59:14', 'Non-Shift'),
(22, 'Jhonny Barkah', 'General Affair', 'Adat Minahasa - Sulawesi Utara', 0, '2026-02-16 01:00:42', 'Non-Shift'),
(23, 'Slamet', 'Maintenance & Planning', 'Jawa', 0, '2026-02-16 01:00:44', 'Non-Shift'),
(24, 'Sigit Purnomo', 'Maintenance & Planning', 'Jawa Tengah', 1, '2026-02-16 01:01:15', 'Non-Shift'),
(25, 'Wakyu', 'Maintenance & Planning', 'Jawa tengah', 0, '2026-02-16 01:01:19', 'Non-Shift'),
(26, 'Tasino', 'Maintenance & Planning', 'Jawa', 0, '2026-02-16 01:01:55', 'Non-Shift'),
(27, 'Nur Iman Afriansah', 'Maintenance & Planning', 'Jawa', 1, '2026-02-16 01:02:26', 'Non-Shift'),
(28, 'Castono', 'Maintenance & Planning', 'Jawa Barat', 0, '2026-02-16 01:02:47', 'Non-Shift'),
(29, 'Mulyono', 'Internal Audit & HSE', 'Jawa', 0, '2026-02-16 01:03:41', 'Non-Shift'),
(30, 'Eko Prasetyo', 'Bisnis Support', 'Jawa Tengah', 0, '2026-02-16 01:04:03', 'Shift 3'),
(31, 'Samsul', 'Bisnis Support', 'serang banten', 0, '2026-02-16 01:04:25', 'Shift 3'),
(32, 'Triyanto', 'Maintenance & Planning', 'Solo-Jawa Tengah', 0, '2026-02-16 01:05:25', 'Non-Shift'),
(33, 'Annisa Dwi Kurniawati', 'Bisnis Support', 'NTT', 0, '2026-02-16 01:06:17', 'Non-Shift'),
(34, 'Rizkyah Amanda', 'Bisnis Support', 'Palembang', 0, '2026-02-16 01:06:21', 'Non-Shift'),
(35, 'Muhammad Rian Anwar', 'Bisnis Support', 'Betawi', 0, '2026-02-16 01:06:45', 'Shift 3'),
(36, 'Indah Malasari', 'Bisnis Support', 'Sumatera Tengah (Riau) ', 0, '2026-02-16 01:07:31', 'Non-Shift'),
(37, 'Rosalinda Nasution', 'Management Traffic', 'Toraja', 0, '2026-02-16 01:07:54', 'Shift 1'),
(38, 'Nurjen', 'Information Technology', 'Adat papua', 1, '2026-02-16 01:08:39', 'Non-Shift'),
(39, 'Retno Yudaningsih Yudaningrum', 'Management Traffic', 'Papua barat', 1, '2026-02-16 01:08:39', 'Non-Shift'),
(40, 'Rika Indriansyah', 'Mitra Kerja', 'Palembang', 0, '2026-02-16 01:08:51', 'Non-Shift'),
(41, 'Agus Dwiyanto', 'Information Technology', 'Adat Baduy', 0, '2026-02-16 01:09:00', 'Non-Shift'),
(42, 'Yudha Kelana', 'Internal Audit & HSE', 'Bali', 0, '2026-02-16 01:09:40', 'Non-Shift'),
(43, 'Atim', 'General Affair', 'betawi', 0, '2026-02-16 01:09:47', 'Non-Shift'),
(44, 'Ruji', 'Management Traffic', 'Sunda', 1, '2026-02-16 01:10:23', 'Non-Shift'),
(45, 'Nasrullah', 'Bisnis Support', 'Turun shift 3', 0, '2026-02-16 01:11:53', 'Shift 3'),
(46, 'Syahrul Efendi', 'Internal Audit & HSE', 'LAMPUNG', 0, '2026-02-16 01:11:57', 'Non-Shift'),
(47, 'Misman', 'Bisnis Support', 'Turun sift 3', 0, '2026-02-16 01:12:09', 'Shift 3'),
(48, 'Ejon Vernandus Purba', 'Bisnis Support', 'Turun shift III', 0, '2026-02-16 01:12:10', 'Shift 3'),
(49, 'M.dennnon Kasyogi', 'Management Traffic', 'Adat Sunda /Baduy ', 0, '2026-02-16 01:12:11', 'Non-Shift'),
(50, 'Dwi Marwoto', 'Bisnis Support', 'Turun shift 3', 0, '2026-02-16 01:12:11', 'Shift 3'),
(51, 'Edi Sulistyo', 'Management Traffic', 'Jawa Tengah/yogyakarta', 1, '2026-02-16 01:12:25', 'Shift 3'),
(52, 'Lili Sunandi', 'Internal Audit & HSE', 'BETAWI', 1, '2026-02-16 01:13:06', 'Non-Shift'),
(53, 'Agustinus Leonardo', 'Bisnis Support', 'Jawa', 1, '2026-02-16 01:13:13', 'Non-Shift'),
(54, 'Imam Abdullah', 'Management Traffic', 'Jawa tengah', 1, '2026-02-16 01:13:35', 'Non-Shift'),
(55, 'Daedi', 'General Affair', 'Jawa Surjan Lurik', 1, '2026-02-16 01:14:45', 'Non-Shift'),
(56, 'Reksam Matsunaga', 'Management Traffic', 'Mandailing Natal ', 0, '2026-02-16 01:14:55', 'Non-Shift'),
(57, 'Indah Sarsitawati', 'Information Technology', 'Jawa', 0, '2026-02-16 01:16:02', 'Non-Shift'),
(58, 'Yan Yan Saenurdin', 'Management Traffic', 'Baduy', 1, '2026-02-16 01:16:31', 'Shift 1'),
(59, 'Sutanto Randi Agustya', 'Management Traffic', 'Adat betawi', 0, '2026-02-16 01:16:33', 'Non-Shift'),
(60, 'Tomy Nanang Sukamto', 'Management Traffic', 'Batik', 1, '2026-02-16 01:17:03', 'Non-Shift'),
(61, 'Doly Mardianto', 'Information Technology', 'Madura', 0, '2026-02-16 01:17:03', 'Non-Shift'),
(62, 'Ahmad Ikhsan', 'Information Technology', 'Seragam dinas', 1, '2026-02-16 01:17:08', 'Shift 1'),
(63, 'Aldi Solehudin', 'Mitra Kerja', 'Batik', 0, '2026-02-16 01:17:11', 'Non-Shift'),
(64, 'Wiwit Suhendra', 'Management Traffic', 'Batik', 0, '2026-02-16 01:17:14', 'Shift 2'),
(65, 'Nikodemus Rikorinus Naen', 'Management Traffic', 'Batik', 1, '2026-02-16 01:17:30', 'Shift 2'),
(66, 'Cahya Purnama', 'Mitra Kerja', 'Batik', 0, '2026-02-16 01:17:31', 'Non-Shift'),
(67, 'Muhamad Romli', 'Internal Audit & HSE', 'Adat Sunda ', 0, '2026-02-16 01:19:41', 'Shift 1'),
(68, 'Muhamad Rizal', 'General Affair', 'Adat lampung', 0, '2026-02-16 01:20:03', 'Non-Shift'),
(69, 'Agus Suppriadi', 'Management Traffic', 'Adat Betawi', 1, '2026-02-16 01:21:11', 'Non-Shift'),
(70, 'Bukhori', 'General Affair', 'Adat Betawi simple', 0, '2026-02-16 01:21:25', 'Non-Shift'),
(71, 'Sulaeman', 'Internal Audit & HSE', 'Adat sunda', 0, '2026-02-16 01:21:35', 'Non-Shift'),
(73, 'Dendi Prakoso', 'Management Traffic', 'Baduy', 0, '2026-02-16 01:23:12', 'Shift 3'),
(74, 'Muhamad Solihin', 'Information Technology', 'Betawo', 0, '2026-02-16 01:25:04', 'Non-Shift'),
(75, 'Roni Sentani', 'General Affair', 'Palang pintu betawi', 0, '2026-02-16 01:26:15', 'Non-Shift'),
(76, 'Tri Sumardi', 'Bisnis Support', 'Adat Baduy ', 0, '2026-02-16 01:26:47', 'Shift 3'),
(77, 'Ahmad Agus Darmawan', 'Internal Audit & HSE', 'Sunda Baduy', 0, '2026-02-16 01:27:28', 'Non-Shift'),
(78, 'Hermanto', 'Mitra Kerja', 'Adat betawi', 0, '2026-02-16 01:28:55', 'Shift 3'),
(79, 'Hafid Abdu Nafi', 'Mitra Kerja', 'Betawi', 0, '2026-02-16 01:28:59', 'Shift 3'),
(80, 'Agung Suhendar', 'Mitra Kerja', 'Adat sunda', 1, '2026-02-16 01:29:59', 'Shift 3'),
(81, 'Noto Dwi Haryono', 'Maintenance & Planning', 'Adat Jawa Tengah beskap', 0, '2026-02-16 01:30:53', 'Non-Shift'),
(82, 'Anom Purwanto', 'General Affair', 'Adat Yogyakarta', 1, '2026-02-16 01:35:04', 'Non-Shift'),
(83, 'Irfan Fadhillah', 'Bisnis Support', 'Adat Bali ', 1, '2026-02-16 01:35:55', 'Shift 1'),
(84, 'Deni Ermawan', 'Bisnis Support', 'Adat jawa', 0, '2026-02-16 01:36:40', 'Non-Shift'),
(85, 'Tauhid Akbar', 'Management Traffic', 'Minang ', 0, '2026-02-16 01:36:50', 'Non-Shift'),
(86, 'Doni Herwan', 'Bisnis Support', 'Adat jawa', 1, '2026-02-16 01:36:59', 'Non-Shift'),
(87, 'Saeful Amri', 'Bisnis Support', 'Adat Sunda', 0, '2026-02-16 01:39:05', 'Shift 1'),
(88, 'Dicki Hindarsyah', 'Bisnis Support', 'SUNDA WIWITAN', 0, '2026-02-16 01:39:56', 'Shift 1'),
(89, 'Wike Sanjaya', 'Management Traffic', 'Adat Betawi ', 0, '2026-02-16 01:39:59', 'Non-Shift'),
(90, 'Rully', 'Management Traffic', 'Batik', 0, '2026-02-16 01:40:11', 'Non-Shift'),
(91, 'Dedi Hermawan', 'Management Traffic', 'Kemeja ', 1, '2026-02-16 01:41:37', 'Non-Shift'),
(92, 'Hikayat Sambil Bait', 'Management Traffic', 'Batik', 0, '2026-02-16 01:41:40', 'Non-Shift'),
(93, 'Hayadi Candra', 'Mitra Kerja', 'Adat melayu', 0, '2026-02-16 01:41:50', 'Shift 3'),
(94, 'Kiswanto', 'Mitra Kerja', 'Adat jawa', 0, '2026-02-16 01:42:30', 'Shift 3'),
(95, 'Giyatno', 'Mitra Kerja', 'TBN', 0, '2026-02-16 01:42:46', 'Non-Shift'),
(96, 'Rahmat Ramadasah', 'Mitra Kerja', 'Adat betawi', 0, '2026-02-16 01:42:52', 'Shift 3'),
(97, 'Juana Satria', 'Management Traffic', 'batik', 0, '2026-02-16 01:42:55', 'Shift 2'),
(98, 'Ibnu Zena', 'Mitra Kerja', 'Seragam dinas', 0, '2026-02-16 01:42:59', 'Shift 1'),
(99, 'Hendrik Rianto', 'Management Traffic', 'Batik', 0, '2026-02-16 01:44:24', 'Non-Shift'),
(100, 'Ari Prabowo', 'Management Traffic', 'Batik', 1, '2026-02-16 01:44:24', 'Non-Shift'),
(101, 'Sudrajat', 'Mitra Kerja', 'Tbn', 0, '2026-02-16 01:44:26', 'Non-Shift'),
(102, 'Budi Setiawan', 'Management Traffic', 'Padang', 0, '2026-02-16 01:45:42', 'Non-Shift'),
(103, 'Munajat', 'Management Traffic', 'Batik ', 0, '2026-02-16 01:46:38', 'Non-Shift'),
(104, 'Ismail', 'Management Traffic', 'Batik', 1, '2026-02-16 01:46:58', 'Shift 3'),
(105, 'Syawaludin Imani Azahari', 'Management Traffic', 'Batik', 1, '2026-02-16 01:47:30', 'Non-Shift'),
(106, 'Asran Adil Harahap', 'Management Traffic', 'Batak ', 0, '2026-02-16 01:50:14', 'Shift 3'),
(107, 'Jamaludin Alamsah', 'Management Traffic', 'Adat Betawi ', 0, '2026-02-16 01:50:42', 'Non-Shift'),
(108, 'Rinto Harahap', 'Management Traffic', 'PLL', 1, '2026-02-16 01:50:55', 'Non-Shift'),
(109, 'Yahya', 'Management Traffic', 'Pll', 0, '2026-02-16 01:51:14', 'Non-Shift'),
(110, 'Rahmat Wijaya', 'Management Traffic', 'Melayu nusantara', 1, '2026-02-16 01:51:26', 'Shift 3'),
(111, 'Mike', 'General Affair', 'Jawa tengah', 0, '2026-02-16 01:51:38', 'Non-Shift'),
(112, 'Sigit Purnomo', 'Management Traffic', 'Batik', 0, '2026-02-16 01:51:39', 'Shift 2'),
(113, 'Agung Wirotomo', 'Management Traffic', 'Seragam tugas', 0, '2026-02-16 01:52:31', 'Shift 3'),
(114, 'Rifki Rochiano Putra', 'Management Traffic', 'Pll', 1, '2026-02-16 01:52:41', 'Non-Shift'),
(115, 'Nurul Fajar Utama', 'Management Traffic', 'Batik', 1, '2026-02-16 01:52:53', 'Shift 2'),
(116, 'Ma\'mun', 'Management Traffic', 'Scrty', 1, '2026-02-16 01:53:17', 'Shift 3'),
(117, 'Ricki Hardiana', 'Management Traffic', 'Adat sunda ', 0, '2026-02-16 01:54:17', 'Shift 3'),
(118, 'Sigit Prayitno', 'Management Traffic', 'Pll', 0, '2026-02-16 01:54:36', 'Shift 2'),
(119, 'Ardiansah Fadilah', 'Management Traffic', 'Seragam', 0, '2026-02-16 01:54:43', 'Non-Shift'),
(120, 'Achmad Fahril', 'Bisnis Support', 'Adat Betawi', 1, '2026-02-16 01:55:13', 'Shift 3'),
(121, 'Ivan Maulana', 'Management Traffic', 'Batik', 1, '2026-02-16 01:55:41', 'Shift 2'),
(122, 'Muhamad Turmuzi', 'Management Traffic', 'Adat sunda', 1, '2026-02-16 01:56:20', 'Shift 3'),
(123, 'Rahmat Ibnu Aji', 'Management Traffic', 'Pll', 0, '2026-02-16 01:56:23', 'Non-Shift'),
(124, 'Nurul Bayan', 'Management Traffic', 'Pll', 0, '2026-02-16 01:56:33', 'Shift 2'),
(125, 'Ferdiansah', 'Management Traffic', 'Seragam', 0, '2026-02-16 01:56:46', 'Non-Shift'),
(126, 'Andri Lesmana Putra', 'Management Traffic', 'Seragam', 0, '2026-02-16 01:56:47', 'Non-Shift'),
(127, 'Wahab Adonis', 'Management Traffic', 'Seragam', 1, '2026-02-16 01:56:51', 'Shift 3'),
(128, 'Mohammad Alahudin Nugroho', 'Management Traffic', 'Batik', 0, '2026-02-16 01:57:03', 'Non-Shift'),
(129, 'Fajar', 'Mitra Kerja', 'Seragam ', 0, '2026-02-16 01:57:49', 'Non-Shift'),
(130, 'Aldiyansah Saputra', 'Mitra Kerja', 'Seragam', 1, '2026-02-16 01:58:00', 'Non-Shift'),
(131, 'Pak Marsai', 'Mitra Kerja', 'Seragam ', 0, '2026-02-16 01:58:33', 'Non-Shift'),
(132, 'Rahman', 'Management Traffic', 'Batik', 1, '2026-02-16 02:00:00', 'Shift 2'),
(133, 'Sarkani', 'Management Traffic', 'Batik', 0, '2026-02-16 02:00:06', 'Shift 2'),
(134, 'Abdul Karim Majid', 'Bisnis Support', 'Yy', 0, '2026-02-16 02:00:57', 'Shift 2'),
(135, 'M Ilham Muttaqien', 'Bisnis Support', 'Seragam Batik ', 0, '2026-02-16 02:00:58', 'Shift 2'),
(136, 'Adrian', 'Bisnis Support', 'P1', 0, '2026-02-16 02:08:10', 'Shift 1'),
(137, 'M. Komarudin', 'Bisnis Support', 'P1', 1, '2026-02-16 02:09:40', 'Shift 1'),
(138, 'Imam S', 'Bisnis Support', 'P1', 1, '2026-02-16 02:10:52', 'Shift 1'),
(139, 'Kurnia Y', 'Bisnis Support', 'P1', 0, '2026-02-16 02:11:37', 'Shift 1'),
(140, 'M Yassir Arofat', 'Management Traffic', 'Pll', 0, '2026-02-16 02:11:50', 'Shift 1'),
(141, 'Yusuf Maulana', 'Management Traffic', 'Betawi', 0, '2026-02-16 02:11:50', 'Shift 1'),
(142, 'Agus Arip', 'Bisnis Support', 'P1', 0, '2026-02-16 02:12:13', 'Shift 1'),
(143, 'M. Yoga', 'Management Traffic', 'Betawi', 0, '2026-02-16 02:12:19', 'Shift 1'),
(144, 'Heryadi', 'Management Traffic', 'Betawi', 1, '2026-02-16 02:12:36', 'Shift 1'),
(145, 'Mardiansyah', 'Management Traffic', 'Pll', 1, '2026-02-16 02:12:36', 'Shift 3'),
(146, 'Fauzi Amin', 'Management Traffic', 'Adat betawi', 1, '2026-02-16 02:12:37', 'Shift 1'),
(147, 'Restu Ramanda', 'Management Traffic', 'Pll', 0, '2026-02-16 02:12:39', 'Shift 1'),
(148, 'M Alwi', 'Bisnis Support', 'P1', 0, '2026-02-16 02:12:43', 'Shift 1'),
(149, 'Arya Setiawan', 'Management Traffic', 'Adat betawi', 1, '2026-02-16 02:13:02', 'Shift 1'),
(150, 'Surya Ramadhan', 'Management Traffic', 'Betawi', 1, '2026-02-16 02:13:02', 'Shift 1'),
(151, 'Andre Yoga', 'Management Traffic', 'Betawi', 1, '2026-02-16 02:13:31', 'Shift 1'),
(152, 'Lucky Nanda Putra', 'Management Traffic', 'Adat betawi ', 0, '2026-02-16 02:13:35', 'Shift 1'),
(153, 'Reyhan', 'Bisnis Support', 'P1', 0, '2026-02-16 02:13:37', 'Shift 1'),
(154, 'Buang Rahman', 'Management Traffic', 'Adat betawi ', 0, '2026-02-16 02:13:52', 'Shift 1'),
(155, 'M. Syahrul Amar', 'Management Traffic', 'Betawi', 0, '2026-02-16 02:13:55', 'Shift 1'),
(156, 'Khaerul Anwar', 'Management Traffic', 'PLl', 0, '2026-02-16 02:13:59', 'Shift 1'),
(157, 'Abdul Aziz', 'Management Traffic', 'Betawi', 0, '2026-02-16 02:14:13', 'Shift 1'),
(158, 'Dedi Mulyadi', 'Management Traffic', 'Adat betawi ', 0, '2026-02-16 02:14:15', 'Shift 1'),
(159, 'Ardiansyah', 'Management Traffic', 'Betawi', 0, '2026-02-16 02:14:30', 'Shift 1'),
(160, 'Ulin Nuha', 'Management Traffic', 'Adat betawi ', 0, '2026-02-16 02:14:37', 'Shift 1'),
(161, 'Cahya', 'Management Traffic', 'Betawi', 0, '2026-02-16 02:14:46', 'Shift 1'),
(162, 'Joni Saputra', 'Management Traffic', 'Adat betawi ', 0, '2026-02-16 02:14:57', 'Shift 1'),
(163, 'Firman A', 'Management Traffic', 'PLL', 0, '2026-02-16 02:14:59', 'Shift 1'),
(164, 'Rinto Harahap', 'Management Traffic', 'Betawi', 0, '2026-02-16 02:15:03', 'Shift 1'),
(165, 'Andes Adinata', 'Management Traffic', 'Adat betawi ', 0, '2026-02-16 02:15:17', 'Shift 1'),
(166, 'Ismail Soleh', 'Management Traffic', 'Betawi', 0, '2026-02-16 02:15:20', 'Shift 1'),
(167, 'Tison Bin Kusir', 'Management Traffic', 'Adat betawi ', 0, '2026-02-16 02:15:39', 'Shift 1'),
(168, 'Anggi Pradana', 'Management Traffic', 'Betawi', 0, '2026-02-16 02:15:43', 'Shift 1'),
(169, 'Kherul Anam', 'Management Traffic', 'PLL', 0, '2026-02-16 02:15:53', 'Shift 1'),
(170, 'Adi Handoko', 'Management Traffic', 'Betawi', 0, '2026-02-16 02:16:01', 'Shift 1'),
(171, 'Ubaidillah', 'Management Traffic', 'Betawi', 0, '2026-02-16 02:16:14', 'Shift 1'),
(172, 'Febry H', 'Management Traffic', 'Betawi', 0, '2026-02-16 02:16:27', 'Shift 1'),
(173, 'Ridzal Firdaus', 'Management Traffic', 'PLL', 1, '2026-02-16 02:17:05', 'Shift 1'),
(174, 'Ega Fatah', 'Management Traffic', 'PLL', 0, '2026-02-16 02:17:57', 'Shift 1'),
(175, 'Robby', 'Management Traffic', 'PLL', 0, '2026-02-16 02:19:14', 'Shift 1'),
(176, 'Abdul Gofur', 'Management Traffic', 'P1', 0, '2026-02-16 02:19:28', 'Shift 1'),
(177, 'Abdul Hamid', 'Management Traffic', 'P1', 0, '2026-02-16 02:20:18', 'Shift 1'),
(178, 'Syahrul', 'Mitra Kerja', 'pbn', 0, '2026-02-16 02:46:05', 'Non-Shift'),
(179, 'Budi', 'Mitra Kerja', 'Pbn', 0, '2026-02-16 02:46:25', 'Non-Shift'),
(180, 'Nisin', 'Mitra Kerja', 'PBN', 0, '2026-02-16 02:46:53', 'Non-Shift'),
(181, 'Haikal', 'Mitra Kerja', 'PBN', 0, '2026-02-16 02:47:10', 'Non-Shift'),
(182, 'Andreas Gede Estu', 'Management Traffic', 'Adat Jawa', 0, '2026-02-16 03:44:56', 'Non-Shift');

--
-- Indexes for dumped tables
--

--
-- Indexes for table `guests`
--
ALTER TABLE `guests`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `uniq_guest` (`name`,`division`,`shift`),
  ADD UNIQUE KEY `unique_winner` (`id`,`is_winner`),
  ADD KEY `idx_division` (`division`),
  ADD KEY `idx_shift` (`shift`),
  ADD KEY `idx_is_winner` (`is_winner`);

--
-- AUTO_INCREMENT for dumped tables
--

--
-- AUTO_INCREMENT for table `guests`
--
ALTER TABLE `guests`
  MODIFY `id` int NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=183;
COMMIT;

/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
