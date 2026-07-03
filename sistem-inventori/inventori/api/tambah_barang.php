<?php

include "koneksi.php";

$nama_barang = $_POST['nama_barang'];
$id_kategori = $_POST['id_kategori'];
$id_supplier = $_POST['id_supplier'];
$stok        = $_POST['stok'];
$harga       = $_POST['harga'];

$query = mysqli_query(
    $conn,
    "INSERT INTO barang
    (
        nama_barang,
        id_kategori,
        id_supplier,
        stok,
        harga
    )
    VALUES
    (
        '$nama_barang',
        '$id_kategori',
        '$id_supplier',
        '$stok',
        '$harga'
    )"
);

echo json_encode([
    "success" => $query
]);