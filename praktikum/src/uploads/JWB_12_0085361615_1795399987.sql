--no1
SELECT id_armada, jenis_kendaraan, kapasitas_kg, tarif_per_kg 
FROM tb_armada_kargo 
WHERE kapasitas_kg > 5000;
--no2
UPDATE tb_armada_cargo
SET status_armada = 'Tersedia'
WHERE id_armada = 'ARM-02';
--no3
DELETE FROM tb_resi_pengiriman WHERE status_kirim = "Batal";
--4
SELECT id_armada,no_polisi,jenis_kendaraan,kapasitas_kg,status_armada
FROM tb_armada_cargo
WHERE  status_armada = 'Tersedia' AND jenis_kendaraan = 'Truk Double CDD' or jenis_kendaraan = 'Blind Van GranMax';

--no5
SELECT no_resi,id_pengirim,tgl_kirim, berat_kg,total_ongkir
FROM tb_resi_pengiriman
WHERE tgl_kirim = '2026-11-01' OR tgl_kirim = '2026-11-04' AND berat_kg < 500;

--6
SELECT id_pengirim,no_ktp,nama_pengirim,no_telepon,kota_asal
FROM tb_pelanggan_kargo
WHERE nama_pengirim = 'Sentosa' OR kota_asal = 'Bandung' AND kota_asal ='Surabaya' ;

--no7
SELECT id_pengirim,nama_pengirim,no_telepon,kota_asal
FROM tb_pelanggan_kargo
WHERE kota_asal = 'Jakarta' OR kota_asal ='Semarang';

--no8
SELECT COUNT(*) as total_resi_terkirim,COUNT(total_ongkir) as total_pengiriman
FROM tb_resi_pengiriman
WHERE status_kirim = 'Terkirim';

--no10
SELECT id_pengirim,total_ongkos_kirim
FROM 