-- Active: 1794357560193@@127.0.0.1@3306@db_bengkel_remedial2
-- Active: 1794357560193@@127.0.0.1@3306@db_pustaka_cendekia
create DATABASE db_bengkel_remedial2;
use db_bengkel_remedial2;
CREATE Table tb_pelanggan(
id_pelanggan VARCHAR(10) Primary Key,
no_polisi VARCHAR(15) Not Null Unique,
nama_pelanggan VARCHAR(100)	Not Null,	
no_hp VARCHAR(20) Not Null,
member_aktif ENUM('Ya', 'Tidak') Default 'Ya'
);
CREATE Table tb_layanan(
kode_layanan VARCHAR(10) Primary Key,
nama_layanan VARCHAR(100) Not Null,
kategori VARCHAR(40) Not Null,
estimasi_menit INT Not Null,
biaya_jasa DECIMAL(10,2) Not Null	
);
CREATE Table tb_servis(
no_servis VARCHAR(15) Primary Key,
id_pelanggan VARCHAR(10) Not Null,Foreign Key (id_pelanggan) REFERENCES tb_pelanggan(id_pelanggan) ON UPDATE CASCADE ON DELETE RESTRICT,
kode_layanan VARCHAR(10) Not Null,Foreign Key (kode_layanan) REFERENCES tb_layanan(kode_layanan) ON UPDATE CASCADE ON DELETE RESTRICT,
tgl_servis	DATE Not Null,
jumlah_unit	INT Not Null,
total_bayar	DECIMAL(10,2) Default (0.00),
status_servis ENUM('Antre', 'Selesai', 'Dibatalkan') Default 'Antre'
);
INSERT INTO tb_pelanggan(id_pelanggan,no_polisi,nama_pelanggan,no_hp,member_aktif) VALUES
("PLG-01","B 1234 ABC","Rafi Ramadhan",081211112222,"Ya"),
("PLG-02","B 5678 DEF","Sinta Dewi",081322223333,"Ya"),
("PLG-03","D 9012 GHI","Teguh Prasetyo",085733334444,"Ya"),
("PLG-04","F 3456 JKL","Wulan Sari",081944445555,"Tidak");
INSERT INTO tb_layanan(kode_layanan,nama_layanan,kategori,estimasi_menit,biaya_jasa)VALUES
("LYN-01","Servis Ringan Injeksi","Mesin",45,65000.00),
("LYN-02","Ganti Oli & Filter","Perawatan",20,25000.00),
("LYN-03","Tune Up CVT Lengkap","Mesin",60,85000.00),
("LYN-04","Ganti Kampas Rem Depan","Kaki-Kaki",30,35000.00);
INSERT INTO tb_servis(no_servis,id_pelanggan,kode_layanan,tgl_servis,jumlah_unit,total_bayar,status_servis)VALUES
("SRV-001","PLG-01","LYN-01","2026-12-01",1,65000.00,"Selesai"),
("SRV-002","PLG-02","LYN-02","2026-12-02",2,50000.00,"Selesai"),
("SRV-003","PLG-01","LYN-03","2026-12-04",1,0.00,"Antre"),
("SRV-004","PLG-03","LYN-04","2026-12-05",1,35000.00,"Selesai"),
("SRV-005","PLG-04","LYN-02","2026-12-06",1,0.00,"Dibatalkan");

--no1
UPDATE tb_servis set status_servis = 'Selesai' , total_bayar = 85000.00 WHERE no_servis = 'SRV-003';

--no2
DELETE FROM tb_servis WHERE status_servis = 'Dibatalkan';
SELECT COUNT(*) AS sisa_batal 
FROM tb_servis
WHERE status_servis = 'Dibatalkan';
 
 --no3
 SELECT kode_layanan,nama_layanan,kategori,biaya_jasa FROM tb_layanan WHERE kategori = 'Mesin' and biaya_jasa >= 60000 GROUP BY biaya_jasa DESC;

 --no4
 SELECT id_pelanggan,COUNT(*) as jumlah_servis,SUM(jumlah_unit) as total_unit,SUM(total_bayar) as total_pendapatan
 from tb_servis GROUP BY id_pelanggan ORDER BY id_pelanggan ASC;