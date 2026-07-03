<?php

include "koneksi.php";

$data = [];

$query = mysqli_query($conn,"
SELECT
    barang.id_barang,
    barang.nama_barang,
    barang.id_kategori,
    barang.id_supplier,
    barang.stok,
    barang.harga,
    kategori.nama_kategori,
    supplier.nama_supplier

FROM barang

LEFT JOIN kategori
ON barang.id_kategori = kategori.id_kategori

LEFT JOIN supplier
ON barang.id_supplier = supplier.id_supplier

ORDER BY barang.id_barang DESC
");

while($row = mysqli_fetch_assoc($query)){
    $data[] = $row;
}

echo json_encode($data);
?>