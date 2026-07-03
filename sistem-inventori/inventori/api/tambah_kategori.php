<?php

include "koneksi.php";

$nama_kategori = $_POST['nama_kategori'];

$query = mysqli_query(
    $conn,
    "INSERT INTO kategori
    (
        nama_kategori
    )
    VALUES
    (
        '$nama_kategori'
    )"
);

echo json_encode([
    "success" => $query
]);