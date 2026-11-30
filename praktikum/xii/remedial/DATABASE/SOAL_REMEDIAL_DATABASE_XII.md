# LEMBAR SOAL UJIAN REMEDIAL PRAKTIKUM (BASIS DATA / SQL)

**Mata Pelajaran:** Basis Data  
**Kelas:** XII RPL / PPLG  
**Materi Uji:** DDL (Pembuatan Tabel & Relasi Foreign Key), DML (Insert, Update, Delete), dan Query Dasar (MySQL / MariaDB)  
**Studi Kasus:** Sistem Perpustakaan Digital "Pustaka Cendekia"  
**Alokasi Waktu:** 90 Menit (1,5 Jam)

---

## I. INSTRUKSI UMUM

1. Kerjakan seluruh perintah SQL menggunakan **MySQL Command Line Client** atau aplikasi GUI (**phpMyAdmin / HeidiSQL / DBeaver**).
2. Simpan seluruh jawaban perintah SQL Anda secara berurutan ke dalam satu berkas dengan format nama: `REMEDIAL_DB_XII_NIS_NAMA.sql`.
3. Pastikan Anda selalu menekan `Ctrl + S` sebelum mengunggah berkas ke Portal Lab agar berkas tidak kosong (`0 bytes`).
4. Seluruh skrip dari **Bagian A**, **Bagian B**, hingga **Bagian C** harus dapat dijalankan secara berurutan tanpa error.

### Panduan Pengingat Sintaks SQL (Wajib Diperhatikan)

Agar kesalahan umum pada praktikum sebelumnya tidak terulang, perhatikan dua pola penulisan standar berikut:

```sql
-- 1. Pola Deklarasi Foreign Key di Akhir CREATE TABLE (Table-Level Constraint):
CONSTRAINT fk_contoh_relasi FOREIGN KEY (id_master)
    REFERENCES tb_master(id_master)
    ON UPDATE CASCADE ON DELETE RESTRICT

-- 2. Pola Penulisan INSERT INTO Wajib Menyertakan Kata Kunci VALUES:
INSERT INTO tb_contoh (kolom_1, kolom_2) VALUES
('DATA-01', 'Nilai Pertama'),
('DATA-02', 'Nilai Kedua');
```

---

## II. BAGIAN A — PERANCANGAN BASIS DATA & TABEL (40 POIN)

Buatlah basis data baru dengan nama `db_pustaka_cendekia`, aktifkan dengan perintah `USE db_pustaka_cendekia;`, lalu bangun **3 tabel** berikut sesuai Kamus Data:

### 1. Tabel Anggota Perpustakaan (`tb_anggota`)

| Nama Kolom | Tipe Data | Size / Nilai | Konstrain & Aturan | Keterangan |
| :--- | :--- | :--- | :--- | :--- |
| `id_anggota` | VARCHAR | 10 | Primary Key | Kode unik anggota |
| `nis` | VARCHAR | 20 | Not Null, Unique | Nomor Induk Siswa |
| `nama_anggota` | VARCHAR | 100 | Not Null | Nama lengkap siswa |
| `kelas` | VARCHAR | 20 | Not Null | Kelas anggota |
| `status_anggota` | ENUM | 'Aktif', 'Nonaktif' | Default 'Aktif' | Status keanggotaan |

### 2. Tabel Koleksi Buku (`tb_buku`)

| Nama Kolom | Tipe Data | Size / Nilai | Konstrain & Aturan | Keterangan |
| :--- | :--- | :--- | :--- | :--- |
| `kode_buku` | VARCHAR | 10 | Primary Key | Kode unik buku |
| `judul_buku` | VARCHAR | 100 | Not Null | Judul buku |
| `kategori` | VARCHAR | 40 | Not Null | Kategori / rak buku |
| `stok` | INT | - | Not Null | Jumlah eksemplar tersedia |
| `denda_per_hari` | DECIMAL | 10,2 | Not Null | Tarif denda keterlambatan |

### 3. Tabel Transaksi Peminjaman (`tb_peminjaman`)

| Nama Kolom | Tipe Data | Size / Nilai | Konstrain & Aturan | Keterangan |
| :--- | :--- | :--- | :--- | :--- |
| `no_pinjam` | VARCHAR | 15 | Primary Key | Nomor transaksi pinjam |
| `id_anggota` | VARCHAR | 10 | Not Null, Foreign Key -> `tb_anggota(id_anggota)` | `ON UPDATE CASCADE ON DELETE RESTRICT` |
| `kode_buku` | VARCHAR | 10 | Not Null, Foreign Key -> `tb_buku(kode_buku)` | `ON UPDATE CASCADE ON DELETE RESTRICT` |
| `tgl_pinjam` | DATE | - | Not Null | Tanggal peminjaman |
| `jumlah_buku` | INT | - | Not Null | Jumlah buku yang dipinjam |
| `total_denda` | DECIMAL | 10,2 | Default 0.00 | Nominal denda transaksi |
| `status_pinjam` | ENUM | 'Dipinjam', 'Kembali', 'Dibatalkan' | Default 'Dipinjam' | Status peminjaman |

---

## III. BAGIAN B — PENGISIAN DATA DUMMY (25 POIN)

Masukkan seluruh data dummy di bawah ini ke dalam masing-masing tabel secara berurutan (**isi tabel master `tb_anggota` dan `tb_buku` terlebih dahulu**, baru isi tabel transaksi `tb_peminjaman`):

### Data Dummy `tb_anggota`

| id_anggota | nis | nama_anggota | kelas | status_anggota |
| :--- | :--- | :--- | :--- | :--- |
| `ANG-01` | `24250101` | Ahmad Fauzan | XII-PPLG | Aktif |
| `ANG-02` | `24250102` | Budi Santoso | XII-PPLG | Aktif |
| `ANG-03` | `24250103` | Citra Lestari | XI-PPLG | Aktif |
| `ANG-04` | `24250104` | Dewi Anggraini | XII-PPLG | Nonaktif |

### Data Dummy `tb_buku`

| kode_buku | judul_buku | kategori | stok | denda_per_hari |
| :--- | :--- | :--- | :---: | :---: |
| `BK-01` | Dasar Basis Data MySQL | Pemrograman | 5 | 2000.00 |
| `BK-02` | Belajar Laravel Modern | Web | 3 | 2500.00 |
| `BK-03` | Algoritma & Struktur Data | Pemrograman | 4 | 2000.00 |
| `BK-04` | Jaringan Komputer Dasar | Jaringan | 2 | 1500.00 |

### Data Dummy `tb_peminjaman`

| no_pinjam | id_anggota | kode_buku | tgl_pinjam | jumlah_buku | total_denda | status_pinjam |
| :--- | :--- | :--- | :--- | :---: | :---: | :--- |
| `PJM-001` | `ANG-01` | `BK-01` | `2026-11-01` | 1 | 0.00 | Kembali |
| `PJM-002` | `ANG-02` | `BK-02` | `2026-11-03` | 1 | 5000.00 | Kembali |
| `PJM-003` | `ANG-01` | `BK-03` | `2026-11-05` | 2 | 0.00 | Dipinjam |
| `PJM-004` | `ANG-03` | `BK-01` | `2026-11-07` | 1 | 4000.00 | Kembali |
| `PJM-005` | `ANG-04` | `BK-04` | `2026-11-08` | 1 | 0.00 | Dibatalkan |

---

## IV. BAGIAN C — MANIPULASI DATA & QUERY DASAR (35 POIN)

Tuliskan perintah SQL untuk menyelesaikan 4 tugas berikut secara berurutan di bawah perintah `INSERT`:

### 1. Pembaruan Status Pengembalian & Denda (`UPDATE`)

Transaksi peminjaman dengan nomor `PJM-003` telah mengembalikan buku dengan keterlambatan 1 hari. Perbarui data `PJM-003` pada tabel `tb_peminjaman` menjadi `status_pinjam = 'Kembali'` dan `total_denda = 2000`.

**Hasil Akhir yang Diharapkan saat diverifikasi:**

```sql
SELECT no_pinjam, id_anggota, kode_buku, total_denda, status_pinjam
FROM tb_peminjaman
WHERE no_pinjam = 'PJM-003';
```

| no_pinjam | id_anggota | kode_buku | total_denda | status_pinjam |
| :--- | :--- | :--- | :---: | :--- |
| `PJM-003` | `ANG-01` | `BK-03` | 2000.00 | Kembali |

### 2. Pembersihan Transaksi yang Dibatalkan (`DELETE`)

Hapus seluruh data pada `tb_peminjaman` yang memiliki `status_pinjam = 'Dibatalkan'`.

**Hasil Akhir yang Diharapkan saat diverifikasi:**

```sql
SELECT COUNT(*) AS sisa_batal
FROM tb_peminjaman
WHERE status_pinjam = 'Dibatalkan';
```

| sisa_batal |
| :---: |
| 0 |

### 3. Penyaringan & Pengurutan Daftar Buku (`SELECT ... WHERE ... ORDER BY`)

Tampilkan kolom `kode_buku`, `judul_buku`, `kategori`, dan `stok` dari tabel `tb_buku` khusus untuk buku yang berkategori `'Pemrograman'` dan memiliki `stok` **lebih dari atau sama dengan 4**, lalu urutkan dari `stok` terbesar ke terkecil.

**Hasil Akhir yang Diharapkan:**

| kode_buku | judul_buku | kategori | stok |
| :--- | :--- | :--- | :---: |
| `BK-01` | Dasar Basis Data MySQL | Pemrograman | 5 |
| `BK-03` | Algoritma & Struktur Data | Pemrograman | 4 |

### 4. Rekapitulasi Transaksi & Denda Per Anggota (`GROUP BY`)

Tampilkan rekapitulasi peminjaman dari tabel `tb_peminjaman` yang dikelompokkan berdasarkan `id_anggota` dan diurutkan berdasarkan `id_anggota` secara menaik (`ASC`), dengan daftar kolom:
* `id_anggota` : Kode anggota peminjam.
* `jumlah_transaksi` : Banyaknya transaksi peminjaman milik anggota tersebut.
* `total_buku_dipinjam` : Akumulasi `jumlah_buku` yang dipinjam anggota tersebut.
* `akumulasi_denda` : Total `total_denda` yang dibayar anggota tersebut.

**Hasil Akhir yang Diharapkan:**

| id_anggota | jumlah_transaksi | total_buku_dipinjam | akumulasi_denda |
| :--- | :---: | :---: | :---: |
| `ANG-01` | 2 | 3 | 2000.00 |
| `ANG-02` | 1 | 1 | 5000.00 |
| `ANG-03` | 1 | 1 | 4000.00 |
