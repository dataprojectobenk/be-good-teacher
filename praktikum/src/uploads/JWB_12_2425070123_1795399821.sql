-- Active: 1794275255772@@127.0.0.1@3306@db_nusantara_cargo
SELECT id_armada, jenis_kendaraan, kapasitas_kg, tarif_per_kg 
FROM tb_armada_kargo 
WHERE kapasitas_kg > 5000;

-- 1
UPDATE tb_armada_kargo
SET tarif_per_kg + 10/100
WHERE kapasitas_kg > 5000;
--2
UPDATE tb_armada_kargo
SET status_armada = "Tersedia"
WHERE id_armada = 'ARM-02';

SELECT id_armada, no_polisi, jenis_kendaraan, status_armada 
FROM tb_armada_kargo 
WHERE id_armada = 'ARM-02';

--3
SELECT COUNT(*) AS sisa_resi_batal 
FROM tb_resi_pengiriman 
WHERE status_kirim = 'Batal';


DELETE FROM tb_resi_pengiriman WHERE status_kirim = 'Batal';

DELETE FROM WHERE

--4
SELECT status_armada, id_armada, no_polisi, jenis_kendaraan, kapasitas_kg
from tb_armada_kargo
WHERE jenis_kendaraan = 'Truk Double CDD' or jenis_kendaraan = 'Blind Van GranMax' and status_armada = 'Tersedia';

--5
SELECT * FROM tb_resi_pengiriman WHERE tgl_kirim = '2026-11-01' or tgl_kirim = '2026-11-04' and berat_kg < 500;

--6
SELECT * FROM tb_pelanggan_kargo WHERE kota_asal = 'Bandung' or nama_pengirim = 'Surabaya';

--7
SELECT id_pengirim, no_ktp, nama_pengirim, no_telepon, kota_asal FROM tb_pelanggan_kargo WHERE kota_asal = 'Jakarta' or  kota_asal = 'Semarang';

--8
SELECT count(*) as total_resi_terkirim, count(*) as total_ongkir FROM tb_reri_pengirim where 'Terkirim';

--9
SELECT GROUP BY status_kirim, count(*) as  jumlah_resi, count(*) as total_berat_muatan FROM tb_resi_pengiriman ;


--10
SELECT count(*) FROM