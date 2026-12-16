<?php
require_once __DIR__ . "/auth.php";
wajibLogin();
$user = penggunaLogin();
$role = $user["Nama_Role"] ?? "";
$namaTampil = $user["Nama_Tampil"] ?? $user["Username"];
?>
<!DOCTYPE html>
<html lang="id">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title><?= e($judul ?? "Dashboard") ?> | Pelayanan Prodi</title>
    <link rel="stylesheet" href="assets/css/style.css">
</head>
<body>
<div class="app">
    <aside class="sidebar" id="sidebar">
        <div class="brand">
            <div><strong>SI Pelayanan</strong><small>Program Studi</small></div>
        </div>
        <div class="side-label">MENU UTAMA</div>
        <nav class="menu">
            <a class="<?= ($menuAktif ?? '') === 'dashboard' ? 'active' : '' ?>" href="index.php">▦ <span>Dashboard</span></a>
            <a href="index.php?page=layanan">▤ <span>Layanan Prodi</span></a>
            <a href="pengajuan.php?riwayat=1">◷ <span>Riwayat Pengajuan</span></a>
            <a href="index.php?page=pengumuman">◷ <span>Pengumuman</span></a>
            <?php if (in_array($role, ["Admin", "Operator Prodi", "Kaprodi"], true)): ?>
                <div class="side-label">PENGELOLAAN</div>
                <a href="index.php?page=data-pengguna">♙ <span>Data Pengguna</span></a>
                <a href="index.php?page=data-akademik">▣ <span>Data Akademik</span></a>
            <?php endif; ?>
            <?php if (in_array($role, ["Admin", "Operator Prodi"], true)): ?>
                <a href="master.php">⚙ <span>Data Master</span></a>
            <?php endif; ?>
            <?php if ($role === "Mahasiswa"): ?>
                <div class="side-label">LAYANAN MAHASISWA</div>
                <a href="index.php?page=layanan">＋ <span>Buat Pengajuan</span></a>
            <?php endif; ?>
        </nav>
        <div class="sidebar-bottom">
            <div class="user-mini">
                <div class="avatar"><?= e(strtoupper(substr($namaTampil, 0, 1))) ?></div>
                <div><strong><?= e($namaTampil) ?></strong><small><?= e($role) ?></small></div>
            </div>
            <form method="post" action="logout.php"><input type="hidden" name="csrf_token" value="<?= e(csrfToken()) ?>"><button class="logout-link" type="submit">↪ Keluar</button></form>
        </div>
    </aside>
    <main class="main">
        <header class="topbar">
            <button class="menu-toggle" id="menuToggle" aria-label="Buka menu">☰</button>
            <div><span class="topbar-title">Sistem Informasi Pelayanan Program Studi</span><small>Ilmu Komputer</small></div>
            <div class="topbar-user"><?= e($namaTampil) ?> <span class="role-pill"><?= e($role) ?></span></div>
        </header>
        <section class="content">
            <?php tampilFlash(); ?>
