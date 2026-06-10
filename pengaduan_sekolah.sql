-- ============================================================
-- DATABASE: Aplikasi Pengaduan Sarana Sekolah
-- Kode: KM25.4.1.1 | UKK Tahun Pelajaran 2025/2026
-- Konsentrasi Keahlian: Rekayasa Perangkat Lunak
-- ============================================================

CREATE DATABASE IF NOT EXISTS `pengaduan_sekolah`
  CHARACTER SET utf8mb4
  COLLATE utf8mb4_unicode_ci;

USE `pengaduan_sekolah`;

-- ------------------------------------------------------------
-- Tabel: admin
-- Menyimpan data akun admin
-- ------------------------------------------------------------
CREATE TABLE IF NOT EXISTS `admin` (
  `id_admin`  INT(5)        NOT NULL AUTO_INCREMENT,
  `username`  VARCHAR(50)   NOT NULL UNIQUE,
  `password`  VARCHAR(255)  NOT NULL,
  PRIMARY KEY (`id_admin`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;

-- ------------------------------------------------------------
-- Tabel: siswa
-- Menyimpan data siswa pelapor
-- ------------------------------------------------------------
CREATE TABLE IF NOT EXISTS `siswa` (
  `nis`    INT(10)      NOT NULL,
  `kelas`  VARCHAR(10)  NOT NULL,
  `nama`   VARCHAR(100) NOT NULL,
  `password` VARCHAR(255) NOT NULL,
  PRIMARY KEY (`nis`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;

-- ------------------------------------------------------------
-- Tabel: kategori
-- Menyimpan kategori aspirasi/pengaduan
-- ------------------------------------------------------------
CREATE TABLE IF NOT EXISTS `kategori` (
  `id_kategori`   INT(5)       NOT NULL AUTO_INCREMENT,
  `ket_kategori`  VARCHAR(30)  NOT NULL,
  PRIMARY KEY (`id_kategori`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;

-- ------------------------------------------------------------
-- Tabel: input_aspirasi
-- Menyimpan data input pengaduan dari siswa
-- ------------------------------------------------------------
CREATE TABLE IF NOT EXISTS `input_aspirasi` (
  `id_pelaporan`  INT(5)       NOT NULL AUTO_INCREMENT,
  `nis`           INT(10)      NOT NULL,
  `id_kategori`   INT(5)       NOT NULL,
  `lokasi`        VARCHAR(50)  NOT NULL,
  `ket`           VARCHAR(50)  NOT NULL,
  `tanggal`       DATE         NOT NULL DEFAULT (CURDATE()),
  PRIMARY KEY (`id_pelaporan`),
  FOREIGN KEY (`nis`)          REFERENCES `siswa`(`nis`)           ON UPDATE CASCADE ON DELETE CASCADE,
  FOREIGN KEY (`id_kategori`)  REFERENCES `kategori`(`id_kategori`) ON UPDATE CASCADE ON DELETE RESTRICT
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;

-- ------------------------------------------------------------
-- Tabel: aspirasi
-- Menyimpan status dan umpan balik aspirasi
-- ------------------------------------------------------------
CREATE TABLE IF NOT EXISTS `aspirasi` (
  `id_aspirasi`   INT(5)                             NOT NULL AUTO_INCREMENT,
  `id_pelaporan`  INT(5)                             NOT NULL,
  `status`        ENUM('Menunggu','Proses','Selesai') NOT NULL DEFAULT 'Menunggu',
  `id_kategori`   INT(5)                             NOT NULL,
  `feedback`      TEXT                               NULL,
  `updated_at`    TIMESTAMP                          NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
  PRIMARY KEY (`id_aspirasi`),
  FOREIGN KEY (`id_pelaporan`) REFERENCES `input_aspirasi`(`id_pelaporan`) ON UPDATE CASCADE ON DELETE CASCADE,
  FOREIGN KEY (`id_kategori`)  REFERENCES `kategori`(`id_kategori`)         ON UPDATE CASCADE ON DELETE RESTRICT
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;

-- ============================================================
-- DATA AWAL (SEED)
-- ============================================================

-- Admin (password: admin123)
INSERT INTO `admin` (`username`, `password`) VALUES
('admin', MD5('admin123'));

-- Siswa (password: siswa123)
INSERT INTO `siswa` (`nis`, `kelas`, `nama`, `password`) VALUES
(1234567890, 'XII RPL 1', 'Andi Pratama',      MD5('siswa123')),
(1234567891, 'XII RPL 1', 'Budi Santoso',      MD5('siswa123')),
(1234567892, 'XII RPL 2', 'Citra Dewi',        MD5('siswa123')),
(1234567893, 'XII RPL 2', 'Dian Lestari',      MD5('siswa123')),
(1234567894, 'XI TKJ 1',  'Eko Wahyudi',       MD5('siswa123'));

-- Kategori
INSERT INTO `kategori` (`ket_kategori`) VALUES
('Fasilitas Kelas'),
('Toilet'),
('Lapangan Olahraga'),
('Perpustakaan'),
('Laboratorium'),
('Kantin'),
('Parkir');

-- Input Aspirasi (contoh data)
INSERT INTO `input_aspirasi` (`nis`, `id_kategori`, `lokasi`, `ket`, `tanggal`) VALUES
(1234567890, 1, 'Kelas XII RPL 1',      'Proyektor rusak tidak bisa digunakan', '2026-05-10'),
(1234567891, 2, 'Toilet Lantai 2',      'Kran air tidak berfungsi',             '2026-05-12'),
(1234567892, 5, 'Lab Komputer A',       'Beberapa komputer tidak menyala',      '2026-05-15'),
(1234567890, 3, 'Lapangan Basket',      'Ring basket sebelah kiri patah',       '2026-05-20'),
(1234567893, 4, 'Perpustakaan',         'AC mati dan ruangan panas',            '2026-05-22'),
(1234567894, 6, 'Kantin Blok B',        'Saluran air tersumbat',                '2026-05-25'),
(1234567892, 1, 'Kelas XII RPL 2',      'Kursi banyak yang rusak',              '2026-06-01'),
(1234567891, 7, 'Area Parkir Motor',    'Atap parkir bocor saat hujan',         '2026-06-02');

-- Aspirasi (status & feedback)
INSERT INTO `aspirasi` (`id_pelaporan`, `status`, `id_kategori`, `feedback`, `updated_at`) VALUES
(1, 'Selesai',  1, 'Proyektor telah diperbaiki oleh teknisi pada tanggal 12 Mei 2026. Silakan digunakan kembali.', '2026-05-14 10:00:00'),
(2, 'Proses',   2, 'Laporan sudah diterima. Tim teknisi sedang dalam proses perbaikan kran air.', '2026-05-13 09:30:00'),
(3, 'Proses',   5, 'Teknisi IT sedang mendiagnosa komputer yang bermasalah. Estimasi selesai 3 hari kerja.', '2026-05-16 08:00:00'),
(4, 'Menunggu', 3, NULL, '2026-05-20 14:00:00'),
(5, 'Selesai',  4, 'AC telah diperbaiki dan sudah berfungsi normal kembali.', '2026-05-24 11:00:00'),
(6, 'Menunggu', 6, NULL, '2026-05-25 13:00:00'),
(7, 'Menunggu', 1, NULL, '2026-06-01 10:00:00'),
(8, 'Proses',   7, 'Tim sarana sedang mengurus perbaikan atap. Mohon bersabar.', '2026-06-02 15:00:00');
