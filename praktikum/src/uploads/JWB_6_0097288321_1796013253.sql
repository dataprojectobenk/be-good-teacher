#### 1. Penyesuaian Tarif Sewa Kendaraan
UPDATE tb_mobil
SET tarif_harian = tarif_harian * 1.1
WHERE tipe = 'SUV' AND tahun_buat > 2022;

#### 2. Pembaruan Status Unit Kendaraan
UPDATE tb_mobil
SET status_mobil = 'Tersedia'
WHERE id_mobil = 'M05';

#### 3. Pembersihan Riwayat Pembatalan Transaksi
DELETE FROM tb_transaksi_sewa WHERE status_transaksi = 'Batal';

#### 4. Daftar Mobil Siap Pakai Kategori Tertentu
SELECT no_polisi, merk, tipe, tarif_harian, status_mobil
FROM tb_mobil
WHERE status_mobil = 'Tersedia' AND tipe BETWEEN 'MPV' AND 'SUV'
GROUP BY no_polisi
ORDER BY tarif_harian DESC;

#### 5. Pencarian Mobil Tahun Tertentu Berdasarkan Batas Anggaran
SELECT id_mobil, merk, tipe, tahun_buat, tarif_harian 
FROM tb_mobil
WHERE tahun_buat BETWEEN '2021' AND '2023' AND tarif_harian < 600000;

#### 6. Pencarian Pelanggan Berdasarkan Pola Nama atau Kota
SELECT * FROM tb_pelanggan_rental
WHERE nama_penyewa LIKE '%Dewi%' OR alamat = 'Bandung';

#### 7. Penyaringan Kelompok Jenis Kendaraan Khusus
SELECT id_mobil, no_polisi, merk, tipe 
FROM tb_mobil
WHERE tipe IN ('City Car', 'Minibus');

#### 8. Ringkasan Finansial Transaksi Selesai
SELECT
COUNT(*) AS total_transaksi_selesai,
SUM(total_bayar) AS total_pendapatan,
AVG(total_bayar) AS rata_rata_sewa,
MAX(total_bayar) AS sewa_tertinggi,
MIN(total_bayar) AS sewa_terendah
FROM tb_transaksi_sewa
WHERE status_transaksi = 'Selesai';

#### 9. Rekapitulasi Armada per Tipe Kendaraan
SELECT
tipe, COUNT(tipe) AS jumlah_unit, AVG(tarif_harian) AS rata_rata_tarif
FROM tb_mobil
GROUP BY tipe;

#### 10. Daftar Kendaraan Penghasil Pendapatan Terbesar
SELECT 
id_mobil, SUM(total_bayar) AS total_pembayaran
FROM tb_transaksi_sewa
GROUP BY id_mobil
HAVING SUM(total_bayar) > 1500000;