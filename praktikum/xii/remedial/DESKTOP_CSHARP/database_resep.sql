-- Database: db_apotek_remedial_desktop
-- Tabel: tb_resep (Single Table untuk Remedial Desktop C# WinForms XII)

CREATE DATABASE IF NOT EXISTS `db_apotek_remedial_desktop`;
USE `db_apotek_remedial_desktop`;

DROP TABLE IF EXISTS `tb_resep`;
CREATE TABLE `tb_resep` (
    `id_resep` INT AUTO_INCREMENT PRIMARY KEY,
    `kode_resep` VARCHAR(20) NOT NULL UNIQUE,
    `nama_pasien` VARCHAR(100) NOT NULL,
    `nama_obat` VARCHAR(100) NOT NULL,
    `jumlah` INT NOT NULL,
    `total_harga` INT NOT NULL,
    `status_ambil` ENUM('Menunggu', 'Sudah Diambil') NOT NULL DEFAULT 'Menunggu',
    `created_at` TIMESTAMP DEFAULT CURRENT_TIMESTAMP
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;

-- Data Dummy Awal (5 Resep Pasien)
INSERT INTO `tb_resep` (`id_resep`, `kode_resep`, `nama_pasien`, `nama_obat`, `jumlah`, `total_harga`, `status_ambil`) VALUES
(1, 'RSP-001', 'Rina Safitri', 'Paracetamol 500mg Strip', 2, 16000, 'Menunggu'),
(2, 'RSP-002', 'Dani Pratama', 'Amoxicillin 500mg Strip', 1, 18000, 'Sudah Diambil'),
(3, 'RSP-003', 'Siti Rahma', 'Vitamin C 500mg Botol', 1, 25000, 'Menunggu'),
(4, 'RSP-004', 'Budi Santoso', 'Antasida Doen Tablet', 3, 21000, 'Sudah Diambil'),
(5, 'RSP-005', 'Nadia Putri', 'OBH Combi Sirup 100ml', 2, 34000, 'Menunggu');
