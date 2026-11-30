--soal no 1
SELECT id_armada, jenis_kendaraan, kapasitas_kg, tarif_per_kg
FROM tb_armada_kargo 
WHERE kapasitas_kg > 5000;


--soal no  2
UPDATE tb_armada_kargo SET status_armada = 'Tersedia' WHERE id_armada = 'ARM-02';
SELECT id_armada, no_polisi, jenis_kendaraan, status_armada 
FROM tb_armada_kargo 
WHERE id_armada = 'ARM-02';

#soal no 3
DELETE  FROM tb_resi_pengiriman WHERE status_kirim = 'Batal'; 
SELECT COUNT(*) AS sisa_resi_batal 
FROM tb_resi_pengiriman 
WHERE status_kirim = 'Batal';

#soal no 4 
SELECT id_armada, no_polisi, jenis_kendaraan, kapasitas_kg, status_armada 
FROM db_armada_cargo
WHERE status_armada = 'tersedia' and jenis_kendaraan = 'Blind Van GranMax' or jenis_kendaraan = 'Truk Double CDD';

#soal no 5
SELECT no_resi, id_pengirim, tgl_kirim, berat_kg, total_ongkir 
FROM tb_resi_pengiriman 
WHERE tgl_kirim = '2026-11-01' OR tgl_kirim = '2026-11-04' AND berat_kg < 500;

#soal no 6
SELECT id_pengirim, no_ktp, nama_pengirim, no_telepon, kota_asal
FROM tb_pelanggan_kargo
WHERE kota_asal = 'Bandung' OR  nama_pengirim = 'Sentosa';

#soal no 7
SELECT id_pengirim, nama_pengirim, no_telepon, kota_asal FROM tb_pelanggan_kargo WHERE kota_asal = 'Jakarta' OR kota_asal = 'Semarang';

#soal no 8

#soal no 9

#soal no 10
