
<?php
if (PHP_SAPI !== "cli") {
    http_response_code(403);
    exit("Jalankan melalui terminal Laragon.");
}

require_once __DIR__ . "/config/database.php";

$passwordBaru = "password";
$hash = password_hash($passwordBaru, PASSWORD_DEFAULT);

try {
    $pdo->beginTransaction();

    $stmt = $pdo->prepare(
        "UPDATE pengguna SET Password = :password"
    );

    $stmt->execute(["password" => $hash]);

    $jumlah = $stmt->rowCount();

    $pdo->commit();

    echo "BERHASIL!\n";
    echo "Jumlah akun yang diperbarui: " . $jumlah . "\n";
    echo "Password semua akun: " . $passwordBaru . "\n";

} catch (Throwable $e) {
    if ($pdo->inTransaction()) {
        $pdo->rollBack();
    }

    echo "GAGAL: " . $e->getMessage() . "\n";
}
