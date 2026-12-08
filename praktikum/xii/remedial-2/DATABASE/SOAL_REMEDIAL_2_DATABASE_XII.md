# LEMBAR SOAL UJIAN REMEDIAL KEDUA PRAKTIKUM (BASIS DATA / SQL)

**Mata Pelajaran:** Basis Data  
**Kelas:** XII RPL / PPLG  
**Sesi:** Remedial 2 (Remedial Lanjutan)  
**Materi Uji:** DDL (Pembuatan Tabel & Relasi Foreign Key), DML (Insert, Update, Delete), dan Query Dasar (MySQL / MariaDB)  
**Studi Kasus:** Sistem Layanan & Servis "Bengkel Maju Motor"  
**Alokasi Waktu:** 90 Menit (1,5 Jam)  
**Target KKM:** 75 / 100

---

## I. INSTRUKSI UMUM

1. Kerjakan seluruh perintah SQL menggunakan **MySQL Command Line Client** atau aplikasi GUI (**phpMyAdmin / HeidiSQL / DBeaver**).
2. Simpan seluruh jawaban perintah SQL Anda secara berurutan ke dalam satu berkas dengan format nama: `REMEDIAL2_DB_XII_NIS_NAMA.sql`.
3. Pastikan Anda selalu menekan `Ctrl + S` sebelum mengunggah berkas ke Portal Lab agar berkas tidak kosong (`0 bytes`).
4. Seluruh skrip dari **Bagian A**, **Bagian B**, hingga **Bagian C** harus dapat dijalankan secara berurutan tanpa error.

---

## II. BAGIAN A — PERANCANGAN BASIS DATA & TABEL (40 POIN)

Buatlah basis data baru dengan nama `db_bengkel_remedial2`, aktifkan basis data tersebut, lalu bangun **3 tabel** berikut sesuai Kamus Data:

### 1. Tabel Pelanggan Bengkel (`tb_pelanggan`)

| Nama Kolom | Tipe Data | Size / Nilai | Konstrain & Aturan | Keterangan |
| :--- | :--- | :--- | :--- | :--- |
| `id_pelanggan` | VARCHAR | 10 | Primary Key | Kode unik pelanggan |
| `no_polisi` | VARCHAR | 15 | Not Null, Unique | Nomor polisi kendaraan |
| `nama_pelanggan` | VARCHAR | 100 | Not Null | Nama lengkap pemilik kendaraan |
| `no_hp` | VARCHAR | 20 | Not Null | Nomor HP / WhatsApp |
| `member_aktif` | ENUM | 'Ya', 'Tidak' | Default 'Ya' | Status keanggotaan bengkel |

### 2. Tabel Layanan Servis (`tb_layanan`)

| Nama Kolom | Tipe Data | Size / Nilai | Konstrain & Aturan | Keterangan |
| :--- | :--- | :--- | :--- | :--- |
| `kode_layanan` | VARCHAR | 10 | Primary Key | Kode unik layanan |
| `nama_layanan` | VARCHAR | 100 | Not Null | Nama paket servis |
| `kategori` | VARCHAR | 40 | Not Null | Kategori layanan servis |
| `estimasi_menit` | INT | - | Not Null | Perkiraan lama pengerjaan (menit) |
| `biaya_jasa` | DECIMAL | 10,2 | Not Null | Tarif jasa servis standar |

### 3. Tabel Transaksi Servis (`tb_servis`)

| Nama Kolom | Tipe Data | Size / Nilai | Konstrain & Aturan | Keterangan |
| :--- | :--- | :--- | :--- | :--- |
| `no_servis` | VARCHAR | 15 | Primary Key | Nomor transaksi servis |
| `id_pelanggan` | VARCHAR | 10 | Not Null, Foreign Key → `tb_pelanggan(id_pelanggan)` | `ON UPDATE CASCADE ON DELETE RESTRICT` |
| `kode_layanan` | VARCHAR | 10 | Not Null, Foreign Key → `tb_layanan(kode_layanan)` | `ON UPDATE CASCADE ON DELETE RESTRICT` |
| `tgl_servis` | DATE | - | Not Null | Tanggal masuk bengkel |
| `jumlah_unit` | INT | - | Not Null | Jumlah kendaraan yang diservis |
| `total_bayar` | DECIMAL | 10,2 | Default 0.00 | Nominal biaya yang dibayarkan |
| `status_servis` | ENUM | 'Antre', 'Selesai', 'Dibatalkan' | Default 'Antre' | Status pengerjaan servis |

---

## III. BAGIAN B — PENGISIAN DATA DUMMY (25 POIN)

Masukkan seluruh data dummy di bawah ini ke dalam masing-masing tabel secara berurutan (**isi tabel master `tb_pelanggan` dan `tb_layanan` terlebih dahulu**, baru isi tabel transaksi `tb_servis`):

### Data Dummy `tb_pelanggan`

| id_pelanggan | no_polisi | nama_pelanggan | no_hp | member_aktif |
| :--- | :--- | :--- | :--- | :--- |
| `PLG-01` | `B 1234 ABC` | Rafi Ramadhan | `081211112222` | Ya |
| `PLG-02` | `B 5678 DEF` | Sinta Dewi | `081322223333` | Ya |
| `PLG-03` | `D 9012 GHI` | Teguh Prasetyo | `085733334444` | Ya |
| `PLG-04` | `F 3456 JKL` | Wulan Sari | `081944445555` | Tidak |

### Data Dummy `tb_layanan`

| kode_layanan | nama_layanan | kategori | estimasi_menit | biaya_jasa |
| :--- | :--- | :--- | :---: | :---: |
| `LYN-01` | Servis Ringan Injeksi | Mesin | 45 | 65000.00 |
| `LYN-02` | Ganti Oli & Filter | Perawatan | 20 | 25000.00 |
| `LYN-03` | Tune Up CVT Lengkap | Mesin | 60 | 85000.00 |
| `LYN-04` | Ganti Kampas Rem Depan | Kaki-Kaki | 30 | 35000.00 |

### Data Dummy `tb_servis`

| no_servis | id_pelanggan | kode_layanan | tgl_servis | jumlah_unit | total_bayar | status_servis |
| :--- | :--- | :--- | :--- | :---: | :---: | :--- |
| `SRV-001` | `PLG-01` | `LYN-01` | `2026-12-01` | 1 | 65000.00 | Selesai |
| `SRV-002` | `PLG-02` | `LYN-02` | `2026-12-02` | 2 | 50000.00 | Selesai |
| `SRV-003` | `PLG-01` | `LYN-03` | `2026-12-04` | 1 | 0.00 | Antre |
| `SRV-004` | `PLG-03` | `LYN-04` | `2026-12-05` | 1 | 35000.00 | Selesai |
| `SRV-005` | `PLG-04` | `LYN-02` | `2026-12-06` | 1 | 0.00 | Dibatalkan |

---

## IV. BAGIAN C — MANIPULASI DATA & QUERY DASAR (35 POIN)

Tuliskan perintah SQL untuk menyelesaikan 4 tugas berikut secara berurutan setelah pengisian data dummy:

### 1. Pembaruan Status Servis & Pembayaran

Transaksi servis dengan nomor `SRV-003` telah selesai dikerjakan dan dilunasi oleh pelanggan. Perbarui data `SRV-003` pada tabel `tb_servis` sehingga statusnya menjadi `'Selesai'` dan total bayarnya menjadi `85000.00`.

**Hasil Akhir yang Diharapkan saat diverifikasi:**

```sql
SELECT no_servis, id_pelanggan, kode_layanan, total_bayar, status_servis
FROM tb_servis
WHERE no_servis = 'SRV-003';
```

| no_servis | id_pelanggan | kode_layanan | total_bayar | status_servis |
| :--- | :--- | :--- | :---: | :--- |
| `SRV-003` | `PLG-01` | `LYN-03` | 85000.00 | Selesai |

### 2. Pembersihan Transaksi yang Dibatalkan

Hapus seluruh data pada `tb_servis` yang berstatus `'Dibatalkan'`.

**Hasil Akhir yang Diharapkan saat diverifikasi:**

```sql
SELECT COUNT(*) AS sisa_batal
FROM tb_servis
WHERE status_servis = 'Dibatalkan';
```

| sisa_batal |
| :--- |
| 0 baris |

### 3. Penyaringan & Pengurutan Daftar Layanan

Tampilkan kolom `kode_layanan`, `nama_layanan`, `kategori`, dan `biaya_jasa` dari tabel `tb_layanan` khusus untuk layanan berkategori `'Mesin'` yang memiliki biaya jasa **lebih dari atau sama dengan 60000**, lalu urutkan dari biaya jasa terbesar ke terkecil.

**Hasil Akhir yang Diharapkan:**

| kode_layanan | nama_layanan | kategori | biaya_jasa |
| :--- | :--- | :--- | :---: |
| `LYN-03` | Tune Up CVT Lengkap | Mesin | 85000.00 |
| `LYN-01` | Servis Ringan Injeksi | Mesin | 65000.00 |

### 4. Rekapitulasi Transaksi Servis Per Pelanggan

Tampilkan rekapitulasi servis dari tabel `tb_servis` yang dikelompokkan per pelanggan dan diurutkan berdasarkan kode pelanggan dari yang terkecil ke terbesar, dengan daftar kolom:
* `id_pelanggan` : Kode pelanggan pemilik kendaraan.
* `jumlah_servis` : Banyaknya transaksi servis milik pelanggan tersebut.
* `total_unit` : Akumulasi `jumlah_unit` yang diservis oleh pelanggan tersebut.
* `total_pendapatan` : Total `total_bayar` yang dibayarkan pelanggan tersebut.

**Hasil Akhir yang Diharapkan:**

| id_pelanggan | jumlah_servis | total_unit | total_pendapatan |
| :--- | :---: | :---: | :---: |
| `PLG-01` | 2 | 2 | 150000.00 |
| `PLG-02` | 1 | 2 | 50000.00 |
| `PLG-03` | 1 | 1 | 35000.00 |
