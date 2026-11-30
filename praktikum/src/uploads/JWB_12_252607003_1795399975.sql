
--N0 01
SELECT id_armada, jenis_kendaraan, kapasitas_kg, tarif_per_kg 
FROM tb_armada_kargo 
WHERE kapasitas_kg > 5000;

--N0 02
SELECT id_armada, no_polisi, jenis_kendaraan, status_armada 
FROM tb_armada_kargo 
WHERE id_armada = 'ARM-02';

UPDATE tb_armada_kargo SET status_armada = 'Tersedia' WHERE id_armada = 'ARM-02';

--NO 03
SELECT COUNT(*) AS sisa_resi_batal 
FROM tb_resi_pengiriman 
WHERE status_kirim = 'Batal' + 0;

--NO 04
SELECT id_armada, no_polisi,jenis_kendaraan,kapasitas_kg
FROM tb_armada_kargo
WHERE status_armada = 'tersedia' AND
jenis_kendaraan = 'Blind Van GranMax' OR jenis_kendaraan = 'Truk Double CDD';

--NO 05
SELECT no_resi, id_pengirim, tgl_kirim, berat_kg, total_ongkir
FROM tb_resi_pengiriman
WHERE tgl_kirim = "2026-11-01" OR tgl_kirim= "2026-11-04";

--NO 06
SELECT id_pengirim, no_ktp, nama_pengirim, no_telepon,kota_asal
FROM tb_pelanggan_kargo
WHERE kota_asal = "Bandung" or kota_asal = "Surabaya";

--NO 07
SELECT id_pengirim, no_ktp, nama_pengirim, no_telepon,kota_asal
FROM tb_pelanggan_kargo
WHERE kota_asal = "Jakarta" or kota_asal = "Semarang";

-- NO 08
SELECT COUNT(*) AS total_resi_terkirim  COUNT(*) as total_penerimaan_ongkir 
FROM tb_resi_pengiriman 
WHERE status_kirim = "Terkirim";


