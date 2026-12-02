-- phpMyAdmin SQL Dump
-- version 5.2.0
-- https://www.phpmyadmin.net/
--
-- Host: 127.0.0.1
-- Generation Time: Dec 01, 2026 at 07:52 AM
-- Server version: 10.4.27-MariaDB
-- PHP Version: 8.1.12

SET SQL_MODE = "NO_AUTO_VALUE_ON_ZERO";
START TRANSACTION;
SET time_zone = "+00:00";


/*!40101 SET @OLD_CHARACTER_SET_CLIENT=@@CHARACTER_SET_CLIENT */;
/*!40101 SET @OLD_CHARACTER_SET_RESULTS=@@CHARACTER_SET_RESULTS */;
/*!40101 SET @OLD_COLLATION_CONNECTION=@@COLLATION_CONNECTION */;
/*!40101 SET NAMES utf8mb4 */;

--
-- Database: `final_db`
--

-- --------------------------------------------------------

--
-- Table structure for table `employees`
--

CREATE TABLE `employees` (
  `emp_id` int(8) UNSIGNED ZEROFILL NOT NULL,
  `firstname` varchar(100) NOT NULL,
  `lastname` varchar(100) NOT NULL,
  `address` text DEFAULT NULL,
  `tel` varchar(20) DEFAULT NULL,
  `image` varchar(255) DEFAULT NULL,
  `username` varchar(30) NOT NULL,
  `password` varchar(128) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `employees`
--

INSERT INTO `employees` (`emp_id`, `firstname`, `lastname`, `address`, `tel`, `image`, `username`, `password`) VALUES
(00000001, 'สมชาย', 'ใจดี', '123 ถนนสุขใจ กรุงเทพฯ', '0812345678', '1740206095_yao.png', 'manee', '4321'),
(00000002, 'วิชัย', 'สุขสม', '456 ถนนร่มเย็น เชียงใหม่', '0823456789', '1740206105_m02.jpg', 'mali', '4321'),
(00000004, 'อนันต์', 'เพชรแท้', '101 ถนนหอมหวน ภูเก็ต', '0845678901', '1740206128_m01.jpg', 'admin', '1234'),
(00000005, 'นภาพร', 'บัวงาม', '202 ถนนสายลม นครราชสีมา', '0856789012', '1740206140_p2.PNG', 'user2', '1234'),
(00000007, 'นงเยาว์ ', 'สอนจะโปะ', '200 หมู่ 2 ต.หนองไม้แดง อ.เมือง จ.ชลบุรี', '0398743690', '1740207536_yao.png', 'user', '1234');

-- --------------------------------------------------------

--
-- Table structure for table `products`
--

CREATE TABLE `products` (
  `product_id` int(11) NOT NULL,
  `product_name` varchar(100) NOT NULL,
  `description` text DEFAULT NULL,
  `price` decimal(10,2) NOT NULL,
  `image` text DEFAULT NULL,
  `stock` int(11) NOT NULL,
  `created_at` timestamp NOT NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `products`
--

INSERT INTO `products` (`product_id`, `product_name`, `description`, `price`, `image`, `stock`, `created_at`) VALUES
(1, 'เสื้อยืดคอกลม', 'เสื้อยืดผ้าฝ้าย 100% สวมใส่สบาย', '199.00', '1795703684_1793385325_s3.webp', 50, '2026-09-04 16:44:40'),
(2, 'เสื้อยืดคอกลมสีดำ', 'เสื้อยืดคอกลมสีดำ  ใส่ได้ทุกโอกาศ', '500.00', '1795703733_1793385834_s2.webp', 30, '2026-09-04 16:44:40'),
(3, 'รองเท้าผ้าใบ', 'รองเท้าผ้าใบสีชมพู ใส่ได้ทุกโอกาส', '590.00', '1795703761_1793379748_p4.webp', 20, '2026-09-04 16:44:40'),
(4, 'กระเป๋าสะบาย', 'กระเป๋าสะบาย ลายตุ๊กตา', '750.00', '1795703798_1793385308_p3.jpg', 20, '2026-11-26 14:36:38'),
(5, 'ปากกา', 'ปากกา 1 กระปุ๊กลากสี', '250.00', '1795703846_1793385502_p5.webp', 24, '2026-11-26 14:37:26'),
(6, 'กระเป๋าสะพายหลัง', 'กระเป๋าสะพายหลังสีม่วง', '589.97', '1795703884_1793385381_p1.webp', 20, '2026-11-26 14:38:04');

--
-- Indexes for dumped tables
--

--
-- Indexes for table `employees`
--
ALTER TABLE `employees`
  ADD PRIMARY KEY (`emp_id`);

--
-- Indexes for table `products`
--
ALTER TABLE `products`
  ADD PRIMARY KEY (`product_id`);

--
-- AUTO_INCREMENT for dumped tables
--

--
-- AUTO_INCREMENT for table `employees`
--
ALTER TABLE `employees`
  MODIFY `emp_id` int(8) UNSIGNED ZEROFILL NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=9;

--
-- AUTO_INCREMENT for table `products`
--
ALTER TABLE `products`
  MODIFY `product_id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=7;
COMMIT;

/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
