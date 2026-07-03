<?php

include "koneksi.php";

$id_supplier   = $_POST['id_supplier'];
$nama_supplier = $_POST['nama_supplier'];
$alamat        = $_POST['alamat'];
$telepon       = $_POST['telepon'];

$query = mysqli_query(
    $conn,
    "UPDATE supplier
    SET
        nama_supplier='$nama_supplier',
        alamat='$alamat',
        telepon='$telepon'
    WHERE id_supplier='$id_supplier'"
);

echo json_encode([
    "success" => $query
]);