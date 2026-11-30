-- 01
SELECT id_mobil, merk, tipe, tahun_buat, tarif_harian
FROM tb_mobil 
WHERE tipe = 'SUV' AND tahun_buat > 2022;

UPDATE tb_mobil
SET tarif_harian = tarif_harian * 1.1
WHERE tipe = 'SUV' AND tahun_buat > 2022;

-- 02
SELECT id_mobil, no_polisi, merk, status_mobil 
FROM tb_mobil 
WHERE id_mobil = 'M05';

UPDATE tb_mobil 
SET status_mobil = 'Tersedia'
WHERE id_mobil = 'M05';

-- 03
SELECT COUNT(*) AS sisa_transaksi 
FROM tb_transaksi_sewa 
WHERE status_transaksi = 'Batal';

SELECT NOT COUNT(*) AS sisa_transaksi 
FROM tb_transaksi_sewa 
WHERE status_transaksi = 'Batal';

-- 04
SELECT no_polisi, merk, tipe, tarif_harian, status_mobil
FROM tb_mobil 
WHERE status_mobil = 'Tersedia' AND tipe = 'MPV'OR tipe = 'SUV';

-- 05
SELECT id_mobil, merk, tipe, tahun_buat, tarif_harian
FROM tb_mobil 
WHERE tarif_harian < 600000 AND tahun_buat > 2020;

-- 06
SELECT * FROM tb_pelanggan_rental
WHERE nama_penyewa LIKE '%Dewi%' OR alamat = 'Bandung'

-- 07
SELECT id_mobil, no_polisi, merk, tipe
FROM tb_mobil
WHERE tipe = 'City Car' OR tipe = 'Minibus'

-- 08
SELECT 
COUNT(*) AS total_transaksi_selesai,
SUM(total_bayar) AS total_pendapatan,
AVG(total_bayar) AS rata_rata_sewa,
MAX(total_bayar) AS sewa_tertinggi,
MIN(total_bayar) AS sewa_terendah
FROM tb_transaksi_sewa 
WHERE status_transaksi = 'Selesai';

-- 09
SELECT tipe,
COUNT(tipe) AS jumlah_unit,
AVG(tarif_harian) AS rata_rata_tarif
FROM tb_mobil 
GROUP BY tipe;

-- 10
SELECT id_mobil,
SUM(total_bayar) AS total_pembayaran
FROM tb_transaksi_sewa
GROUP BY id_mobil
HAVING SUM(total_bayar) > 1500000;