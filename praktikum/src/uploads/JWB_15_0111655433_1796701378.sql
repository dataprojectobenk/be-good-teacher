CREATE DATABASE db_puncak_adventure;

DROP TABLE tb_pelanggan;

CREATE TABLE tb_pelanggan (
    id_pelanggan VARCHAR(10) PRIMARY KEY,
    no_hp VARCHAR(20) NOT NULL UNIQUE,
    nama_pelanggan VARCHAR(100) NOT NULL,
    asal_kota VARCHAR(50) NOT NULL,
    status_member ENUM('Reguler','VIP') DEFAULT 'Reguler'
);

CREATE TABLE tb_perlengkapan (
    kode_alat VARCHAR(10) PRIMARY KEY,
    nama_alat VARCHAR(100) NOT NULL,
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
    status_sewa ENUM('Disewa', 'Kembali', 'Batal'),

    CONSTRAINT fk_id_pelanggan
    FOREIGN KEY(id_pelanggan) REFERENCES tb_pelanggan(id_pelanggan)
    ON UPDATE CASCADE ON DELETE RESTRICT,

    CONSTRAINT fk_kode_alat
    FOREIGN KEY(kode_alat) REFERENCES tb_perlengkapan(kode_alat)
    ON UPDATE CASCADE ON DELETE RESTRICT
);

INSERT INTO tb_pelanggan (id_pelanggan, no_hp, nama_pelanggan, asal_kota, status_member) VALUES (
    'PLG-01', 081211110001, 'Bagas Pratama', 'Bandung', 'VIP'
);
INSERT INTO tb_pelanggan (id_pelanggan, no_hp, nama_pelanggan, asal_kota, status_member) VALUES (
    'PLG-02', 081211110002, 'Nadia Putri', 'Jakarta', 'Reguler'
);
INSERT INTO tb_pelanggan (id_pelanggan, no_hp, nama_pelanggan, asal_kota, status_member) VALUES (
    'PLG-03', 081211110003, 'Rizky Ramadhan', 'Bogor', 'VIP'
);
INSERT INTO tb_pelanggan (id_pelanggan, no_hp, nama_pelanggan, asal_kota, status_member) VALUES (
    'PLG-04', 081211110004, 'Salsa Aulia', 'Depok', 'Reguler'
);

INSERT INTO tb_perlengkapan (kode_alat, nama_alat, kategori, stok, tarif_harian) VALUES (
    'ALT-01', 'Tenda Dome Kapasitas 4 Orang', 'Tenda', 5, 75000.00
);
INSERT INTO tb_perlengkapan (kode_alat, nama_alat, kategori, stok, tarif_harian) VALUES (
    'ALT-02', 'Carrier 60 Liter Waterproof', 'Tas', 4, 45000.00
);
INSERT INTO tb_perlengkapan (kode_alat, nama_alat, kategori, stok, tarif_harian) VALUES (
    'ALT-03', 'Tenda Ultralight 2 Orang', 'Tenda', 3, 60000.00
);
INSERT INTO tb_perlengkapan (kode_alat, nama_alat, kategori, stok, tarif_harian) VALUES (
    'ALT-04', 'Kompor Portable & Nesting', 'Peralatan Masak', 2, 25000.00
);

INSERT INTO tb_sewa (no_sewa, id_pelanggan, kode_alat, tgl_sewa, jumlah_unit, total_biaya, status_sewa) VALUES (
    'SW-001', 'PLG-01', 'ALT-01', '2026-11-10', 1, 150000.00, 'Kembali'
);
INSERT INTO tb_sewa (no_sewa, id_pelanggan, kode_alat, tgl_sewa, jumlah_unit, total_biaya, status_sewa) VALUES (
    'SW-002', 'PLG-02', 'ALT-02', '2026-11-12', 2, 180000.00, 'Kembali'
);
INSERT INTO tb_sewa (no_sewa, id_pelanggan, kode_alat, tgl_sewa, jumlah_unit, total_biaya, status_sewa) VALUES (
    'SW-003', 'PLG-01', 'ALT-03', '2026-11-15', 2, 0.00, 'Disewa'
);
INSERT INTO tb_sewa (no_sewa, id_pelanggan, kode_alat, tgl_sewa, jumlah_unit, total_biaya, status_sewa) VALUES (
    'SW-004', 'PLG-03', 'ALT-01', '2026-11-16', 1, 75000.00, 'Kembali'
);
INSERT INTO tb_sewa (no_sewa, id_pelanggan, kode_alat, tgl_sewa, jumlah_unit, total_biaya, status_sewa) VALUES (
    'SW-005', 'PLG-04', 'ALT-04', '2026-11-18', 1, 0.00, 'Batal'
);

UPDATE tb_sewa
SET status_sewa = "Kembali", total_biaya = 240000.00
WHERE no_sewa = "SW-003";

SELECT no_sewa, id_pelanggan, kode_alat, total_biaya, status_sewa
FROM tb_sewa
WHERE no_sewa = 'SW-003';

DELETE FROM tb_sewa WHERE status_sewa = 'Batal';

SELECT COUNT(*) AS sisa_batal
FROM tb_sewa
WHERE status_sewa = 'Batal';

SELECT kode_alat, nama_alat, kategori, stok
FROM tb_perlengkapan
WHERE kategori = 'Tenda' AND stok >= 3
ORDER BY stok DESC;

SELECT id_pelanggan,
COUNT(no_sewa) AS jumlah_transaksi,
SUM(jumlah_unit) AS total_unit_disewa,
SUM(total_biaya) AS akumulasi_biaya
FROM tb_sewa
GROUP BY id_pelanggan ASC;