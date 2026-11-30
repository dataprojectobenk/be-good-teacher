-- Active: 1795395248096@@127.0.0.1@3306

USE `db_nusantara_cargo`;

-- SOAL NO1 
UPDATE tb_armada_kargo
SET tarif_per_kg = 
WHERE id_armada = 'ARM-04','ARM-05','ARM-08';

SELECT id_armada, jenis_kendaraan, kapasitas_kg, tarif_per_kg 
FROM tb_armada_kargo 
WHERE kapasitas_kg > 5000;

-- soal2
UPDATE tb_armada_kargo
set status_armada ='tersedia'
WHERE id_armada = 'ARM-02';
SELECT id_armada, no_polisi, jenis_kendaraan, status_armada 
FROM tb_armada_kargo 
WHERE id_armada = 'ARM-02';

-- SOAL3
DELETE  from tb_resi_pengiriman
WHERE status_kirim ='Batal';
SELECT COUNT(*) AS sisa_resi_batal 
FROM tb_resi_pengiriman 
WHERE status_kirim = 'Batal';

-- soal4
SELECT id_armada,no_polisi,jenis_kendaraan,kapasitas_kg,status_armada
FROm tb_armada_kargo
where status_armada ='tersedia' and jenis_kendaraan = 'Blind Van GranMax' or jenis_kendaraan ='Truk Double CDD';

-- soal5
SELECT no_resi,id_pengirim,tgl_kirim,berat_kg,total_ongkir
from tb_resi_pengiriman
WHERE tgl_kirim ='2026-11-01' or tgl_kirim = '2026-11-04' AND berat_kg <500;

-- soal6
SELECT id_pengirim, no_ktp, nama_pengirim ,no_telepon, kota_asal
FROM tb_pelanggan_kargo
where kota_asal ='Bandung' OR nama_pengirim ='Sentosa';
-- soal7
SELECT id_pengirim, nama_pengirim, no_telepon, kota_asal
from tb_pelanggan_kargo
WHERE kota_asal ='jakarta' or kota_asal ='semarang';
-- soal8


-- soal9


-- soal10
