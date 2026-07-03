<?php
header("Access-Control-Allow-Origin: *");
header("Access-Control-Allow-Headers: *");
header("Access-Control-Allow-Methods: POST, OPTIONS");
header("Content-Type: application/json");

include "koneksi.php";

$id_barang = $_POST['id_barang'] ?? '';
$jumlah = $_POST['jumlah'] ?? '';
$tanggal = $_POST['tanggal'] ?? date("Y-m-d");

if ($id_barang == '' || $jumlah == '') {
    echo json_encode([
        "success" => false,
        "message" => "Data tidak lengkap"
    ]);
    exit;
}

mysqli_begin_transaction($conn);

$insert = mysqli_query($conn, "
    INSERT INTO barang_masuk (id_barang, jumlah, tanggal)
    VALUES ('$id_barang', '$jumlah', '$tanggal')
");

$update = mysqli_query($conn, "
    UPDATE barang 
    SET stok = stok + $jumlah
    WHERE id_barang = '$id_barang'
");

if ($insert && $update) {
    mysqli_commit($conn);
    echo json_encode([
        "success" => true,
        "message" => "Barang masuk berhasil disimpan"
    ]);
} else {
    mysqli_rollback($conn);
    echo json_encode([
        "success" => false,
        "message" => "Gagal menyimpan barang masuk"
    ]);
}
?>