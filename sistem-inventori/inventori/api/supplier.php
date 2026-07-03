<?php

include "koneksi.php";

$data = [];

$query = mysqli_query(
    $conn,
    "SELECT * FROM supplier
    ORDER BY id_supplier DESC"
);

while($row = mysqli_fetch_assoc($query)){
    $data[] = $row;
}

echo json_encode($data);