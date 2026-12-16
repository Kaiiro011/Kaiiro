<?php
// Session aman: cookie hanya dikirim melalui HTTP, tidak dapat dibaca JavaScript.
if (session_status() === PHP_SESSION_NONE) {
    $secure = (!empty($_SERVER['HTTPS']) && $_SERVER['HTTPS'] !== 'off');
    session_set_cookie_params(['httponly' => true, 'samesite' => 'Lax', 'secure' => $secure, 'path' => '/']);
    session_start();
}
function wajibLogin(): void {
    if (empty($_SESSION['pengguna'])) { header('Location: login.php'); exit; }
}
function wajibRole(array $roles): void {
    wajibLogin();
    if (!in_array($_SESSION['pengguna']['Nama_Role'] ?? '', $roles, true)) {
        http_response_code(403); exit('Akses ditolak. Anda tidak memiliki hak untuk membuka halaman ini.');
    }
}
function penggunaLogin(): array { return $_SESSION['pengguna'] ?? []; }
function e($nilai): string { return htmlspecialchars((string)($nilai ?? ''), ENT_QUOTES | ENT_SUBSTITUTE, 'UTF-8'); }
function csrfToken(): string {
    if (empty($_SESSION['csrf_token'])) $_SESSION['csrf_token'] = bin2hex(random_bytes(32));
    return $_SESSION['csrf_token'];
}
function verifikasiCsrf(): void {
    $token = $_POST['csrf_token'] ?? '';
    if (!is_string($token) || !hash_equals($_SESSION['csrf_token'] ?? '', $token)) {
        http_response_code(419); exit('Sesi formulir tidak valid atau kedaluwarsa. Muat ulang halaman lalu coba kembali.');
    }
}
function flash(string $jenis, string $pesan): void { $_SESSION['flash'] = ['jenis'=>$jenis, 'pesan'=>$pesan]; }
function tampilFlash(): void {
    if (!empty($_SESSION['flash'])) { $f=$_SESSION['flash']; echo '<div class="alert '.e($f['jenis']).'">'.e($f['pesan']).'</div>'; unset($_SESSION['flash']); }
}
