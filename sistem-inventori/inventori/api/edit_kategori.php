<?php

include "koneksi.php";

$id_kategori   = $_POST['id_kategori'];
$nama_kategori = $_POST['nama_kategori'];

$query = mysqli_query(
    $conn,
    "UPDATE kategori
    SET
        nama_kategori='$nama_kategori'
    WHERE id_kategori='$id_kategori'"
);

echo json_encode([
    "success" => $query
]);