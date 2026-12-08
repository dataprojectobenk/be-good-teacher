-- Active: 1796007258452@@127.0.0.1@3306@db_puncak_adventure
create DATABASE db_puncak_adventure;
create table tb_pelanggan(
    id_pelanggan varchar(10) not NULL PRIMARY KEY,
    no_hp VARCHAR(20) not null UNIQUE,
    nama_pelanggan VARCHAR(100)NOT NULL,
    asal_kota VARCHAR(50) NOT NULL,
    status_member ENUM('Reguler','VIP') DEFAULT 'Reguler'
);

CREATE TABLE tb_perlengkapan(
    kode_alat	VARCHAR	(10) NOT NULL Primary KEY,
    nama_alat	VARCHAR	(100)Not Null,
    kategori	VARCHAR	(40)Not Null,
    stok INT Not Null,
    tarif_harian	DECIMAL	(10,2)	Not Null
);

CREATE TABLE tb_sewa(
    no_sewa	VARCHAR	(15)Primary Key,
    id_pelanggan	VARCHAR	(10)Not Null,
    kode_alat	VARCHAR	(10)Not Null,
    tgl_sewa	DATE Not Null,
    jumlah_unit	INT		Not Null,
    total_biaya	DECIMAL(10,2)	Default 0.00,
    status_sewa	ENUM	('Disewa', 'Kembali', 'Batal')	Default 'Disewa',

    CONSTRAINT FK_id_pelanggan
    Foreign Key (id_pelanggan) REFERENCES tb_pelanggan (id_pelanggan) ON UPDATE CASCADE ON DELETE RESTRICT,

  CONSTRAINT fk_kode_alat 
  Foreign Key (kode_alat) REFERENCES tb_perlengkapan (kode_alat) ON UPDATE CASCADE ON DELETE RESTRICT
);

INSERT INTO tb_pelanggan(id_pelanggan,no_hp,nama_pelanggan, asal_kota,status_member) VALUES
("PLG-01","081211110001","Bagas Pratama","Bandung",	"VIP"),
("PLG-02","081211110002","Nadia Putri","Jakarta",	"Reguler"),
("PLG-03","081211110003","Rizky Ramadhan","Bogor",	"VIP"),
("PLG-04","081211110004","Salsa Aulia","Depok",	"Reguler");

INSERT into tb_perlengkapan(kode_alat,nama_alat,kategori,stok,tarif_harian)VALUES
("ALT-01",	"Tenda Dome Kapasitas 4 Orang",	"Tenda"	,5,	75000.00),
("ALT-02",	"Carrier 60 Liter Waterproof",	"Tas",	4,	45000.00),
("ALT-03",	"Tenda Ultralight 2 Orang"	,"Tenda",	3,	60000.00),
("ALT-04",	"Kompor Portable & Nesting","Peralatan Masak",2,	25000.00);

INSERT INTO tb_sewa(no_sewa,id_pelanggan,kode_alat,tgl_sewa,jumlah_unit, total_biaya,status_sewa) VALUES
("SW-001","PLG-01",	"ALT-01","2026-11-10",1,150000.00,"Kembali"),
("SW-002","PLG-02",	"ALT-02","	2026-11-12",2,	180000.00,"	Kembali"),
("SW-003","PLG-01",	"ALT-03",	"2026-11-15",2,	0.00,"Disewa"),
("SW-004","PLG-03","ALT-01",	"2026-11-16",1,	75000.00,"Kembali"),
("SW-005","PLG-04",	"ALT-04",	"2026-11-18",1,	0.00,"Batal");

UPDATE tb_sewa
SET status_sewa="Kembali" AND total_biaya=240000.00
WHERE no_sewa="SW-003";

DELETE FROM tb_sewa
WHERE status_sewa="Batal";

SELECT  kode_alat, nama_alat, kategori 
FROM tb_perlengkapan 
WHERE kategori="Tenda" AND stok >=3 ORDER BY stok ASC;

SELECT 
id_pelanggan,
COUNT(no_sewa) as jumlah_transaksi,
SUM(jumlah_unit) as total_unit_disewa,
SUM(total_biaya) AS akumulasi_biaya
FROM tb_sewa
GROUP BY id_pelanggan ASC; 


 