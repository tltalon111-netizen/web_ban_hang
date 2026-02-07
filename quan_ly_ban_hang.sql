-- phpMyAdmin SQL Dump
-- version 5.2.1
-- https://www.phpmyadmin.net/
--
-- Máy chủ: 127.0.0.1
-- Thời gian đã tạo: Th2 07, 2026 lúc 12:51 PM
-- Phiên bản máy phục vụ: 10.4.32-MariaDB
-- Phiên bản PHP: 8.0.30

SET SQL_MODE = "NO_AUTO_VALUE_ON_ZERO";
START TRANSACTION;
SET time_zone = "+00:00";


/*!40101 SET @OLD_CHARACTER_SET_CLIENT=@@CHARACTER_SET_CLIENT */;
/*!40101 SET @OLD_CHARACTER_SET_RESULTS=@@CHARACTER_SET_RESULTS */;
/*!40101 SET @OLD_COLLATION_CONNECTION=@@COLLATION_CONNECTION */;
/*!40101 SET NAMES utf8mb4 */;

--
-- Cơ sở dữ liệu: `quan_ly_ban_hang`
--

-- --------------------------------------------------------

--
-- Cấu trúc bảng cho bảng `chi_tiet_hoa_don`
--

CREATE TABLE `chi_tiet_hoa_don` (
  `id_chi_tiet_hoa_don` int(11) NOT NULL,
  `id_hoa_don` int(11) DEFAULT NULL,
  `id_san_pham` int(11) DEFAULT NULL,
  `so_luong` int(11) DEFAULT NULL,
  `don_gia` decimal(15,2) DEFAULT NULL,
  `thanh_tien` decimal(15,2) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Đang đổ dữ liệu cho bảng `chi_tiet_hoa_don`
--

INSERT INTO `chi_tiet_hoa_don` (`id_chi_tiet_hoa_don`, `id_hoa_don`, `id_san_pham`, `so_luong`, `don_gia`, `thanh_tien`) VALUES
(1, 1, 1, 2, 12000.00, 24000.00),
(2, 2, 5, 1, 7000.00, 7000.00),
(3, 2, 3, 1, 10000.00, 10000.00),
(4, 3, 10, 1, 25000.00, 25000.00),
(5, 3, 7, 1, 12000.00, 12000.00),
(6, 3, 4, 1, 5000.00, 5000.00),
(7, 4, 2, 1, 12000.00, 12000.00),
(8, 6, 12, 1, 300000.00, 300000.00),
(9, 7, 12, 1, 300000.00, 300000.00),
(10, 8, 12, 1, 300000.00, 300000.00);

-- --------------------------------------------------------

--
-- Cấu trúc bảng cho bảng `danh_muc`
--

CREATE TABLE `danh_muc` (
  `id_danh_muc` int(11) NOT NULL,
  `ten_danh_muc` varchar(100) NOT NULL,
  `mo_ta` varchar(255) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Đang đổ dữ liệu cho bảng `danh_muc`
--

INSERT INTO `danh_muc` (`id_danh_muc`, `ten_danh_muc`, `mo_ta`) VALUES
(1, 'Nước giải khát', 'Các loại nước ngọt, nước suối, trà'),
(2, 'Thực phẩm đóng gói', 'Mì gói, xúc xích, đồ hộp'),
(3, 'Bánh kẹo', 'Bánh quy, kẹo mút, snack');

-- --------------------------------------------------------

--
-- Cấu trúc bảng cho bảng `hoa_don`
--

CREATE TABLE `hoa_don` (
  `id_hoa_don` int(11) NOT NULL,
  `id_nguoi_dung` int(11) DEFAULT NULL,
  `ngay_ban` datetime DEFAULT current_timestamp(),
  `tong_tien` decimal(15,2) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Đang đổ dữ liệu cho bảng `hoa_don`
--

INSERT INTO `hoa_don` (`id_hoa_don`, `id_nguoi_dung`, `ngay_ban`, `tong_tien`) VALUES
(1, 2, '2026-01-21 15:43:24', 24000.00),
(2, 2, '2026-01-21 15:43:24', 17000.00),
(3, 1, '2026-01-21 15:43:24', 45000.00),
(4, 1, '2026-01-28 10:46:00', 12000.00),
(5, 1, '2026-02-07 17:49:13', 500000.00),
(6, 1, '2026-02-07 18:14:02', 300000.00),
(7, 1, '2026-02-07 18:17:12', 300000.00),
(8, 1, '2026-02-07 18:17:19', 300000.00);

-- --------------------------------------------------------

--
-- Cấu trúc bảng cho bảng `nguoi_dung`
--

CREATE TABLE `nguoi_dung` (
  `id_nguoi_dung` int(11) NOT NULL,
  `ten_dang_nhap` varchar(50) NOT NULL,
  `mat_khau` varchar(255) NOT NULL,
  `vai_tro` enum('admin','nhanvien','khachhang') DEFAULT 'khachhang'
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Đang đổ dữ liệu cho bảng `nguoi_dung`
--

INSERT INTO `nguoi_dung` (`id_nguoi_dung`, `ten_dang_nhap`, `mat_khau`, `vai_tro`) VALUES
(1, 'admin_boss', 'admin123', 'admin'),
(2, 'nv_banhang', 'nv123', 'nhanvien'),
(3, 'alex_global', 'pass123', ''),
(4, 'sarah_uk', 'pass123', ''),
(5, 'john_smith', 'pass123', ''),
(6, 'mira_korea', 'pass123', ''),
(7, 'tanaka_jp', 'pass123', ''),
(8, 'david_us', 'pass123', ''),
(9, 'lisa_sg', 'pass123', ''),
(10, 'tom_au', 'pass123', ''),
(11, 'maria_es', 'pass123', ''),
(12, 'chen_cn', 'pass123', ''),
(13, 'emily_ca', 'pass123', ''),
(14, 'liam_nz', 'pass123', ''),
(15, 'chloe_fr', 'pass123', ''),
(16, 'noah_de', 'pass123', ''),
(17, 'mia_it', 'pass123', ''),
(18, 'ethan_br', 'pass123', ''),
(19, 'sofia_mx', 'pass123', ''),
(20, 'lucas_ru', 'pass123', ''),
(21, 'olivia_th', 'pass123', ''),
(22, 'an_vietnam', 'pass123', ''),
(48, 'nguyen_van_a', '123', 'khachhang');

-- --------------------------------------------------------

--
-- Cấu trúc bảng cho bảng `san_pham`
--

CREATE TABLE `san_pham` (
  `id_san_pham` int(11) NOT NULL,
  `ten_san_pham` varchar(150) NOT NULL,
  `ma_san_pham` varchar(50) DEFAULT NULL,
  `id_danh_muc` int(11) DEFAULT NULL,
  `don_vi` varchar(50) DEFAULT NULL,
  `gia_nhap` decimal(15,2) DEFAULT NULL,
  `gia_ban` decimal(15,2) DEFAULT NULL,
  `so_luong` int(11) DEFAULT 0,
  `ngay_tao` timestamp NOT NULL DEFAULT current_timestamp(),
  `hinh_anh` varchar(255) DEFAULT 'default.png',
  `mo_ta` text DEFAULT NULL,
  `danh_gia` float DEFAULT 5
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Đang đổ dữ liệu cho bảng `san_pham`
--

INSERT INTO `san_pham` (`id_san_pham`, `ten_san_pham`, `ma_san_pham`, `id_danh_muc`, `don_vi`, `gia_nhap`, `gia_ban`, `so_luong`, `ngay_tao`, `hinh_anh`, `mo_ta`, `danh_gia`) VALUES
(1, 'Nước ngọt Coca Cola', 'COCA01', 1, 'Can', 8000.00, 12000.00, 100, '2026-01-21 08:43:24', 'Cocacola.png', 'Nước giải khát', 5),
(2, 'Nước ngọt Pepsi', 'PEPSI01', 1, 'Can', 8000.00, 12000.00, 100, '2026-01-21 08:43:24', 'Pepsi.png', 'Nước giải khát', 5),
(3, 'Nước tăng lực Sting Dâu', 'STING01', 1, 'Bottle', 7000.00, 10000.00, 50, '2026-01-21 08:43:24', 'Stringdau.png', 'Nước giải khát', 5),
(4, 'Nước tinh khiết Aquafina', 'AQUA01', 1, 'Bottle', 3500.00, 5000.00, 200, '2026-01-21 08:43:24', 'Nuocaquafina.png', 'Nước giải khát', 5),
(5, 'Bim bim Oishi Bắp', 'SNACK01', 2, 'Pack', 5000.00, 7000.00, 40, '2026-01-21 08:43:24', 'Snackphomai.png', 'Đồ ăn vặt', 5),
(6, 'Mì Hảo Hảo Tôm Chua', 'MI01', 2, 'Pack', 3500.00, 5000.00, 150, '2026-01-21 08:43:24', 'Mihaohao.png', 'Đồ ăn', 5),
(7, 'Mì Omachi Xốt Bò', 'MI02', 2, 'Cup', 8000.00, 12000.00, 60, '2026-01-21 08:43:24', 'Omachi.png', 'Đồ ăn', 5),
(8, 'Kem đánh răng P/S', 'PS01', 3, 'Tube', 25000.00, 32000.00, 30, '2026-01-21 08:43:24', 'KemPS.png', 'Đồ dùng cá nhân', 5),
(9, 'Xà bông cục Lifebuoy', 'LB01', 3, 'Bar', 10000.00, 15000.00, 45, '2026-01-21 08:43:24', 'CucLifeboy.png', 'Đồ dùng cá nhân', 5),
(10, 'Nước rửa chén Sunlight', 'SL01', 3, 'Bottle', 18000.00, 25000.00, 20, '2026-01-21 08:43:24', 'SunLight.png', 'Đồ dùng sinh hoạt', 5),
(12, 'Sữa TH True Milk', 'S01', 1, 'Lốc', 100000.00, 300000.00, 36, '2026-01-28 06:56:28', 'THTrueMilk.png', 'Thực phẩm', 1);

--
-- Chỉ mục cho các bảng đã đổ
--

--
-- Chỉ mục cho bảng `chi_tiet_hoa_don`
--
ALTER TABLE `chi_tiet_hoa_don`
  ADD PRIMARY KEY (`id_chi_tiet_hoa_don`),
  ADD KEY `id_hoa_don` (`id_hoa_don`),
  ADD KEY `id_san_pham` (`id_san_pham`);

--
-- Chỉ mục cho bảng `danh_muc`
--
ALTER TABLE `danh_muc`
  ADD PRIMARY KEY (`id_danh_muc`);

--
-- Chỉ mục cho bảng `hoa_don`
--
ALTER TABLE `hoa_don`
  ADD PRIMARY KEY (`id_hoa_don`),
  ADD KEY `id_nguoi_dung` (`id_nguoi_dung`);

--
-- Chỉ mục cho bảng `nguoi_dung`
--
ALTER TABLE `nguoi_dung`
  ADD PRIMARY KEY (`id_nguoi_dung`),
  ADD UNIQUE KEY `ten_dang_nhap` (`ten_dang_nhap`);

--
-- Chỉ mục cho bảng `san_pham`
--
ALTER TABLE `san_pham`
  ADD PRIMARY KEY (`id_san_pham`),
  ADD UNIQUE KEY `ma_san_pham` (`ma_san_pham`),
  ADD KEY `id_danh_muc` (`id_danh_muc`);

--
-- AUTO_INCREMENT cho các bảng đã đổ
--

--
-- AUTO_INCREMENT cho bảng `chi_tiet_hoa_don`
--
ALTER TABLE `chi_tiet_hoa_don`
  MODIFY `id_chi_tiet_hoa_don` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=11;

--
-- AUTO_INCREMENT cho bảng `danh_muc`
--
ALTER TABLE `danh_muc`
  MODIFY `id_danh_muc` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=15;

--
-- AUTO_INCREMENT cho bảng `hoa_don`
--
ALTER TABLE `hoa_don`
  MODIFY `id_hoa_don` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=9;

--
-- AUTO_INCREMENT cho bảng `nguoi_dung`
--
ALTER TABLE `nguoi_dung`
  MODIFY `id_nguoi_dung` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=49;

--
-- AUTO_INCREMENT cho bảng `san_pham`
--
ALTER TABLE `san_pham`
  MODIFY `id_san_pham` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=13;

--
-- Các ràng buộc cho các bảng đã đổ
--

--
-- Các ràng buộc cho bảng `chi_tiet_hoa_don`
--
ALTER TABLE `chi_tiet_hoa_don`
  ADD CONSTRAINT `chi_tiet_hoa_don_ibfk_1` FOREIGN KEY (`id_hoa_don`) REFERENCES `hoa_don` (`id_hoa_don`),
  ADD CONSTRAINT `chi_tiet_hoa_don_ibfk_2` FOREIGN KEY (`id_san_pham`) REFERENCES `san_pham` (`id_san_pham`);

--
-- Các ràng buộc cho bảng `hoa_don`
--
ALTER TABLE `hoa_don`
  ADD CONSTRAINT `hoa_don_ibfk_1` FOREIGN KEY (`id_nguoi_dung`) REFERENCES `nguoi_dung` (`id_nguoi_dung`);

--
-- Các ràng buộc cho bảng `san_pham`
--
ALTER TABLE `san_pham`
  ADD CONSTRAINT `san_pham_ibfk_1` FOREIGN KEY (`id_danh_muc`) REFERENCES `danh_muc` (`id_danh_muc`);
COMMIT;

/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
