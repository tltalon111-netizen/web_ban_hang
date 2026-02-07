<?php
require 'db.php'; // Gọi file kết nối (cùng nằm trong thư mục api)

// 1. Tính tổng doanh thu (Cộng cột tong_tien)
$sql1 = "SELECT SUM(tong_tien) as doanh_thu FROM hoa_don";
$rs1 = $conn->query($sql1);
$row1 = $rs1->fetch_assoc();
$doanh_thu = $row1['doanh_thu'] ? $row1['doanh_thu'] : 0;

// 2. Đếm tổng số đơn hàng
$sql2 = "SELECT COUNT(*) as don_hang FROM hoa_don";
$rs2 = $conn->query($sql2);
$row2 = $rs2->fetch_assoc();
$don_hang = $row2['don_hang'];

// 3. Đếm tổng số sản phẩm
$sql3 = "SELECT COUNT(*) as san_pham FROM san_pham";
$rs3 = $conn->query($sql3);
$row3 = $rs3->fetch_assoc();
$san_pham = $row3['san_pham'];

// Trả về kết quả dạng JSON
echo json_encode([
    'doanh_thu' => $doanh_thu,
    'don_hang' => $don_hang,
    'san_pham' => $san_pham
]);
?>