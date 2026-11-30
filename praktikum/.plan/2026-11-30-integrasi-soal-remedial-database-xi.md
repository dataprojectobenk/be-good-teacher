# RENCANA IMPLEMENTASI: INTEGRASI SOAL REMEDIAL BASIS DATA XI KE PORTAL LAB

**Tanggal:** 30 November 2026  
**Status:** Selesai Diimplementasikan  
**Target Aplikasi:** Portal Lab Classroom Praktikum RPL (`C:\xampp\htdocs`)

---

## 1. Tujuan & Ruang Lingkup

### Tujuan
Mendaftarkan paket soal remedial kategori **Basis Data** untuk **Kelas XI** ([SOAL_REMEDIAL_DATABASE_XI.md](file:///C:/xampp/htdocs/xi/remedial/DATABASE/SOAL_REMEDIAL_DATABASE_XI.md)) ke dalam katalog soal Portal Lab (`id = 15`) agar muncul di halaman **Kontrol Sesi Ujian** (Admin/Guru), **Dashboard Siswa XI**, dan **Lembar Kerja Soal** dengan metode pengumpulan unggah berkas `.sql` (`file_sql`).

### Ruang Lingkup Perubahan
1. Menambahkan entri paket soal baru (`id = 15`) pada [src/config/soal_catalog.php](file:///C:/xampp/htdocs/src/config/soal_catalog.php).
2. Memicu sinkronisasi otomatis `syncSoalCatalog(PDO $pdo)` agar entri `id = 15` masuk ke tabel `soal` di basis data `db_lab_praktikum`.
3. Memverifikasi sintaks PHP (`php -l`), keberadaan entri di tabel `soal`, serta keterbacaan berkas `.md`.

---

## 2. Kebutuhan Sistem & Dependensi

- **Web Server & PHP:** PHP + MariaDB/MySQL XAMPP (`db_lab_praktikum` pada `127.0.0.1:3306`).
- **Berkas Soal:** [xi/remedial/DATABASE/SOAL_REMEDIAL_DATABASE_XI.md](file:///C:/xampp/htdocs/xi/remedial/DATABASE/SOAL_REMEDIAL_DATABASE_XI.md) *(sudah tersedia)*.
- **Berkas Dimodifikasi:** [src/config/soal_catalog.php](file:///C:/xampp/htdocs/src/config/soal_catalog.php).

---

## 3. Rancangan Teknis / Arsitektur & Struktur Berkas

### A. Rancangan Entri Tabel `soal` ([src/config/soal_catalog.php](file:///C:/xampp/htdocs/src/config/soal_catalog.php))
| Kolom | Nilai |
| :--- | :--- |
| `id` | `15` |
| `judul` | `'Remedial - Basis Data SQL: DDL, Foreign Key & DML Puncak Adventure'` |
| `tingkat` | `'XI'` |
| `kategori` | `'Basis Data'` |
| `sesi` | `'Remedial'` |
| `file_soal_path` | `'xi/remedial/DATABASE/SOAL_REMEDIAL_DATABASE_XI.md'` |
| `file_sql_path` | `null` |
| `tipe_pengumpulan` | `'file_sql'` |
| `is_active` | `0` *(nonaktif saat awal ditambahkan; guru mengaktifkan via Kontrol Sesi)* |

### B. Mekanisme Sinkronisasi Database
Fungsi `syncSoalCatalog(PDO $pdo)` pada [src/config/database.php](file:///C:/xampp/htdocs/src/config/database.php) membandingkan hash SHA-256 berkas [src/config/soal_catalog.php](file:///C:/xampp/htdocs/src/config/soal_catalog.php) dengan nilai `soal_catalog_hash` di tabel `app_meta`. Perubahan hash otomatis menyisipkan baris `id = 15` ke tabel `soal` tanpa menimpa status `is_active` soal lainnya.

---

## 4. Tahapan Eksekusi Bertahap

- [x] **Fase 1:** Menambahkan entri `id = 15` ke array katalog pada [src/config/soal_catalog.php](file:///C:/xampp/htdocs/src/config/soal_catalog.php).
- [x] **Fase 2:** Menjalankan pemeriksaan sintaks `php -l` pada [src/config/soal_catalog.php](file:///C:/xampp/htdocs/src/config/soal_catalog.php).
- [x] **Fase 3:** Menjalankan sinkronisasi katalog ke `db_lab_praktikum` dan memverifikasi baris `id = 15` pada tabel `soal` via `mysql.exe`.
- [x] **Fase 4:** Menandai seluruh checklist selesai dan mengubah status rencana menjadi `Selesai Diimplementasikan`.

---

## 5. Analisis Risiko & Mitigasi

| Risiko | Dampak | Mitigasi |
| :--- | :--- | :--- |
| Siswa kelas XI langsung melihat soal remedial sebelum jadwal ujian | Pengumpulan prematur | Tetapkan `'is_active' => 0` pada entri `id = 15`; guru mengaktifkan melalui **Kontrol Sesi** saat remedial dimulai. |
| Siswa kelas XII melihat soal remedial XI | Kebingungan peserta | Kolom `tingkat` dikunci ke `'XI'` sehingga filter `getStudentTingkat()` membatasi visibilitas hanya untuk siswa Kelas XI. |
| Salah ketik path berkas soal | Halaman soal menampilkan pesan file tidak ditemukan | Gunakan path relatif persis `'xi/remedial/DATABASE/SOAL_REMEDIAL_DATABASE_XI.md'` dan verifikasi `Test-Path` setelah sinkronisasi. |
