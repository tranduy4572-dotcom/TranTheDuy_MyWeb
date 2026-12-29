-- phpMyAdmin SQL Dump
-- version 5.2.3
-- https://www.phpmyadmin.net/
--
-- Máy chủ: 127.0.0.1
-- Thời gian đã tạo: Th12 29, 2026 lúc 07:08 AM
-- Phiên bản máy phục vụ: 10.11.19-MariaDB
-- Phiên bản PHP: 8.3.37

SET SQL_MODE = "NO_AUTO_VALUE_ON_ZERO";
START TRANSACTION;
SET time_zone = "+00:00";


/*!40101 SET @OLD_CHARACTER_SET_CLIENT=@@CHARACTER_SET_CLIENT */;
/*!40101 SET @OLD_CHARACTER_SET_RESULTS=@@CHARACTER_SET_RESULTS */;
/*!40101 SET @OLD_COLLATION_CONNECTION=@@COLLATION_CONNECTION */;
/*!40101 SET NAMES utf8mb4 */;

--
-- Cơ sở dữ liệu: `myshop`
--

-- --------------------------------------------------------

--
-- Cấu trúc bảng cho bảng `brands`
--

CREATE TABLE `brands` (
  `id` int(11) NOT NULL,
  `name` varchar(100) NOT NULL,
  `slug` varchar(150) DEFAULT NULL,
  `description` text DEFAULT NULL,
  `image` varchar(255) DEFAULT NULL,
  `status` tinyint(4) NOT NULL DEFAULT 1,
  `created_at` datetime DEFAULT current_timestamp(),
  `updated_at` datetime DEFAULT current_timestamp() ON UPDATE current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- --------------------------------------------------------

--
-- Cấu trúc bảng cho bảng `categories`
--

CREATE TABLE `categories` (
  `id` int(11) NOT NULL,
  `name` varchar(100) NOT NULL,
  `slug` varchar(150) DEFAULT NULL,
  `description` text DEFAULT NULL,
  `image` varchar(255) DEFAULT NULL,
  `status` tinyint(4) NOT NULL DEFAULT 1,
  `created_at` datetime DEFAULT current_timestamp(),
  `updated_at` datetime DEFAULT current_timestamp() ON UPDATE current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- --------------------------------------------------------

--
-- Cấu trúc bảng cho bảng `products`
--

CREATE TABLE `products` (
  `id` int(11) NOT NULL,
  `category_id` int(11) NOT NULL,
  `brand_id` int(11) DEFAULT NULL,
  `sku` varchar(50) DEFAULT NULL,
  `name` varchar(200) NOT NULL,
  `slug` varchar(250) DEFAULT NULL,
  `price` decimal(12,2) NOT NULL DEFAULT 0.00,
  `sale_price` decimal(12,2) DEFAULT NULL,
  `quantity` int(11) NOT NULL DEFAULT 0,
  `image` varchar(255) DEFAULT NULL,
  `description` text DEFAULT NULL,
  `is_featured` tinyint(4) NOT NULL DEFAULT 0,
  `status` tinyint(4) NOT NULL DEFAULT 1,
  `created_at` datetime DEFAULT current_timestamp(),
  `updated_at` datetime DEFAULT current_timestamp() ON UPDATE current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- --------------------------------------------------------

--
-- Cấu trúc bảng cho bảng `users`
--

CREATE TABLE `users` (
  `id` int(11) NOT NULL,
  `fullname` varchar(100) NOT NULL,
  `username` varchar(50) NOT NULL,
  `email` varchar(150) NOT NULL,
  `password_hash` varchar(255) NOT NULL,
  `phone` varchar(20) DEFAULT NULL,
  `address` varchar(255) DEFAULT NULL,
  `avatar` varchar(255) DEFAULT NULL,
  `role` varchar(20) NOT NULL DEFAULT 'customer',
  `status` tinyint(4) NOT NULL DEFAULT 1,
  `created_at` datetime DEFAULT current_timestamp(),
  `updated_at` datetime DEFAULT current_timestamp() ON UPDATE current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Chỉ mục cho các bảng đã đổ
--

--
-- Chỉ mục cho bảng `brands`
--
ALTER TABLE `brands`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `slug` (`slug`);

--
-- Chỉ mục cho bảng `categories`
--
ALTER TABLE `categories`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `slug` (`slug`);

--
-- Chỉ mục cho bảng `products`
--
ALTER TABLE `products`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `sku` (`sku`),
  ADD UNIQUE KEY `slug` (`slug`),
  ADD KEY `category_id` (`category_id`),
  ADD KEY `brand_id` (`brand_id`);

--
-- Chỉ mục cho bảng `users`
--
ALTER TABLE `users`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `username` (`username`),
  ADD UNIQUE KEY `email` (`email`);

--
-- AUTO_INCREMENT cho các bảng đã đổ
--

--
-- AUTO_INCREMENT cho bảng `brands`
--
ALTER TABLE `brands`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT cho bảng `categories`
--
ALTER TABLE `categories`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT cho bảng `products`
--
ALTER TABLE `products`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT cho bảng `users`
--
ALTER TABLE `users`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT;

--
-- Dữ liệu mẫu cho cửa hàng thiết bị công nghệ
-- Tài khoản mẫu dùng mật khẩu: Demo@123456
-- Giá trị password_hash được tạo bằng hàm password_hash() của PHP.
--

INSERT INTO `brands` (`id`, `name`, `slug`, `description`, `image`, `status`) VALUES
(1, 'Apple', 'apple', 'Thương hiệu thiết bị công nghệ Apple.', NULL, 1),
(2, 'Samsung', 'samsung', 'Điện thoại, máy tính bảng và thiết bị Samsung.', NULL, 1),
(3, 'ASUS', 'asus', 'Máy tính và thiết bị công nghệ ASUS.', NULL, 1),
(4, 'Xiaomi', 'xiaomi', 'Điện thoại và phụ kiện Xiaomi.', NULL, 1),
(5, 'Logitech', 'logitech', 'Phụ kiện máy tính Logitech.', NULL, 1);

INSERT INTO `categories` (`id`, `name`, `slug`, `description`, `image`, `status`) VALUES
(1, 'Điện thoại', 'dien-thoai', 'Điện thoại thông minh chính hãng.', NULL, 1),
(2, 'Laptop', 'laptop', 'Laptop phục vụ học tập, làm việc và giải trí.', NULL, 1),
(3, 'Máy tính bảng', 'may-tinh-bang', 'Máy tính bảng cho công việc và giải trí.', NULL, 1),
(4, 'Phụ kiện', 'phu-kien', 'Phụ kiện cho máy tính và thiết bị di động.', NULL, 1),
(5, 'Thiết bị âm thanh', 'thiet-bi-am-thanh', 'Tai nghe và thiết bị âm thanh cá nhân.', NULL, 1);

INSERT INTO `products` (`id`, `category_id`, `brand_id`, `sku`, `name`, `slug`, `price`, `sale_price`, `quantity`, `image`, `description`, `is_featured`, `status`) VALUES
(1, 1, 1, 'IP15-128-BLK', 'iPhone 15 128GB', 'iphone-15-128gb', 19990000.00, 18490000.00, 18, NULL, 'Điện thoại Apple iPhone 15 dung lượng 128GB, màu đen.', 1, 1),
(2, 1, 2, 'SS-S24-256-GRY', 'Samsung Galaxy S24 256GB', 'samsung-galaxy-s24-256gb', 22990000.00, 20990000.00, 14, NULL, 'Điện thoại Samsung Galaxy S24 dung lượng 256GB.', 1, 1),
(3, 1, 4, 'XM-RN13-256-BLU', 'Xiaomi Redmi Note 13 256GB', 'xiaomi-redmi-note-13-256gb', 6490000.00, 5990000.00, 30, NULL, 'Điện thoại Xiaomi Redmi Note 13 dung lượng 256GB.', 0, 1),
(4, 2, 3, 'AS-VB15-I5-512', 'ASUS Vivobook 15', 'asus-vivobook-15', 16990000.00, 15990000.00, 9, NULL, 'Laptop ASUS Vivobook 15 phù hợp cho học tập và văn phòng.', 1, 1),
(5, 3, 2, 'SS-TABS9-128', 'Samsung Galaxy Tab S9 128GB', 'samsung-galaxy-tab-s9-128gb', 18990000.00, NULL, 7, NULL, 'Máy tính bảng Samsung Galaxy Tab S9 dung lượng 128GB.', 0, 1),
(6, 4, 5, 'LOG-M185-BLK', 'Chuột không dây Logitech M185', 'chuot-logitech-m185', 390000.00, 320000.00, 45, NULL, 'Chuột không dây Logitech M185, kết nối USB receiver.', 0, 1),
(7, 4, 4, 'XM-BUDS-BASIC2', 'Tai nghe Xiaomi Redmi Buds 4 Lite', 'xiaomi-redmi-buds-4-lite', 790000.00, 690000.00, 25, NULL, 'Tai nghe Bluetooth Xiaomi nhỏ gọn dùng hằng ngày.', 0, 1),
(8, 2, 1, 'MBA-M2-256-SLV', 'MacBook Air 13 inch M2 256GB', 'macbook-air-13-m2-256gb', 27990000.00, 26490000.00, 6, NULL, 'Laptop Apple MacBook Air 13 inch với chip M2 và SSD 256GB.', 1, 1),
(9, 1, 1, 'IP14-128-BLU', 'iPhone 14 128GB', 'iphone-14-128gb', 16990000.00, 15490000.00, 12, NULL, 'iPhone 14 dung lượng 128GB, màu xanh.', 0, 1),
(10, 1, 2, 'SS-A55-256-NAV', 'Samsung Galaxy A55 256GB', 'samsung-galaxy-a55-256gb', 10990000.00, 9990000.00, 20, NULL, 'Điện thoại Samsung Galaxy A55 dung lượng 256GB.', 0, 1),
(11, 1, 4, 'XM-14T-512-BLK', 'Xiaomi 14T 512GB', 'xiaomi-14t-512gb', 12990000.00, 11990000.00, 10, NULL, 'Điện thoại Xiaomi 14T dung lượng 512GB.', 1, 1),
(12, 2, 3, 'AS-TUF-A15-R7', 'ASUS TUF Gaming A15', 'asus-tuf-gaming-a15', 24990000.00, 23490000.00, 5, NULL, 'Laptop ASUS TUF Gaming A15 dành cho học tập và chơi game.', 1, 1),
(13, 2, 3, 'AS-ZEN14-OLED-I7', 'ASUS Zenbook 14 OLED', 'asus-zenbook-14-oled', 29990000.00, NULL, 4, NULL, 'Laptop ASUS Zenbook 14 màn hình OLED.', 0, 1),
(14, 2, 1, 'MBA-M3-512-MID', 'MacBook Air 13 inch M3 512GB', 'macbook-air-13-m3-512gb', 34990000.00, 32990000.00, 3, NULL, 'MacBook Air 13 inch chip M3 với SSD 512GB.', 1, 1),
(15, 3, 1, 'IPAD10-64-SLV', 'iPad 10 64GB', 'ipad-10-64gb', 10990000.00, 9990000.00, 8, NULL, 'Máy tính bảng iPad thế hệ 10 dung lượng 64GB.', 0, 1),
(16, 3, 2, 'SS-TABS9FE-128', 'Samsung Galaxy Tab S9 FE 128GB', 'samsung-galaxy-tab-s9-fe-128gb', 9990000.00, 9290000.00, 11, NULL, 'Máy tính bảng Samsung Galaxy Tab S9 FE dung lượng 128GB.', 0, 1),
(17, 4, 5, 'LOG-K380-GRY', 'Bàn phím Logitech K380', 'ban-phim-logitech-k380', 790000.00, 690000.00, 32, NULL, 'Bàn phím Bluetooth Logitech K380 nhỏ gọn.', 0, 1),
(18, 4, 4, 'XM-POWER-20K', 'Pin sạc dự phòng Xiaomi 20000mAh', 'pin-sac-xiaomi-20000mah', 890000.00, 790000.00, 27, NULL, 'Pin sạc dự phòng Xiaomi dung lượng 20000mAh.', 0, 1),
(19, 5, 1, 'AP-AIRPODS3-WHT', 'Apple AirPods 3', 'apple-airpods-3', 4490000.00, 4190000.00, 9, NULL, 'Tai nghe không dây Apple AirPods thế hệ 3.', 1, 1),
(20, 5, 2, 'SS-BUDS2PRO-BLK', 'Samsung Galaxy Buds2 Pro', 'samsung-galaxy-buds2-pro', 3990000.00, 3590000.00, 13, NULL, 'Tai nghe không dây Samsung Galaxy Buds2 Pro.', 0, 1);

INSERT INTO `users` (`id`, `fullname`, `username`, `email`, `password_hash`, `phone`, `address`, `avatar`, `role`, `status`) VALUES
(1, 'Quản trị viên', 'admin', 'admin@myshop.local', '$2y$10$hvs3fpQzIf0sH9PHUiGlQ.DehuhSt3VHfcWc8UY4VUn39z5sQSDJm', NULL, NULL, NULL, 'admin', 1),
(2, 'Nhân viên cửa hàng', 'staff', 'staff@myshop.local', '$2y$10$hvs3fpQzIf0sH9PHUiGlQ.DehuhSt3VHfcWc8UY4VUn39z5sQSDJm', '0900000002', 'Quận 3, TP. Hồ Chí Minh', NULL, 'staff', 1),
(3, 'Khách hàng mẫu', 'customer', 'customer@myshop.local', '$2y$10$hvs3fpQzIf0sH9PHUiGlQ.DehuhSt3VHfcWc8UY4VUn39z5sQSDJm', '0900000003', 'Quận Bình Thạnh, TP. Hồ Chí Minh', NULL, 'customer', 1);

--
-- Ràng buộc đối với các bảng kết xuất
--

--
-- Ràng buộc cho bảng `products`
--
ALTER TABLE `products`
  ADD CONSTRAINT `products_ibfk_1` FOREIGN KEY (`category_id`) REFERENCES `categories` (`id`),
  ADD CONSTRAINT `products_ibfk_2` FOREIGN KEY (`brand_id`) REFERENCES `brands` (`id`);
COMMIT;

/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
