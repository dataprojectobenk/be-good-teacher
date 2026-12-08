# LEMBAR SOAL UJIAN REMEDIAL PRAKTIKUM (BASIS DATA / SQL)

**Mata Pelajaran:** Basis Data  
**Kelas:** XI RPL / PPLG  
**Materi Uji:** DDL (Pembuatan Tabel & Relasi Foreign Key), DML (Insert, Update, Delete), dan Query Dasar (MySQL / MariaDB)  
**Studi Kasus:** Sistem Penyewaan Perlengkapan Outdoor "Puncak Adventure"  
**Alokasi Waktu:** 90 Menit (1,5 Jam)  
**Standar KKM:** 75 / 100

---

## I. INSTRUKSI UMUM

1. Kerjakan seluruh perintah SQL menggunakan **MySQL Command Line Client** atau aplikasi GUI (**phpMyAdmin / HeidiSQL / DBeaver**).
2. Simpan seluruh jawaban perintah SQL Anda secara berurutan ke dalam satu berkas dengan format nama: `REMEDIAL_DB_XI_NIS_NAMA.sql`.
3. Pastikan Anda selalu menekan `Ctrl + S` sebelum mengunggah berkas ke Portal Lab agar berkas tidak kosong (`0 bytes`).
4. Seluruh skrip dari **Bagian A**, **Bagian B**, hingga **Bagian C** harus dapat dijalankan secara berurutan tanpa error, dan setiap perintah SQL wajib diakhiri dengan tanda titik koma (`;`).

---

## II. BAGIAN A — PERANCANGAN BASIS DATA & TABEL (40 POIN)

Buatlah basis data baru dengan nama `db_puncak_adventure`, aktifkan basis data tersebut, lalu bangun **3 tabel** berikut sesuai Kamus Data:

### 1. Tabel Pelanggan (`tb_pelanggan`)

| Nama Kolom | Tipe Data | Size / Nilai | Konstrain & Aturan | Keterangan |
| :--- | :--- | :--- | :--- | :--- |
| `id_pelanggan` | VARCHAR | 10 | Primary Key | Kode unik pelanggan |
| `no_hp` | VARCHAR | 20 | Not Null, Unique | Nomor HP / WhatsApp |
| `nama_pelanggan` | VARCHAR | 100 | Not Null | Nama lengkap penyewa |
| `asal_kota` | VARCHAR | 50 | Not Null | Kota asal pelanggan |
| `status_member` | ENUM | 'Reguler', 'VIP' | Default 'Reguler' | Tingkatan keanggotaan |

### 2. Tabel Perlengkapan Outdoor (`tb_perlengkapan`)

| Nama Kolom | Tipe Data | Size / Nilai | Konstrain & Aturan | Keterangan |
| :--- | :--- | :--- | :--- | :--- |
| `kode_alat` | VARCHAR | 10 | Primary Key | Kode unik perlengkapan |
| `nama_alat` | VARCHAR | 100 | Not Null | Nama peralatan outdoor |
| `kategori` | VARCHAR | 40 | Not Null | Kategori alat |
| `stok` | INT | - | Not Null | Jumlah unit tersedia |
| `tarif_harian` | DECIMAL | 10,2 | Not Null | Tarif sewa per hari |

### 3. Tabel Transaksi Sewa (`tb_sewa`)

| Nama Kolom | Tipe Data | Size / Nilai | Konstrain & Aturan | Keterangan |
| :--- | :--- | :--- | :--- | :--- |
| `no_sewa` | VARCHAR | 15 | Primary Key | Nomor transaksi sewa |
| `id_pelanggan` | VARCHAR | 10 | Not Null, Foreign Key -> `tb_pelanggan(id_pelanggan)` | `ON UPDATE CASCADE ON DELETE RESTRICT` |
| `kode_alat` | VARCHAR | 10 | Not Null, Foreign Key -> `tb_perlengkapan(kode_alat)` | `ON UPDATE CASCADE ON DELETE RESTRICT` |
| `tgl_sewa` | DATE | - | Not Null | Tanggal mulai sewa |
| `jumlah_unit` | INT | - | Not Null | Jumlah unit yang disewa |
| `total_biaya` | DECIMAL | 10,2 | Default 0.00 | Nominal total biaya sewa |
| `status_sewa` | ENUM | 'Disewa', 'Kembali', 'Batal' | Default 'Disewa' | Status penyewaan |

---

## III. BAGIAN B — PENGISIAN DATA DUMMY (25 POIN)

Masukkan seluruh data dummy di bawah ini ke dalam masing-masing tabel secara berurutan (**isi tabel master `tb_pelanggan` dan `tb_perlengkapan` terlebih dahulu**, baru isi tabel transaksi `tb_sewa`):

### Data Dummy `tb_pelanggan`

| id_pelanggan | no_hp | nama_pelanggan | asal_kota | status_member |
| :--- | :--- | :--- | :--- | :--- |
| `PLG-01` | `081211110001` | Bagas Pratama | Bandung | VIP |
| `PLG-02` | `081211110002` | Nadia Putri | Jakarta | Reguler |
| `PLG-03` | `081211110003` | Rizky Ramadhan | Bogor | VIP |
| `PLG-04` | `081211110004` | Salsa Aulia | Depok | Reguler |

### Data Dummy `tb_perlengkapan`

| kode_alat | nama_alat | kategori | stok | tarif_harian |
| :--- | :--- | :--- | :---: | :---: |
| `ALT-01` | Tenda Dome Kapasitas 4 Orang | Tenda | 5 | 75000.00 |
| `ALT-02` | Carrier 60 Liter Waterproof | Tas | 4 | 45000.00 |
| `ALT-03` | Tenda Ultralight 2 Orang | Tenda | 3 | 60000.00 |
| `ALT-04` | Kompor Portable & Nesting | Peralatan Masak | 2 | 25000.00 |

### Data Dummy `tb_sewa`

| no_sewa | id_pelanggan | kode_alat | tgl_sewa | jumlah_unit | total_biaya | status_sewa |
| :--- | :--- | :--- | :--- | :---: | :---: | :--- |
| `SW-001` | `PLG-01` | `ALT-01` | `2026-11-10` | 1 | 150000.00 | Kembali |
| `SW-002` | `PLG-02` | `ALT-02` | `2026-11-12` | 2 | 180000.00 | Kembali |
| `SW-003` | `PLG-01` | `ALT-03` | `2026-11-15` | 2 | 0.00 | Disewa |
| `SW-004` | `PLG-03` | `ALT-01` | `2026-11-16` | 1 | 75000.00 | Kembali |
| `SW-005` | `PLG-04` | `ALT-04` | `2026-11-18` | 1 | 0.00 | Batal |

---

## IV. BAGIAN C — MANIPULASI DATA & QUERY DASAR (35 POIN)

Tuliskan perintah SQL jawaban Anda untuk menyelesaikan 4 tugas berikut secara berurutan setelah pengisian data dummy:

### 1. Pembaruan Status Pengembalian & Biaya Sewa

Transaksi penyewaan dengan nomor `SW-003` (2 unit Tenda Ultralight selama 2 hari) telah selesai dan dikembalikan. Perbarui data `SW-003` pada tabel `tb_sewa` sehingga statusnya menjadi `'Kembali'` dan total biayanya menjadi `240000.00`.

**Hasil Akhir yang Diharapkan saat diverifikasi:**

```sql
SELECT no_sewa, id_pelanggan, kode_alat, total_biaya, status_sewa
FROM tb_sewa
WHERE no_sewa = 'SW-003';
```

| no_sewa | id_pelanggan | kode_alat | total_biaya | status_sewa |
| :--- | :--- | :--- | :---: | :--- |
| `SW-003` | `PLG-01` | `ALT-03` | 240000.00 | Kembali |

### 2. Pembersihan Transaksi yang Dibatalkan

Hapus seluruh data pada `tb_sewa` yang berstatus `'Batal'`.

**Hasil Akhir yang Diharapkan saat diverifikasi:**

```sql
SELECT COUNT(*) AS sisa_batal
FROM tb_sewa
WHERE status_sewa = 'Batal';
```

| sisa_batal |
| :--- |
| 0 baris |

### 3. Penyaringan & Pengurutan Perlengkapan

Tampilkan kolom `kode_alat`, `nama_alat`, `kategori`, dan `stok` dari tabel `tb_perlengkapan` khusus untuk peralatan yang berkategori `'Tenda'` dan memiliki stok **lebih dari atau sama dengan 3**, lalu urutkan dari stok terbesar ke terkecil.

**Hasil Akhir yang Diharapkan:**

| kode_alat | nama_alat | kategori | stok |
| :--- | :--- | :--- | :---: |
| `ALT-01` | Tenda Dome Kapasitas 4 Orang | Tenda | 5 |
| `ALT-03` | Tenda Ultralight 2 Orang | Tenda | 3 |

### 4. Rekapitulasi Penyewaan Per Pelanggan

Tampilkan rekapitulasi penyewaan dari tabel `tb_sewa` yang dikelompokkan per pelanggan dan diurutkan berdasarkan kode pelanggan dari yang terkecil ke terbesar, dengan daftar kolom:
* `id_pelanggan` : Kode pelanggan penyewa.
* `jumlah_transaksi` : Banyaknya transaksi sewa milik pelanggan tersebut.
* `total_unit_disewa` : Akumulasi `jumlah_unit` yang disewa pelanggan tersebut.
* `akumulasi_biaya` : Total `total_biaya` yang dibayar pelanggan tersebut.

**Hasil Akhir yang Diharapkan:**

| id_pelanggan | jumlah_transaksi | total_unit_disewa | akumulasi_biaya |
| :--- | :---: | :---: | :---: |
| `PLG-01` | 2 | 3 | 390000.00 |
| `PLG-02` | 1 | 2 | 180000.00 |
| `PLG-03` | 1 | 1 | 75000.00 |
