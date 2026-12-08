`-- Active: 1795395248096@@127.0.0.1@3306@db_bengkel_remedial2
CREATE DATABASE db_bengkel_remedial2;

USE DATABASE db_bengkel_remedial2;

CREATE TABLE tb_pelanggan(
    id_pelanggan VARCHAR(10) PRIMARY KEY,
    no_polisi VARCHAR(15) NOT NULL UNIQUE,
    nama_pelanggan VARCHAR(100) NOT NULL,
    no_hp VARCHAR(20) NOT NULL,
    member_aktif ENUM('Ya', 'Tidak')	Default 'Ya'
);

CREATE TABLE tb_layanan(
    kode_layanan VARCHAR(10) PRIMARY KEY,
    nama_layanan VARCHAR(100) NOT NULL,
    kategori VARCHAR(40) NOT NULL,
    estimasi_menit INT NOT NULL,
    biaya_jasa DECIMAL(10,2) NOT NULL
);

CREATE TABLE tb_servis (
    no_servis VARCHAR(15) PRIMARY KEY,
    id_pelanggan VARCHAR(10) NOT NULL,
    kode_layanan VARCHAR(10) NOT NULL,
    tgl_servis DATE NOT NULL,
    jumlah_unit INT NOT NULL,
    total_bayar DECIMAL(10, 2) DEFAULT 0.00,
    status_servis ENUM('Antre', 'Selesai', 'Dibatalkan') DEFAULT 'Antre',
    
    CONSTRAINT fk_servis_pelanggan 
        FOREIGN KEY (id_pelanggan) REFERENCES tb_pelanggan(id_pelanggan) 
        ON UPDATE CASCADE 
        ON DELETE RESTRICT,
        
    CONSTRAINT fk_servis_layanan 
        FOREIGN KEY (kode_layanan) REFERENCES tb_layanan(kode_layanan) 
        ON UPDATE CASCADE 
        ON DELETE RESTRICT
);

INSERT INTO tb_pelanggan(id_pelanggan,no_polisi,nama_pelanggan,no_hp,member_aktif) VALUES
('PLG-01','B 1234 ABC','Rafi Ramadhan',081211112222,'Ya'),
('PLG-02','B 5678 DEF','Sinta Dewi',081322223333,'Ya'),
('PLG-03','D 9012 GHI','Teguh Prasetyo',085733334444,'Ya'),
('PLG-04','F 3456 JKL','Wulan Sari',081944445555,'Tidak');

INSERT INTO tb_layanan(kode_layanan,nama_layanan,kategori,estimasi_menit,biaya_jasa) VALUES
('LYN-01','Servis Ringan Injeksi','Mesin',45,65000.00),
('LYN-02','Ganti Oli & Filter','Perawatan',20,25000.00),
('LYN-03','Tune Up CVT Lengkap','Mesin',60,85000.00),
('LYN-04','Ganti Kampas Rem Depan','Kaki-Kaki',30,35000.00);

INSERT INTO tb_servis(no_servis,id_pelanggan,kode_layanan,tgl_servis,jumlah_unit,total_bayar,status_servis) VALUES
('SRV-001','PLG-01','LYN-01',2026-12-01,'1',65000.00,'Selesai'),
('SRV-002','PLG-02','LYN-02',2026-12-02,'2',50000.00,'Selesai'),
('SRV-003','PLG-01','LYN-03',2026-12-04,'1',0.00,'Antre'),
('SRV-004','PLG-03','LYN-04',2026-12-05,'1',35000.00,'Selesai'),
('SRV-005','PLG-04','LYN-02',2026-12-06,'1',0.00,'Dibatalkan');

--soal 1
SELECT no_servis, id_pelanggan, kode_layanan, total_bayar, status_servis
FROM tb_servis
WHERE no_servis = 'SRV-003';

UPDATE tb_servis SET status_servis = 'Selesai', total_bayar = 85000.00 WHERE no_servis = 'SRV-003';

--soal 2
SELECT COUNT(*) AS sisa_batal
FROM tb_servis
WHERE status_servis = 'Dibatalkan';

DELETE FROM tb_servis WHERE status_servis = 'Dibatalkan';

--soal 3
SELECT kode_layanan, nama_layanan, kategori, biaya_jasa FROM tb_layanan WHERE kategori = 'Mesin' AND biaya_jasa >= 60000 ORDER BY biaya_jasa DESC;

--soal 4
SELECT id_pelanggan, COUNT(*) AS jumlah_servis, SUM(jumlah_unit) AS total_unit, SUM(total_bayar) AS total_pendapatan FROM tb_servis GROUP BY id_pelanggan   `   `   `   `   `   `   `   `   `   `   `   `   `   `   `   `   `   `   `   `   `   `   `   `   `   `   `   `   `   `   `   `   `   `   `   `   `   `   `   `   `   `   `   `   `   `   `   `   `   `   `   `   `   `   `   `   `   `   `   `   `   `   `   `   `   `   `   `   `   `   `   `   `   `   `   `   `   `   `   `   `   `   `   `   `   `   `   `   `   `   `   `   `   `   `   `   `   `   `   `   `   `   `   `   `   `   `   `   `   `   `   `   `   `   `   `   `   `   `   `   `   `   `   `   `   `   `   `   `   `   `   `   `   `   `   `   `   `   `   `   `   `   `   `   `   `   `   `   `   `   `   `   `   `   `   `   `   `   `   `   `   `   `   `   `   `   `   `   `   `   `   `   `   `   `   `   `   `   `   `   `   `   `   `   `   `   `   `   `   `   `   `   `   `   `   `   `   `   `   `   `   `   `   `   `   `   `   `   `   `   `   `   `   `   `   `   `   `   `   `   `   `   `   `   `   `   `   `   `   `   `   `   `   `   `   `   `   `   `   `   `   `   `   `   `   `   `   `   `   `   `   `   `   `   `   `   `   `   `   `   `   `   `   `   `   `   `   `   `   `   `   `   `   `   `   `   `   `   `   `   `   `   `   `   `   `   `   `   `   `   `   `   `   `   `   `   `   `   `   `   `   `   `   `   `   `   `   `   `   `   `   `   `   `   `   `   `   `   `   `   `   `   `   `   `   `   `   `   `   `   `   `   `   `   `   `   `   `   `   `   `   `   `   `   `   `   `   `   `   `   `   `   `   `   `   `   `   `   `   `   `   `   `   `   `   `   `   `   `   `   `   `   `   `   `   `   `   `   `   `   `   `   `   `   `   `   `   `   `   `   `   `   `   `   `   `   `   `   `   `   `   `   `   `   `   `   `   `   `   `   `   `   `   `   `   `   `   `   `   `   `   `   `   `   `   `   `   `   `   `   `   `   `   `   `   `   `   `   `   `   `   `   `   `   `   `   `   `   `   `   `   `   `   `   `   `   `   `   `   `   `   `   `   `   `   `   `   `   `   `   `   `   `   `   `   `   `   `   `   `   `   `   `   `   `   `   `   `   `   `   `   `   `   `   `   `   `   `   `   `   `   `   `   `   `   `   `   `   `   `   `   `   `   `   `   `   `   `   `   `   `   `   `   `   `   `   `   `   `   `   `   `   `   `   `   `   `   `   `   `   `   `   `   `   `   `   `   `   `   `   `   `   `   `   `   `   `   `   `   `   `   `   `   `   `   `   `   `   `   `   `ORDER BY id_pelanggan ASC;
