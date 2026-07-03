<?php

include "koneksi.php";

$id_supplier = $_POST['id_supplier'];

$query = mysqli_query(
    $conn,
    "DELETE FROM supplier
    WHERE id_supplier='$id_supplier'"
);

echo json_encode([
    "success" => $query
]);