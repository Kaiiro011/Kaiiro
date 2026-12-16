<?php
require_once __DIR__ . '/config/database.php';
require_once __DIR__ . '/includes/auth.php';
if (isset($_SESSION['pengguna'])) { header('Location: index.php'); exit; }
$pesan = '';
if ($_SERVER['REQUEST_METHOD'] === 'POST') {
    verifikasiCsrf();
    $usernameInput = trim($_POST['username'] ?? '');
    $passwordInput = $_POST['password'] ?? '';
    if ($usernameInput === '' || $passwordInput === '') $pesan = 'Username dan password wajib diisi.';
    else {
        $q=$pdo->prepare("SELECT p.ID_Pengguna,p.Username,p.Email,p.Password,p.Status_Akun,r.Nama_Role,m.Nama AS Nama_Mahasiswa,d.Nama_Dosen FROM pengguna p JOIN role r ON p.ID_Role=r.ID_Role LEFT JOIN mahasiswa m ON m.ID_Pengguna=p.ID_Pengguna LEFT JOIN dosen d ON d.ID_Pengguna=p.ID_Pengguna WHERE p.Username=:username LIMIT 1");
        $q->execute(['username'=>$usernameInput]); $akun=$q->fetch();
        if ($akun && $akun['Status_Akun']==='Aktif' && password_verify($passwordInput,$akun['Password'])) {
            session_regenerate_id(true);
            $_SESSION['pengguna']=['ID_Pengguna'=>$akun['ID_Pengguna'],'Username'=>$akun['Username'],'Email'=>$akun['Email'],'Nama_Role'=>$akun['Nama_Role'],'Nama_Tampil'=>$akun['Nama_Mahasiswa'] ?: ($akun['Nama_Dosen'] ?: $akun['Username'])];
            unset($_SESSION['csrf_token']); header('Location: index.php'); exit;
        }
        $pesan='Login gagal. Periksa username, password, atau status akun.';
    }
}
?>
<!DOCTYPE html><html lang="id"><head><meta charset="UTF-8"><meta name="viewport" content="width=device-width, initial-scale=1"><title>Login | Pelayanan Prodi</title><link rel="stylesheet" href="assets/css/style.css"></head><body class="login-page"><div class="login-card"><div class="login-logo">P</div><p class="eyebrow">SISTEM INFORMASI</p><h1>Pelayanan Program Studi</h1><p class="muted">Silakan masuk menggunakan akun yang terdaftar.</p><?php if($pesan!==''):?><div class="alert error"><?=e($pesan)?></div><?php endif;?><form method="post" autocomplete="on"><input type="hidden" name="csrf_token" value="<?=e(csrfToken())?>"><label>Username</label><input type="text" name="username" maxlength="50" required autofocus><label>Password</label><input type="password" name="password" required><button class="btn primary full" type="submit">Masuk ke Sistem</button></form><p class="login-note">Akun harus berstatus Aktif dan password sudah diinisialisasi.</p></div></body></html>
