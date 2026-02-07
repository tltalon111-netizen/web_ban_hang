<?php
require 'db.php';
$action = $_POST['action'] ?? '';

if ($action == 'fetch') {
    $sql = "SELECT * FROM san_pham ORDER BY id_san_pham DESC";
    $result = $conn->query($sql); $data = [];
    while ($row = $result->fetch_assoc()) { $data[] = $row; }
    echo json_encode($data);
}

if ($action == 'fetch_one') {
    $id = $_POST['id'];
    $sql = "SELECT * FROM san_pham WHERE id_san_pham = $id";
    echo json_encode($conn->query($sql)->fetch_assoc());
}

if ($action == 'insert') {
    $hinh = 'default.png';
    if(isset($_FILES['hinh_anh']) && $_FILES['hinh_anh']['name'] != '') {
        $hinh = time() . '_' . $_FILES['hinh_anh']['name'];
        move_uploaded_file($_FILES['hinh_anh']['tmp_name'], "../uploads/products/" . $hinh);
    }
    $sql = "INSERT INTO san_pham (ten_san_pham, ma_san_pma_san_pham, gia_ban, so_luong, hinh_anh, mo_ta, danh_gia, id_danh_muc) VALUES (?, ?, ?, ?, ?, ?, 5, ?)";
    $stmt = $conn->prepare($sql);
    $stmt->bind_param("ssdissi", $_POST['ten'], $_POST['ma'], $_POST['gia_ban'], $_POST['so_luong'], $hinh, $_POST['mo_ta'], $_POST['id_danh_muc']);
    echo $stmt->execute() ? "Success" : $conn->error;
}

if ($action == 'update') {
    $id = $_POST['id_san_pham'];
    $hinh_sql = ""; $types = "ssdii"; 
    $params = [$_POST['ten'], $_POST['ma'], $_POST['gia_ban'], $_POST['so_luong'], $id];

    if(isset($_FILES['hinh_anh']) && $_FILES['hinh_anh']['name'] != '') {
        $hinh = time() . '_' . $_FILES['hinh_anh']['name'];
        move_uploaded_file($_FILES['hinh_anh']['tmp_name'], "../uploads/products/" . $hinh);
        $hinh_sql = ", hinh_anh='$hinh'";
    }
    $sql = "UPDATE san_pham SET ten_san_pham=?, ma_san_pma_san_pham=?, gia_ban=?, so_luong=? $hinh_sql WHERE id_san_pham=?";
    $stmt = $conn->prepare($sql); $stmt->bind_param($types, ...$params);
    echo $stmt->execute() ? "Success" : $conn->error;
}

if ($action == 'delete') {
    $id = $_POST['id_san_pham'];
    $conn->query("DELETE FROM san_pham WHERE id_san_pham = $id");
}

if ($action == 'update_rating') {
    $id = $_POST['id']; $score = $_POST['score'];
    $conn->query("UPDATE san_pham SET danh_gia = $score WHERE id_san_pham = $id");
}
?>