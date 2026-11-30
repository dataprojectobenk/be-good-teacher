-- Active: 1794273795310@@127.0.0.1@3306@db_apotek_petugas
CREATE TABLE tb_mobil (
    id_mobil VARCHAR (10) PRIMARY KEY,
    no_polisi VARCHAR (15) NOT NULL UNIQUE,
    merk VARCHAR (50) NOT NULL,
    tipe VARCHAR (30) NOT NULL,
    tahun_buat INT NOT NULL,
    tarif_harian DECIMAL(12,2) NOT NULL,
    status_mobil ENUM ('Tersedia','Disewa','Perawatan') DEFAULT; 
);

INSERT INTO tb_mobil ('id_mobil','no_polisi','merk','tipe','tahun_buat','tarif_harian','status_mobil') VALUES
 ("MO1","B 1234 ABC","Toyota,Avanza","MPV",2022,350000,"Tersedia"),
 ("MO2","B 5678 DEF","Mitsubishi,Xpander","MPV",2023,400000,"Tersedia"),
 ("MO3","B 9012 GHI","Honda,Brio","City car",2021,300000,"Disewakan"),
 ("MO4","B 3456 JKL","Toyota,Innova,Reborn","Premium,MPV",2023,600000,"Tersedia"),
 ("MO5","B 7890 MNO","Toyota,Fortuner","SUV",2024,900000,"Disewakan");

 SELECT * FROM tb_mobil;


CREATE TABLE tb_transaksi_sewa (
    no_transaksi VARCHAR (15) PRIMARY KEY,
    id_penyewa VARCHAR (10) FOREIGN KEY,
    id_mobil VARCHAR (10) FOREIGN KEY,
    tgl_sewa DATE NOT NULL,
    tgl_kembali DATE NOT NULL,
    lama_hari INT NOT NULL,
    total_bayar DECIMAL (12,2) NOT NULL,
    status_transaksi ENUM ('Berjalan','Selesai','Batal') DEFAULT;
);

INSERT INTO tb_transaksi_sewa ('no_transaksi','id_penyewa','id_mobil','tgl_sewa','tgl_kembali','lama_hari','total_bayar','status_transaksi') VALUES
("TRX001","P01","M01",2026-11-01,2026-11-03,2,700000,"Selesai"),
("TRX002","P02","M03",2026-11-02,2026-11-05,3,900000,"Berjalan"),
("TRX003","P01","M04"2026-11-04,2026-11-06,2,1200000,"Selesai"),
("TRX004","P03","M02",2026-11-05,2026-11-06,1,400000,"Selesai"),
("TRX005","P04","M05",2026-11-07,2026-11-10,3,2700000,"Berjalan");

SELECT * FROM tb_transaksi_sewa;

