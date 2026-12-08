CREATE DATABASE db_puncak_adventure;
USE db_puncak_adventure;


CREATE TABLE tb_pelanggan (
    id_pelanggan VARCHAR(10) PRIMARY KEY,
    no_hp VARCHAR(20) NOT NULL UNIQUE,
    nama_pelanggan VARCHAR(100) NOT NULL,
    asal_kota VARCHAR(50) NOT NULL,
    status_member ENUM('Reguler', 'VIP') DEFAULT 'Reguler'
);


CREATE TABLE tb_perlengkapan (
    kode_alat VARCHAR(10) PRIMARY KEY,
    nama_alat VARCHAR(100) NOT NULL UNIQUE,
    kategori VARCHAR(40) NOT NULL,
    stok INT NOT NULL,
    tarif_harian DECIMAL(10,2) NOT NULL
);


CREATE TABLE tb_sewa (
    no_sewa VARCHAR(15) PRIMARY KEY,
    id_pelanggan VARCHAR(10) NOT NULL,
    kode_alat VARCHAR(10) NOT NULL,
    tgl_sewa DATE NOT NULL,
    jumlah_unit INT NOT NULL,
    total_biaya DECIMAL(10,2) DEFAULT 0.00,
    status_sewa ENUM('Disewa', 'Kembali', 'Batal') DEFAULT 'Disewa',
    FOREIGN KEY (id_pelanggan) REFERENCES tb_pelanggan(id_pelanggan),
    FOREIGN KEY (kode_alat) REFERENCES tb_perlengkapan(kode_alat)
);


INSERT INTO tb_pelanggan (id_pelanggan, no_hp, nama_pelanggan, asal_kota, status_member) VALUES
('PLG-01', '081211110001', 'Bagas Pratama', 'Bandung', 'VIP'),
('PLG-02', '081211110002', 'Nadia Putri', 'Jakarta', 'Reguler'),
('PLG-03', '081211110003', 'Rizky Ramadhan', 'Bogor', 'VIP'),
('PLG-04', '081211110004', 'Salsa Aulia', 'Depok', 'Reguler');


INSERT INTO tb_perlengkapan (kode_alat, nama_alat, kategori, stok, tarif_harian) VALUES
('ALT-01', 'Tenda Dome Kapasitas 4 Orang', 'Tenda', 10, 150000.00),
('ALT-02', 'Carrier 60 Liter Waterproof', 'Tas Gunung', 15, 90000.00),
('ALT-03', 'Tenda Ultralight 2 Orang', 'Perlengkapan Tidur', 20, 40000.00),
('ALT-04', 'Kompor Portable & Nesting', 'Peralatan Masak', 12, 50000.00);


INSERT INTO tb_sewa (no_sewa, id_pelanggan, kode_alat, tgl_sewa, jumlah_unit, total_biaya, status_sewa) VALUES
('SW-001', 'PLG-01', 'ALT-01', '2026-11-10', 1, 15000000, 'Kembali'),
('SW-002', 'PLG-02', 'ALT-02', '2026-11-12', 2, 18000000, 'Kembali'),
('SW-003', 'PLG-01', 'ALT-03', '2026-11-15', 2, 0, 'Disewa'),
('SW-004', 'PLG-03', 'ALT-01', '2026-11-16', 1, 7500000, 'Kembali'),
('SW-005', 'PLG-04', 'ALT-04', '2026-11-18', 1, 0, 'Batal');


DELETE FROM tb_sewa WHERE status_sewa = 'Batal';

UPDATE tb_sewa 
SET status_sewa = 'Kembali', total_biaya = 2400000 
WHERE no_sewa = 'SW-003';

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
