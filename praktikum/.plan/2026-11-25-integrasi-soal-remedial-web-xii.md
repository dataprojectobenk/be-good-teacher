# RENCANA IMPLEMENTASI: INTEGRASI SOAL PRAKTIKUM REMEDIAL WEB XII KE APLIKASI PORTAL LAB

**Tanggal:** 25 November 2026  
**Status:** Selesai Diimplementasikan  
**Target Aplikasi:** Portal Lab Classroom Praktikum RPL (`C:\xampp\htdocs`)  

---

## 1. Tujuan & Ruang Lingkup

### Tujuan
Mendaftarkan paket soal praktikum remedial kategori **Web (Laravel)** untuk **Kelas XII** ([SOAL_REMEDIAL_WEB_LARAVEL_XII.md](file:///C:/xampp/htdocs/xii/remedial/WEB_LARAVEL/SOAL_REMEDIAL_WEB_LARAVEL_XII.md)) ke dalam sistem Portal Lab agar muncul di halaman **Kontrol Sesi Ujian** (Admin/Guru), **Dashboard Siswa XII**, **Lembar Kerja Soal**, serta mendukung fitur **Lihat/Unduh Data Dummy SQL** dan **Pengumpulan Link GitHub**.

### Ruang Lingkup Perubahan
1. Membuat berkas skrip SQL terpisah `xii/remedial/WEB_LARAVEL/database_kunjungan.sql` agar fitur `Lihat Data Dummy SQL` (`page=view_sql`) dan `Unduh SQL (.sql)` (`action=download_sql`) berfungsi penuh.
2. Menambahkan entri paket soal baru (`id = 13`) ke array `$soalList` pada `src/config/database.php` agar tabel `soal` di basis data MySQL (`db_lab_praktikum`) otomatis tersinkronisasi.
3. Memverifikasi tampilan soal, unduhan `.sql`, dan saklar aktivasi sesi di aplikasi web lokal.

---

## 2. Kebutuhan Sistem & Dependensi

- **Web Server & PHP:** PHP + MariaDB/MySQL XAMPP (`db_lab_praktikum` pada `127.0.0.1:3306`).
- **Berkas Soal:** `xii/remedial/WEB_LARAVEL/SOAL_REMEDIAL_WEB_LARAVEL_XII.md` *(sudah tersedia)*.
- **Starter Pack Laravel:** `xii/base_app.zip` *(sudah tersedia dan otomatis tertaut jika `tingkat = 'XII'` dan `kategori` mengandung `'Web'`)*.
- **Berkas Baru:** `xii/remedial/WEB_LARAVEL/database_kunjungan.sql`.
- **Berkas Dimodifikasi:** `src/config/database.php`.

---

## 3. Rancangan Teknis / Arsitektur & Struktur Berkas

### A. Struktur Berkas Terkait
```text
C:\xampp\htdocs\
├── src/
│   └── config/
│       └── database.php          # Penambahan item id = 13 ke $soalList
└── xii/
    └── remedial/
        └── WEB_LARAVEL/
            ├── SOAL_REMEDIAL_WEB_LARAVEL_XII.md   # (Sudah ada)
            └── database_kunjungan.sql             # (Akan dibuat)
```

### B. Rancangan Entri Tabel `soal` (`src/config/database.php`)
| Kolom | Nilai |
| :--- | :--- |
| `id` | `13` |
| `judul` | `'Remedial - Web Laravel: Buku Antrean Kunjungan Pasien (CRUD Sederhana)'` |
| `tingkat` | `'XII'` |
| `kategori` | `'Web (Laravel)'` |
| `sesi` | `'Remedial'` |
| `file_soal_path` | `'xii/remedial/WEB_LARAVEL/SOAL_REMEDIAL_WEB_LARAVEL_XII.md'` |
| `file_sql_path` | `'xii/remedial/WEB_LARAVEL/database_kunjungan.sql'` |
| `tipe_pengumpulan` | `'github_link'` |
| `is_active` | `1` *(aktif langsung agar siap diujikan; dapat dinonaktifkan guru lewat Kontrol Sesi)* |

### C. Mekanisme Sinkronisasi Database
Pada fungsi `initDatabaseTables(PDO $pdo)` di `src/config/database.php`:
- Logika pengecekan `if ($existingSoalCount < count($soalList))` akan mendeteksi `12 < 13`, lalu menjalankan `INSERT ... ON DUPLICATE KEY UPDATE` untuk menyisipkan `id = 13` ke tabel `soal` secara otomatis saat aplikasi diakses.

---

## 4. Tahapan Eksekusi Bertahap

- [x] **Fase 1:** Membuat berkas `xii/remedial/WEB_LARAVEL/database_kunjungan.sql` berisi skema database `db_apotek_remedial`, tabel `tb_kunjungan`, dan 4 data dummy awal.
- [x] **Fase 2:** Memperbarui `src/config/database.php` dengan menambahkan paket soal `id = 13` ke dalam `$soalList`.
- [x] **Fase 3:** Memverifikasi integritas kode PHP (`php -l`) dan memastikan entri soal ID 13 berhasil masuk ke tabel `soal` di MySQL `db_lab_praktikum` (serta memeriksa keterbacaan berkas `.md` dan `.sql`).
- [x] **Fase 4:** Memperbarui status checklist dan menandai rencana selesai diimplementasikan.

---

## 5. Analisis Risiko & Mitigasi

| Risiko | Dampak | Mitigasi |
| :--- | :--- | :--- |
| Jumlah baris di tabel `soal` sudah >= 13 karena data uji lama | Data ID 13 tidak tersisip otomatis oleh kondisi `$existingSoalCount < count($soalList)` | Verifikasi langsung ke MySQL setelah perubahan atau pastikan ID 13 masuk ke tabel `soal`. |
| Siswa kelas XI melihat soal remedial XII | Kebingungan peserta ujian | `tingkat` dikunci ke `'XII'` sehingga filter `getStudentTingkat()` pada `siswa_dashboard.php` dan `view_soal.php` hanya menampilkannya untuk siswa XII. |
| Path berkas `.sql` atau `.md` tidak cocok | Tombol Unduh / Buka Soal menampilkan pesan file tidak ditemukan | Gunakan path relatif persis dari root `C:\xampp\htdocs\` (`xii/remedial/WEB_LARAVEL/...`) dan uji eksistensi file setelah pembuatan. |
