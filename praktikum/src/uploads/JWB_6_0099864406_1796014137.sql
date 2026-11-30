UPDATE tb_mobil
set tarif_harian =tarif_harian * 1.1
where tipe="SUV" and tahun_buat > 2022;

SELECT id_mobil, merk, tipe, tahun_buat, tarif_harian 
FROM tb_mobil 
WHERE tipe = 'SUV' AND tahun_buat > 2022;



update tb_mobil set status_mobil='Tersedia' WHERE id_mobil='M05';

SELECT id_mobil, no_polisi, merk, status_mobil 
FROM tb_mobil 
WHERE id_mobil = 'M05';


DELETE from tb_transaksi_sewa where status_transaksi='Batal';
SELECT  COUNT(*) AS sisa_transaksi 
FROM tb_transaksi_sewa 
WHERE status_transaksi = 'Batal';

select no_polisi,merk,tipe,tarif_harian,status_mobil from tb_mobil where status_mobil='Tersedia' and tipe="MPV" or tipe="SUV";


select nama_penyewa="Dewi" or alamat ="%Bandung%" from tb_pelanggan_rental;

select id_mobil,merk,tipe,tahun_buat,tarif_harian
 FROM tb_mobil 
 where tarif_harian < 600000 AND tahun_buat BETWEEN 2021 and 2023;

 SELECT id_mobil, no_polisi, merk, tipe 
 from tb_mobil
 where tipe between'City Car'and'Minibus';
  

 SELECT count(*) as total_transaksi_selesai,
 SUM(total_bayar)as total_pendapatan ,
 AVG(total_bayar)as rata_rata_sewa ,
 MAX(total_bayar)as sewa_tertinggi ,
 MIN(total_bayar)as sewa_terendah 
 FROM tb_transaksi_sewa
 where status_transaksi='Selesai';

 SELECT COUNT(*) as jumlah_unit ,
 AVG(tarif_harian) AS rata_rata_tarif 
 from tb_mobil
 WHERE tipe ;


