<?php
header("Access-Control-Allow-Origin: *");
header("Access-Control-Allow-Headers: *");
header("Access-Control-Allow-Methods: GET, POST, OPTIONS");
header("Content-Type: application/json");

include "koneksi.php";

$query = mysqli_query($conn, "
    SELECT 
        bk.id_keluar,
        bk.id_barang,
        b.nama_barang,
        bk.jumlah,
        bk.tanggal
    FROM barang_keluar bk
    JOIN barang b ON bk.id_barang = b.id_barang
    ORDER BY bk.id_keluar DESC
");

$data = [];

while ($row = mysqli_fetch_assoc($query)) {
    $data[] = $row;
}

echo json_encode($data);
?>