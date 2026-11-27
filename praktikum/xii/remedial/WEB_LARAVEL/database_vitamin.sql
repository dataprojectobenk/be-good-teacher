-- Database: db_apotek_vitamin
-- Tabel: tb_vitamin (Single Table, Tanpa Relasi)

CREATE DATABASE IF NOT EXISTS `db_apotek_vitamin`;
USE `db_apotek_vitamin`;

DROP TABLE IF EXISTS `tb_vitamin`;
CREATE TABLE `tb_vitamin` (
    `id` INT AUTO_INCREMENT PRIMARY KEY,
    `nama_vitamin` VARCHAR(100) NOT NULL,
    `jenis` ENUM('Vitamin', 'Mineral', 'Herbal') NOT NULL,
    `stok` INT NOT NULL,
    `created_at` TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    `updated_at` TIMESTAMP DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;

-- Data Dummy Awal
INSERT INTO `tb_vitamin` (`id`, `nama_vitamin`, `jenis`, `stok`) VALUES
(1, 'Vitamin C 500mg Tablet', 'Vitamin', 120),
(2, 'Zinc 20mg Kaplet', 'Mineral', 75),
(3, 'Ekstrak Kunyit Curcuma', 'Herbal', 40),
(4, 'Vitamin D3 1000 IU', 'Vitamin', 60);
