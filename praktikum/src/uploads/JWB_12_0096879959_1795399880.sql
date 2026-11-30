-- Active: 1794274232427@@127.0.0.1@3306@db_nusantara_cargo
-- no soal 1
SELECT id_armada, jenis_kendaraan, kapasitas_kg, tarif_per_kg 
FROM tb_armada_kargo 
WHERE kapasitas_kg > 5000;
-- soal 2
UPDATE tb_armada_kargo set status_armada = 'Tersedia' 
WHERE id_armada = 'ARM-02';
SELECT id_armada, no_polisi, jenis_kendaraan, status_armada 
FROM tb_armada_kargo 
WHERE id_armada = 'ARM-02';
-- soal 3
DELETE from tb_resi_pengiriman 
WHERE status_kirim ='Batal';
SELECT COUNT(*) AS sisa_resi_batal 
FROM tb_resi_pengiriman 
WHERE status_kirim = 'Batal';
-- soal 4
select id_armada, no_polisi, jenis_kendaraan, kapasitas_kg, status_armada 
FROM tb_armada_kargo
WHERE status_armada = 'Tersedia' and 
jenis_kendaraan = 'Blind Van GranMax' OR
jenis_kendaraan = 'Truk Double CDD';
-- soal 5
SELECT no_resi, id_pengirim, tgl_kirim, berat_kg,
total_ongkir 
from tb_resi_pengiriman 
WHERE tgl_kirim = '2026-11-01' or 
tgl_kirim = '2026-11-04' AND
berat_kg < 500;
-- soal 6
SELECT id_pengirim, no_ktp, nama_pengirim, no_telepon, kota_asal
from tb_pelanggan_kargo
WHERE kota_asal = 'Bandung' or kota_asal = 'Sentosa';
-- soal 7
SELECT id_pengirim, nama_pengirim, no_telepon, kota_asal 
from tb_pelanggan_kargo 
WHERE kota_asal = 'Jakarta' or kota_asal = 'Semarang';
-- soal 8

-- soal 9

