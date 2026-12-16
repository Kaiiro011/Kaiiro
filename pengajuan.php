<?php
require_once __DIR__ . '/config/database.php';
require_once __DIR__ . '/includes/auth.php';
wajibLogin();
$user = penggunaLogin();
$role = $user['Nama_Role'] ?? '';
$isPengelola = in_array($role, ['Admin','Operator Prodi','Kaprodi'], true);
$stmt = $pdo->prepare('SELECT NIM, Nama FROM mahasiswa WHERE ID_Pengguna = ?');
$stmt->execute([$user['ID_Pengguna']]);
$mahasiswaSaya = $stmt->fetch();
$jenis = $_GET['jenis'] ?? '';
$riwayat = isset($_GET['riwayat']);
$judulHalaman = 'Pengajuan Layanan';
$layanan = [
 'administrasi'=>['nama'=>'Administrasi Prodi','deskripsi'=>'Ajukan surat atau layanan administrasi.'],
 'skripsi'=>['nama'=>'Pengajuan Skripsi','deskripsi'=>'Ajukan judul dan topik penelitian skripsi.'],
 'pembinaan'=>['nama'=>'Pembinaan Lomba','deskripsi'=>'Ajukan pendampingan untuk mengikuti perlombaan.'],
 'barang'=>['nama'=>'Peminjaman Barang','deskripsi'=>'Ajukan peminjaman inventaris program studi.'],
 'ruangan'=>['nama'=>'Peminjaman Ruangan','deskripsi'=>'Ajukan penggunaan ruangan program studi.'],
 'pengaduan'=>['nama'=>'Pengaduan','deskripsi'=>'Sampaikan kendala atau pengaduan layanan.']
];
if (!$riwayat && !isset($layanan[$jenis])) { header('Location: index.php?page=layanan'); exit; }
if (!$isPengelola && !$mahasiswaSaya) { http_response_code(403); exit('Akun ini belum terhubung dengan data mahasiswa. Hubungi operator prodi.'); }

if ($_SERVER['REQUEST_METHOD'] === 'POST') {
    verifikasiCsrf();
    if (isset($_POST['ubah_status'])) {
        if (!$isPengelola) { http_response_code(403); exit('Akses ditolak.'); }
        $map = [
          'administrasi'=>['pengajuan_administrasi','ID_Pengajuan_Administrasi','Status_Pengajuan',['Menunggu','Diproses','Disetujui','Ditolak']],
          'skripsi'=>['pengajuan_skripsi','ID_Pengajuan','Status_Pengajuan',['Menunggu','Diterima','Ditolak']],
          'pembinaan'=>['pengajuan_pembinaan','ID_Pengajuan_Pembinaan','Status_Pengajuan',['Menunggu','Diterima','Ditolak']],
          'barang'=>['peminjaman_barang','ID_Peminjaman_Barang','Status_Peminjaman',['Menunggu','Disetujui','Dipinjam','Dikembalikan','Ditolak']],
          'ruangan'=>['peminjaman_ruangan','ID_Peminjaman_Ruangan','Status_Peminjaman',['Menunggu','Disetujui','Ditolak','Selesai']],
          'pengaduan'=>['pengaduan','ID_Pengaduan','Status_Pengaduan',['Menunggu','Diproses','Selesai','Ditolak']]
        ];
        $k = $_POST['jenis'] ?? ''; $id = filter_var($_POST['id'] ?? null, FILTER_VALIDATE_INT); $status = $_POST['status'] ?? '';
        if (isset($map[$k]) && $id && in_array($status, $map[$k][3], true)) {
            [$tabel,$kolomId,$kolomStatus] = $map[$k];
            $q = $pdo->prepare("UPDATE `$tabel` SET `$kolomStatus`=? WHERE `$kolomId`=?"); $q->execute([$status,$id]);
            flash('success','Status pengajuan berhasil diperbarui.');
        }
        header('Location: pengajuan.php?riwayat=1'); exit;
    }
    if (!$mahasiswaSaya) { http_response_code(403); exit('Hanya mahasiswa yang dapat membuat pengajuan.'); }
    $nim = (int)$mahasiswaSaya['NIM'];
    try {
      switch ($jenis) {
        case 'administrasi':
          $idJenis=(int)($_POST['id_jenis']??0); $keperluan=trim($_POST['keperluan']??'');
          if (!$idJenis || $keperluan==='') throw new RuntimeException('Pilih jenis administrasi dan isi keperluan.');
          $q=$pdo->prepare('INSERT INTO pengajuan_administrasi (Tanggal_Pengajuan,Keperluan,Status_Pengajuan,ID_Jenis_Administrasi,NIM) VALUES (CURDATE(),?,\'Menunggu\',?,?)'); $q->execute([$keperluan,$idJenis,$nim]); break;
        case 'skripsi':
          $judul=trim($_POST['judul_skripsi']??''); $topik=(int)($_POST['id_topik']??0);
          if ($judul==='' || !$topik) throw new RuntimeException('Isi judul skripsi dan pilih topik.');
          $q=$pdo->prepare('INSERT INTO pengajuan_skripsi (Judul_Skripsi,Tanggal_Pengajuan,Status_Pengajuan,NIM,ID_Topik) VALUES (?,CURDATE(),\'Menunggu\',?,?)'); $q->execute([$judul,$nim,$topik]); break;
        case 'pembinaan':
          $lomba=(int)($_POST['id_lomba']??0); if (!$lomba) throw new RuntimeException('Pilih perlombaan terlebih dahulu.');
          $q=$pdo->prepare('INSERT INTO pengajuan_pembinaan (Tanggal_Pengajuan,Status_Pengajuan,NIM,ID_Lomba) VALUES (CURDATE(),\'Menunggu\',?,?)'); $q->execute([$nim,$lomba]); break;
        case 'barang':
          $barang=(int)($_POST['id_barang']??0); $jumlah=(int)($_POST['jumlah']??0); $keperluan=trim($_POST['keperluan']??''); $tgl=$_POST['tanggal']??'';
          if (!$barang || $jumlah<1 || $keperluan==='' || !$tgl) throw new RuntimeException('Lengkapi semua data peminjaman barang.');
          $cek=$pdo->prepare("SELECT Jumlah FROM barang WHERE ID_Barang=? AND Status_Ketersediaan='Tersedia'"); $cek->execute([$barang]); $stok=$cek->fetchColumn();
          if ($stok===false || $jumlah>(int)$stok) throw new RuntimeException('Barang tidak tersedia atau jumlah melebihi stok.');
          $pdo->beginTransaction(); $q=$pdo->prepare('INSERT INTO peminjaman_barang (Tanggal_Peminjaman,Tanggal_Pengembalian,Keperluan,Status_Peminjaman,NIM) VALUES (?,NULL,?,\'Menunggu\',?)'); $q->execute([$tgl,$keperluan,$nim]); $idPinjam=(int)$pdo->lastInsertId();
          $q=$pdo->prepare("INSERT INTO detail_peminjaman_barang (Jumlah_Barang,Kondisi_Awal,ID_Peminjaman_Barang,ID_Barang) VALUES (?,'Baik',?,?)"); $q->execute([$jumlah,$idPinjam,$barang]); $pdo->commit(); break;
        case 'ruangan':
          $ruang=(int)($_POST['id_ruang']??0); $tgl=$_POST['tanggal']??''; $mulai=$_POST['mulai']??''; $selesai=$_POST['selesai']??''; $keperluan=trim($_POST['keperluan']??'');
          if (!$ruang || !$tgl || !$mulai || !$selesai || $selesai<=$mulai || $keperluan==='') throw new RuntimeException('Lengkapi data ruangan dan pastikan waktu selesai setelah waktu mulai.');
          $q=$pdo->prepare("INSERT INTO peminjaman_ruangan (Tanggal_Peminjaman,Waktu_Mulai,Waktu_Selesai,Keperluan,Status_Peminjaman,NIM,ID_Ruang) VALUES (?,?,?,?,'Menunggu',?,?)"); $q->execute([$tgl,$mulai,$selesai,$keperluan,$nim,$ruang]); break;
        case 'pengaduan':
          $judul=trim($_POST['judul_pengaduan']??''); $isi=trim($_POST['isi_pengaduan']??''); if ($judul==='' || $isi==='') throw new RuntimeException('Isi judul dan detail pengaduan.');
          $q=$pdo->prepare("INSERT INTO pengaduan (Judul_Pengaduan,Isi_Pengaduan,Tanggal_Pengaduan,Status_Pengaduan,NIM) VALUES (?,?,CURDATE(),'Menunggu',?)"); $q->execute([$judul,$isi,$nim]); break;
      }
      flash('success','Pengajuan berhasil dikirim. Kamu dapat memantau statusnya di Riwayat Pengajuan.');
      header('Location: pengajuan.php?riwayat=1'); exit;
    } catch (Throwable $err) {
      if ($pdo->inTransaction()) $pdo->rollBack();
      flash('error',$err instanceof RuntimeException ? $err->getMessage() : 'Pengajuan gagal disimpan. Periksa data dan relasi database.');
      header('Location: pengajuan.php?jenis='.urlencode($jenis)); exit;
    }
}

$judul = $riwayat ? 'Riwayat Pengajuan' : $layanan[$jenis]['nama'];
$menuAktif = 'layanan';
require __DIR__ . '/includes/header.php';
?>
<?php if ($riwayat): ?>
<div class="page-heading"><div><p class="eyebrow">PELAYANAN</p><h1>Riwayat Pengajuan</h1><p class="muted">Pantau pengajuan layanan dan status prosesnya.</p></div><a class="btn primary" href="index.php?page=layanan">Buat Pengajuan</a></div>
<?php
$queries = [
 ['administrasi','Administrasi Prodi','SELECT a.ID_Pengajuan_Administrasi AS id,a.Tanggal_Pengajuan AS tanggal,a.Keperluan AS detail,a.Status_Pengajuan AS status,m.Nama AS pemohon FROM pengajuan_administrasi a JOIN mahasiswa m ON m.NIM=a.NIM'],
 ['skripsi','Pengajuan Skripsi','SELECT a.ID_Pengajuan AS id,a.Tanggal_Pengajuan AS tanggal,a.Judul_Skripsi AS detail,a.Status_Pengajuan AS status,m.Nama AS pemohon FROM pengajuan_skripsi a JOIN mahasiswa m ON m.NIM=a.NIM'],
 ['pembinaan','Pembinaan Lomba','SELECT a.ID_Pengajuan_Pembinaan AS id,a.Tanggal_Pengajuan AS tanggal,l.Nama_Lomba AS detail,a.Status_Pengajuan AS status,m.Nama AS pemohon FROM pengajuan_pembinaan a JOIN mahasiswa m ON m.NIM=a.NIM JOIN perlombaan l ON l.ID_Lomba=a.ID_Lomba'],
 ['barang','Peminjaman Barang','SELECT a.ID_Peminjaman_Barang AS id,a.Tanggal_Peminjaman AS tanggal,CONCAT(b.Nama_Barang,\' (\',d.Jumlah_Barang,\' unit) — \',a.Keperluan) AS detail,a.Status_Peminjaman AS status,m.Nama AS pemohon FROM peminjaman_barang a JOIN mahasiswa m ON m.NIM=a.NIM JOIN detail_peminjaman_barang d ON d.ID_Peminjaman_Barang=a.ID_Peminjaman_Barang JOIN barang b ON b.ID_Barang=d.ID_Barang'],
 ['ruangan','Peminjaman Ruangan','SELECT a.ID_Peminjaman_Ruangan AS id,a.Tanggal_Peminjaman AS tanggal,CONCAT(r.Nama_Ruangan,\' — \',a.Keperluan) AS detail,a.Status_Peminjaman AS status,m.Nama AS pemohon FROM peminjaman_ruangan a JOIN mahasiswa m ON m.NIM=a.NIM JOIN ruangan r ON r.ID_Ruang=a.ID_Ruang'],
 ['pengaduan','Pengaduan','SELECT a.ID_Pengaduan AS id,a.Tanggal_Pengaduan AS tanggal,a.Judul_Pengaduan AS detail,a.Status_Pengaduan AS status,m.Nama AS pemohon FROM pengaduan a JOIN mahasiswa m ON m.NIM=a.NIM']
];
foreach($queries as [$key,$label,$sql]) {
 if (!$isPengelola) $sql .= ' WHERE m.NIM = '.(int)$mahasiswaSaya['NIM'];
 $sql .= ' ORDER BY tanggal DESC'; $rows=$pdo->query($sql)->fetchAll();
 if (!$rows) continue;
 echo '<div class="section-heading"><h2>'.e($label).'</h2></div><div class="table-card"><div class="table-wrap"><table><thead><tr>';
 if ($isPengelola) echo '<th>Pemohon</th>';
 echo '<th>Tanggal</th><th>Detail</th><th>Status</th>';
 if ($isPengelola) echo '<th>Perbarui Status</th>';
 echo '</tr></thead><tbody>';
 foreach($rows as $r) { echo '<tr>'; if($isPengelola) echo '<td>'.e($r['pemohon']).'</td>'; echo '<td>'.e($r['tanggal']).'</td><td>'.e($r['detail']).'</td><td><span class="status">'.e($r['status']).'</span></td>';
 if($isPengelola) { $allowed = ['administrasi'=>['Menunggu','Diproses','Disetujui','Ditolak'],'skripsi'=>['Menunggu','Diterima','Ditolak'],'pembinaan'=>['Menunggu','Diterima','Ditolak'],'barang'=>['Menunggu','Disetujui','Dipinjam','Dikembalikan','Ditolak'],'ruangan'=>['Menunggu','Disetujui','Ditolak','Selesai'],'pengaduan'=>['Menunggu','Diproses','Selesai','Ditolak']][$key]; echo '<td><form method="post" class="inline-status"><input type="hidden" name="csrf_token" value="'.e(csrfToken()).'"><input type="hidden" name="ubah_status" value="1"><input type="hidden" name="jenis" value="'.e($key).'"><input type="hidden" name="id" value="'.(int)$r['id'].'"><select name="status">'; foreach($allowed as $s) echo '<option '.($r['status']===$s?'selected':'').' value="'.e($s).'">'.e($s).'</option>'; echo '</select><button class="btn small" type="submit">Simpan</button></form></td>'; }
 echo '</tr>'; }
 echo '</tbody></table></div></div>';
}
?>
<?php else: ?>
<div class="page-heading"><div><p class="eyebrow">FORMULIR LAYANAN</p><h1><?= e($layanan[$jenis]['nama']) ?></h1><p class="muted"><?= e($layanan[$jenis]['deskripsi']) ?></p></div><a class="btn" href="pengajuan.php?riwayat=1">Riwayat Pengajuan</a></div>
<div class="form-card"><form method="post"><input type="hidden" name="csrf_token" value="<?= e(csrfToken()) ?>">
<?php if($jenis==='administrasi'): $opts=$pdo->query('SELECT ID_Jenis_Administrasi,Nama_Jenis FROM jenis_administrasi ORDER BY Nama_Jenis')->fetchAll(); ?>
<div class="form-group"><label>Jenis Administrasi</label><select name="id_jenis" required><option value="">Pilih jenis surat</option><?php foreach($opts as $o): ?><option value="<?= (int)$o['ID_Jenis_Administrasi'] ?>"><?= e($o['Nama_Jenis']) ?></option><?php endforeach; ?></select></div><div class="form-group"><label>Keperluan</label><textarea name="keperluan" rows="4" required placeholder="Jelaskan keperluan pengajuan..."></textarea></div>
<?php elseif($jenis==='skripsi'): $opts=$pdo->query('SELECT ID_Topik,Nama_Topik FROM topik_penelitian ORDER BY Nama_Topik')->fetchAll(); ?>
<div class="form-group"><label>Judul Skripsi</label><input name="judul_skripsi" maxlength="200" required></div><div class="form-group"><label>Topik Penelitian</label><select name="id_topik" required><option value="">Pilih topik</option><?php foreach($opts as $o): ?><option value="<?= (int)$o['ID_Topik'] ?>"><?= e($o['Nama_Topik']) ?></option><?php endforeach; ?></select></div>
<?php elseif($jenis==='pembinaan'): $opts=$pdo->query('SELECT ID_Lomba,Nama_Lomba FROM perlombaan ORDER BY Nama_Lomba')->fetchAll(); ?>
<div class="form-group"><label>Perlombaan</label><select name="id_lomba" required><option value="">Pilih perlombaan</option><?php foreach($opts as $o): ?><option value="<?= (int)$o['ID_Lomba'] ?>"><?= e($o['Nama_Lomba']) ?></option><?php endforeach; ?></select></div>
<?php elseif($jenis==='barang'): $opts=$pdo->query("SELECT ID_Barang,Nama_Barang,Jumlah FROM barang WHERE Status_Ketersediaan='Tersedia' AND Jumlah>0 ORDER BY Nama_Barang")->fetchAll(); ?>
<div class="form-group"><label>Barang</label><select name="id_barang" required><option value="">Pilih barang</option><?php foreach($opts as $o): ?><option value="<?= (int)$o['ID_Barang'] ?>"><?= e($o['Nama_Barang']) ?> (stok <?= (int)$o['Jumlah'] ?>)</option><?php endforeach; ?></select></div><div class="form-group"><label>Jumlah</label><input type="number" name="jumlah" min="1" value="1" required></div><div class="form-group"><label>Tanggal Peminjaman</label><input type="date" name="tanggal" min="<?= date('Y-m-d') ?>" required></div><div class="form-group"><label>Keperluan</label><textarea name="keperluan" rows="3" required></textarea></div>
<?php elseif($jenis==='ruangan'): $opts=$pdo->query("SELECT ID_Ruang,Nama_Ruangan,Kode_Ruangan FROM ruangan WHERE Status_Ruangan='Tersedia' ORDER BY Nama_Ruangan")->fetchAll(); ?>
<div class="form-group"><label>Ruangan</label><select name="id_ruang" required><option value="">Pilih ruangan</option><?php foreach($opts as $o): ?><option value="<?= (int)$o['ID_Ruang'] ?>"><?= e($o['Nama_Ruangan'].' ('.$o['Kode_Ruangan'].')') ?></option><?php endforeach; ?></select></div><div class="form-group"><label>Tanggal</label><input type="date" name="tanggal" min="<?= date('Y-m-d') ?>" required></div><div class="form-group"><label>Waktu Mulai</label><input type="time" name="mulai" required></div><div class="form-group"><label>Waktu Selesai</label><input type="time" name="selesai" required></div><div class="form-group"><label>Keperluan</label><textarea name="keperluan" rows="3" required></textarea></div>
<?php elseif($jenis==='pengaduan'): ?>
<div class="form-group"><label>Judul Pengaduan</label><input name="judul_pengaduan" maxlength="150" required></div><div class="form-group"><label>Detail Pengaduan</label><textarea name="isi_pengaduan" rows="5" required placeholder="Jelaskan kendala atau pengaduan secara rinci..."></textarea></div>
<?php endif; ?>
<div class="form-actions"><button type="submit" class="btn primary">Kirim Pengajuan</button><a class="btn" href="index.php?page=layanan">Batal</a></div></form></div>
<?php endif; ?>
<?php require __DIR__ . '/includes/footer.php'; ?>
