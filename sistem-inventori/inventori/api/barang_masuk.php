<?php
header("Access-Control-Allow-Origin: *");
header("Access-Control-Allow-Headers: *");
header("Access-Control-Allow-Methods: GET, POST, OPTIONS");
header("Content-Type: application/json");

include "koneksi.php";

$query = mysqli_query($conn, "
    SELECT 
        bm.id_masuk,
        bm.id_barang,
        b.nama_barang,
        bm.jumlah,
        bm.tanggal
    FROM barang_masuk bm
    JOIN barang b ON bm.id_barang = b.id_barang
    ORDER BY bm.id_masuk DESC
");

$data = [];

while ($row = mysqli_fetch_assoc($query)) {
    $data[] = $row;
}

echo json_encode($data);
?>