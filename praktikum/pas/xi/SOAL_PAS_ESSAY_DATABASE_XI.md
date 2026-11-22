# SOAL PENILAIAN AKHIR SEMESTER (PAS) - ESSAY
**Mata Pelajaran:** Basis Data (MySQL) | **Kelas:** XI RPL / PPLG  
**Alokasi Waktu:** 60 Menit | **Sifat:** Terbuka Logika / Tutup Buku

---

## I. PETUNJUK PENGERJAAN
1. Tuliskan Nama Lengkap, NIS, dan Kelas pada lembar jawaban Anda.
2. Gunakan **Tabel 1** dan **Tabel 2** di bawah sebagai acuan kueri SQL.
3. Tuliskan kueri SQL baku (MySQL) secara rapi, jelas, dan terstruktur.

---

## II. TABEL ACUAN SISTEM RENTAL MOBIL

**Tabel 1: Entitas Mobil (`tb_mobil`)**
| Kolom | Tipe & Aturan | Keterangan Data |
| :--- | :--- | :--- |
| `id_mobil` | VARCHAR(10) PK | Kode unit (contoh: `'M01'`) |
| `no_polisi` | VARCHAR(15) NOT NULL UNIQUE | Nomor plat (contoh: `'B 1234 ABC'`) |
| `merk` | VARCHAR(50) NOT NULL | Merk unit (contoh: `'Toyota Avanza'`) |
| `tipe` | VARCHAR(30) NOT NULL | Bodi: MPV, SUV, City Car |
| `tahun_buat` | INT NOT NULL | Tahun pembuatan kendaraan |
| `tarif_harian` | DECIMAL(12,2) NOT NULL | Tarif sewa per 24 jam |
| `status_mobil` | ENUM('Tersedia','Disewa','Perawatan') | Status fisik (Default: `'Tersedia'`) |

**Tabel 2: Entitas Transaksi Sewa (`tb_transaksi_sewa`)**
| Kolom | Tipe & Aturan | Keterangan Data |
| :--- | :--- | :--- |
| `no_transaksi` | VARCHAR(15) PK | No faktur (contoh: `'TRX001'`) |
| `id_mobil` | VARCHAR(10) FK -> `tb_mobil` | Relasi ke Tabel 1 (`tb_mobil`) |
| `id_penyewa` | VARCHAR(10) NOT NULL | Kode pelanggan penyewa |
| `tgl_sewa` | DATE NOT NULL | Tanggal awal masa sewa |
| `lama_hari` | INT NOT NULL | Durasi sewa dalam hari |
| `total_bayar` | DECIMAL(12,2) NOT NULL | Total biaya sewa |
| `status_transaksi` | ENUM('Berjalan','Selesai','Batal') | Status transaksi (Default: `'Berjalan'`) |

---

## III. BUTIR SOAL ESSAY

### A. Tuliskan kueri SQL dan penjelasan teknis secara tepat dan ringkas:

1. Berdasarkan **Tabel 1 (`tb_mobil`)**, tuliskan perintah SQL `CREATE TABLE` lengkap dengan primary key, konstrain NOT NULL, UNIQUE, serta tipe ENUM beserta nilai default-nya!

2. Berdasarkan relasi **Tabel 2 (`tb_transaksi_sewa`)** ke **Tabel 1 (`tb_mobil`)**, terdapat aturan foreign key: `ON UPDATE CASCADE ON DELETE RESTRICT`. Jelaskan dampak operasional dari:
   a. Klausul `ON UPDATE CASCADE` jika `id_mobil` pada Tabel 1 diubah.
   b. Klausul `ON DELETE RESTRICT` jika data `tb_mobil` yang berelasi dihapus.

3. Berdasarkan struktur **Tabel 1 (`tb_mobil`)**, tuliskan perintah `INSERT INTO` untuk menambahkan satu baris data armada baru: `id_mobil: 'M06'`, `no_polisi: 'B 9999 KPL'`, `merk: 'Honda HR-V'`, `tipe: 'SUV'`, `tahun_buat: 2023`, `tarif_harian: 600000`, `status: 'Tersedia'`.

4. Berdasarkan kebutuhan pembaruan dan pembersihan data operasional:
   a. Pada **Tabel 1 (`tb_mobil`)**, tulis kueri `UPDATE` untuk mengubah `status_mobil` menjadi `'Tersedia'` pada unit dengan `id_mobil = 'M03'`.
   b. Pada **Tabel 2 (`tb_transaksi_sewa`)**, tulis kueri `DELETE` untuk menghapus seluruh transaksi yang memiliki `status_transaksi = 'Batal'`.
   c. Jelaskan risiko fatal jika UPDATE atau DELETE dijalankan tanpa klausul `WHERE`.

5. Berdasarkan **Tabel 1 (`tb_mobil`)**, tuliskan kueri SQL untuk:
   a. Menampilkan kolom `no_polisi`, `merk`, dan `tarif_harian` untuk unit yang memiliki `tipe = 'MPV'` dan `status_mobil = 'Tersedia'`.
   b. Menghitung jumlah seluruh mobil yang berstatus `status_mobil = 'Disewa'` menggunakan fungsi agregasi `COUNT(*)`.

---

## IV. PEDOMAN PENSKORAN & KUNCI JAWABAN (GURU)

| No | Kriteria Kunci Jawaban | Skor |
| :---: | :--- | :---: |
| **1** | `CREATE TABLE tb_mobil (id_mobil VARCHAR(10) PRIMARY KEY, no_polisi VARCHAR(15) NOT NULL UNIQUE, merk VARCHAR(50) NOT NULL, tipe VARCHAR(30) NOT NULL, tahun_buat INT NOT NULL, tarif_harian DECIMAL(12,2) NOT NULL, status_mobil ENUM('Tersedia','Disewa','Perawatan') DEFAULT 'Tersedia');` | 20 |
| **2** | - **CASCADE:** Perubahan PK di Tabel 1 otomatis memperbarui FK di Tabel 2.<br>- **RESTRICT:** Menolak penghapusan baris Tabel 1 jika masih dirujuk di Tabel 2. | 20 |
| **3** | `INSERT INTO tb_mobil (id_mobil, no_polisi, merk, tipe, tahun_buat, tarif_harian, status_mobil) VALUES ('M06', 'B 9999 KPL', 'Honda HR-V', 'SUV', 2023, 600000, 'Tersedia');` | 20 |
| **4** | a. `UPDATE tb_mobil SET status_mobil = 'Tersedia' WHERE id_mobil = 'M03';`<br>b. `DELETE FROM tb_transaksi_sewa WHERE status_transaksi = 'Batal';`<br>c. Tanpa `WHERE`, semua baris data akan tertimpa atau terhapus seluruhnya. | 20 |
| **5** | a. `SELECT no_polisi, merk, tarif_harian FROM tb_mobil WHERE tipe = 'MPV' AND status_mobil = 'Tersedia';`<br>b. `SELECT COUNT(*) AS total_disewa FROM tb_mobil WHERE status_mobil = 'Disewa';` | 20 |
| **TOT** | **Skor Maksimum Kumulatif** | **100** |
