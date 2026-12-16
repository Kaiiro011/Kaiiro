# Analisis Struktur Database pelayanan_prodi

## `barang`
- Primary key: `ID_Barang`
- Kolom: `ID_Barang`, `Nama_Barang`, `Jumlah`, `Kondisi`, `Status_Ketersediaan`, `ID_Lokasi`, `ID_Kategori_Barang`
- Relasi keluar: Tidak ada FK keluar yang dideklarasikan.

## `bidang_keahlian`
- Primary key: `ID_Bidang`
- Kolom: `ID_Bidang`, `Nama_Bidang`, `Deskripsi`
- Relasi keluar: Tidak ada FK keluar yang dideklarasikan.

## `detail_peminjaman_barang`
- Primary key: `ID_Detail_Barang`
- Kolom: `ID_Detail_Barang`, `Jumlah_Barang`, `Kondisi_Awal`, `ID_Peminjaman_Barang`, `ID_Barang`
- Relasi keluar: Tidak ada FK keluar yang dideklarasikan.

## `dosen`
- Primary key: `NIP`
- Kolom: `NIP`, `Nama_Dosen`, `Nomor_Telefon`, `ID_Pengguna`, `ID_Prodi`
- Relasi keluar: Tidak ada FK keluar yang dideklarasikan.

## `dosen_keahlian`
- Primary key: `ID_Dosen,ID_Bidang`
- Kolom: `ID_Dosen`, `ID_Bidang`, `Tingkat_Keahlian`
- Relasi keluar: Tidak ada FK keluar yang dideklarasikan.

## `jadwal_bimbingan`
- Primary key: `ID_Jadwal`
- Kolom: `ID_Jadwal`, `Tanggal`, `Waktu`, `Lokasi`, `Status_Bimbingan`, `ID_Penugasan`
- Relasi keluar: Tidak ada FK keluar yang dideklarasikan.

## `jenis_administrasi`
- Primary key: `ID_Jenis_Administrasi`
- Kolom: `ID_Jenis_Administrasi`, `Nama_Jenis`, `Deskripsi`
- Relasi keluar: Tidak ada FK keluar yang dideklarasikan.

## `kategori_barang`
- Primary key: `ID_Kategori_Barang`
- Kolom: `ID_Kategori_Barang`, `Nama_Kategori`, `Deskripsi`
- Relasi keluar: Tidak ada FK keluar yang dideklarasikan.

## `kategori_lomba`
- Primary key: `ID_Kategori`
- Kolom: `ID_Kategori`, `Nama_Kategori`, `Deskripsi`
- Relasi keluar: Tidak ada FK keluar yang dideklarasikan.

## `kesediaan_dosen`
- Primary key: `ID_Kesediaan`
- Kolom: `ID_Kesediaan`, `Periode`, `Status_Kesediaan`, `Keterangan`, `NIP`
- Relasi keluar: Tidak ada FK keluar yang dideklarasikan.

## `kouta_bimbingan`
- Primary key: `ID_Kouta`
- Kolom: `ID_Kouta`, `Periode`, `Jumlah_Kouta`, `Jumlah_Terisi`, `NIP`
- Relasi keluar: Tidak ada FK keluar yang dideklarasikan.

## `lokasi_penyimpanan`
- Primary key: `ID_Lokasi`
- Kolom: `ID_Lokasi`, `Nama_Lokasi`, `Keterangan`
- Relasi keluar: Tidak ada FK keluar yang dideklarasikan.

## `mahasiswa`
- Primary key: `NIM`
- Kolom: `NIM`, `Nama`, `Angkatan`, `ID_Prodi`, `ID_Pengguna`
- Relasi keluar: Tidak ada FK keluar yang dideklarasikan.

## `peminjaman_barang`
- Primary key: `ID_Peminjaman_Barang`
- Kolom: `ID_Peminjaman_Barang`, `Tanggal_Peminjaman`, `Tanggal_Pengembalian`, `Keperluan`, `Status_Peminjaman`, `NIM`
- Relasi keluar: Tidak ada FK keluar yang dideklarasikan.

## `peminjaman_ruangan`
- Primary key: `ID_Peminjaman_Ruangan`
- Kolom: `ID_Peminjaman_Ruangan`, `Tanggal_Peminjaman`, `Waktu_Mulai`, `Waktu_Selesai`, `Keperluan`, `Status_Peminjaman`, `NIM`, `ID_Ruang`
- Relasi keluar: Tidak ada FK keluar yang dideklarasikan.

## `pengaduan`
- Primary key: `ID_Pengaduan`
- Kolom: `ID_Pengaduan`, `Judul_Pengaduan`, `Isi_Pengaduan`, `Tanggal_Pengaduan`, `Status_Pengaduan`, `NIM`
- Relasi keluar: Tidak ada FK keluar yang dideklarasikan.

## `pengajuan_administrasi`
- Primary key: `ID_Pengajuan_Administrasi`
- Kolom: `ID_Pengajuan_Administrasi`, `Tanggal_Pengajuan`, `Keperluan`, `Status_Pengajuan`, `ID_Jenis_Administrasi`, `NIM`
- Relasi keluar: Tidak ada FK keluar yang dideklarasikan.

## `pengajuan_pembinaan`
- Primary key: `ID_Pengajuan_Pembinaan`
- Kolom: `ID_Pengajuan_Pembinaan`, `Tanggal_Pengajuan`, `Status_Pengajuan`, `NIM`, `ID_Lomba`
- Relasi keluar: Tidak ada FK keluar yang dideklarasikan.

## `pengajuan_skripsi`
- Primary key: `ID_Pengajuan`
- Kolom: `ID_Pengajuan`, `Judul_Skripsi`, `Tanggal_Pengajuan`, `Status_Pengajuan`, `NIM`, `ID_Topik`
- Relasi keluar: Tidak ada FK keluar yang dideklarasikan.

## `pengembalian_barang`
- Primary key: `ID_Pengembalian`
- Kolom: `ID_Pengembalian`, `Tanggal_Pengembalian`, `Kondisi_Akhir`, `Keterangan`, `ID_Peminjaman_Barang`
- Relasi keluar: Tidak ada FK keluar yang dideklarasikan.

## `pengguna`
- Primary key: `ID_Pengguna`
- Kolom: `ID_Pengguna`, `Username`, `Email`, `Password`, `Status_Akun`, `ID_Role`
- Relasi keluar: Tidak ada FK keluar yang dideklarasikan.

## `pengumuman`
- Primary key: `ID_Pengumuman`
- Kolom: `ID_Pengumuman`, `Judul`, `Isi_Pengumuman`, `Tanggal_Publikasi`, `ID_Pengguna`
- Relasi keluar: Tidak ada FK keluar yang dideklarasikan.

## `penugasan_pembimbing`
- Primary key: `ID_Penugasan`
- Kolom: `ID_Penugasan`, `Jenis_Pembimbing`, `Tanggal_Penugasan`, `NIP`, `ID_Pengajuan`
- Relasi keluar: Tidak ada FK keluar yang dideklarasikan.

## `penugasan_pembina`
- Primary key: `ID_Penugasan_Pembina`
- Kolom: `ID_Penugasan_Pembina`, `Tanggal_Penugasan`, `Status_Pembinaan`, `ID_Pengajuan_Pembinaan`, `NIP`
- Relasi keluar: Tidak ada FK keluar yang dideklarasikan.

## `perlombaan`
- Primary key: `ID_Lomba`
- Kolom: `ID_Lomba`, `Nama_Lomba`, `Penyelenggara`, `Tanggal_Mulai`, `Tanggal_Selesai`
- Relasi keluar: Tidak ada FK keluar yang dideklarasikan.

## `prestasi`
- Primary key: `ID_Prestasi`
- Kolom: `ID_Prestasi`, `Nama_Prestasi`, `Peringkat`, `Tahun`, `ID_Pengajuan_Pembinaan`
- Relasi keluar: Tidak ada FK keluar yang dideklarasikan.

## `prodi`
- Primary key: `ID_Prodi`
- Kolom: `ID_Prodi`, `Nama_Prodi`
- Relasi keluar: Tidak ada FK keluar yang dideklarasikan.

## `riwayat_bimbingan`
- Primary key: `ID_Riwayat`
- Kolom: `ID_Riwayat`, `Catatan`, `Hasil_Bimbingan`, `Tanggal`, `ID_Jadwal`
- Relasi keluar: Tidak ada FK keluar yang dideklarasikan.

## `role`
- Primary key: `ID_Role`
- Kolom: `ID_Role`, `Nama_Role`, `Deskripsi`
- Relasi keluar: Tidak ada FK keluar yang dideklarasikan.

## `ruangan`
- Primary key: `ID_Ruang`
- Kolom: `ID_Ruang`, `Nama_Ruangan`, `Kode_Ruangan`, `Kapasitas`, `Lokasi`, `Status_Ruangan`
- Relasi keluar: Tidak ada FK keluar yang dideklarasikan.

## `topik_penelitian`
- Primary key: `ID_Topik`
- Kolom: `ID_Topik`, `Nama_Topik`, `Deskripsi`
- Relasi keluar: Tidak ada FK keluar yang dideklarasikan.
