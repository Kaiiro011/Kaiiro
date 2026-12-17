<?php
require_once "config/database.php";
require_once "includes/auth.php";
wajibLogin();

$page = $_GET["page"] ?? "dashboard";
$halamanDiizinkan = ["dashboard", "layanan", "pengumuman", "data-pengguna", "data-akademik"];
if (!in_array($page, $halamanDiizinkan, true)) {
    http_response_code(404);
    exit("Halaman tidak ditemukan.");
}

$judul = "Dashboard";
$menuAktif = $page === "dashboard" ? "dashboard" : $page;

// Proses CRUD pengumuman hanya untuk Admin dan Operator Prodi.
if ($page === "pengumuman" && $_SERVER["REQUEST_METHOD"] === "POST") {
    wajibRole(["Admin", "Operator Prodi"]);
    verifikasiCsrf();
    $aksi = $_POST["aksi"] ?? "";
    try {
        if ($aksi === "simpan") {
            $id = filter_input(INPUT_POST, "id", FILTER_VALIDATE_INT);
            $judulInput = trim($_POST["judul"] ?? "");
            $isiInput = trim($_POST["isi"] ?? "");
            $tanggal = $_POST["tanggal"] ?? date("Y-m-d");
            if ($judulInput === "" || $isiInput === "" || !preg_match('/^\d{4}-\d{2}-\d{2}$/', $tanggal)) {
                throw new RuntimeException("Judul, isi, dan tanggal wajib diisi dengan benar.");
            }
            if ($id) {
                $q = $pdo->prepare("UPDATE pengumuman SET Judul=?, Isi_Pengumuman=?, Tanggal_Publikasi=? WHERE ID_Pengumuman=?");
                $q->execute([$judulInput, $isiInput, $tanggal, $id]);
                flash("success", "Pengumuman berhasil diperbarui.");
            } else {
                $q = $pdo->prepare("INSERT INTO pengumuman (Judul, Isi_Pengumuman, Tanggal_Publikasi, ID_Pengguna) VALUES (?, ?, ?, ?)");
                $q->execute([$judulInput, $isiInput, $tanggal, $user["ID_Pengguna"]]);
                flash("success", "Pengumuman berhasil ditambahkan.");
            }
        } elseif ($aksi === "hapus") {
            $id = filter_input(INPUT_POST, "id", FILTER_VALIDATE_INT);
            if (!$id) throw new RuntimeException("ID pengumuman tidak valid.");
            $q = $pdo->prepare("DELETE FROM pengumuman WHERE ID_Pengumuman=?");
            $q->execute([$id]);
            flash("success", "Pengumuman berhasil dihapus.");
        }
    } catch (Throwable $e) {
        flash("error", "Gagal memproses pengumuman: " . $e->getMessage());
    }
    header("Location: index.php?page=pengumuman");
    exit;
}
require "includes/header.php";

function jumlahData(PDO $pdo, string $tabel): int
{
    // Nama tabel hanya dipilih dari daftar tetap, bukan dari input pengguna.
    $daftar = ["mahasiswa", "dosen", "barang", "ruangan", "pengajuan_skripsi",
        "pengajuan_administrasi", "pengajuan_pembinaan", "pengaduan", "pengumuman"];
    if (!in_array($tabel, $daftar, true)) return 0;
    return (int)$pdo->query("SELECT COUNT(*) FROM `$tabel`")->fetchColumn();
}

$user = penggunaLogin();
$role = $user["Nama_Role"];
$nimSaya = null;
$nipSaya = null;

$stmt = $pdo->prepare("SELECT NIM FROM mahasiswa WHERE ID_Pengguna = ?");
$stmt->execute([$user["ID_Pengguna"]]);
$nimSaya = $stmt->fetchColumn() ?: null;
$stmt = $pdo->prepare("SELECT NIP FROM dosen WHERE ID_Pengguna = ?");
$stmt->execute([$user["ID_Pengguna"]]);
$nipSaya = $stmt->fetchColumn() ?: null;

if ($page === "dashboard"):
    $judul = "Dashboard";
    $total = [
        ["Mahasiswa", jumlahData($pdo, "mahasiswa"), "♙"],
        ["Dosen", jumlahData($pdo, "dosen"), "♧"],
        ["Barang", jumlahData($pdo, "barang"), "▣"],
        ["Ruangan", jumlahData($pdo, "ruangan"), "⌂"],
        ["Pengajuan Skripsi", jumlahData($pdo, "pengajuan_skripsi"), "▤"],
        ["Administrasi", jumlahData($pdo, "pengajuan_administrasi"), "▧"]
    ];
    ?>
    <div class="page-heading"><div><p class="eyebrow">RINGKASAN</p><h1>Selamat datang, <?= e($user["Nama_Tampil"]) ?>!</h1><p class="muted">Berikut ringkasan pelayanan Program Studi.</p></div><span class="date-chip"><?= date("d-m-Y") ?></span></div>
    <?php if (in_array($role, ["Admin", "Operator Prodi", "Kaprodi"], true)): ?>
        <div class="stats-grid">
            <?php foreach ($total as $item): ?>
                <div class="stat-card"><div class="stat-icon"><?= $item[2] ?></div><div><span><?= e($item[0]) ?></span><strong><?= number_format($item[1]) ?></strong></div></div>
            <?php endforeach; ?>
        </div>
    <?php else: ?>
        <div class="welcome-card"><div><p class="eyebrow">PORTAL PENGGUNA</p><h2>Semua layanan prodi dalam satu tempat.</h2><p>Gunakan menu Layanan Prodi untuk melihat informasi dan mengakses layanan yang tersedia.</p><a class="btn light" href="index.php?page=layanan">Lihat Layanan</a></div><div class="welcome-mark">P</div></div>
    <?php endif; ?>
    <div class="section-heading"><h2>Pengajuan terbaru</h2><span class="muted">Data dari database</span></div>
    <?php
    $sqlTerbaru = "SELECT 'Administrasi' AS Jenis, pa.Tanggal_Pengajuan AS Tanggal, pa.Status_Pengajuan AS Status, m.Nama AS Pemohon
                   FROM pengajuan_administrasi pa JOIN mahasiswa m ON pa.NIM=m.NIM
                   UNION ALL
                   SELECT 'Skripsi', ps.Tanggal_Pengajuan, ps.Status_Pengajuan, m.Nama
                   FROM pengajuan_skripsi ps JOIN mahasiswa m ON ps.NIM=m.NIM
                   UNION ALL
                   SELECT 'Pembinaan Lomba', pp.Tanggal_Pengajuan, pp.Status_Pengajuan, m.Nama
                   FROM pengajuan_pembinaan pp JOIN mahasiswa m ON pp.NIM=m.NIM
                   ORDER BY Tanggal DESC LIMIT 8";
    if ($role === "Mahasiswa" && $nimSaya) {
        $sqlTerbaru = "SELECT 'Administrasi' AS Jenis, pa.Tanggal_Pengajuan AS Tanggal, pa.Status_Pengajuan AS Status, m.Nama AS Pemohon
                       FROM pengajuan_administrasi pa JOIN mahasiswa m ON pa.NIM=m.NIM WHERE pa.NIM=?
                       UNION ALL
                       SELECT 'Skripsi', ps.Tanggal_Pengajuan, ps.Status_Pengajuan, m.Nama
                       FROM pengajuan_skripsi ps JOIN mahasiswa m ON ps.NIM=m.NIM WHERE ps.NIM=?
                       UNION ALL
                       SELECT 'Pembinaan Lomba', pp.Tanggal_Pengajuan, pp.Status_Pengajuan, m.Nama
                       FROM pengajuan_pembinaan pp JOIN mahasiswa m ON pp.NIM=m.NIM WHERE pp.NIM=?
                       ORDER BY Tanggal DESC LIMIT 8";
        $q = $pdo->prepare($sqlTerbaru); $q->execute([$nimSaya,$nimSaya,$nimSaya]); $terbaru=$q->fetchAll();
    } else {
        $terbaru = $pdo->query($sqlTerbaru)->fetchAll();
    }
    ?>
    <div class="table-card"><div class="table-wrap"><table><thead><tr><th>Jenis Layanan</th><th>Pemohon</th><th>Tanggal</th><th>Status</th></tr></thead><tbody>
    <?php if (!$terbaru): ?><tr><td colspan="4" class="empty">Belum ada pengajuan.</td></tr><?php endif; ?>
    <?php foreach ($terbaru as $row): ?><tr><td><?= e($row["Jenis"]) ?></td><td><?= e($row["Pemohon"]) ?></td><td><?= e($row["Tanggal"]) ?></td><td><span class="status"><?= e($row["Status"]) ?></span></td></tr><?php endforeach; ?>
    </tbody></table></div></div>
    <?php
elseif ($page === "layanan"):
    $judul = "Layanan Prodi";
    ?>
    <div class="page-heading"><div><p class="eyebrow">PELAYANAN</p><h1>Layanan Program Studi</h1><p class="muted">Daftar layanan yang memiliki dukungan tabel pada database.</p></div></div>
    <div class="service-grid">
    <?php
    $layanan = [
        ["Administrasi Prodi","Pengajuan surat dan layanan administrasi.","pengajuan_administrasi"],
        ["Pengajuan Skripsi","Pengajuan judul dan topik penelitian.","pengajuan_skripsi"],
        ["Pembinaan Lomba","Pengajuan pembinaan untuk perlombaan.","pengajuan_pembinaan"],
        ["Peminjaman Barang","Peminjaman inventaris program studi.","peminjaman_barang"],
        ["Peminjaman Ruangan","Pengajuan penggunaan ruangan.","peminjaman_ruangan"],
        ["Pengaduan","Sampaikan kendala atau pengaduan layanan.","pengaduan"]
    ];
    foreach ($layanan as $item):
    ?>
        <a class="service-card service-link" href="pengajuan.php?jenis=<?= e(['pengajuan_administrasi'=>'administrasi','pengajuan_skripsi'=>'skripsi','pengajuan_pembinaan'=>'pembinaan','peminjaman_barang'=>'barang','peminjaman_ruangan'=>'ruangan','pengaduan'=>'pengaduan'][$item[2]]) ?>"><div class="service-symbol">▤</div><h3><?= e($item[0]) ?></h3><p><?= e($item[1]) ?></p><small><?= jumlahData($pdo,$item[2]) ?> data tercatat</small><span class="service-cta">Buka layanan →</span></a>
    <?php endforeach; ?>
    </div>
    <div class="section-heading"><h2>Pengajuan Saya</h2><a class="btn" href="pengajuan.php?riwayat=1">Lihat Riwayat Pengajuan →</a></div>
    <?php
elseif ($page === "pengumuman"):
    $judul = "Pengumuman";
    $bolehKelola = in_array($role, ["Admin", "Operator Prodi"], true);
    $editId = filter_input(INPUT_GET, "edit", FILTER_VALIDATE_INT);
    $editItem = null;
    if ($bolehKelola && $editId) {
        $q = $pdo->prepare("SELECT * FROM pengumuman WHERE ID_Pengumuman=?");
        $q->execute([$editId]);
        $editItem = $q->fetch(PDO::FETCH_ASSOC) ?: null;
    }
    $pengumuman = $pdo->query("SELECT p.ID_Pengumuman,p.Judul,p.Isi_Pengumuman,p.Tanggal_Publikasi,u.Username
                               FROM pengumuman p JOIN pengguna u ON p.ID_Pengguna=u.ID_Pengguna
                               ORDER BY p.Tanggal_Publikasi DESC, p.ID_Pengumuman DESC")->fetchAll();
    ?>
    <div class="page-heading"><div><p class="eyebrow">INFORMASI</p><h1>Pengumuman Prodi</h1><p class="muted">Informasi resmi program studi.</p></div>
    <?php if ($bolehKelola): ?><a class="btn primary" href="index.php?page=pengumuman#form-pengumuman">+ Tambah Pengumuman</a><?php endif; ?></div>
    <?php if ($bolehKelola): ?>
    <div class="form-card" id="form-pengumuman" style="margin-bottom:22px">
        <h2><?= $editItem ? "Edit Pengumuman" : "Tambah Pengumuman" ?></h2>
        <form method="post" action="index.php?page=pengumuman">
            <input type="hidden" name="csrf_token" value="<?= e(csrfToken()) ?>">
            <input type="hidden" name="aksi" value="simpan">
            <input type="hidden" name="id" value="<?= e($editItem["ID_Pengumuman"] ?? "") ?>">
            <div class="form-group"><label>Judul Pengumuman</label><input name="judul" maxlength="150" required value="<?= e($editItem["Judul"] ?? "") ?>" placeholder="Masukkan judul pengumuman"></div>
            <div class="form-group"><label>Isi Pengumuman</label><textarea name="isi" rows="4" required placeholder="Tulis isi pengumuman"><?= e($editItem["Isi_Pengumuman"] ?? "") ?></textarea></div>
            <div class="form-group"><label>Tanggal Publikasi</label><input type="date" name="tanggal" required value="<?= e($editItem["Tanggal_Publikasi"] ?? date("Y-m-d")) ?>"></div>
            <div class="form-actions"><button class="btn primary" type="submit"><?= $editItem ? "Simpan Perubahan" : "Terbitkan Pengumuman" ?></button><?php if ($editItem): ?><a class="btn" href="index.php?page=pengumuman">Batal</a><?php endif; ?></div>
        </form>
    </div>
    <?php endif; ?>
    <?php if (!$pengumuman): ?><div class="empty-card">Belum ada pengumuman.</div><?php endif; ?>
    <?php foreach ($pengumuman as $item): ?><article class="announcement"><div class="announcement-date"><?= e($item["Tanggal_Publikasi"]) ?></div><div class="announcement-body"><h3><?= e($item["Judul"]) ?></h3><p><?= nl2br(e($item["Isi_Pengumuman"])) ?></p><small>Dipublikasikan oleh <?= e($item["Username"]) ?></small>
    <?php if ($bolehKelola): ?><div class="form-actions"><a class="btn small" href="index.php?page=pengumuman&edit=<?= e($item["ID_Pengumuman"]) ?>#form-pengumuman">Edit</a><form method="post" action="index.php?page=pengumuman" onsubmit="return confirm('Yakin ingin menghapus pengumuman ini?')"><input type="hidden" name="csrf_token" value="<?= e(csrfToken()) ?>"><input type="hidden" name="aksi" value="hapus"><input type="hidden" name="id" value="<?= e($item["ID_Pengumuman"]) ?>"><button class="btn small danger" type="submit">Hapus</button></form></div><?php endif; ?>
    </div></article><?php endforeach; ?>
    <?php
elseif ($page === "data-pengguna"):
    wajibRole(["Admin","Operator Prodi","Kaprodi"]);
    $judul = "Data Pengguna";
    $data = $pdo->query("SELECT p.ID_Pengguna,p.Username,p.Email,p.Status_Akun,r.Nama_Role
                         FROM pengguna p JOIN role r ON p.ID_Role=r.ID_Role ORDER BY p.ID_Pengguna")->fetchAll();
    ?>
    <div class="page-heading"><div><p class="eyebrow">MASTER DATA</p><h1>Data Pengguna</h1><p class="muted">Daftar akun dan peran yang tersimpan di database.</p></div></div>
    <div class="table-card"><div class="table-wrap"><table><thead><tr><th>ID</th><th>Username</th><th>Email</th><th>Role</th><th>Status</th></tr></thead><tbody>
    <?php foreach ($data as $row): ?><tr><td><?= e($row["ID_Pengguna"]) ?></td><td><?= e($row["Username"]) ?></td><td><?= e($row["Email"]) ?></td><td><?= e($row["Nama_Role"]) ?></td><td><span class="status"><?= e($row["Status_Akun"]) ?></span></td></tr><?php endforeach; ?>
    </tbody></table></div></div>
    <div class="notice">Tahap ini menampilkan data pengguna. Form tambah, edit, dan hapus akun akan ditambahkan setelah alur pembuatan akun dan relasi ke mahasiswa/dosen diterapkan.</div>
    <?php
elseif ($page === "data-akademik"):
    wajibRole(["Admin","Operator Prodi","Kaprodi"]);
    $judul = "Data Akademik";
    $mahasiswa = $pdo->query("SELECT m.NIM,m.Nama,m.Angkatan,p.Nama_Prodi FROM mahasiswa m JOIN prodi p ON m.ID_Prodi=p.ID_Prodi ORDER BY m.NIM")->fetchAll();
    $dosen = $pdo->query("SELECT d.NIP,d.Nama_Dosen,d.Nomor_Telefon,p.Nama_Prodi FROM dosen d JOIN prodi p ON d.ID_Prodi=p.ID_Prodi ORDER BY d.NIP")->fetchAll();
    ?>
    <div class="page-heading"><div><p class="eyebrow">DATA AKADEMIK</p><h1>Mahasiswa dan Dosen</h1><p class="muted">Data akademik beserta program studi masing-masing.</p></div></div>
    <div class="section-heading"><h2>Mahasiswa</h2></div>
    <div class="table-card"><div class="table-wrap"><table><thead><tr><th>NIM</th><th>Nama</th><th>Angkatan</th><th>Program Studi</th></tr></thead><tbody><?php foreach($mahasiswa as $m): ?><tr><td><?=e($m["NIM"])?></td><td><?=e($m["Nama"])?></td><td><?=e($m["Angkatan"])?></td><td><?=e($m["Nama_Prodi"])?></td></tr><?php endforeach; ?></tbody></table></div></div>
    <div class="section-heading"><h2>Dosen</h2></div>
    <div class="table-card"><div class="table-wrap"><table><thead><tr><th>NIP</th><th>Nama</th><th>Telepon</th><th>Program Studi</th></tr></thead><tbody><?php foreach($dosen as $d): ?><tr><td><?=e($d["NIP"])?></td><td><?=e($d["Nama_Dosen"])?></td><td><?=e($d["Nomor_Telefon"])?></td><td><?=e($d["Nama_Prodi"])?></td></tr><?php endforeach; ?></tbody></table></div></div>
    <?php
endif;
require "includes/footer.php";
