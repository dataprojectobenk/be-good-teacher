-- Database: db_kopi_remedial_desktop
-- Tabel: tb_antrean_kopi (Single Table untuk Remedial Desktop C# WinForms Kelas XI)

CREATE DATABASE IF NOT EXISTS `db_kopi_remedial_desktop`;
USE `db_kopi_remedial_desktop`;

DROP TABLE IF EXISTS `tb_antrean_kopi`;
CREATE TABLE `tb_antrean_kopi` (
    `id_antrean` INT AUTO_INCREMENT PRIMARY KEY,
    `kode_antrean` VARCHAR(20) NOT NULL UNIQUE,
    `nama_pelanggan` VARCHAR(100) NOT NULL,
    `nama_menu` VARCHAR(100) NOT NULL,
    `jumlah` INT NOT NULL,
    `total_harga` INT NOT NULL,
    `status_ambil` ENUM('Menunggu', 'Sudah Diambil') NOT NULL DEFAULT 'Menunggu',
    `created_at` TIMESTAMP DEFAULT CURRENT_TIMESTAMP
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;

-- Data Dummy Awal (5 Antrean Take-Away)
INSERT INTO `tb_antrean_kopi` (`id_antrean`, `kode_antrean`, `nama_pelanggan`, `nama_menu`, `jumlah`, `total_harga`, `status_ambil`) VALUES
(1, 'KPN-001', 'Nadia Kartika', 'Caramel Macchiato Ice', 2, 64000, 'Menunggu'),
(2, 'KPN-002', 'Dimas Saputra', 'Espresso Single Origin Gayo', 1, 25000, 'Sudah Diambil'),
(3, 'KPN-003', 'Salsa Amelia', 'Matcha Latte Signature', 2, 56000, 'Menunggu'),
(4, 'KPN-004', 'Raka Pratama', 'Croissant Butter Almond', 3, 72000, 'Sudah Diambil'),
(5, 'KPN-005', 'Bagas Wijaya', 'Earl Grey Milk Tea', 1, 26000, 'Menunggu');
