-- Active: 1794273757253@@127.0.0.1@3306@db_pustaka_cendekia

-- BAGIAN A
CREATE DATABASE db_pustaka_cendekia;

 use db_pustaka_cendekia;

-- 1
 CREATE Table tb_anggota(
    id_anggota VARCHAR(10) PRIMARY KEY UNIQUE,
    nis	VARCHAR (20) NOT NULL UNIQUE,
    nama_anggota VARCHAR (100)NOT NULL,
    kelas VARCHAR	(20) Not Null,
    status_anggota ENUM ("Aktif","Nonaktif")
 );


-- 2
CREATE TABLE tb_buku(
    kode_buku VARCHAR (10)	Primary Key,
    judul_buku VARCHAR (100)	Not Null,
    kategori VARCHAR (40) Not Null,
    stok INT Not NULL,
    denda_per_hari DECIMAL	(10,2) Not Null
);

-- 3
CREATE Table tb_peminjaman(
    no_pinjam	VARCHAR	(15) Primary Key,
    id_anggota	VARCHAR	(10) Not Null Foreign Key (id_anggota) REFERENCES (tb_anggota) ON UPDATE CASCADE ON DELETE RESTRICT ,
    kode_buku VARCHAR (10) NOT NULL Foreign Key (kode_buku) REFERENCES (tb_buku) ON UPDATE CASCADE ON DELETE RESTRICT,
    tgl_pinjam	DATE Not Null,
    jumlah_buku	INT Not Null,
    total_denda	DECIMAL	(10,2) Default (0.00),
    status_pinjam ENUM	("Dipinjam", "Kembali", "Dibatalkan")
);


-- Bagian B
INSERT INTO tb_anggota (id_anggota,nis,nama_anggota,kelas,status_anggota) VALUES
("ANG-01","24250101","Ahmad Fauzan","XII-PPLG","Aktif"),
("ANG-02","24250102","Budi Santoso","XII-PPLG","Aktif"),
("ANG-03","24250103","Citra Lestari","XI-PPLG","Aktif"),
("ANG-04","24250104","Dewi Anggraini","XII-PPLG","Nonaktif");

INSERT INTO tb_buku (kode_buku,judul_buku,kategori,stok,denda_per_hari) VALUES
("BK-01","Dasar Basis Data MySQL","Pemrograman",5,2000.00),
("BK-02","Belajar Laravel Modern","Web",3,2500.00),
("BK-03","Algoritma & Struktur Data","Pemrograman",4,2000.00),
("BK-04","Jaringan Komputer Dasar","Jaringan",2,1500.00);


INSERT INTO tb_peminjaman (no_pinjam,id_anggota,kode_buku,tgl_pinjam,jumlah_buku,total_denda,status_pinjam) VALUES
("PJM-001","ANG-01","BK-01",2026-11-01,1,0.00,"Kembali"),
("PJM-002","ANG-02","BK-02",2026-11-03,1,5000.00,"Kembali"),
("PJM-003","ANG-01","BK-03",2026-11-05,2,0.00,"Dipinjam"),
("PJM-004","ANG-03","BK-01",2026-11-07,1,4000.00,"Kembali"),
("PJM-005","ANG-04","BK-04",2026-11-08,1,0.00,"Dibatalkan");

-- Bagian C
-- 1
UPDATE tb_peminjaman SET status_pinjam = 'Kembali' AND total_denda = 2000 WHERE no_pinjam = 'PJM-003';

-- 2
DELETE tb_peminjaman WHERE status_pinjam = 'Dibatalkan';

-- 3
SELECT kode_buku,judul_buku,kategori,stok WHERE kategori = 'Pemrograman' or stock >= ORDER BY stok DESC;

-- 4
SELECT id_anggota,COUNT(jumlah_transaksi),COUNT(total_buku_dipinjam),COUNT(akumulasi_denda) ORDER BY id_anggota ASC;



