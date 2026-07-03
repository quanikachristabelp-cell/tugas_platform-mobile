<?php

include "koneksi.php";

$id_kategori = $_POST['id_kategori'];

$query = mysqli_query(
    $conn,
    "DELETE FROM kategori
    WHERE id_kategori='$id_kategori'"
);

echo json_encode([
    "success" => $query
]);