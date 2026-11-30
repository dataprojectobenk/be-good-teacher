# Rencana Implementasi: Soal Praktikum Remedial Basis Data Kelas XII & Konfigurasi Auto-Sync Katalog Soal

**Status:** Selesai Diimplementasikan  
**Tanggal:** 2026-11-30  
**Workspace:** `E:\My Drive\NITIP\be_good_teacher`

---

## 1. Tujuan & Ruang Lingkup

1. **Menyusun Soal Praktikum Remedial Basis Data Kelas XII**:
   - Menyediakan paket soal remedial resmi untuk mata pelajaran Basis Data Kelas XII RPL/PPLG yang menargetkan kompetensi inti yang paling banyak mengalami kendala pada evaluasi sebelumnya (DDL, *Primary Key*, *Foreign Key* dengan `ON UPDATE CASCADE ON DELETE RESTRICT`, `INSERT INTO ... VALUES`, serta kueri `UPDATE`, `DELETE`, `SELECT ... WHERE`, dan agregasi dasar).
   - Mengintegrasikan paket soal baru tersebut ke dalam aplikasi Lab Classroom Praktikum (`praktikum/`).
2. **Membangun Sistem Konfigurasi & Auto-Sync Soal Lintas Komputer**:
   - Memisahkan daftar paket soal ke dalam berkas konfigurasi terpusat yang mudah ditambah/ubah tanpa menyentuh logika koneksi database.
   - Memperbaiki mekanisme seeding saat ini di [`database.php`](file:///E:/My%20Drive/NITIP/be_good_teacher/praktikum/src/config/database.php) yang sebelumnya hanya mengecek `COUNT(*) < count($soalList)`, sehingga kini mampu mendeteksi penambahan soal baru atau perubahan metadata secara **otomatis** ketika folder proyek disinkronkan (Google Drive / Git / salin folder) dan dibuka di komputer lain yang sudah memiliki database lokal versi sebelumnya maupun yang masih kosong.

---

## 2. Analisis Kebutuhan Sistem & Akar Masalah

### A. Akar Masalah Sinkronisasi Soal Saat Ini
Pada [`praktikum/src/config/database.php`](file:///E:/My%20Drive/NITIP/be_good_teacher/praktikum/src/config/database.php) baris 283–305:
- Daftar soal masih tertanam (*hardcoded*) di dalam fungsi `initDatabaseTables()`.
- Pengecekan hanya memakai `if ($existingSoalCount < count($soalList))`. Kondisi ini bermasalah apabila:
  1. Metadata soal yang sudah ada diubah (misal revisi judul atau path file SQL) tanpa menambah jumlah baris -> perubahan tidak tersinkronisasi ke komputer lain.
  2. Komputer lain memiliki baris kustom atau jumlah baris >= `count($soalList)` -> soal baru dari konfigurasi tidak masuk.
  3. Penambahan soal baru tanpa menentukan `id` manual belum ditangani.

### B. Kebutuhan Soal Remedial Basis Data XII
Berdasarkan evaluasi [`DAFTAR_NILAI_PRAKTIKUM_1_BASIS_DATA_XII.md`](file:///E:/My%20Drive/NITIP/be_good_teacher/praktikum/DAFTAR_NILAI_PRAKTIKUM_1_BASIS_DATA_XII.md) dan standar soal [`SOAL_REMEDIAL_LARAVEL_XII.md`](file:///E:/My%20Drive/NITIP/be_good_teacher/praktikum/xii/remedial/WEB_LARAVEL/SOAL_REMEDIAL_LARAVEL_XII.md):
- Menggunakan studi kasus baru yang ringkas, jelas, dan dapat diselesaikan dalam 90 menit: **Sistem Perpustakaan Digital "Pustaka Cendekia"** (`db_pustaka_cendekia`).
- Terdiri dari 3 tabel relasional: `tb_anggota`, `tb_buku`, dan `tb_peminjaman` (memiliki 2 *Foreign Key*).
- Mencakup 3 bagian terarah:
  - **Bagian A (DDL & Relasi — 40 Poin):** Pembuatan database & 3 tabel lengkap beserta konstrain PK, FK (`ON UPDATE CASCADE ON DELETE RESTRICT`), `UNIQUE`, `NOT NULL`, `ENUM`, dan `DEFAULT`.
  - **Bagian B (DML Insert — 25 Poin):** Pengisian data dummy (4 anggota, 4 buku, 5 peminjaman) sesuai urutan integritas referensial.
  - **Bagian C (Manipulasi & Rekapitulasi — 35 Poin):** 4 tugas kueri praktis (`UPDATE`, `DELETE`, `SELECT` dengan `WHERE` + `ORDER BY`, dan `SELECT` agregasi `COUNT`/`SUM` + `GROUP BY`) lengkap dengan tabel *Hasil Akhir yang Diharapkan*.
- Format pengumpulan: `file_sql` (`REMEDIAL_DB_XII_NIS_NAMA.sql`).

---

## 3. Rancangan Teknis / Arsitektur & Struktur Berkas

### Struktur Berkas Baru & yang Dimodifikasi
1. **[NEW]** `praktikum/xii/remedial/DATABASE/SOAL_REMEDIAL_DATABASE_XII.md`
   - Naskah lengkap soal praktikum remedial Basis Data Kelas XII (format Markdown kompatibel dengan `parseSimpleMarkdown()` di `view_soal.php`).
2. **[NEW]** `praktikum/src/config/soal_catalog.php`
   - Berkas konfigurasi katalog soal resmi (mengembalikan array daftar soal ID 1–13 yang sudah ada + ID 14 Remedial Basis Data XII), disertai panduan komentar dan templat siap pakai untuk menambah soal baru di masa mendatang.
3. **[MODIFY]** `praktikum/src/config/database.php`
   - Menambahkan tabel metadata `app_meta` (`meta_key`, `meta_value`, `updated_at`) untuk menyimpan hash SHA-256 berkas `soal_catalog.php` dan waktu sinkronisasi terakhir.
   - Memindahkan `$soalList` dari `database.php` ke `soal_catalog.php`.
   - Mengimplementasikan fungsi `syncSoalCatalog(PDO $pdo, bool $force = false): array` yang dipanggil otomatis di `initDatabaseTables()`:
     - Membandingkan `hash_file('sha256', ...)` dengan `soal_catalog_hash` di `app_meta` (serta memeriksa jika jumlah soal di DB < jumlah item katalog).
     - Jika ada perubahan/penambahan, melakukan `INSERT` untuk soal baru (memakai `is_active` dari config) dan `UPDATE` metadata untuk soal yang sudah ada **tanpa mengubah status `is_active`** yang telah diatur guru di komputer lokal.
     - Mendukung item konfigurasi baik yang mencantumkan `'id'` eksplisit maupun yang tanpa `'id'` (pencocokan aman via `file_soal_path`).
4. **[MODIFY]** `praktikum/index.php` & `praktikum/src/views/admin_sesi.php`
   - Menambahkan endpoint aksi admin `sync_soal` dan indikator status sinkronisasi katalog pada halaman **Kontrol Sesi Ujian** agar guru dapat melihat status auto-update lintas komputer dan memicu sinkronisasi ulang manual bila diperlukan.

---

## 4. Tahapan Eksekusi Bertahap

- [x] **Fase 1:** Pembuatan naskah soal [`praktikum/xii/remedial/DATABASE/SOAL_REMEDIAL_DATABASE_XII.md`](file:///E:/My%20Drive/NITIP/be_good_teacher/praktikum/xii/remedial/DATABASE/SOAL_REMEDIAL_DATABASE_XII.md) dan verifikasi konsistensi kueri/output SQL-nya.
- [x] **Fase 2:** Pembuatan berkas konfigurasi terpusat [`praktikum/src/config/soal_catalog.php`](file:///E:/My%20Drive/NITIP/be_good_teacher/praktikum/src/config/soal_catalog.php) berisi paket 1–14 beserta templat dokumentasi penambahan soal baru.
- [x] **Fase 3:** Pembaruan [`praktikum/src/config/database.php`](file:///E:/My%20Drive/NITIP/be_good_teacher/praktikum/src/config/database.php) untuk tabel `app_meta` dan mekanisme otomatis `syncSoalCatalog()`, serta pembaruan UI admin di [`praktikum/index.php`](file:///E:/My%20Drive/NITIP/be_good_teacher/praktikum/index.php) dan [`praktikum/src/views/admin_sesi.php`](file:///E:/My%20Drive/NITIP/be_good_teacher/praktikum/src/views/admin_sesi.php).
- [x] **Fase 4:** Pengujian sintaks PHP (`php -l`), uji skenario sinkronisasi otomatis pada database MySQL (simulasi penambahan soal baru & pembaruan metadata tanpa menimpa `is_active`), serta verifikasi skrip SQL soal remedial di MySQL/MariaDB bila tersedia.

---

## 5. Analisis Risiko & Mitigasi

| Risiko | Dampak | Mitigasi |
| :--- | :--- | :--- |
| Status `is_active` soal yang sedang diaktifkan guru tertimpa saat auto-sync berjalan di komputer lain | Soal ujian yang sedang berlangsung tiba-tiba nonaktif | Klausa `ON DUPLICATE KEY UPDATE` pada `syncSoalCatalog()` **tidak** memperbarui kolom `is_active`; nilai `is_active` dari config hanya dipakai saat baris baru disisipkan (`INSERT`). |
| Penambahan soal baru di `soal_catalog.php` tanpa menyertakan kunci `'id'` | Duplikasi baris atau error primary key | Jika `'id'` tidak diisi, sistem mencocokkan eksistensi baris berdasarkan `file_soal_path` sebelum memutuskan `UPDATE` atau `INSERT` baru. |
| Kegagalan parsing Markdown pada `view_soal.php` | Tabel atau subjudul soal tampil berantakan | Menyusun `SOAL_REMEDIAL_DATABASE_XII.md` mengikuti aturan parser `parseSimpleMarkdown()` (maksimal heading `###`, pemisah tabel `| :---`, tanpa HTML mentah). |
| Perbedaan tipe database atau constraint saat dijalankan di komputer lab | Error `getDatabaseConnection()` | Memakai sintaks standar MariaDB/MySQL (`InnoDB`, `utf8mb4_unicode_ci`) yang identik dengan skema eksisting di `database.php`. |
