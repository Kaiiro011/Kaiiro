-- phpMyAdmin SQL Dump
-- version 5.2.0
-- https://www.phpmyadmin.net/
--
-- Host: localhost:3306
-- Generation Time: Dec 16, 2026 at 09:15 AM
-- Server version: 8.0.30
-- PHP Version: 8.1.10

SET SQL_MODE = "NO_AUTO_VALUE_ON_ZERO";
START TRANSACTION;
SET time_zone = "+00:00";


/*!40101 SET @OLD_CHARACTER_SET_CLIENT=@@CHARACTER_SET_CLIENT */;
/*!40101 SET @OLD_CHARACTER_SET_RESULTS=@@CHARACTER_SET_RESULTS */;
/*!40101 SET @OLD_COLLATION_CONNECTION=@@COLLATION_CONNECTION */;
/*!40101 SET NAMES utf8mb4 */;

--
-- Database: `pelayanan_prodi`
--

-- --------------------------------------------------------

--
-- Table structure for table `barang`
--

CREATE TABLE `barang` (
  `ID_Barang` int NOT NULL,
  `Nama_Barang` varchar(100) NOT NULL,
  `Jumlah` int NOT NULL,
  `Kondisi` enum('Baik','Rusak Ringan','Rusak Berat') DEFAULT 'Baik',
  `Status_Ketersediaan` enum('Tersedia','Dipinjam','Tidak Tersedia') DEFAULT 'Tersedia',
  `ID_Lokasi` int NOT NULL,
  `ID_Kategori_Barang` int NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

--
-- Dumping data for table `barang`
--

INSERT INTO `barang` (`ID_Barang`, `Nama_Barang`, `Jumlah`, `Kondisi`, `Status_Ketersediaan`, `ID_Lokasi`, `ID_Kategori_Barang`) VALUES
(1, 'Proyektor Epson', 3, 'Baik', 'Tersedia', 1, 5),
(2, 'Laptop Inventaris', 5, 'Baik', 'Dipinjam', 3, 2),
(3, 'Kabel HDMI', 10, 'Baik', 'Tersedia', 2, 4),
(4, 'Speaker Aktif', 2, 'Rusak Ringan', 'Tidak Tersedia', 1, 1),
(5, 'Papan Tulis Portable', 4, 'Baik', 'Tersedia', 5, 3);

-- --------------------------------------------------------

--
-- Table structure for table `bidang_keahlian`
--

CREATE TABLE `bidang_keahlian` (
  `ID_Bidang` varchar(10) NOT NULL,
  `Nama_Bidang` varchar(50) NOT NULL,
  `Deskripsi` text NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

--
-- Dumping data for table `bidang_keahlian`
--

INSERT INTO `bidang_keahlian` (`ID_Bidang`, `Nama_Bidang`, `Deskripsi`) VALUES
('BDG001', 'Kecerdasan Buatan', 'Penelitian machine learning dan AI'),
('BDG002', 'Rekayasa Perangkat Lunak', 'Pengembangan perangkat lunak'),
('BDG003', 'Data Mining', 'Pengolahan dan analisis data'),
('BDG004', 'Jaringan Komputer', 'Jaringan dan keamanan komputer'),
('BDG005', 'Pendidikan Informatika', 'Pembelajaran informatika');

-- --------------------------------------------------------

--
-- Table structure for table `detail_peminjaman_barang`
--

CREATE TABLE `detail_peminjaman_barang` (
  `ID_Detail_Barang` int NOT NULL,
  `Jumlah_Barang` int NOT NULL,
  `Kondisi_Awal` enum('Baik','Rusak Ringan','Rusak Berat') DEFAULT 'Baik',
  `ID_Peminjaman_Barang` int NOT NULL,
  `ID_Barang` int NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

--
-- Dumping data for table `detail_peminjaman_barang`
--

INSERT INTO `detail_peminjaman_barang` (`ID_Detail_Barang`, `Jumlah_Barang`, `Kondisi_Awal`, `ID_Peminjaman_Barang`, `ID_Barang`) VALUES
(1, 1, 'Baik', 1, 1),
(2, 1, 'Baik', 2, 2),
(3, 2, 'Baik', 3, 3),
(4, 1, 'Rusak Ringan', 4, 4),
(5, 1, 'Baik', 5, 5);

-- --------------------------------------------------------

--
-- Table structure for table `dosen`
--

CREATE TABLE `dosen` (
  `NIP` int NOT NULL,
  `Nama_Dosen` varchar(100) NOT NULL,
  `Nomor_Telefon` varchar(30) NOT NULL,
  `ID_Pengguna` int NOT NULL,
  `ID_Prodi` int NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

--
-- Dumping data for table `dosen`
--

INSERT INTO `dosen` (`NIP`, `Nama_Dosen`, `Nomor_Telefon`, `ID_Pengguna`, `ID_Prodi`) VALUES
(19850001, 'Eki Nugraha', '081234560001', 7, 1),
(19850002, 'Enjang', '081234560002', 8, 1),
(19850003, 'Yogi', '081234560003', 9, 2),
(19850004, 'Erna', '081234560004', 10, 2),
(19850005, 'Eka', '081234560005', 11, 1);

-- --------------------------------------------------------

--
-- Table structure for table `dosen_keahlian`
--

CREATE TABLE `dosen_keahlian` (
  `ID_Dosen` int NOT NULL,
  `ID_Bidang` varchar(10) NOT NULL,
  `Tingkat_Keahlian` varchar(50) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

--
-- Dumping data for table `dosen_keahlian`
--

INSERT INTO `dosen_keahlian` (`ID_Dosen`, `ID_Bidang`, `Tingkat_Keahlian`) VALUES
(19850001, 'BDG001', 'Ahli'),
(19850002, 'BDG005', 'Ahli'),
(19850003, 'BDG002', 'Menengah'),
(19850004, 'BDG005', 'Menengah'),
(19850005, 'BDG003', 'Ahli');

-- --------------------------------------------------------

--
-- Table structure for table `jadwal_bimbingan`
--

CREATE TABLE `jadwal_bimbingan` (
  `ID_Jadwal` int NOT NULL,
  `Tanggal` date NOT NULL,
  `Waktu` time NOT NULL,
  `Lokasi` varchar(100) DEFAULT NULL,
  `Status_Bimbingan` enum('Dijadwalkan','Selesai','Dibatalkan') DEFAULT 'Dijadwalkan',
  `ID_Penugasan` int NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

--
-- Dumping data for table `jadwal_bimbingan`
--

INSERT INTO `jadwal_bimbingan` (`ID_Jadwal`, `Tanggal`, `Waktu`, `Lokasi`, `Status_Bimbingan`, `ID_Penugasan`) VALUES
(1, '2026-09-15', '09:00:00', 'Ruang Dosen 1', 'Selesai', 1),
(2, '2026-09-16', '10:00:00', 'Ruang Dosen 2', 'Selesai', 2),
(3, '2026-09-17', '13:00:00', 'Ruang Rapat', 'Dijadwalkan', 3),
(4, '2026-09-18', '09:30:00', 'Ruang Dosen 3', 'Dijadwalkan', 4),
(5, '2026-09-19', '14:00:00', 'Online', 'Dibatalkan', 5);

-- --------------------------------------------------------

--
-- Table structure for table `jenis_administrasi`
--

CREATE TABLE `jenis_administrasi` (
  `ID_Jenis_Administrasi` int NOT NULL,
  `Nama_Jenis` varchar(100) NOT NULL,
  `Deskripsi` text
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

--
-- Dumping data for table `jenis_administrasi`
--

INSERT INTO `jenis_administrasi` (`ID_Jenis_Administrasi`, `Nama_Jenis`, `Deskripsi`) VALUES
(1, 'Surat Aktif Kuliah', 'Surat keterangan aktif'),
(2, 'Surat Keterangan Penelitian', 'Surat untuk penelitian'),
(3, 'Surat Pengantar Magang', 'Surat pengantar magang'),
(4, 'Legalisasi Dokumen', 'Legalisasi dokumen akademik'),
(5, 'Surat Rekomendasi', 'Surat rekomendasi prodi');

-- --------------------------------------------------------

--
-- Table structure for table `kategori_barang`
--

CREATE TABLE `kategori_barang` (
  `ID_Kategori_Barang` int NOT NULL,
  `Nama_Kategori` varchar(100) NOT NULL,
  `Deskripsi` text
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

--
-- Dumping data for table `kategori_barang`
--

INSERT INTO `kategori_barang` (`ID_Kategori_Barang`, `Nama_Kategori`, `Deskripsi`) VALUES
(1, 'Elektronik', 'Peralatan elektronik'),
(2, 'Perangkat Komputer', 'Komputer dan pendukung'),
(3, 'Perlengkapan Kelas', 'Perlengkapan perkuliahan'),
(4, 'Kabel dan Jaringan', 'Peralatan jaringan'),
(5, 'Peralatan Presentasi', 'Peralatan presentasi');

-- --------------------------------------------------------

--
-- Table structure for table `kategori_lomba`
--

CREATE TABLE `kategori_lomba` (
  `ID_Kategori` int NOT NULL,
  `Nama_Kategori` varchar(100) NOT NULL,
  `Deskripsi` text
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

--
-- Dumping data for table `kategori_lomba`
--

INSERT INTO `kategori_lomba` (`ID_Kategori`, `Nama_Kategori`, `Deskripsi`) VALUES
(1, 'Pemrograman', 'Kompetisi pemrograman'),
(2, 'Karya Tulis', 'Kompetisi karya ilmiah'),
(3, 'Inovasi Teknologi', 'Kompetisi inovasi'),
(4, 'Desain UI/UX', 'Kompetisi desain antarmuka'),
(5, 'Data Science', 'Kompetisi analisis data');

-- --------------------------------------------------------

--
-- Table structure for table `kesediaan_dosen`
--

CREATE TABLE `kesediaan_dosen` (
  `ID_Kesediaan` int NOT NULL,
  `Periode` varchar(20) NOT NULL,
  `Status_Kesediaan` enum('Bersedia','Tidak Bersedia') NOT NULL,
  `Keterangan` text NOT NULL,
  `NIP` int NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

--
-- Dumping data for table `kesediaan_dosen`
--

INSERT INTO `kesediaan_dosen` (`ID_Kesediaan`, `Periode`, `Status_Kesediaan`, `Keterangan`, `NIP`) VALUES
(1, '2026-Ganjil', 'Bersedia', 'Bersedia menerima mahasiswa', 19850001),
(2, '2026-Ganjil', 'Bersedia', 'Kuota terbatas', 19850002),
(3, '2026-Ganjil', 'Tidak Bersedia', 'Sedang tugas tambahan', 19850003),
(4, '2026-Ganjil', 'Bersedia', 'Topik pendidikan informatika', 19850004),
(5, '2026-Ganjil', 'Bersedia', 'Topik data mining', 19850005);

-- --------------------------------------------------------

--
-- Table structure for table `kouta_bimbingan`
--

CREATE TABLE `kouta_bimbingan` (
  `ID_Kouta` int NOT NULL,
  `Periode` varchar(20) NOT NULL,
  `Jumlah_Kouta` int NOT NULL,
  `Jumlah_Terisi` int NOT NULL DEFAULT '0',
  `NIP` int NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

--
-- Dumping data for table `kouta_bimbingan`
--

INSERT INTO `kouta_bimbingan` (`ID_Kouta`, `Periode`, `Jumlah_Kouta`, `Jumlah_Terisi`, `NIP`) VALUES
(1, '2026-Ganjil', 5, 2, 19850001),
(2, '2026-Ganjil', 4, 1, 19850002),
(3, '2026-Ganjil', 5, 3, 19850003),
(4, '2026-Ganjil', 4, 1, 19850004),
(5, '2026-Ganjil', 6, 2, 19850005);

-- --------------------------------------------------------

--
-- Table structure for table `lokasi_penyimpanan`
--

CREATE TABLE `lokasi_penyimpanan` (
  `ID_Lokasi` int NOT NULL,
  `Nama_Lokasi` varchar(100) NOT NULL,
  `Keterangan` text
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

--
-- Dumping data for table `lokasi_penyimpanan`
--

INSERT INTO `lokasi_penyimpanan` (`ID_Lokasi`, `Nama_Lokasi`, `Keterangan`) VALUES
(1, 'Gudang Prodi', 'Penyimpanan inventaris'),
(2, 'Ruang Administrasi', 'Perlengkapan administrasi'),
(3, 'Laboratorium', 'Peralatan laboratorium'),
(4, 'Ruang Dosen', 'Peralatan dosen'),
(5, 'Ruang Kelas', 'Perlengkapan kelas');

-- --------------------------------------------------------

--
-- Table structure for table `mahasiswa`
--

CREATE TABLE `mahasiswa` (
  `NIM` int NOT NULL,
  `Nama` varchar(100) NOT NULL,
  `Angkatan` year NOT NULL,
  `ID_Prodi` int NOT NULL,
  `ID_Pengguna` int NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

--
-- Dumping data for table `mahasiswa`
--

INSERT INTO `mahasiswa` (`NIM`, `Nama`, `Angkatan`, `ID_Prodi`, `ID_Pengguna`) VALUES
(220001, 'Andi Pratama', 2022, 1, 2),
(220002, 'Siti Rahmawati', 2022, 1, 3),
(220003, 'Budi Setiawan', 2022, 2, 4),
(230004, 'Nadia Putri', 2023, 2, 5),
(230005, 'Rizky Maulana', 2023, 1, 6);

-- --------------------------------------------------------

--
-- Table structure for table `peminjaman_barang`
--

CREATE TABLE `peminjaman_barang` (
  `ID_Peminjaman_Barang` int NOT NULL,
  `Tanggal_Peminjaman` date NOT NULL,
  `Tanggal_Pengembalian` date DEFAULT NULL,
  `Keperluan` varchar(255) NOT NULL,
  `Status_Peminjaman` enum('Menunggu','Disetujui','Dipinjam','Dikembalikan','Ditolak') DEFAULT 'Menunggu',
  `NIM` int NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

--
-- Dumping data for table `peminjaman_barang`
--

INSERT INTO `peminjaman_barang` (`ID_Peminjaman_Barang`, `Tanggal_Peminjaman`, `Tanggal_Pengembalian`, `Keperluan`, `Status_Peminjaman`, `NIM`) VALUES
(1, '2026-10-06', '2026-10-07', 'Presentasi tugas', 'Dikembalikan', 220001),
(2, '2026-10-07', NULL, 'Praktik aplikasi', 'Dipinjam', 220002),
(3, '2026-10-08', '2026-10-12', 'Seminar mahasiswa', 'Dikembalikan', 220003),
(4, '2026-10-09', '2026-10-13', 'Kegiatan organisasi', 'Dikembalikan', 230004),
(5, '2026-10-10', '2026-10-14', 'Video pembelajaran', 'Dikembalikan', 230005);

-- --------------------------------------------------------

--
-- Table structure for table `peminjaman_ruangan`
--

CREATE TABLE `peminjaman_ruangan` (
  `ID_Peminjaman_Ruangan` int NOT NULL,
  `Tanggal_Peminjaman` date NOT NULL,
  `Waktu_Mulai` time NOT NULL,
  `Waktu_Selesai` time NOT NULL,
  `Keperluan` varchar(255) NOT NULL,
  `Status_Peminjaman` enum('Menunggu','Disetujui','Ditolak','Selesai') DEFAULT 'Menunggu',
  `NIM` int NOT NULL,
  `ID_Ruang` int NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

--
-- Dumping data for table `peminjaman_ruangan`
--

INSERT INTO `peminjaman_ruangan` (`ID_Peminjaman_Ruangan`, `Tanggal_Peminjaman`, `Waktu_Mulai`, `Waktu_Selesai`, `Keperluan`, `Status_Peminjaman`, `NIM`, `ID_Ruang`) VALUES
(1, '2026-10-01', '08:00:00', '10:00:00', 'Diskusi kelompok', 'Disetujui', 220001, 1),
(2, '2026-10-02', '10:00:00', '12:00:00', 'Belajar bersama', 'Disetujui', 220002, 2),
(3, '2026-10-03', '13:00:00', '15:00:00', 'Praktik pemrograman', 'Menunggu', 220003, 3),
(4, '2026-10-04', '09:00:00', '11:00:00', 'Seminar proposal', 'Disetujui', 230004, 4),
(5, '2026-10-05', '15:00:00', '17:00:00', 'Rapat organisasi', 'Ditolak', 230005, 5);

-- --------------------------------------------------------

--
-- Table structure for table `pengaduan`
--

CREATE TABLE `pengaduan` (
  `ID_Pengaduan` int NOT NULL,
  `Judul_Pengaduan` varchar(150) NOT NULL,
  `Isi_Pengaduan` text NOT NULL,
  `Tanggal_Pengaduan` date NOT NULL,
  `Status_Pengaduan` enum('Menunggu','Diproses','Selesai','Ditolak') DEFAULT 'Menunggu',
  `NIM` int NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

--
-- Dumping data for table `pengaduan`
--

INSERT INTO `pengaduan` (`ID_Pengaduan`, `Judul_Pengaduan`, `Isi_Pengaduan`, `Tanggal_Pengaduan`, `Status_Pengaduan`, `NIM`) VALUES
(1, 'Kendala akses sistem', 'Tidak dapat masuk sistem akademik', '2026-10-20', 'Diproses', 220001),
(2, 'Jadwal bimbingan', 'Jadwal belum muncul', '2026-10-21', 'Menunggu', 220002),
(3, 'Peminjaman ruangan', 'Meminta informasi prosedur peminjaman', '2026-10-22', 'Selesai', 220003),
(4, 'Kesalahan profil', 'Nama pada profil belum sesuai', '2026-10-23', 'Diproses', 230004),
(5, 'Informasi administrasi', 'Meminta informasi persyaratan surat', '2026-10-24', 'Menunggu', 230005);

-- --------------------------------------------------------

--
-- Table structure for table `pengajuan_administrasi`
--

CREATE TABLE `pengajuan_administrasi` (
  `ID_Pengajuan_Administrasi` int NOT NULL,
  `Tanggal_Pengajuan` date NOT NULL,
  `Keperluan` varchar(255) NOT NULL,
  `Status_Pengajuan` enum('Menunggu','Diproses','Disetujui','Ditolak') DEFAULT 'Menunggu',
  `ID_Jenis_Administrasi` int NOT NULL,
  `NIM` int NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

--
-- Dumping data for table `pengajuan_administrasi`
--

INSERT INTO `pengajuan_administrasi` (`ID_Pengajuan_Administrasi`, `Tanggal_Pengajuan`, `Keperluan`, `Status_Pengajuan`, `ID_Jenis_Administrasi`, `NIM`) VALUES
(1, '2026-10-15', 'Persyaratan beasiswa', 'Disetujui', 1, 220001),
(2, '2026-10-16', 'Penelitian skripsi', 'Diproses', 2, 220002),
(3, '2026-10-17', 'Persyaratan magang', 'Menunggu', 3, 220003),
(4, '2026-10-18', 'Pendaftaran', 'Disetujui', 4, 230004),
(5, '2026-10-19', 'Program pertukaran', 'Ditolak', 5, 230005);

-- --------------------------------------------------------

--
-- Table structure for table `pengajuan_pembinaan`
--

CREATE TABLE `pengajuan_pembinaan` (
  `ID_Pengajuan_Pembinaan` int NOT NULL,
  `Tanggal_Pengajuan` date NOT NULL,
  `Status_Pengajuan` enum('Menunggu','Diterima','Ditolak') DEFAULT 'Menunggu',
  `NIM` int NOT NULL,
  `ID_Lomba` int NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

--
-- Dumping data for table `pengajuan_pembinaan`
--

INSERT INTO `pengajuan_pembinaan` (`ID_Pengajuan_Pembinaan`, `Tanggal_Pengajuan`, `Status_Pengajuan`, `NIM`, `ID_Lomba`) VALUES
(1, '2026-09-20', 'Diterima', 220001, 1),
(2, '2026-09-21', 'Diterima', 220002, 2),
(3, '2026-09-22', 'Diterima', 220003, 3),
(4, '2026-09-23', 'Diterima', 230004, 4),
(5, '2026-09-24', 'Diterima', 230005, 5);

-- --------------------------------------------------------

--
-- Table structure for table `pengajuan_skripsi`
--

CREATE TABLE `pengajuan_skripsi` (
  `ID_Pengajuan` int NOT NULL,
  `Judul_Skripsi` varchar(200) NOT NULL,
  `Tanggal_Pengajuan` date NOT NULL,
  `Status_Pengajuan` enum('Menunggu','Diterima','Ditolak') DEFAULT 'Menunggu',
  `NIM` int NOT NULL,
  `ID_Topik` int NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

--
-- Dumping data for table `pengajuan_skripsi`
--

INSERT INTO `pengajuan_skripsi` (`ID_Pengajuan`, `Judul_Skripsi`, `Tanggal_Pengajuan`, `Status_Pengajuan`, `NIM`, `ID_Topik`) VALUES
(1, 'Machine Learning untuk Rekomendasi Materi', '2026-09-01', 'Diterima', 220001, 1),
(2, 'Media Pembelajaran Informatika Berbasis Web', '2026-09-03', 'Diterima', 220002, 2),
(3, 'Klasterisasi Capaian Belajar dengan K-Means', '2026-09-05', 'Menunggu', 220003, 3),
(4, 'Sistem Informasi Layanan Program Studi', '2026-09-07', 'Diterima', 230004, 4),
(5, 'Analisis Keamanan Jaringan Kampus', '2026-09-09', 'Menunggu', 230005, 5);

-- --------------------------------------------------------

--
-- Table structure for table `pengembalian_barang`
--

CREATE TABLE `pengembalian_barang` (
  `ID_Pengembalian` int NOT NULL,
  `Tanggal_Pengembalian` date NOT NULL,
  `Kondisi_Akhir` enum('Baik','Rusak Ringan','Rusak Berat') NOT NULL,
  `Keterangan` text,
  `ID_Peminjaman_Barang` int NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

--
-- Dumping data for table `pengembalian_barang`
--

INSERT INTO `pengembalian_barang` (`ID_Pengembalian`, `Tanggal_Pengembalian`, `Kondisi_Akhir`, `Keterangan`, `ID_Peminjaman_Barang`) VALUES
(1, '2026-10-07', 'Baik', 'Barang lengkap', 1),
(2, '2026-10-11', 'Baik', 'Laptop kondisi baik', 2),
(3, '2026-10-12', 'Baik', 'Kabel lengkap', 3),
(4, '2026-10-13', 'Rusak Ringan', 'Ada kerusakan ringan', 4),
(5, '2026-10-14', 'Baik', 'Papan tulis baik', 5);

-- --------------------------------------------------------

--
-- Table structure for table `pengguna`
--

CREATE TABLE `pengguna` (
  `ID_Pengguna` int NOT NULL,
  `Username` varchar(50) NOT NULL,
  `Email` varchar(100) NOT NULL,
  `Password` varchar(100) NOT NULL,
  `Status_Akun` enum('Aktif','Nonaktif') NOT NULL,
  `ID_Role` int NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

--
-- Dumping data for table `pengguna`
--

INSERT INTO `pengguna` (`ID_Pengguna`, `Username`, `Email`, `Password`, `Status_Akun`, `ID_Role`) VALUES
(1, 'admin01', 'admin01@example.com', 'contoh_hash_01', 'Aktif', 1),
(2, 'mhs01', 'mhs01@example.com', 'contoh_hash_02', 'Aktif', 2),
(3, 'mhs02', 'mhs02@example.com', 'contoh_hash_03', 'Aktif', 2),
(4, 'mhs03', 'mhs03@example.com', 'contoh_hash_04', 'Aktif', 2),
(5, 'mhs04', 'mhs04@example.com', 'contoh_hash_05', 'Aktif', 2),
(6, 'mhs05', 'mhs05@example.com', 'contoh_hash_06', 'Aktif', 2),
(7, 'dosen01', 'dosen01@example.com', 'contoh_hash_07', 'Aktif', 3),
(8, 'dosen02', 'dosen02@example.com', 'contoh_hash_08', 'Aktif', 3),
(9, 'dosen03', 'dosen03@example.com', 'contoh_hash_09', 'Aktif', 3),
(10, 'dosen04', 'dosen04@example.com', 'contoh_hash_10', 'Aktif', 3),
(11, 'dosen05', 'dosen05@example.com', 'contoh_hash_11', 'Aktif', 3),
(12, 'operator01', 'operator01@example.com', 'contoh_hash_12', 'Aktif', 4),
(13, 'operator02', 'operator02@example.com', 'contoh_hash_13', 'Aktif', 4),
(14, 'kaprodi01', 'kaprodi01@example.com', 'contoh_hash_14', 'Aktif', 5),
(15, 'admin02', 'admin02@example.com', 'contoh_hash_15', 'Nonaktif', 1);

-- --------------------------------------------------------

--
-- Table structure for table `pengumuman`
--

CREATE TABLE `pengumuman` (
  `ID_Pengumuman` int NOT NULL,
  `Judul` varchar(150) NOT NULL,
  `Isi_Pengumuman` text NOT NULL,
  `Tanggal_Publikasi` date NOT NULL,
  `ID_Pengguna` int NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

--
-- Dumping data for table `pengumuman`
--

INSERT INTO `pengumuman` (`ID_Pengumuman`, `Judul`, `Isi_Pengumuman`, `Tanggal_Publikasi`, `ID_Pengguna`) VALUES
(1, 'Jadwal Pengajuan Skripsi', 'Pengajuan skripsi semester ganjil dibuka sesuai jadwal.', '2026-08-20', 1),
(2, 'Peminjaman Ruangan', 'Pengajuan ruangan dilakukan melalui sistem.', '2026-08-22', 12),
(3, 'Pembinaan Lomba', 'Mahasiswa dapat mengajukan pembinaan lomba.', '2026-08-25', 13),
(4, 'Layanan Administrasi', 'Pengajuan surat dapat dilakukan melalui sistem.', '2026-08-28', 14),
(5, 'Pemeliharaan Inventaris', 'Peminjaman barang harus dicatat dan dikembalikan.', '2026-09-01', 1);

-- --------------------------------------------------------

--
-- Table structure for table `penugasan_pembimbing`
--

CREATE TABLE `penugasan_pembimbing` (
  `ID_Penugasan` int NOT NULL,
  `Jenis_Pembimbing` enum('Utama','Pendamping') NOT NULL,
  `Tanggal_Penugasan` date NOT NULL,
  `NIP` int NOT NULL,
  `ID_Pengajuan` int NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

--
-- Dumping data for table `penugasan_pembimbing`
--

INSERT INTO `penugasan_pembimbing` (`ID_Penugasan`, `Jenis_Pembimbing`, `Tanggal_Penugasan`, `NIP`, `ID_Pengajuan`) VALUES
(1, 'Utama', '2026-09-10', 19850001, 1),
(2, 'Utama', '2026-09-11', 19850002, 2),
(3, 'Utama', '2026-09-12', 19850003, 3),
(4, 'Utama', '2026-09-13', 19850004, 4),
(5, 'Utama', '2026-09-14', 19850005, 5);

-- --------------------------------------------------------

--
-- Table structure for table `penugasan_pembina`
--

CREATE TABLE `penugasan_pembina` (
  `ID_Penugasan_Pembina` int NOT NULL,
  `Tanggal_Penugasan` date NOT NULL,
  `Status_Pembinaan` enum('Belum Dimulai','Sedang Berjalan','Selesai') DEFAULT 'Belum Dimulai',
  `ID_Pengajuan_Pembinaan` int NOT NULL,
  `NIP` int NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

--
-- Dumping data for table `penugasan_pembina`
--

INSERT INTO `penugasan_pembina` (`ID_Penugasan_Pembina`, `Tanggal_Penugasan`, `Status_Pembinaan`, `ID_Pengajuan_Pembinaan`, `NIP`) VALUES
(1, '2026-09-25', 'Sedang Berjalan', 1, 19850001),
(2, '2026-09-25', 'Sedang Berjalan', 2, 19850002),
(3, '2026-09-26', 'Belum Dimulai', 3, 19850003),
(4, '2026-09-26', 'Selesai', 4, 19850004),
(5, '2026-09-27', 'Belum Dimulai', 5, 19850005);

-- --------------------------------------------------------

--
-- Table structure for table `perlombaan`
--

CREATE TABLE `perlombaan` (
  `ID_Lomba` int NOT NULL,
  `Nama_Lomba` varchar(150) NOT NULL,
  `Penyelenggara` varchar(100) DEFAULT NULL,
  `Tanggal_Mulai` date DEFAULT NULL,
  `Tanggal_Selesai` date DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

--
-- Dumping data for table `perlombaan`
--

INSERT INTO `perlombaan` (`ID_Lomba`, `Nama_Lomba`, `Penyelenggara`, `Tanggal_Mulai`, `Tanggal_Selesai`) VALUES
(1, 'Gemastik', 'Perguruan Tinggi', '2026-10-01', '2026-10-05'),
(2, 'Lomba Inovasi Digital', 'Universitas', '2026-10-10', '2026-10-12'),
(3, 'Kompetisi Pemrograman', 'Himpunan Informatika', '2026-10-15', '2026-10-16'),
(4, 'Lomba Karya Tulis Ilmiah', 'Fakultas', '2026-10-20', '2026-10-22'),
(5, 'Kompetisi UI/UX', 'Komunitas Teknologi', '2026-10-25', '2026-10-26');

-- --------------------------------------------------------

--
-- Table structure for table `prestasi`
--

CREATE TABLE `prestasi` (
  `ID_Prestasi` int NOT NULL,
  `Nama_Prestasi` varchar(150) NOT NULL,
  `Peringkat` varchar(50) DEFAULT NULL,
  `Tahun` year DEFAULT NULL,
  `ID_Pengajuan_Pembinaan` int NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

--
-- Dumping data for table `prestasi`
--

INSERT INTO `prestasi` (`ID_Prestasi`, `Nama_Prestasi`, `Peringkat`, `Tahun`, `ID_Pengajuan_Pembinaan`) VALUES
(1, 'Finalis Gemastik', 'Finalis', 2026, 1),
(2, 'Inovasi Digital', 'Juara 2', 2026, 2),
(3, 'Kompetisi Pemrograman', 'Peserta', 2026, 3),
(4, 'Karya Tulis Ilmiah', 'Juara 1', 2026, 4),
(5, 'Kompetisi UI/UX', 'Peserta', 2026, 5);

-- --------------------------------------------------------

--
-- Table structure for table `prodi`
--

CREATE TABLE `prodi` (
  `ID_Prodi` int NOT NULL,
  `Nama_Prodi` varchar(50) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

--
-- Dumping data for table `prodi`
--

INSERT INTO `prodi` (`ID_Prodi`, `Nama_Prodi`) VALUES
(1, 'Pendidikan Ilmu Komputer'),
(2, 'Ilmu Komputer');

-- --------------------------------------------------------

--
-- Table structure for table `riwayat_bimbingan`
--

CREATE TABLE `riwayat_bimbingan` (
  `ID_Riwayat` int NOT NULL,
  `Catatan` text,
  `Hasil_Bimbingan` text,
  `Tanggal` date NOT NULL,
  `ID_Jadwal` int NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

--
-- Dumping data for table `riwayat_bimbingan`
--

INSERT INTO `riwayat_bimbingan` (`ID_Riwayat`, `Catatan`, `Hasil_Bimbingan`, `Tanggal`, `ID_Jadwal`) VALUES
(1, 'Bahas latar belakang', 'Perbaiki rumusan masalah', '2026-09-15', 1),
(2, 'Bahas rancangan media', 'Lanjutkan prototipe', '2026-09-16', 2),
(3, 'Bahas metode', 'Siapkan data pengujian', '2026-09-17', 3),
(4, 'Bahas kebutuhan sistem', 'Lengkapi diagram', '2026-09-18', 4),
(5, 'Jadwal dibatalkan', 'Jadwalkan ulang', '2026-09-19', 5);

-- --------------------------------------------------------

--
-- Table structure for table `role`
--

CREATE TABLE `role` (
  `ID_Role` int NOT NULL,
  `Nama_Role` varchar(20) NOT NULL,
  `Deskripsi` text NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

--
-- Dumping data for table `role`
--

INSERT INTO `role` (`ID_Role`, `Nama_Role`, `Deskripsi`) VALUES
(1, 'Admin', 'Mengelola seluruh data dan layanan sistem'),
(2, 'Mahasiswa', 'Mengakses layanan sebagai mahasiswa'),
(3, 'Dosen', 'Mengakses layanan sebagai dosen'),
(4, 'Operator Prodi', 'Mengelola administrasi program studi'),
(5, 'Kaprodi', 'Memantau layanan program studi');

-- --------------------------------------------------------

--
-- Table structure for table `ruangan`
--

CREATE TABLE `ruangan` (
  `ID_Ruang` int NOT NULL,
  `Nama_Ruangan` varchar(100) NOT NULL,
  `Kode_Ruangan` varchar(20) NOT NULL,
  `Kapasitas` int NOT NULL,
  `Lokasi` varchar(100) DEFAULT NULL,
  `Status_Ruangan` enum('Tersedia','Digunakan','Tidak Tersedia') DEFAULT 'Tersedia'
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

--
-- Dumping data for table `ruangan`
--

INSERT INTO `ruangan` (`ID_Ruang`, `Nama_Ruangan`, `Kode_Ruangan`, `Kapasitas`, `Lokasi`, `Status_Ruangan`) VALUES
(1, 'Ruang Kelas 1', 'RK-01', 30, 'Gedung A', 'Tersedia'),
(2, 'Ruang Kelas 2', 'RK-02', 35, 'Gedung A', 'Tersedia'),
(3, 'Lab Komputer 1', 'LAB-01', 25, 'Gedung B', 'Digunakan'),
(4, 'Ruang Seminar', 'RS-01', 60, 'Gedung C', 'Tersedia'),
(5, 'Ruang Diskusi', 'RD-01', 15, 'Gedung A', 'Tidak Tersedia');

-- --------------------------------------------------------

--
-- Table structure for table `topik_penelitian`
--

CREATE TABLE `topik_penelitian` (
  `ID_Topik` int NOT NULL,
  `Nama_Topik` varchar(100) NOT NULL,
  `Deskripsi` text NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

--
-- Dumping data for table `topik_penelitian`
--

INSERT INTO `topik_penelitian` (`ID_Topik`, `Nama_Topik`, `Deskripsi`) VALUES
(1, 'AI dalam Pendidikan', 'Penerapan AI untuk pembelajaran'),
(2, 'Media Pembelajaran', 'Pengembangan media berbasis web/mobile'),
(3, 'Analisis Data Pendidikan', 'Analisis data capaian pendidikan'),
(4, 'Sistem Informasi Akademik', 'Pengembangan layanan akademik'),
(5, 'Jaringan dan Keamanan', 'Kajian jaringan dan keamanan informasi');

--
-- Indexes for dumped tables
--

--
-- Indexes for table `barang`
--
ALTER TABLE `barang`
  ADD PRIMARY KEY (`ID_Barang`),
  ADD KEY `fk_barang_lokasi` (`ID_Lokasi`),
  ADD KEY `fk_barang_kategori` (`ID_Kategori_Barang`);

--
-- Indexes for table `bidang_keahlian`
--
ALTER TABLE `bidang_keahlian`
  ADD PRIMARY KEY (`ID_Bidang`);

--
-- Indexes for table `detail_peminjaman_barang`
--
ALTER TABLE `detail_peminjaman_barang`
  ADD PRIMARY KEY (`ID_Detail_Barang`),
  ADD KEY `fk_detail_peminjaman` (`ID_Peminjaman_Barang`),
  ADD KEY `fk_detail_barang` (`ID_Barang`);

--
-- Indexes for table `dosen`
--
ALTER TABLE `dosen`
  ADD PRIMARY KEY (`NIP`),
  ADD KEY `fk_dosen_prodi` (`ID_Prodi`),
  ADD KEY `fk_dosen_pengguna` (`ID_Pengguna`);

--
-- Indexes for table `dosen_keahlian`
--
ALTER TABLE `dosen_keahlian`
  ADD PRIMARY KEY (`ID_Dosen`,`ID_Bidang`),
  ADD KEY `fk_dosen_keahlian_bidang` (`ID_Bidang`);

--
-- Indexes for table `jadwal_bimbingan`
--
ALTER TABLE `jadwal_bimbingan`
  ADD PRIMARY KEY (`ID_Jadwal`),
  ADD KEY `fk_jadwal_penugasan` (`ID_Penugasan`);

--
-- Indexes for table `jenis_administrasi`
--
ALTER TABLE `jenis_administrasi`
  ADD PRIMARY KEY (`ID_Jenis_Administrasi`);

--
-- Indexes for table `kategori_barang`
--
ALTER TABLE `kategori_barang`
  ADD PRIMARY KEY (`ID_Kategori_Barang`);

--
-- Indexes for table `kategori_lomba`
--
ALTER TABLE `kategori_lomba`
  ADD PRIMARY KEY (`ID_Kategori`);

--
-- Indexes for table `kesediaan_dosen`
--
ALTER TABLE `kesediaan_dosen`
  ADD PRIMARY KEY (`ID_Kesediaan`),
  ADD KEY `fk_kesediaan_NIP_dosen` (`NIP`);

--
-- Indexes for table `kouta_bimbingan`
--
ALTER TABLE `kouta_bimbingan`
  ADD PRIMARY KEY (`ID_Kouta`),
  ADD KEY `fk_kouta_dosen` (`NIP`);

--
-- Indexes for table `lokasi_penyimpanan`
--
ALTER TABLE `lokasi_penyimpanan`
  ADD PRIMARY KEY (`ID_Lokasi`);

--
-- Indexes for table `mahasiswa`
--
ALTER TABLE `mahasiswa`
  ADD PRIMARY KEY (`NIM`),
  ADD KEY `fk_ID_Prodi` (`ID_Prodi`),
  ADD KEY `fk_ID_Pengguna` (`ID_Pengguna`);

--
-- Indexes for table `peminjaman_barang`
--
ALTER TABLE `peminjaman_barang`
  ADD PRIMARY KEY (`ID_Peminjaman_Barang`),
  ADD KEY `fk_peminjaman_barang_mahasiswa` (`NIM`);

--
-- Indexes for table `peminjaman_ruangan`
--
ALTER TABLE `peminjaman_ruangan`
  ADD PRIMARY KEY (`ID_Peminjaman_Ruangan`),
  ADD KEY `fk_peminjaman_ruangan_mahasiswa` (`NIM`),
  ADD KEY `fk_peminjaman_ruangan_ruang` (`ID_Ruang`);

--
-- Indexes for table `pengaduan`
--
ALTER TABLE `pengaduan`
  ADD PRIMARY KEY (`ID_Pengaduan`),
  ADD KEY `fk_pengaduan_mahasiswa` (`NIM`);

--
-- Indexes for table `pengajuan_administrasi`
--
ALTER TABLE `pengajuan_administrasi`
  ADD PRIMARY KEY (`ID_Pengajuan_Administrasi`),
  ADD KEY `fk_administrasi_jenis` (`ID_Jenis_Administrasi`),
  ADD KEY `fk_administrasi_mahasiswa` (`NIM`);

--
-- Indexes for table `pengajuan_pembinaan`
--
ALTER TABLE `pengajuan_pembinaan`
  ADD PRIMARY KEY (`ID_Pengajuan_Pembinaan`),
  ADD KEY `fk_pembinaan_mahasiswa` (`NIM`),
  ADD KEY `fk_pembinaan_lomba` (`ID_Lomba`);

--
-- Indexes for table `pengajuan_skripsi`
--
ALTER TABLE `pengajuan_skripsi`
  ADD PRIMARY KEY (`ID_Pengajuan`),
  ADD KEY `fk_pengajuan_mahasiswa` (`NIM`),
  ADD KEY `fk_pengajuan_topik` (`ID_Topik`);

--
-- Indexes for table `pengembalian_barang`
--
ALTER TABLE `pengembalian_barang`
  ADD PRIMARY KEY (`ID_Pengembalian`),
  ADD KEY `fk_pengembalian_peminjaman` (`ID_Peminjaman_Barang`);

--
-- Indexes for table `pengguna`
--
ALTER TABLE `pengguna`
  ADD PRIMARY KEY (`ID_Pengguna`),
  ADD KEY `fk_ID_Role` (`ID_Role`);

--
-- Indexes for table `pengumuman`
--
ALTER TABLE `pengumuman`
  ADD PRIMARY KEY (`ID_Pengumuman`),
  ADD KEY `fk_pengumuman_pengguna` (`ID_Pengguna`);

--
-- Indexes for table `penugasan_pembimbing`
--
ALTER TABLE `penugasan_pembimbing`
  ADD PRIMARY KEY (`ID_Penugasan`),
  ADD KEY `fk_penugasan_dosen` (`NIP`),
  ADD KEY `fk_penugasan_pengajuan` (`ID_Pengajuan`);

--
-- Indexes for table `penugasan_pembina`
--
ALTER TABLE `penugasan_pembina`
  ADD PRIMARY KEY (`ID_Penugasan_Pembina`),
  ADD KEY `fk_penugasan_pembina_pengajuan` (`ID_Pengajuan_Pembinaan`),
  ADD KEY `fk_penugasan_pembina_dosen` (`NIP`);

--
-- Indexes for table `perlombaan`
--
ALTER TABLE `perlombaan`
  ADD PRIMARY KEY (`ID_Lomba`);

--
-- Indexes for table `prestasi`
--
ALTER TABLE `prestasi`
  ADD PRIMARY KEY (`ID_Prestasi`),
  ADD KEY `fk_prestasi_pembinaan` (`ID_Pengajuan_Pembinaan`);

--
-- Indexes for table `prodi`
--
ALTER TABLE `prodi`
  ADD PRIMARY KEY (`ID_Prodi`);

--
-- Indexes for table `riwayat_bimbingan`
--
ALTER TABLE `riwayat_bimbingan`
  ADD PRIMARY KEY (`ID_Riwayat`),
  ADD KEY `fk_riwayat_jadwal` (`ID_Jadwal`);

--
-- Indexes for table `role`
--
ALTER TABLE `role`
  ADD PRIMARY KEY (`ID_Role`);

--
-- Indexes for table `ruangan`
--
ALTER TABLE `ruangan`
  ADD PRIMARY KEY (`ID_Ruang`);

--
-- Indexes for table `topik_penelitian`
--
ALTER TABLE `topik_penelitian`
  ADD PRIMARY KEY (`ID_Topik`);

--
-- AUTO_INCREMENT for dumped tables
--

--
-- AUTO_INCREMENT for table `barang`
--
ALTER TABLE `barang`
  MODIFY `ID_Barang` int NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=6;

--
-- AUTO_INCREMENT for table `detail_peminjaman_barang`
--
ALTER TABLE `detail_peminjaman_barang`
  MODIFY `ID_Detail_Barang` int NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=6;

--
-- AUTO_INCREMENT for table `jadwal_bimbingan`
--
ALTER TABLE `jadwal_bimbingan`
  MODIFY `ID_Jadwal` int NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=6;

--
-- AUTO_INCREMENT for table `jenis_administrasi`
--
ALTER TABLE `jenis_administrasi`
  MODIFY `ID_Jenis_Administrasi` int NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=6;

--
-- AUTO_INCREMENT for table `kategori_barang`
--
ALTER TABLE `kategori_barang`
  MODIFY `ID_Kategori_Barang` int NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=6;

--
-- AUTO_INCREMENT for table `kategori_lomba`
--
ALTER TABLE `kategori_lomba`
  MODIFY `ID_Kategori` int NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=6;

--
-- AUTO_INCREMENT for table `kouta_bimbingan`
--
ALTER TABLE `kouta_bimbingan`
  MODIFY `ID_Kouta` int NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=6;

--
-- AUTO_INCREMENT for table `lokasi_penyimpanan`
--
ALTER TABLE `lokasi_penyimpanan`
  MODIFY `ID_Lokasi` int NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=6;

--
-- AUTO_INCREMENT for table `peminjaman_barang`
--
ALTER TABLE `peminjaman_barang`
  MODIFY `ID_Peminjaman_Barang` int NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=6;

--
-- AUTO_INCREMENT for table `peminjaman_ruangan`
--
ALTER TABLE `peminjaman_ruangan`
  MODIFY `ID_Peminjaman_Ruangan` int NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=6;

--
-- AUTO_INCREMENT for table `pengaduan`
--
ALTER TABLE `pengaduan`
  MODIFY `ID_Pengaduan` int NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=6;

--
-- AUTO_INCREMENT for table `pengajuan_administrasi`
--
ALTER TABLE `pengajuan_administrasi`
  MODIFY `ID_Pengajuan_Administrasi` int NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=6;

--
-- AUTO_INCREMENT for table `pengajuan_pembinaan`
--
ALTER TABLE `pengajuan_pembinaan`
  MODIFY `ID_Pengajuan_Pembinaan` int NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=6;

--
-- AUTO_INCREMENT for table `pengajuan_skripsi`
--
ALTER TABLE `pengajuan_skripsi`
  MODIFY `ID_Pengajuan` int NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=6;

--
-- AUTO_INCREMENT for table `pengembalian_barang`
--
ALTER TABLE `pengembalian_barang`
  MODIFY `ID_Pengembalian` int NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=6;

--
-- AUTO_INCREMENT for table `pengumuman`
--
ALTER TABLE `pengumuman`
  MODIFY `ID_Pengumuman` int NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=6;

--
-- AUTO_INCREMENT for table `penugasan_pembimbing`
--
ALTER TABLE `penugasan_pembimbing`
  MODIFY `ID_Penugasan` int NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=6;

--
-- AUTO_INCREMENT for table `penugasan_pembina`
--
ALTER TABLE `penugasan_pembina`
  MODIFY `ID_Penugasan_Pembina` int NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=6;

--
-- AUTO_INCREMENT for table `perlombaan`
--
ALTER TABLE `perlombaan`
  MODIFY `ID_Lomba` int NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=6;

--
-- AUTO_INCREMENT for table `prestasi`
--
ALTER TABLE `prestasi`
  MODIFY `ID_Prestasi` int NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=6;

--
-- AUTO_INCREMENT for table `riwayat_bimbingan`
--
ALTER TABLE `riwayat_bimbingan`
  MODIFY `ID_Riwayat` int NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=6;

--
-- AUTO_INCREMENT for table `role`
--
ALTER TABLE `role`
  MODIFY `ID_Role` int NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=6;

--
-- AUTO_INCREMENT for table `ruangan`
--
ALTER TABLE `ruangan`
  MODIFY `ID_Ruang` int NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=6;

--
-- Constraints for dumped tables
--

--
-- Constraints for table `barang`
--
ALTER TABLE `barang`
  ADD CONSTRAINT `fk_barang_kategori` FOREIGN KEY (`ID_Kategori_Barang`) REFERENCES `kategori_barang` (`ID_Kategori_Barang`),
  ADD CONSTRAINT `fk_barang_lokasi` FOREIGN KEY (`ID_Lokasi`) REFERENCES `lokasi_penyimpanan` (`ID_Lokasi`);

--
-- Constraints for table `detail_peminjaman_barang`
--
ALTER TABLE `detail_peminjaman_barang`
  ADD CONSTRAINT `fk_detail_barang` FOREIGN KEY (`ID_Barang`) REFERENCES `barang` (`ID_Barang`),
  ADD CONSTRAINT `fk_detail_peminjaman` FOREIGN KEY (`ID_Peminjaman_Barang`) REFERENCES `peminjaman_barang` (`ID_Peminjaman_Barang`);

--
-- Constraints for table `dosen`
--
ALTER TABLE `dosen`
  ADD CONSTRAINT `fk_dosen_pengguna` FOREIGN KEY (`ID_Pengguna`) REFERENCES `pengguna` (`ID_Pengguna`) ON DELETE RESTRICT ON UPDATE RESTRICT,
  ADD CONSTRAINT `fk_dosen_prodi` FOREIGN KEY (`ID_Prodi`) REFERENCES `prodi` (`ID_Prodi`) ON DELETE RESTRICT ON UPDATE RESTRICT;

--
-- Constraints for table `dosen_keahlian`
--
ALTER TABLE `dosen_keahlian`
  ADD CONSTRAINT `fk_dosen_keahlian_bidang` FOREIGN KEY (`ID_Bidang`) REFERENCES `bidang_keahlian` (`ID_Bidang`),
  ADD CONSTRAINT `fk_id_dosen_keahlian` FOREIGN KEY (`ID_Dosen`) REFERENCES `dosen` (`NIP`) ON DELETE RESTRICT ON UPDATE RESTRICT;

--
-- Constraints for table `jadwal_bimbingan`
--
ALTER TABLE `jadwal_bimbingan`
  ADD CONSTRAINT `fk_jadwal_penugasan` FOREIGN KEY (`ID_Penugasan`) REFERENCES `penugasan_pembimbing` (`ID_Penugasan`);

--
-- Constraints for table `kesediaan_dosen`
--
ALTER TABLE `kesediaan_dosen`
  ADD CONSTRAINT `fk_kesediaan_NIP_dosen` FOREIGN KEY (`NIP`) REFERENCES `dosen` (`NIP`) ON DELETE RESTRICT ON UPDATE RESTRICT;

--
-- Constraints for table `kouta_bimbingan`
--
ALTER TABLE `kouta_bimbingan`
  ADD CONSTRAINT `fk_kouta_dosen` FOREIGN KEY (`NIP`) REFERENCES `dosen` (`NIP`);

--
-- Constraints for table `mahasiswa`
--
ALTER TABLE `mahasiswa`
  ADD CONSTRAINT `fk_ID_Pengguna` FOREIGN KEY (`ID_Pengguna`) REFERENCES `pengguna` (`ID_Pengguna`) ON DELETE RESTRICT ON UPDATE RESTRICT,
  ADD CONSTRAINT `fk_ID_Prodi` FOREIGN KEY (`ID_Prodi`) REFERENCES `prodi` (`ID_Prodi`) ON DELETE RESTRICT ON UPDATE RESTRICT;

--
-- Constraints for table `peminjaman_barang`
--
ALTER TABLE `peminjaman_barang`
  ADD CONSTRAINT `fk_peminjaman_barang_mahasiswa` FOREIGN KEY (`NIM`) REFERENCES `mahasiswa` (`NIM`);

--
-- Constraints for table `peminjaman_ruangan`
--
ALTER TABLE `peminjaman_ruangan`
  ADD CONSTRAINT `fk_peminjaman_ruangan_mahasiswa` FOREIGN KEY (`NIM`) REFERENCES `mahasiswa` (`NIM`),
  ADD CONSTRAINT `fk_peminjaman_ruangan_ruang` FOREIGN KEY (`ID_Ruang`) REFERENCES `ruangan` (`ID_Ruang`);

--
-- Constraints for table `pengaduan`
--
ALTER TABLE `pengaduan`
  ADD CONSTRAINT `fk_pengaduan_mahasiswa` FOREIGN KEY (`NIM`) REFERENCES `mahasiswa` (`NIM`);

--
-- Constraints for table `pengajuan_administrasi`
--
ALTER TABLE `pengajuan_administrasi`
  ADD CONSTRAINT `fk_administrasi_jenis` FOREIGN KEY (`ID_Jenis_Administrasi`) REFERENCES `jenis_administrasi` (`ID_Jenis_Administrasi`),
  ADD CONSTRAINT `fk_administrasi_mahasiswa` FOREIGN KEY (`NIM`) REFERENCES `mahasiswa` (`NIM`);

--
-- Constraints for table `pengajuan_pembinaan`
--
ALTER TABLE `pengajuan_pembinaan`
  ADD CONSTRAINT `fk_pembinaan_lomba` FOREIGN KEY (`ID_Lomba`) REFERENCES `perlombaan` (`ID_Lomba`),
  ADD CONSTRAINT `fk_pembinaan_mahasiswa` FOREIGN KEY (`NIM`) REFERENCES `mahasiswa` (`NIM`);

--
-- Constraints for table `pengajuan_skripsi`
--
ALTER TABLE `pengajuan_skripsi`
  ADD CONSTRAINT `fk_pengajuan_mahasiswa` FOREIGN KEY (`NIM`) REFERENCES `mahasiswa` (`NIM`),
  ADD CONSTRAINT `fk_pengajuan_topik` FOREIGN KEY (`ID_Topik`) REFERENCES `topik_penelitian` (`ID_Topik`);

--
-- Constraints for table `pengembalian_barang`
--
ALTER TABLE `pengembalian_barang`
  ADD CONSTRAINT `fk_pengembalian_peminjaman` FOREIGN KEY (`ID_Peminjaman_Barang`) REFERENCES `peminjaman_barang` (`ID_Peminjaman_Barang`);

--
-- Constraints for table `pengguna`
--
ALTER TABLE `pengguna`
  ADD CONSTRAINT `fk_ID_Role` FOREIGN KEY (`ID_Role`) REFERENCES `role` (`ID_Role`) ON DELETE RESTRICT ON UPDATE RESTRICT;

--
-- Constraints for table `pengumuman`
--
ALTER TABLE `pengumuman`
  ADD CONSTRAINT `fk_pengumuman_pengguna` FOREIGN KEY (`ID_Pengguna`) REFERENCES `pengguna` (`ID_Pengguna`);

--
-- Constraints for table `penugasan_pembimbing`
--
ALTER TABLE `penugasan_pembimbing`
  ADD CONSTRAINT `fk_penugasan_dosen` FOREIGN KEY (`NIP`) REFERENCES `dosen` (`NIP`),
  ADD CONSTRAINT `fk_penugasan_pengajuan` FOREIGN KEY (`ID_Pengajuan`) REFERENCES `pengajuan_skripsi` (`ID_Pengajuan`);

--
-- Constraints for table `penugasan_pembina`
--
ALTER TABLE `penugasan_pembina`
  ADD CONSTRAINT `fk_penugasan_pembina_dosen` FOREIGN KEY (`NIP`) REFERENCES `dosen` (`NIP`),
  ADD CONSTRAINT `fk_penugasan_pembina_pengajuan` FOREIGN KEY (`ID_Pengajuan_Pembinaan`) REFERENCES `pengajuan_pembinaan` (`ID_Pengajuan_Pembinaan`);

--
-- Constraints for table `prestasi`
--
ALTER TABLE `prestasi`
  ADD CONSTRAINT `fk_prestasi_pembinaan` FOREIGN KEY (`ID_Pengajuan_Pembinaan`) REFERENCES `pengajuan_pembinaan` (`ID_Pengajuan_Pembinaan`);

--
-- Constraints for table `riwayat_bimbingan`
--
ALTER TABLE `riwayat_bimbingan`
  ADD CONSTRAINT `fk_riwayat_jadwal` FOREIGN KEY (`ID_Jadwal`) REFERENCES `jadwal_bimbingan` (`ID_Jadwal`);
COMMIT;

/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
