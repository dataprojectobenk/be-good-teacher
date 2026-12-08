CREATE DATABASE if NOT EXISTS perpustkaan ;
USE perpustakaan;
CREATE TABLE tb_pelanggan (
    id_pelanggan varchar(10) NULL,
    no_hp varchar(20) NOT NULL,
    nama_pelanggan varchar(100) NOT NULL,
    asal_kota varchar(50) NOT NULL,
    status_member enum('''Reguler''',''' VIP ''') NOT NULL
) ENGINE=InnoDB


CREATE TABLE tb_perlengkapan (
    kode_alat varchar(10) NULL,
    nama_alat varchar(100) NOT NULL,
    kategori varchar(40) NOT NULL,
    stok int NOT NULL,
    tarif_harian decimal(10,2) NOT NULL
) ENGINE=InnoDB

CREATE TABLE tb_sewa (
    no_sewa varchar(15) NULL,
    id_pelanggan varchar(10) NOT NULL,
    kode_alat varchar(10) NOT NULL,
    tgl_sewa int NOT NULL,
    jumlah_unit int NOT NULL,
    total_biaya decimal(10,2) NOT NULL,
    status_sewa enum(''' Disewa ''',''' Kembali ''',''' Batal ''') NOT NULL
) ENGINE=InnoDB

INSERT INTO tb_pelanggan (id_pelanggan, no_hp, nama_pelanggan, asal_kota, status_member) VALUES
('PLG-01', '081211110001', 'Bagas Pratama', 'Bandung', 'VIP'),
('PLG-02', '081211110002', 'Nadia Putri', 'Jakarta', 'Reguler'),
('PLG-03', '081211110003', 'Rizky Ramadhan', 'Bogor', 'VIP'),
('PLG-04', '081211110004', 'Salsa Aulia', 'Depok', 'Reguler');

INSERT INTO tb_perlengkapan (kode_alat, nama_alat, kategori, stok, tarif_harian) VALUES
('ALT-01', 'Tenda Dome Kapasitas 4 Orang', 'Tenda', 5, 75000.00),
('ALT-02', 'Carrier 60 Liter Waterproof', 'Tas', 4, 45000.00),
('ALT-03', 'Tenda Ultralight 2 Orang', 'Tenda', 3, 60000.00),
('ALT-04', 'Kompor Portable & Nesting', 'Peralatan Masak', 2, 25000.00);

INSERT INTO tb_sewa (no_sewa, id_pelanggan, kode_alat, tgl_sewa, jumlah_unit, total_biaya, status_sewa) VALUES
('SW-001', 'PLG-01', 'ALT-01', '2026-11-10', 1, 150000.00, 'Kembali'),
('SW-002', 'PLG-02', 'ALT-02', '2026-11-12', 2, 180000.00, 'Kembali'),
('SW-003', 'PLG-01', 'ALT-03', '2026-11-15', 2, 0.00, 'Disewa'),
('SW-004', 'PLG-03', 'ALT-01', '2026-11-16', 1, 75000.00, 'Kembali'),
('SW-005', 'PLG-04', 'ALT-04', '2026-11-18', 1, 0.00, 'Batal');

UPDATE tb_sewa 
SET status_sewa = 'Kembali', 
    total_biaya = 240000.00 
WHERE no_sewa = 'SW-003';

DELETE FROM tb_sewa 
WHERE status_sewa = 'Batal';

SELECT kode_alat, nama_alat, kategori, stok 
FROM tb_perlengkapan 
WHERE kategori = 'Tenda' AND stok >= 3 
ORDER BY stok DESC;

SELECT 
    id_pelanggan, 
    COUNT(no_sewa) AS jumlah_transaksi, 
    SUM(jumlah_unit) AS total_unit_disewa, 
    SUM(total_biaya) AS akumulasi_biaya 
FROM tb_sewa 
GROUP BY id_pelanggan 
ORDER BY id_pelanggan ASC;