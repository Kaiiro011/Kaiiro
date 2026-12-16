<?php
// Pengaturan koneksi database MySQL.
$host = "localhost";
$database = "pelayanan_prodi";
$username = "root";
$password = ""; // Sesuaikan jika MySQL Anda menggunakan password.

try {
    $pdo = new PDO(
        "mysql:host=$host;dbname=$database;charset=utf8mb4",
        $username,
        $password,
        [
            PDO::ATTR_ERRMODE => PDO::ERRMODE_EXCEPTION,
            PDO::ATTR_DEFAULT_FETCH_MODE => PDO::FETCH_ASSOC
        ]
    );
} catch (PDOException $error) {
    die("Koneksi database gagal. Periksa config/database.php dan pastikan database pelayanan_prodi sudah diimpor.");
}
