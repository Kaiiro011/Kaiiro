# Sistem Informasi Pelayanan Program Studi

Website ini menggunakan PHP Native, MySQL, HTML, CSS, dan JavaScript dasar. Struktur database tetap mengikuti file SQL asli `pelayanan_prodi (2).sql`; tidak ada tabel atau kolom baru yang dibuat.

## Kebutuhan
- Laragon atau XAMPP
- PHP 8.1 atau lebih baru (PDO MySQL aktif)
- MySQL/MariaDB

## Instalasi di Laragon
1. Ekstrak folder `pelayanan-prodi` ke `C:\laragon\www\`.
2. Jalankan Apache dan MySQL dari Laragon.
3. Buka phpMyAdmin, buat database bernama `pelayanan_prodi`.
4. Import file `database/pelayanan_prodi.sql` ke database tersebut.
5. Periksa `config/database.php`. Pengaturan bawaan: host `localhost`, user `root`, password kosong.
6. Buka Terminal Laragon, masuk ke folder proyek, lalu jalankan:
   `php setup_password.php`
7. Script hanya dapat dijalankan dari terminal. Script mengubah password contoh yang masih berupa `contoh_hash_...` menjadi hash password awal.
8. Buka `http://localhost/pelayanan-prodi/`.

## Akun uji
Password awal seluruh akun contoh yang aktif maupun nonaktif adalah `Belajar123!` setelah langkah setup dijalankan.
- Admin: `admin01`
- Mahasiswa: `mhs01` (akun mahasiswa lain: `mhs02` sampai `mhs05`)
- Dosen: `dosen01` (akun dosen lain: `dosen02` sampai `dosen05`)
- Operator Prodi: `operator01` atau `operator02`
- Kaprodi: `kaprodi01`

Akun `admin02` pada SQL berstatus `Nonaktif`, sehingga tidak dapat login. Ganti password setelah login sebelum dipakai di lingkungan sebenarnya.

## Yang sudah dibuat pada tahap pertama
- Koneksi PDO dengan penanganan error.
- Login menggunakan `password_verify()`, session, regenerasi session ID, dan logout.
- Pemeriksaan role untuk halaman pengelolaan.
- Dashboard statistik dari tabel database.
- Pengajuan terbaru dari tabel administrasi, skripsi, dan pembinaan.
- Filter pengajuan mahasiswa berdasarkan NIM akun yang sedang login.
- Katalog layanan dan halaman pengumuman.
- Halaman baca data pengguna, mahasiswa, dan dosen.
- Layout sidebar, navbar, kartu statistik, tabel, dan tampilan responsif.

## Batasan tahap pertama
Tahap ini belum mencakup form tambah/edit/hapus dan pengajuan. Modul berikutnya perlu menerapkan alur transaksi dan relasi berdasarkan FK. `kategori_lomba` tidak mempunyai FK ke `perlombaan`, sehingga keduanya tidak dapat dipasangkan sebagai kategori lomba secara otomatis. Database juga tidak memiliki tabel log aktivitas dan fasilitas unggah dokumen/verifikasi berkas.

## Catatan struktur database
- File SQL disertakan tanpa modifikasi.
- Jangan mengubah nama tabel, kolom, PK, FK, atau relasi.
- Sebagian PK tidak `AUTO_INCREMENT`; form CRUD harus menangani ID manual.
- Password placeholder pada dump bukan password hash valid. Jalankan setup password sebelum login.

## Pengujian
Jalankan pemeriksaan sintaks PHP dari folder proyek:
`find . -name "*.php" -print0 | xargs -0 -n1 php -l`

Untuk pengujian database, import SQL ke MySQL lokal lalu uji login, dashboard, pengumuman, dan menu role. Koneksi database lokal tidak tersedia pada lingkungan pembuatan paket ini, jadi pengujian query terhadap server MySQL belum dilakukan.

## Pengembangan Tahap 2
Tahap ini menambahkan pengamanan session/CSRF, logout melalui POST, dan CRUD data master terpilih melalui `master.php`.
Role yang dapat mengelola data master: `Admin` dan `Operator Prodi`. Data master yang tersedia: program studi, bidang keahlian, jenis administrasi, kategori barang, kategori lomba, lokasi penyimpanan, perlombaan, ruangan, topik penelitian, dan role.

Catatan: primary key manual tetap harus diisi pada tabel yang tidak memiliki AUTO_INCREMENT sesuai SQL asli. Penghapusan yang melanggar foreign key ditolak dan ditampilkan sebagai pesan. Daftar master dibatasi 250 baris per tampilan.


## Modul Layanan Aktif

Versi ini mengaktifkan enam layanan untuk akun Mahasiswa: Administrasi Prodi, Pengajuan Skripsi, Pembinaan Lomba, Peminjaman Barang, Peminjaman Ruangan, dan Pengaduan. Kartu layanan dapat diklik untuk membuka formulir; pengajuan disimpan ke tabel yang sudah tersedia pada database; mahasiswa dapat melihat riwayatnya melalui menu Riwayat Pengajuan. Admin, Operator Prodi, dan Kaprodi dapat melihat daftar pengajuan dan memperbarui status.

Tidak diperlukan impor ulang database untuk modul ini. Pastikan tabel dan data referensi pada database `pelayanan_prodi` sudah sesuai dengan file SQL proyek.
