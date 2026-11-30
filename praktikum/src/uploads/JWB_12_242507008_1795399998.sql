SELECT * FROM tb_armada_kargo;

-- nomor 1
SELECT id_armada, jenis_kendaraan, kapasitas_kg, tarif_per_kg 
FROM tb_armada_kargo 
WHERE kapasitas_kg > 5000;

UPDATE tb_armada_kargo SET tarif_per_kg = tarif_per_kg * 1.10 WHERE kapasitas_kg >5000;

-- nomor 2
SELECT id_armada, no_polisi, jenis_kendaraan, status_armada 
FROM tb_armada_kargo 
WHERE id_armada = 'ARM-02';

UPDATE tb_armada_kargo SET status_armada='Tersedia' WHERE id_armada="ARM-02";

-- nomor 3
SELECT COUNT(*) AS sisa_resi_batal 
FROM tb_resi_pengiriman 
WHERE status_kirim = 'Batal';

DELETE FROM tb_resi_pengiriman WHERE status_kirim = 'Batal';

-- nomor 4
SELECT id_armada, no_polisi, jenis_kendaraan, kapasitas_kg, status_armada FROM tb_armada_kargo WHERE status_armada = 'Tersedia' AND jenis_kendaraan = 'Blind Van GranMax' OR jenis_kendaraan = 'Truk Double CDD';

-- nomor 5
SELECT no_resi, id_pengirim, tgl_kirim, berat_kg, total_ongkir FROM tb_resi_pengiriman WHERE tgl_kirim = '2026-11-01' TO tgl_kirim = '2026-11-04' AND berat_kg < 500;

-- nomor 6
SELECT * FROM tb_pelanggan_kargo WHERE nama_pengirim = 'PT Surabaya Makmur Sentosa' OR kota_asal = 'Bandung';

-- nomor 7
SELECT id_pengirim, nama_pengirim, no_telepon, kota_asal FROM tb_pelanggan_kargo WHERE kota_asal = 'Jakarta' OR kota_asal = 'Semarang';
