<?php
// Jalankan sekali melalui terminal: php setup_password.php
// Script ini hanya mengganti password contoh yang masih berupa placeholder.
if (PHP_SAPI !== "cli") {
    http_response_code(403);
    exit("Jalankan file ini melalui terminal/Command Prompt, bukan browser.");
}
require_once __DIR__ . "/config/database.php";

$passwordAwal = "Belajar123!"; // Ganti dengan password awal yang diinginkan 
$hash = password_hash($passwordAwal, PASSWORD_DEFAULT);

$stmt = $pdo->prepare("UPDATE pengguna SET Password = :password WHERE Password LIKE 'contoh_hash_%'");
$stmt->execute(["password" => $hash]);

echo "Selesai. Jumlah akun yang diubah: " . $stmt->rowCount() . PHP_EOL;
echo "Password awal seluruh akun contoh: " . $passwordAwal . PHP_EOL;
echo "Segera ganti password akun setelah login." . PHP_EOL;
