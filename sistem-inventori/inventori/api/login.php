<?php
header("Access-Control-Allow-Origin: *");
header("Access-Control-Allow-Headers: *");
header("Access-Control-Allow-Methods: POST, GET, OPTIONS");
header("Content-Type: application/json");

if ($_SERVER['REQUEST_METHOD'] == 'OPTIONS') {
    echo json_encode(["status" => true]);
    exit;
}

include "koneksi.php";

$username = isset($_POST['username']) ? $_POST['username'] : '';
$password = isset($_POST['password']) ? $_POST['password'] : '';

if ($username == '' || $password == '') {
    echo json_encode([
        "status" => false,
        "message" => "Username dan password wajib diisi"
    ]);
    exit;
}

$username = mysqli_real_escape_string($conn, $username);

$sql = "SELECT * FROM users WHERE username='$username' LIMIT 1";
$query = mysqli_query($conn, $sql);

if (!$query) {
    echo json_encode([
        "status" => false,
        "message" => "Query gagal"
    ]);
    exit;
}

if (mysqli_num_rows($query) == 0) {
    echo json_encode([
        "status" => false,
        "message" => "Username tidak ditemukan"
    ]);
    exit;
}

$data = mysqli_fetch_assoc($query);

if ($password == $data['password']) {
    echo json_encode([
        "status" => true,
        "message" => "Login berhasil",
        "data" => [
            "id_user" => $data['id_user'],
            "nama" => $data['nama'],
            "username" => $data['username'],
            "role" => $data['role']
        ]
    ]);
    exit;
}

echo json_encode([
    "status" => false,
    "message" => "Password salah"
]);
exit;
?>