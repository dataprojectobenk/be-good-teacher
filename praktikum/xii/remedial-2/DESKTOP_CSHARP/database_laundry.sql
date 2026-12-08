-- Database: db_laundry_remedial2
-- Tabel: tb_order_laundry (Single Table untuk Remedial 2 Desktop C# WinForms XII)

CREATE DATABASE IF NOT EXISTS `db_laundry_remedial2`;
USE `db_laundry_remedial2`;

DROP TABLE IF EXISTS `tb_order_laundry`;
CREATE TABLE `tb_order_laundry` (
    `id_order` INT AUTO_INCREMENT PRIMARY KEY,
    `kode_order` VARCHAR(20) NOT NULL UNIQUE,
    `nama_pelanggan` VARCHAR(100) NOT NULL,
    `jenis_layanan` VARCHAR(80) NOT NULL,
    `berat_kg` INT NOT NULL,
    `total_biaya` INT NOT NULL,
    `status_cucian` ENUM('Proses', 'Selesai') NOT NULL DEFAULT 'Proses',
    `created_at` TIMESTAMP DEFAULT CURRENT_TIMESTAMP
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;

-- Data Dummy Awal (5 Order Laundry)
INSERT INTO `tb_order_laundry` (`id_order`, `kode_order`, `nama_pelanggan`, `jenis_layanan`, `berat_kg`, `total_biaya`, `status_cucian`) VALUES
(1, 'LDR-001', 'Rina Safitri', 'Cuci Komplit Express', 3, 24000, 'Proses'),
(2, 'LDR-002', 'Dani Pratama', 'Cuci Kering Lipat', 4, 20000, 'Selesai'),
(3, 'LDR-003', 'Siti Rahma', 'Setrika Saja', 5, 25000, 'Proses'),
(4, 'LDR-004', 'Budi Santoso', 'Cuci Bedcover', 2, 35000, 'Selesai'),
(5, 'LDR-005', 'Nadia Putri', 'Cuci Komplit Reguler', 6, 36000, 'Proses');
