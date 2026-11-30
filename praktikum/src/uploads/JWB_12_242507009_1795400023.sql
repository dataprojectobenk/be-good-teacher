-- Active: 1794357560193@@127.0.0.1@3306@db_nusantara_cargo
--soal 1
SELECT id_armada, jenis_kendaraan, kapasitas_kg, tarif_per_kg 
FROM tb_armada_kargo 
WHERE kapasitas_kg > 5000;

--soal2
SELECT id_armada, no_polisi, jenis_kendaraan, status_armada 
FROM tb_armada_kargo 
WHERE id_armada = 'ARM-02';

UPDATE tb_armada_kargo
SET status_armada = 'Tersedia'
WHERE id_armada = 'ARM-02';

--soal 3
SELECT COUNT(*) AS sisa_resi_batal 
FROM tb_resi_pengiriman 
WHERE status_kirim = 'Batal';

DELETE 
FROM tb_resi_pengiriman 
WHERE status_kirim = 'Batal';

--soal 4
SELECT id_armada,no_polisi,jenis_kendaraan,kapasitas_kg 
FROM tb_armada_kargo 
WHERE status_armada = 'Tersedia' 
AND jenis_kendaraan = 'Blind Van GranMax' OR jenis_kendaraan = 'Truk Double CDD' ;

--soal 5
SELECT no_resi,id_pengirim,tgl_kirim,berat_kg,total_ongkir 
FROM tb_resi_pengiriman 
WHERE tgl_kirim = '2026-11-01' OR tgl_kirim = '2026-11-04' AND berat_kg < 500; 

--soal 6 
SELECT * FROM tb_pelanggan_kargo 
WHERE kota_asal = 'Bandung' 
OR kota_asal = 'Surabaya';

--soal 7
SELECT id_pengirim,nama_pengirim,no_telepon,kota_asal 
FROM tb_pelanggan_kargo 
WHERE kota_asal = 'jakarta' 
OR kota_asal = 'Semarang';

--soal 8 
SELECT COUNT(*) AS total_resi_terkirim,COUNT(*) AS total_ongkir FROM tb_resi_pengiriman WHERE