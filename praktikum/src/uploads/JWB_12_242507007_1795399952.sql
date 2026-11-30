-- 1 Penyesuaian Tarif Muatan Berat
SELECT id_armada, jenis_kendaraan, kapasitas_kg, tarif_per_kg 
FROM tb_armada_kargo 
WHERE kapasitas_kg > 5000;

SELECT * FROM tb_armada_kargo;

-- 2. Pembaruan Status Kesiapan Armada
UPDATE status_armada WHERE id_armada = 'ARM-02' to status_armada = 'Tersedia' FROM tb_armada_kargo;

SELECT id_armada, no_polisi, jenis_kendaraan, status_armada 
FROM tb_armada_kargo 
WHERE id_armada = 'ARM-02';

-- 3. Pembersihan Riwayat Pembatalan Resi

SELECT COUNT(*) AS sisa_resi_batal 
FROM tb_resi_pengiriman 
WHERE status_kirim = 'Batal';

-- 4. Daftar Armada Siap Angkut Muatan Tertentu
SELECT id_armada, no_polisi, jenis_kendaraan, kapasitas_kg, status_armada FROM tb_armada_kargo WHERE status_armada = 'Tersedia' and jenis_kendaraan = 'Blind Van GranMax' or jenis_kendaraan = 'Truk Double CDD';

-- 5. Pencarian Resi Kargo Berdasarkan Rentang Waktu dan Muatan
SELECT no_resi, id_pengirim, tgl_kirim, berat_kg, total_ongkir FROM tb_resi_pengiriman WHERE tgl_kirim = '2026-11-01' or tgl_kirim = '2026-11-04' and berat_kg < 500;

-- 6. Pencarian Data Pelanggan Berdasarkan Nama atau Wilayah Asal


-- 7. Penyaringan Kelompok Asal Pengiriman
SELECT id_pengirim, nama_pengirim, no_telepon, kota_asal FROM tb_pelanggan_kargo WHERE kota_asal = 'Jakata' or kota_asal = 'Semarang';

-- 8. Ringkasan Finansial Pengiriman Sukses Terkirim
SELECT COUNT(*) AS total_resi_terkirim;