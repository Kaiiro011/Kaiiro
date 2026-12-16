
<?php
if (PHP_SAPI !== "cli") {
    exit("Jalankan melalui terminal.");
}

require_once __DIR__ . "/config/database.php";

$password = "password";
$hash = password_hash($password, PASSWORD_DEFAULT);

$stmt = $pdo->prepare(
    "UPDATE pengguna SET Password = :password WHERE Username = :username"
);

$stmt->execute([
    "password" => $hash,
    "username" => "deden"
]);

echo "Password deden berhasil diperbarui.";
