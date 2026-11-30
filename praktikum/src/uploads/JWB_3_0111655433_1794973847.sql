-- Active: 1794972999212@@127.0.0.1@3306@db_transjava_rent
CREATE DATABASE db_transjava_rent;

USE db_transjava_rent;

CREATE TABLE tb_mobil (
    id_mobil VARCHAR(10) PRIMARY KEY,
    no_polis VARCHAR(15) NOT NULL UNIQUE,
    merk VARCHAR(50) NOT NULL,
    tipe VARCHAR(30) NOT NULL,
    tahun_buat INT NOT NULL,
    tarif_harian DECIMAL(12,2) NOT NULL,
    status_mobil ENUM('Tersedia', 'Disewa', 'Perawatan') DEFAULT('Tersedia')
);

INSERT INTO tb_mobil (id_mobil, no_polis, merk, tipe, tahun_buat, tarif_harian, status_mobil) VALUES (
    "M01", "B 1234 ABC", "Toyota Avanza", "MPV", 2022, 350000, "Tersedia"
)

INSERT INTO tb_mobil (id_mobil, no_polis, merk, tipe, tahun_buat, tarif_harian, status_mobil) VALUES (
    "M02", "B 5678 DEF", "Mitsubishi Xpander", "MPV", 2023, 400000, "Tersedia"
)

INSERT INTO tb_mobil (id_mobil, no_polis, merk, tipe, tahun_buat, tarif_harian, status_mobil) VALUES (
    "M03", "B 9012 GHI", "Honda Brio", "City Car", 2021, 300000, "Disewa"
)

INSERT INTO tb_mobil (id_mobil, no_polis, merk, tipe, tahun_buat, tarif_harian, status_mobil) VALUES (
    "M04", "B 3456 JKL", "Toyota Innova Reborn", "Premium MPV", 2023, 600000, "Tersedia"
)

INSERT INTO tb_mobil (id_mobil, no_polis, merk, tipe, tahun_buat, tarif_harian, status_mobil) VALUES (
    "M05", "B 7890 MNO", "Toyota Fortuner", "MPV", 2024, 900000, "Disewa"
)

SELECT * FROM tb_mobil;

CREATE TABLE tb_transaksi_sewa (
    no_transaksi VARCHAR(15) PRIMARY KEY,
    id_penyewa VARCHAR(10) NOT NULL,
    id_mobil VARCHAR(10) NOT NULL,
    tgl_sewa DATE NOT NULL,
    tgl_kembali DATE NOT NULL,
    lama_hari INT NOT NULL,
    total_bayar DECIMAL(12,2) NOT NULL,
    status_transaksi ENUM('Berjalan', 'Selesai', 'Batal') DEFAULT('Berjalan')
);

DROP TABLE tb_mobil;

INSERT INTO tb_transaksi_sewa (no_transaksi, id_penyewa, id_mobil, tgl_sewa, tgl_kembali, lama_hari, total_bayar, status_transaksi) VALUES (
    "TRX001", "P01", "M01",	2026-11-01, 2026-11-03, 2, 700000, "Selesai"
)

INSERT INTO tb_transaksi_sewa (no_transaksi, id_penyewa, id_mobil, tgl_sewa, tgl_kembali, lama_hari, total_bayar, status_transaksi) VALUES (
    "TRX002", "P02", "M03",	2026-11-02, 2026-11-05, 3, 900000, "Berjalan"
)

INSERT INTO tb_transaksi_sewa (no_transaksi, id_penyewa, id_mobil, tgl_sewa, tgl_kembali, lama_hari, total_bayar, status_transaksi) VALUES (
    "TRX003", "P01", "M04",	2026-11-04, 2026-11-06, 2, 1200000, "Selesai"
)

INSERT INTO tb_transaksi_sewa (no_transaksi, id_penyewa, id_mobil, tgl_sewa, tgl_kembali, lama_hari, total_bayar, status_transaksi) VALUES (
    "TRX004", "P03", "M02",	2026-11-05, 2026-11-06, 1, 400000, "Selesai"
)

INSERT INTO tb_transaksi_sewa (no_transaksi, id_penyewa, id_mobil, tgl_sewa, tgl_kembali, lama_hari, total_bayar, status_transaksi) VALUES (
    "TRX005", "P04", "M05",	2026-11-07, 2026-11-10, 3, 2700000, "Berjalan"
)

SELECT * FROM tb_transaksi_sewa;

CREATE TABLE tb_pelanggan_rental (
    id_penyewa VARCHAR(10) PRIMARY KEY,
    no_ktp VARCHAR(20) NOT NULL UNIQUE,
    nama_penyewa VARCHAR(100) NOT NULL,
    no_telepon VARCHAR(20) NOT NULL,
    alamat TEXT NOT NULL
);

INSERT INTO  tb_pelanggan_rental (id_penyewa, no_ktp, nama_penyewa, no_telepon, alamat) VALUES (
    "P01", 3201123456780001, "Bambang Prasetyo", 081211112222, "Jl. Sudirman No. 12, Jakarta"
)

INSERT INTO  tb_pelanggan_rental (id_penyewa, no_ktp, nama_penyewa, no_telepon, alamat) VALUES (
    "P02", 3201987654320002, "Ratna Sari", 081333334444, "Jl. Gatot Subroto No. 45, Bandung"
)

INSERT INTO  tb_pelanggan_rental (id_penyewa, no_ktp, nama_penyewa, no_telepon, alamat) VALUES (
    "P03", 3201555566660003, "Hendra Gunawan", 085677778888, "Jl. Pemuda No. 88, Semarang"
)

INSERT INTO  tb_pelanggan_rental (id_penyewa, no_ktp, nama_penyewa, no_telepon, alamat) VALUES (
    "P04", 3201444433330004, "Maya Indah", 087899990000, "Jl. Malioboro No. 05, Yogyakarta
"
)

SELECT * FROM tb_pelanggan_rental;


