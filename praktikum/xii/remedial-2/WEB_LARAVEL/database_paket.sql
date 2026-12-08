-- Database: db_ekspedisi_remedial2
-- Tabel: tb_paket (Single Table, Tanpa Relasi)

CREATE DATABASE IF NOT EXISTS `db_ekspedisi_remedial2`;
USE `db_ekspedisi_remedial2`;

DROP TABLE IF EXISTS `tb_paket`;
CREATE TABLE `tb_paket` (
    `id_paket` INT AUTO_INCREMENT PRIMARY KEY,
    `kode_resi` VARCHAR(20) NOT NULL UNIQUE,
    `nama_pengirim` VARCHAR(100) NOT NULL,
    `tujuan_kota` VARCHAR(100) NOT NULL,
    `berat_kg` INT NOT NULL,
    `tanggal_kirim` DATE NOT NULL,
    `status` ENUM('Diproses', 'Terkirim') NOT NULL DEFAULT 'Diproses',
    `created_at` TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    `updated_at` TIMESTAMP DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;

-- Data Dummy Awal
INSERT INTO `tb_paket` (`kode_resi`, `nama_pengirim`, `tujuan_kota`, `berat_kg`, `tanggal_kirim`, `status`) VALUES
('KLT-001', 'Andi Pratama', 'Bandung', 3, '2026-12-07', 'Diproses'),
('KLT-002', 'Siti Nurhaliza', 'Surabaya', 5, '2026-12-07', 'Diproses'),
('KLT-003', 'Budi Hartono', 'Yogyakarta', 2, '2026-12-06', 'Terkirim'),
('KLT-004', 'Dewi Lestari', 'Semarang', 4, '2026-12-06', 'Terkirim');
