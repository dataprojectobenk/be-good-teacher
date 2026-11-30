

CREATE DATABASE db_transjava_rent IF NOT EXISTS;

use db_transjava_rent;

create table tb_mobil (
    id_mobil VARCHAR(10) PRIMARY KEY,
    no_polisi VARCHAR(15) NOT NULL UNIQUE,
    merk VARCHAR(50) NOT NULL,
    tipe VARCHAR(30) NOT NULL,
    tahun INT NOT NULL,
    tarif_harian DECIMAL (12,2) NOT NULL,
    status_mobil ENUM ('Tersedia', 'Disewa', 'Perawatan') Default 'Tersedia'
);

INSERT INTO db_transjava_rent (id_mobil, no_polisi, merk, tipe, tahun_buat, tarif_harian, status_mobil) VALUES (
    'M01', 'B 1234 ABC', 'Toyota Avanza', 'MP', 2022, 350.0000, 'Tersedia'
    'M02', 'B 5678 DEF', 'Mitsubishi Xpander', 'MP', 2023, 350.000, 'Tersedia'
    'M03', 'B 9012 GHI', 'Honda Brio', 'MP', 2021, 300.000, 'Disewa'
    'M04', 'B 9012 JKL', 'Toyota Innova Reborn', 'MP', 2023, 350.000, 'Tersedia'
    'M05', 'B 7890 MNO', 'Toyota Fortuner', 'MP', 2024, 900.000, 'Disewa'
); 

--2

create table tb_transaksi_sewa (
    no_transaksi VARCHAR(15) PRIMARY KEY,
    id_penyewa VARCHAR(10),
    id_mobil VARCHAR(10),
    tgl_sewa DATE NOT NULL,
    tgl_kembali DATE NOT NULL,
    lama_hari INT NOT NULL,
    total_bayar DECIMAL (12,2) NOT NULL,
    status_transaksi ENUM ('Berjalan', 'Selesai', 'Batal') Default 'Berjalan'
    
);
INSERT INTO db_transjava_rent (no_transaksi, id_penyewa, id_mobil, tgl_sewa, tgl_kembali, lama_hari, total_bayar) VALUES (
    'TRX001', 'P01', 'M01', '2026-11-01', '2026-11-05', 2, 700000, 'Selesai'
    'TRX002', 'P02', 'M03', '2026-11-02', '2026-11-05', 3, 900000, 'Berjalan'
    'TRX003', 'P01', 'M04', '2026-11-04', '2026-11-06', 2, 1200000, 'Selesai'
    'TRX004', 'P03', 'M02', '2026-11-05', '2026-11-06', 1, 400000, 'Selesai'
    'TRX005', 'P04', 'M05', '2026-11-07', '2026-11-10', 3, 2700000, 'Berjalan'

);

--3

create table tb_mobil(
    id_mobil VARCHAR(10) PRIMARY KEY,
    no_polisi VARCHAR(15) NOT NULL UNIQUE,
    merk VARCHAR(50) NOT NULL,
    tipe VARCHAR(30) NOT NULL,
    tahun INT NOT NULL,
    tarif_harian DECIMAL (12,2) NOT NULL,
    status_mobil ENUM ('Tersedia', 'Disewa', 'Perawatan') Default 'Tersedia'
);

INSERT INTO db_transjava_rent (id_mobil, no_polisi, merk, tipe, tahun_buat, tarif_harian, status_mobil) VALUES (
    'M01', 'B 1234 ABC', 'Toyota Avanza', 'MP', 2022, 350.0000, 'Tersedia'
    'M02', 'B 5678 DEF', 'Mitsubishi Xpander', 'MP', 2023, 350.000, 'Tersedia'
    'M03', 'B 9012 GHI', 'Honda Brio', 'MP', 2021, 300.000, 'Disewa'
    'M04', 'B 9012 JKL', 'Toyota Innova Reborn', 'MP', 2023, 350.000, 'Tersedia'
    'M05', 'B 7890 MNO', 'Toyota Fortuner', 'MP', 2024, 900.000, 'Disewa'
); 
