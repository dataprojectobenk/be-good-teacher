-- Active: 1794273367284@@127.0.0.1@3306@db_transjava_rent
CREATE DATABASE IF NOT EXISTS `db_transjava_rent`;

USE `db_transjava_rent`;

SET FOREIGN_KEY_CHECKS = 0;
DROP TABLE IF EXISTS tb_transaksi_sewa;
DROP TABLE IF EXISTS tb_pelanggan_rental;
DROP TABLE IF EXISTS tb_mobil;
SET FOREIGN_KEY_CHECKS = 1;

CREATE TABLE tb_mobil (
    id_mobil VARCHAR(10),
    no_polisi VARCHAR(15) NOT NULL,
    merk VARCHAR(50) NOT NULL,
    tipe VARCHAR(30) NOT NULL,
    tahun_buat VARCHAR(30) NOT NULL,
    tarif_harian DECIMAL(12, 2) NOT NULL,
    status_mobil ENUM ('Tersedia', 'Disewa', 'Perawatan') DEFAULT 'Tersedia',

    PRIMARY KEY(id_mobil),
    CONSTRAINT uk_no_polisi UNIQUE (no_polisi)

)Engine=InnoDB;

INSERT INTO tb_mobil (id_mobil, no_polisi, merk, tipe, tahun_buat, tarif_harian, status_mobil) VALUES 
    ('M01',	'B 1234 ABC', 'Toyota Avanza', 'MPV', '2022', 350000.00, 'Tersedia'),
    ('M02',	'B 5678 DEF', 'Mitsubishi Xpander', 'MPV', '2023', 400000.00, 'Tersedia'),
    ('M03',	'B 9012 GHI', 'Honda Brio', 'City Car', '2021', 300000.00, 'Disewa'),
    ('M04',	'B 3456 JKL', 'Toyota Innova Reborn', 'Premium MPV', '2023', 600000.00, 'Tersedia'),
    ('M05',	'B 7890 MNO', 'Toyota Fortuner', 'SUV', '2024', 900000.00, 'Disewa');

CREATE TABLE tb_pelanggan_rental(
    id_penyewa VARCHAR(10),
    no_ktp VARCHAR(20) NOT NULL,
    nama_penyewa VARCHAR(100) NOT NULL,
    no_telepon VARCHAR(20) NOT NULL,
    alamat TEXT NOT NULL,

    PRIMARY KEY(id_penyewa),
    CONSTRAINT uk_no_ktp UNIQUE (no_ktp)

)Engine=InnoDB;

INSERT INTO tb_pelanggan_rental (id_penyewa, no_ktp, nama_penyewa, no_telepon, alamat) VALUES 
('P01', '3201123456780001',	'Bambang Prasetyo',	'081211112222', 'Jl. Sudirman No. 12 Jakarta'),
('P02', '3201987654320002',	'Ratna Sari', '081333334444', 'Jl. Gatot Subroto No. 45 Bandung'),
('P03', '3201555566660003',	'Hendra Gunawan', '085677778888', 'Jl. Pemuda No. 88  Semarang'),
('P04', '3201444433330004',	'Maya Indah', '087899990000', 'Jl. Malioboro No. 05 Yogyakarta');


CREATE TABLE tb_transaksi_sewa(
    no_transaksi VARCHAR(15),
    id_penyewa VARCHAR(10), 
    id_mobil VARCHAR(10),
    tgl_sewa DATE NOT NULL,
    tgl_kembali DATE NOT NULL,
    lama_hari INT NOT NULL,
    total_bayar DECIMAL(12, 2) NOT NULL,
    status_transaksi ENUM ('Berjalan', 'Selesai', 'Batal') DEFAULT 'Berjalan',

    PRIMARY KEY(no_transaksi),
    CONSTRAINT fk_id_penyewa FOREIGN KEY (id_penyewa) REFERENCES tb_pelanggan_rental (id_penyewa)
    ON UPDATE CASCADE
    ON DELETE RESTRICT,

    CONSTRAINT fk_id_mobil FOREIGN KEY (id_mobil) REFERENCES tb_mobil (id_mobil)
    ON UPDATE CASCADE
    ON DELETE RESTRICT

)Engine=InnoDB;

INSERT INTO tb_transaksi_sewa (no_transaksi, id_penyewa, id_mobil, tgl_sewa, tgl_kembali, lama_hari, total_bayar, status_transaksi) VALUES
('TRX001', 'P01', 'M01', '2026-11-01', '2026-11-03', 2,	700000.00,	'Selesai'),
('TRX002', 'P02', 'M03', '2026-11-02', '2026-11-05', 3,	900000.00,	'Berjalan'),
('TRX003', 'P01', 'M04', '2026-11-04', '2026-11-06', 2,	1200000.00,	'Selesai'),
('TRX004', 'P03', 'M02', '2026-11-05', '2026-11-06', 1,	400000.00,	'Selesai'),
('TRX005', 'P04', 'M05', '2026-11-07', '2026-11-10', 3,	2700000.00,	'Berjalan');

SELECT * FROM tb_mobil;
SELECT * FROM tb_pelanggan_rental;
SELECT * FROM tb_transaksi_sewa;