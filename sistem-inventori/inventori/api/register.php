<?php
error_reporting(0);
ini_set('display_errors', 0);

header("Access-Control-Allow-Origin: *");
header("Access-Control-Allow-Headers: *");
header("Access-Control-Allow-Methods: POST, GET, OPTIONS");
header("Content-Type: application/json");

if ($_SERVER['REQUEST_METHOD'] == 'OPTIONS') {
    echo json_encode(["status" => true]);
    exit;
}

include "koneksi.php";

$nama     = $_POST['nama'] ?? '';
$username = $_POST['username'] ?? '';
$password = $_POST['password'] ?? '';
$role     = $_POST['role'] ?? 'petugas';

if ($nama == '' || $username == '' || $password == '') {
    echo json_encode([
        "status" => false,
        "message" => "Semua data wajib diisi"
    ]);
    exit;
}

$nama = mysqli_real_escape_string($conn, $nama);
$username = mysqli_real_escape_string($conn, $username);
$password = mysqli_real_escape_string($conn, $password);
$role = mysqli_real_escape_string($conn, $role);

if ($role != 'admin' && $role != 'petugas') {
    $role = 'petugas';
}

$cek = mysqli_query(
    $conn,
    "SELECT * FROM users WHERE username='$username' LIMIT 1"
);

if (mysqli_num_rows($cek) > 0) {
    echo json_encode([
        "status" => false,
        "message" => "Username sudah digunakan"
    ]);
    exit;
}

$query = mysqli_query(
    $conn,
    "INSERT INTO users (nama, username, password, role)
     VALUES ('$nama', '$username', '$password', '$role')"
);

if ($query) {
    echo json_encode([
        "status" => true,
        "message" => "Register berhasil"
    ]);
} else {
    echo json_encode([
        "status" => false,
        "message" => "Register gagal"
    ]);
}

exit;
?>