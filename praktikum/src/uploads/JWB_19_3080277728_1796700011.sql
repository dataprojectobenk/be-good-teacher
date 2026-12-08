-- Active: 1794273367284@@127.0.0.1@3306@test
CREATE DATABASE IF NOT EXISTS db_bengkel_remedial;
USE db_bengkel_remedial

create table tb_pelangggan(
    id_pelanggan VARCHAR(10) PRIMARY KEY,
    no_polis VARCHAR (15) NOT null UNIQUE,
    nama_pelanggan VARCHAR(100) NOT NULL,
    no_hp VARCHAR(20) NOT NULL,
    member_aktif ENUM ('ya','tidak') DEFAULT('ya')
);

create table tb_layanan(
    kode_layanan varchar(10) primary key,
    nama_layanan varchar(100) NOT NULL,
    kategori varchar (40) not NULL,
    estimasi_menit int not NULL,
    biaya_jasa decimal(10,2) not null
);

create table tb_servis(
    no_servis varchar(15) primary key,
    id_pelanggan varchar(10) not NULL,
    kode_layanan VARCHAR(10) not NULL,
    tanggal_servis DATE not NULL,
    jumlah_unit INT not NULL,
    total_bayar DECIMAL (10,2) DEFAULT (0.00),
    Status_servis ENUM ('antre','selesai','dibatalkan') DEFAULT('antre'),

    constraint fk_pelanggan
        Foreign Key (id_pelanggan) REFERENCES tb_pelanggan (id_pelanggan)
        on update cascade
        on delete RESTRICT,

    constraint fk_kode_layanan
        Foreign Key (kode_layanan) REFERENCES tb_layanan(kode_layanan)
        on update cascade
        on delete RESTRICT
);
insert into tb_pelanggan(id_pelanggan,no_polis,nama_pelanggan,no_hp,member_aktif) values
('PLG-01', 'B 1234 ABC', 'Rafi Ramadhan','0812121212','ya'),
('PLG-02', 'B 5678 ABC', 'Sinta Dewi','0812124345','ya'),
('PLG-03', 'B 9012 ABC', 'Teguh prasetiyo','09807895467','ya'),
('PLG-04', 'B 3456 ABC', 'wulan sari','089023587','tidak');

insert into tb_layanan(kode_layanan,nama_layanan,kategori,estimasi_menit,biaya_jasa) values
('LYN-01','servis ringan injeksi','mesin','45','65000000'),
('LYN-02','ganti oli','perawatan','20','25000000'),
('LYN-03','tube up cvt lengkap','mesin','60','85000000'),
('LYN-04','ganti kapas rem depan','kaki','30','35000000');

insert into tb_servis(no_servis,id_pelanggan,kode_layanan,tanggal_servis,jumlah_unit,total_bayar,status_servis)
('SRV-01','PLG-01','LYN-01','2026-12-01','1','650000','selesai'),
('SRV-02','PLG-02','LYN-02','2026-12-02','2','550000','selesai'),
('SRV-03','PLG-03','LYN-03','2026-12-03','1','0.00','antre'),
('SRV-04','PLG-04','LYN-04','2026-12-04','1','350000','selesai'),
('SRV-05','PLG-05','LYN-05','2026-12-05','1','0.00','dibatalkan');

UPDATE tb_servis
SET status_mobil = 'Tersedia'
WHERE id_mobil = 'M05';



