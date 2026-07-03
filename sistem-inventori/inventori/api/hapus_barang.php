<?php

include "koneksi.php";

$id_barang = $_POST['id_barang'];

$query = mysqli_query(
    $conn,
    "DELETE FROM barang
    WHERE id_barang='$id_barang'"
);

echo json_encode([
    "success" => $query
]);