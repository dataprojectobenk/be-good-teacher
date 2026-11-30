-- Active: 1794274232427@@127.0.0.1@3306@db_transjava_rent
use db_transjava_rent;
--1
UPDATE tb_mobil
SET tarif_harian = 1.1 
WHERE tipe = "SUV" AND tahun_buat = 2022;
SELECT id_mobil, merk, tipe, tahun_buat, tarif_harian 
FROM tb_mobil 
WHERE tipe = 'SUV' AND tahun_buat > 2022;
--2
UPDATE tb_mobil SET status_mobil = "Tersedia" WHERE id_mobil = "M05";
SELECT id_mobil, no_polisi, merk, status_mobil 
FROM tb_mobil 
WHERE id_mobil = 'M05';
--3
DELETE FROM tb_transaksi_sewa WHERE status_transaksi = 'Batal';
SELECT COUNT(*) AS sisa_transaksi 
FROM tb_transaksi_sewa 
WHERE status_transaksi = 'Batal';
--4
select no_polisi, merk, tipe, tarif_harian, status_mobil
from tb_mobil id_mobil
where status_mobil = "Tersedia" and tipe = "SUV";
--5
SELECT id_mobil, merk, tipe, tahun_terbit, tarif_harian FROM tb_transaksi_sewa
where tarif_harian = < 600000 AND tahun_terbit BETWEEN 2021 AND 2023;
--6
select nama_penyewa from tb_pelanggan_rental where nama_penyewa "%dewi" ;
--7
SELECT id_mobil, no_polisi, merk, tipe WHERE 
--8

--9

--10