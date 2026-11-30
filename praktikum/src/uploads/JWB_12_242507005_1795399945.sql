-- Active: 1794273785982@@127.0.0.1@3306@db_nusantara_cargo
SELECT * FROM tb_armada_kargo;

-- NOMER 1
UPDATE tb_armada_kargo SET tarif_per_kg = tarif_per_kg * 1.10 WHERE kapasitas_kg > 5000;

SELECT id_armada,jenis_kendaraan,kapasitas_kg,tarif_per_kg FROM tb_armada_kargo WHERE kapasitas_kg > 5000 ;

-- NOMER 2
UPDATE tb_armada_kargo SET status_armada="Tersedia" WHERE id_armada="ARM-02";

-- NOMER 3
DELETE FROM tb_resi_pengiriman WHERE status_kirim = "Batal";

SELECT COUNT(*) AS sisa_resi_batal FROM tb_resi_pengiriman WHERE status_kirim = "Batal";

-- nomer 4
SELECT id_armada,no_polisi,jenis_kendaraan,kapasitas_kg FROM tb_armada_kargo WHERE  status_armada = "Tersedia" AND jenis_kendaraan = "Truk Double CDD" or jenis_kendaraan = "Blind Van GranMax";

-- nomer 5
SELECT no_resi,id_pengirim,tgl_kirim,berat_kg,total_ongkir FROM tb_resi_pengiriman WHERE   tgl_kirim   =  '2026-11-01'  '2026-11-04' ;


-- nomer 6
SELECT * FROM tb_pelanggan_kargo WHERE   nama_pengirim =LIKE "Sentosa"  OR kota_asal = "Bandung";

-- nomer 7
SELECT COUNT(*) FROM tb_resi_pengiriman;