-- Database: db_kopi_remedial_web
-- Tabel: tb_pesanan (Single Table, Tanpa Relasi — Remedial Web PHP Kelas XI)

CREATE DATABASE IF NOT EXISTS `db_kopi_remedial_web`;
USE `db_kopi_remedial_web`;

DROP TABLE IF EXISTS `tb_pesanan`;
CREATE TABLE `tb_pesanan` (
    `id_pesanan` INT AUTO_INCREMENT PRIMARY KEY,
    `nama_pelanggan` VARCHAR(100) NOT NULL,
    `no_meja` VARCHAR(15) NOT NULL,
    `menu_pesanan` VARCHAR(150) NOT NULL,
    `jumlah` INT NOT NULL,
    `status` ENUM('Diproses', 'Selesai') NOT NULL DEFAULT 'Diproses',
    `waktu_pesan` TIMESTAMP DEFAULT CURRENT_TIMESTAMP
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;

-- Data Dummy Awal (5 Pesanan Meja)
INSERT INTO `tb_pesanan` (`nama_pelanggan`, `no_meja`, `menu_pesanan`, `jumlah`, `status`) VALUES
('Nadia Kartika', 'M-01', 'Caramel Macchiato Ice', 2, 'Diproses'),
('Dimas Saputra', 'M-04', 'Espresso Single Origin Gayo', 1, 'Diproses'),
('Salsa Amelia', 'M-02', 'Matcha Latte Signature', 2, 'Selesai'),
('Raka Pratama', 'M-07', 'Croissant Butter Almond', 3, 'Selesai'),
('Bagas Wijaya', 'M-03', 'Earl Grey Milk Tea', 1, 'Diproses');
