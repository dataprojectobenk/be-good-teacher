# SOAL PENILAIAN AKHIR SEMESTER (PAS) - ESSAY
**Mata Pelajaran:** Basis Data (MySQL) | **Kelas:** XII RPL / PPLG  
**Alokasi Waktu:** 60 Menit | **Sifat:** Terbuka Logika / Tutup Buku

---

## I. PETUNJUK PENGERJAAN
1. Tuliskan Nama Lengkap, NIS, dan Kelas pada lembar jawaban Anda.
2. Gunakan **Tabel 1** dan **Tabel 2** di bawah sebagai acuan kueri SQL.
3. Tuliskan kueri SQL baku (MySQL) secara rapi, jelas, dan terstruktur.

---

## II. TABEL ACUAN SISTEM LOGISTIK & KARGO

**Tabel 1: Entitas Armada Truk Kargo (`tb_armada_kargo`)**
| Kolom | Tipe & Aturan | Keterangan Data |
| :--- | :--- | :--- |
| `id_armada` | VARCHAR(10) PK | Kode unit truk (contoh: `'ARM-01'`) |
| `no_polisi` | VARCHAR(15) NOT NULL UNIQUE | Nomor polisi (contoh: `'B 9123 KRG'`) |
| `jenis_kendaraan` | VARCHAR(50) NOT NULL | Jenis armada: CDD Box, Fuso, Tronton |
| `kapasitas_kg` | INT NOT NULL | Daya muat maksimum barang (Kg) |
| `tarif_per_kg` | DECIMAL(10,2) NOT NULL | Biaya pengiriman per Kilogram |
| `status_armada` | ENUM('Tersedia','Operasional','Perawatan') | Status tugas (Default: `'Tersedia'`) |

**Tabel 2: Entitas Resi Pengiriman Barang (`tb_resi_pengiriman`)**
| Kolom | Tipe & Aturan | Keterangan Data |
| :--- | :--- | :--- |
| `no_resi` | VARCHAR(20) PK | Nomor unik resi pengiriman |
| `id_armada` | VARCHAR(10) FK -> `tb_armada_kargo` | Relasi ke Tabel 1 (`tb_armada_kargo`) |
| `nama_pengirim` | VARCHAR(100) NOT NULL | Nama pihak pengirim |
| `berat_barang_kg` | INT NOT NULL | Berat aktual timbangan paket (Kg) |
| `total_ongkir` | DECIMAL(12,2) NOT NULL | Total biaya ongkos kirim |
| `status_resi` | ENUM('Proses','Selesai','Batal') | Status pengiriman (Default: `'Proses'`) |

---

## III. BUTIR SOAL ESSAY

### A. Tuliskan kueri SQL dan penjelasan teknis secara tepat dan ringkas:

1. Berdasarkan **Tabel 1 (`tb_armada_kargo`)**, tuliskan perintah SQL `CREATE TABLE` lengkap dengan primary key, konstrain NOT NULL, UNIQUE, tipe INT, tipe DECIMAL, serta tipe ENUM beserta nilai default-nya!

2. Berdasarkan relasi **Tabel 2 (`tb_resi_pengiriman`)** ke **Tabel 1 (`tb_armada_kargo`)**, terdapat aturan foreign key: `ON UPDATE CASCADE ON DELETE RESTRICT`. Jelaskan dampak operasional dari:
   a. Klausul `ON UPDATE CASCADE` jika nilai `id_armada` pada Tabel 1 diubah.
   b. Klausul `ON DELETE RESTRICT` jika data `tb_armada_kargo` yang berelasi dihapus.

3. Berdasarkan struktur **Tabel 1 (`tb_armada_kargo`)**, tuliskan perintah `INSERT INTO` untuk menambahkan satu baris data armada kargo baru: `id_armada: 'ARM-06'`, `no_polisi: 'B 9606 KRG'`, `jenis_kendaraan: 'Truk Fuso Box'`, `kapasitas_kg: 12000`, `tarif_per_kg: 6600.00`, `status_armada: 'Tersedia'`.

4. Berdasarkan kebutuhan pembaruan dan pembersihan data operasional kargo:
   a. Pada **Tabel 1 (`tb_armada_kargo`)**, tulis kueri `UPDATE` untuk mengubah `status_armada` menjadi `'Tersedia'` pada unit dengan `id_armada = 'ARM-02'`.
   b. Pada **Tabel 2 (`tb_resi_pengiriman`)**, tulis kueri `DELETE` untuk menghapus seluruh faktur resi yang memiliki `status_resi = 'Batal'`.
   c. Jelaskan risiko fatal jika UPDATE atau DELETE dijalankan tanpa klausul `WHERE`.

5. Berdasarkan **Tabel 1 (`tb_armada_kargo`)**, tuliskan kueri SQL untuk:
   a. Menampilkan kolom `id_armada`, `jenis_kendaraan`, dan `kapasitas_kg` khusus untuk armada dengan `kapasitas_kg > 5000` dan `status_armada = 'Tersedia'`.
   b. Menghitung total jumlah seluruh armada yang sedang bertugas (`status_armada = 'Operasional'`) menggunakan fungsi agregasi `COUNT(*)`.

---

## IV. PEDOMAN PENSKORAN & KUNCI JAWABAN (GURU)

| No | Kriteria Kunci Jawaban | Skor |
| :---: | :--- | :---: |
| **1** | `CREATE TABLE tb_armada_kargo (id_armada VARCHAR(10) PRIMARY KEY, no_polisi VARCHAR(15) NOT NULL UNIQUE, jenis_kendaraan VARCHAR(50) NOT NULL, kapasitas_kg INT NOT NULL, tarif_per_kg DECIMAL(10,2) NOT NULL, status_armada ENUM('Tersedia','Operasional','Perawatan') DEFAULT 'Tersedia');` | 20 |
| **2** | - **CASCADE:** Perubahan nilai PK armada otomatis memperbarui FK pada tabel resi.<br>- **RESTRICT:** Menolak pembatalan/penghapusan armada jika ada resi yang merujuknya. | 20 |
| **3** | `INSERT INTO tb_armada_kargo (id_armada, no_polisi, jenis_kendaraan, kapasitas_kg, tarif_per_kg, status_armada) VALUES ('ARM-06', 'B 9606 KRG', 'Truk Fuso Box', 12000, 6600.00, 'Tersedia');` | 20 |
| **4** | a. `UPDATE tb_armada_kargo SET status_armada = 'Tersedia' WHERE id_armada = 'ARM-02';`<br>b. `DELETE FROM tb_resi_pengiriman WHERE status_resi = 'Batal';`<br>c. Tanpa `WHERE`, seluruh baris pada tabel kargo/resi akan terhapus atau tertimpa nilainya. | 20 |
| **5** | a. `SELECT id_armada, jenis_kendaraan, kapasitas_kg FROM tb_armada_kargo WHERE kapasitas_kg > 5000 AND status_armada = 'Tersedia';`<br>b. `SELECT COUNT(*) AS total_operasional FROM tb_armada_kargo WHERE status_armada = 'Operasional';` | 20 |
| **TOT** | **Skor Maksimum Kumulatif** | **100** |
