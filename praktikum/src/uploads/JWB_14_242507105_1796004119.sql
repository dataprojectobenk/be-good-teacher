-- SQLBook: Code
-- Active: 1794274232427@@127.0.0.1@3306@mysql
CREATE DATABASE db_pustaka_cendekia;

USE db_pustaka_cendekia;

CREATE TABLE tb_anggota(
    id_anggota VARCHAR(10) PRIMARY KEY,
    nis VARCHAR(20) NOT NULL UNIQUE,
    nama_anggota VARCHAR(100) not NULL,
    kelas VARCHAR(20) NOT NULL,
    status_anggota ENUM ('Aktif','Nonaktif') DEFAULT 'Aktif'
);

CREATE Table tb_buku(
    kode_buku VARCHAR(10) PRIMARY KEY,
    judul_buku VARCHAR(100) NOT NULL,
    kategori VARCHAR(40) NOT NULL,
    stok INT,
    denda_perhari DECIMAL(10,2) NOT NULL
);

CREATE Table tb_peminjaman(
    no_pinjaman VARCHAR(15) PRIMARY KEY,
    id_anggota VARCHAR(10) NOT NULL,
    kode_buku VARCHAR(10) NOT NULL,
    tgl_pinjam DATE NOT NULL,
    jumlah_buku INT NOT NULL,
    total_tenda DECIMAL(10.2) DEFAULT 0.00,
    status_pinjam ENUM('Dipinjam','Kembali','Dibatalkan')
);

ALTER TABLE `tb_peminjaman` ADD CONSTRAINT hhh FOREIGN KEY (`id_anggota`) REFERENCES `tb_anggota`(`id_anggota`) ON UPDATE CASCADE ON DELETE RESTRICT;
ALTER TABLE `tb_peminjaman` ADD CONSTRAINT huhuhu FOREIGN KEY (`kode_buku`) REFERENCES `tb_buku`(`kode_buku`) ON UPDATE CASCADE ON DELETE RESTRICT;


INSERT INTO tb_anggota (id_anggota,nis,nama_anggota,kelas,status_anggota)
VALUES
("ANG-01","24250101","Ahmad Fauzan","XII-PPLG","Aktif"),
("ANG-02","24250102","Budi Santoso","XII-PPLG","Aktif"),
("ANG-03","24250103","Citra Lestari","XI-PPLG","Aktif"),
("ANG-04","24250104","Dewi Anggraini","XII-PPLG","Nonaktif");

INSERT INTO tb_buku (kode_buku,judul_buku,kategori,stok,denda_perhari)
VALUES
("BK-01","Dasar Basis Data MySQL","Pemrograman",5,"2000.00"),
("BK-02","Belajar Laravel Modern","Web",3,"2500.00"),
("BK-03","Algoritma & Struktur Data","Pemrograman",4,"2000.00"),
("BK-04","Jaringan Komputer Dasar","Jaringan",2,"1500.00");

INSERT INTO tb_peminjaman (no_pinjaman,id_anggota,kode_buku,tgl_pinjam,jumlah_buku,total_denda,status_pinjam)
VALUES
("PJM-001","ANG-01","BK-01","2026-11-01",1,0.00,"Kembali"),
("PJM-002","ANG-02","BK-02","2026-11-03",1,5000.00,"Kembali"),
("PJM-003","ANG-01","BK-03","2026-11-05",2,0.00,"Dipinjam"),
("PJM-004","ANG-03","BK-01","2026-11-07",1,4000.00,"Kembali"),
("PJM-005","ANG-04","BK-04","2026-11-08",1,00.00,"Dibatalkan");

UPDATE tb_peminjaman SET status_pinjam("kembali")  WHERE no_pinjaman ="PJM-003"; 
SELECT no_pinjam, id_anggota, kode_buku, total_denda, status_pinjam
FROM tb_peminjaman
WHERE no_pinjam = 'PJM-003';
DELETE tb_peminjaman WHERE status_pinjaman = "Dibatalkan";
SELECT COUNT(*) AS sisa_batal
FROM tb_peminjaman
WHERE status_pinjam = 'Dibatalkan';


