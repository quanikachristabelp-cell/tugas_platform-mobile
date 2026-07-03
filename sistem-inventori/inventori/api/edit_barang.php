<?php

include "koneksi.php";

$id_barang   = $_POST['id_barang'];
$nama_barang = $_POST['nama_barang'];
$id_kategori = $_POST['id_kategori'];
$id_supplier = $_POST['id_supplier'];
$stok        = $_POST['stok'];
$harga       = $_POST['harga'];

$query = mysqli_query(
    $conn,
    "UPDATE barang
    SET
        nama_barang = '$nama_barang',
        id_kategori = '$id_kategori',
        id_supplier = '$id_supplier',
        stok        = '$stok',
        harga       = '$harga'
    WHERE id_barang = '$id_barang'"
);

echo json_encode([
    "success" => $query
]);